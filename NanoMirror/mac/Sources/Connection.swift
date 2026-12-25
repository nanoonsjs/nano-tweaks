import Foundation
import Network
import CryptoKit
import AppKit

// Same message numbers as nanomirrord on the iPhone.
enum Msg: UInt8 {
    // iPhone -> Mac
    case hello = 1, authResult = 2, videoConfig = 3, videoFrame = 4, jpegFrame = 5, screenshot = 6, file = 7, note = 8
    // Mac -> iPhone
    case auth = 20, touch = 21, key = 22, button = 23, screenshotReq = 24, fileIn = 25, paste = 26, quality = 27, keyframeReq = 28, screenOff = 29
}

enum PhoneButton: UInt8 { case home = 1, switcher, lock, volumeUp, volumeDown, siri, spotlight, wake, respring }

enum TouchPhase: UInt8 { case began = 0, moved, ended, cancelled }

struct TouchPoint { var id: UInt8; var x: Float; var y: Float }

/// One iPhone running nanomirrord, found with Bonjour or typed in.
struct PhoneEndpoint: Hashable, Identifiable {
    var id: String { name + "|" + String(describing: endpoint) }
    let name: String
    let endpoint: NWEndpoint
}

protocol PhoneConnectionDelegate: AnyObject {
    func phone(_ c: PhoneConnection, hello info: [String: Any])
    func phone(_ c: PhoneConnection, authorized ok: Bool, reason: String?)
    func phone(_ c: PhoneConnection, videoConfigWidth w: Int, height h: Int, sps: Data, pps: Data)
    func phone(_ c: PhoneConnection, videoFrame avcc: Data, keyframe: Bool)
    func phone(_ c: PhoneConnection, jpeg: Data)
    func phone(_ c: PhoneConnection, screenshot png: Data)
    func phone(_ c: PhoneConnection, file name: String, data: Data)
    func phone(_ c: PhoneConnection, note kind: String, ok: Bool, text: String)
    func phoneDisconnected(_ c: PhoneConnection, error: String?)
    func phone(_ c: PhoneConnection, status: String)
}

/// This Mac's id and the keys each iPhone handed out when you tapped Allow.
enum Pairing {
    static var macID: String {
        if let s = UserDefaults.standard.string(forKey: "macID") { return s }
        let s = UUID().uuidString
        UserDefaults.standard.set(s, forKey: "macID")
        return s
    }
    static var macName: String { Host.current().localizedName ?? "Mac" }
    static func token(for phone: String) -> String? { (UserDefaults.standard.dictionary(forKey: "tokens") as? [String: String])?[phone] }
    static func setToken(_ t: String?, for phone: String) {
        var d = (UserDefaults.standard.dictionary(forKey: "tokens") as? [String: String]) ?? [:]
        d[phone] = t
        UserDefaults.standard.set(d, forKey: "tokens")
    }
}

final class PhoneConnection {
    weak var delegate: PhoneConnectionDelegate?
    let target: PhoneEndpoint
    private let conn: NWConnection
    private let queue = DispatchQueue(label: "nanomirror.connection")
    private var buffer = Data()
    private var phoneKey = ""     // the iPhone's own name, used to look up its key
    private(set) var isOpen = false

    init(_ target: PhoneEndpoint) {
        self.target = target
        let tcp = NWProtocolTCP.Options()
        tcp.noDelay = true
        tcp.enableKeepalive = true
        tcp.keepaliveIdle = 5
        conn = NWConnection(to: target.endpoint, using: NWParameters(tls: nil, tcp: tcp))
    }

    func start() {
        conn.stateUpdateHandler = { [weak self] st in
            guard let self else { return }
            switch st {
            case .preparing: self.status("Finding \(self.target.name) on the network…")
            case .ready:
                self.isOpen = true
                self.status("Connected. Waiting for the iPhone to answer…")
                self.receive()
                // nanomirrord answers right away; if it doesn't, it's stuck or not NanoMirror
                self.queue.asyncAfter(deadline: .now() + 6) { [weak self] in
                    guard let self, !self.gotHello, !self.finished else { return }
                    self.finish("The iPhone didn't answer")
                }
            case .failed(let e): self.finish(e.localizedDescription)
            case .waiting(let e): self.finish("Can't reach the iPhone (\(e.localizedDescription))")
            case .cancelled: self.finish(nil)
            default: break
            }
        }
        conn.start(queue: queue)
    }

    func stop() { conn.cancel() }

    private var finished = false
    private var gotHello = false
    private func status(_ s: String) { DispatchQueue.main.async { self.delegate?.phone(self, status: s) } }
    private func finish(_ err: String?) {
        if finished { return }
        finished = true; isOpen = false
        conn.cancel()
        DispatchQueue.main.async { self.delegate?.phoneDisconnected(self, error: err) }
    }

    private func receive() {
        conn.receive(minimumIncompleteLength: 1, maximumLength: 1 << 20) { [weak self] data, _, done, err in
            guard let self else { return }
            if let data, !data.isEmpty { self.buffer.append(data); self.parse() }
            if done || err != nil { self.finish(err?.localizedDescription); return }
            self.receive()
        }
    }

    private func parse() {
        while buffer.count >= 5 {
            let b = buffer.startIndex
            let len = Int(UInt32(buffer[b]) << 24 | UInt32(buffer[b + 1]) << 16 | UInt32(buffer[b + 2]) << 8 | UInt32(buffer[b + 3]))
            guard len >= 1, len < 700 << 20 else { finish("Bad data from the iPhone"); return }
            guard buffer.count >= 4 + len else { return }
            let type = buffer[b + 4]
            let payload = buffer.subdata(in: (b + 5)..<(b + 4 + len))
            buffer.removeSubrange(b..<(b + 4 + len))
            handle(type, Data(payload))
        }
    }

    private func json(_ d: Data) -> [String: Any] { (try? JSONSerialization.jsonObject(with: d)) as? [String: Any] ?? [:] }

    private func handle(_ type: UInt8, _ p: Data) {
        guard let m = Msg(rawValue: type) else { return }
        let d = delegate
        switch m {
        case .hello:
            gotHello = true
            let info = json(p)
            phoneKey = (info["name"] as? String ?? target.name)
            let nonce = Data(hex: info["nonce"] as? String ?? "")
            var mac = ""
            if let tok = Pairing.token(for: phoneKey) {
                let code = HMAC<SHA256>.authenticationCode(for: nonce, using: SymmetricKey(data: Data(tok.utf8)))
                mac = Data(code).hex
            }
            send(.auth, jsonData(["id": Pairing.macID, "name": Pairing.macName, "mac": mac]))
            DispatchQueue.main.async { d?.phone(self, hello: info) }
        case .authResult:
            let r = json(p)
            let ok = r["ok"] as? Bool ?? false
            if ok, let tok = r["token"] as? String { Pairing.setToken(tok, for: phoneKey) }
            DispatchQueue.main.async { d?.phone(self, authorized: ok, reason: r["reason"] as? String) }
        case .videoConfig:
            guard p.count > 12 else { return }
            let w = Int(p.be32(0)), h = Int(p.be32(4))
            let sl = Int(p.be16(8))
            guard p.count >= 10 + sl + 2 else { return }
            let sps = p.subdata(in: p.startIndex + 10 ..< p.startIndex + 10 + sl)
            let pl = Int(p.be16(10 + sl))
            guard p.count >= 12 + sl + pl else { return }
            let pps = p.subdata(in: p.startIndex + 12 + sl ..< p.startIndex + 12 + sl + pl)
            d?.phone(self, videoConfigWidth: w, height: h, sps: sps, pps: pps)
        case .videoFrame:
            guard p.count > 1 else { return }
            d?.phone(self, videoFrame: p.subdata(in: p.startIndex + 1 ..< p.endIndex), keyframe: p[p.startIndex] != 0)
        case .jpegFrame:
            d?.phone(self, jpeg: p)
        case .screenshot:
            DispatchQueue.main.async { d?.phone(self, screenshot: p) }
        case .file:
            guard p.count > 2 else { return }
            let nl = Int(p.be16(0))
            guard p.count >= 2 + nl else { return }
            let name = String(data: p.subdata(in: p.startIndex + 2 ..< p.startIndex + 2 + nl), encoding: .utf8) ?? "file"
            let data = p.subdata(in: p.startIndex + 2 + nl ..< p.endIndex)
            DispatchQueue.main.async { d?.phone(self, file: name, data: data) }
        case .note:
            let r = json(p)
            DispatchQueue.main.async { d?.phone(self, note: r["kind"] as? String ?? "", ok: r["ok"] as? Bool ?? true, text: r["text"] as? String ?? "") }
        default: break
        }
    }

    // MARK: Sending

    func send(_ type: Msg, _ payload: Data = Data()) {
        guard !finished else { return }
        var m = Data(capacity: payload.count + 5)
        m.appendBE32(UInt32(payload.count + 1))
        m.append(type.rawValue)
        m.append(payload)
        conn.send(content: m, completion: .contentProcessed { _ in })
    }

    func sendTouch(_ phase: TouchPhase, _ pts: [TouchPoint]) {
        var p = Data([phase.rawValue, UInt8(pts.count)])
        for t in pts { p.append(t.id); p.appendBE32(t.x.bitPattern); p.appendBE32(t.y.bitPattern) }
        send(.touch, p)
    }

    func sendKey(page: UInt16, usage: UInt16, down: Bool) {
        var p = Data()
        p.appendBE16(page); p.appendBE16(usage); p.append(down ? 1 : 0)
        send(.key, p)
    }

    func press(_ b: PhoneButton) { send(.button, Data([b.rawValue])) }

    func setScreenOff(_ on: Bool) { send(.screenOff, Data([on ? 1 : 0])) }

    func sendFile(name: String, data: Data, install: Bool) {
        var p = Data([install ? 1 : 0])
        let n = Data(name.utf8)
        p.appendBE16(UInt16(min(n.count, 65535))); p.append(n); p.append(data)
        send(.fileIn, p)
    }

    func paste(_ text: String, andPaste: Bool) {
        var p = Data([andPaste ? 1 : 0]); p.append(Data(text.utf8))
        send(.paste, p)
    }

    func setQuality(fps: Int, kbps: Int, jpeg: Bool) {
        var p = Data([UInt8(fps)]); p.appendBE32(UInt32(kbps)); p.append(jpeg ? 1 : 0)
        send(.quality, p)
    }

    private func jsonData(_ o: [String: Any]) -> Data { (try? JSONSerialization.data(withJSONObject: o)) ?? Data() }
}

// MARK: - Byte helpers

extension Data {
    init(hex: String) {
        var d = Data(capacity: hex.count / 2)
        var i = hex.startIndex
        while i < hex.endIndex, let j = hex.index(i, offsetBy: 2, limitedBy: hex.endIndex) {
            if let b = UInt8(hex[i..<j], radix: 16) { d.append(b) }
            i = j
        }
        self = d
    }
    var hex: String { map { String(format: "%02x", $0) }.joined() }
    func be32(_ o: Int) -> UInt32 {
        let s = startIndex + o
        return UInt32(self[s]) << 24 | UInt32(self[s + 1]) << 16 | UInt32(self[s + 2]) << 8 | UInt32(self[s + 3])
    }
    func be16(_ o: Int) -> UInt16 { let s = startIndex + o; return UInt16(self[s]) << 8 | UInt16(self[s + 1]) }
    mutating func appendBE32(_ v: UInt32) { append(contentsOf: [UInt8(v >> 24 & 0xff), UInt8(v >> 16 & 0xff), UInt8(v >> 8 & 0xff), UInt8(v & 0xff)]) }
    mutating func appendBE16(_ v: UInt16) { append(contentsOf: [UInt8(v >> 8), UInt8(v & 0xff)]) }
}
