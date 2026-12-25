import AppKit
import SwiftUI
import Network
import UniformTypeIdentifiers
import Combine

@main
struct NanoMirrorMain {
    static func main() {
        let app = NSApplication.shared
        let delegate = AppDelegate()
        app.delegate = delegate
        app.setActivationPolicy(.regular)
        app.run()
    }
}

// MARK: - Finding iPhones

final class PhoneBrowser: ObservableObject {
    @Published var phones: [PhoneEndpoint] = []
    private var browser: NWBrowser?

    func start() {
        let b = NWBrowser(for: .bonjour(type: "_nanomirror._tcp", domain: nil), using: .tcp)
        b.browseResultsChangedHandler = { [weak self] results, _ in
            let list = results.compactMap { r -> PhoneEndpoint? in
                if case let .service(name, _, _, _) = r.endpoint { return PhoneEndpoint(name: name, endpoint: r.endpoint) }
                return nil
            }.sorted { $0.name < $1.name }
            DispatchQueue.main.async { self?.phones = list }
        }
        b.start(queue: .main)
        browser = b
    }
}

struct PickerView: View {
    @ObservedObject var browser: PhoneBrowser
    var connect: (PhoneEndpoint) -> Void
    @State private var address = UserDefaults.standard.string(forKey: "manualAddress") ?? ""

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: "iphone.gen3.radiowaves.left.and.right").font(.system(size: 26)).foregroundStyle(.blue)
                VStack(alignment: .leading, spacing: 2) {
                    Text("NanoMirror").font(.title2.bold())
                    Text("iPhones with NanoMirror on this Wi-Fi").font(.callout).foregroundStyle(.secondary)
                }
            }
            if browser.phones.isEmpty {
                HStack(spacing: 8) {
                    ProgressView().controlSize(.small)
                    Text("Looking for iPhones… Install NanoMirror from the test repo and stay on the same Wi-Fi.")
                        .font(.callout).foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, minHeight: 80, alignment: .leading)
            } else {
                VStack(spacing: 6) {
                    ForEach(browser.phones) { p in
                        Button { connect(p) } label: {
                            HStack {
                                Image(systemName: "iphone").font(.system(size: 18))
                                Text(p.name).font(.body.weight(.medium))
                                Spacer()
                                Text("Mirror").foregroundStyle(.blue)
                            }
                            .padding(.horizontal, 12).padding(.vertical, 9)
                            .background(RoundedRectangle(cornerRadius: 9).fill(Color.primary.opacity(0.06)))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            Divider()
            HStack {
                TextField("Or type the iPhone's IP address", text: $address)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit(connectManual)
                Button("Connect", action: connectManual).disabled(address.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding(20)
        .frame(width: 420)
    }

    private func connectManual() {
        let a = address.trimmingCharacters(in: .whitespaces)
        guard !a.isEmpty else { return }
        UserDefaults.standard.set(a, forKey: "manualAddress")
        connect(PhoneEndpoint(name: a, endpoint: .hostPort(host: NWEndpoint.Host(a), port: 7389)))
    }
}

// MARK: - App

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuItemValidation {
    func validateMenuItem(_ item: NSMenuItem) -> Bool {
        if item.action == #selector(toggleScreenOff) { item.state = (UserDefaults.standard.object(forKey: "screenOff") as? Bool ?? true) ? .on : .off }
        return true
    }
    let browser = PhoneBrowser()
    var pickerWindow: NSWindow?
    var mirrors: [MirrorWindowController] = []
    private var autoConnected = false
    private var phonesObserver: Any?

    func applicationDidFinishLaunching(_ n: Notification) {
        buildMenus()
        browser.start()
        showPicker()
        // Reconnect to the last iPhone as soon as it shows up
        phonesObserver = browser.$phones.sink { [weak self] list in
            guard let self, !self.autoConnected, let last = UserDefaults.standard.string(forKey: "lastPhone"),
                  let p = list.first(where: { $0.name == last }) else { return }
            self.autoConnected = true
            self.connect(p)
        }
        NSApp.activate(ignoringOtherApps: true)
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        if !flag { showPicker() }
        return true
    }

    @objc func showPicker() {
        if pickerWindow == nil {
            let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 420, height: 260), styleMask: [.titled, .closable, .miniaturizable],
                             backing: .buffered, defer: false)
            w.title = "NanoMirror"
            w.isReleasedWhenClosed = false
            w.contentView = NSHostingView(rootView: PickerView(browser: browser) { [weak self] p in self?.connect(p) })
            w.center()
            pickerWindow = w
        }
        pickerWindow?.makeKeyAndOrderFront(nil)
    }

    func connect(_ p: PhoneEndpoint) {
        if let existing = mirrors.first(where: { $0.target.name == p.name && $0.isConnected }) {
            existing.window?.makeKeyAndOrderFront(nil); return
        }
        UserDefaults.standard.set(p.name, forKey: "lastPhone")
        let mc = MirrorWindowController(target: p)
        mc.onClose = { [weak self, weak mc] in self?.mirrors.removeAll { $0 === mc } }
        mirrors.append(mc)
        mc.showWindow(nil)
        mc.connect()
        pickerWindow?.orderOut(nil)
    }

    private var front: MirrorWindowController? {
        mirrors.first { $0.window?.isKeyWindow == true } ?? mirrors.last
    }

    // MARK: Menus

    private func buildMenus() {
        let main = NSMenu()
        func add(_ menu: NSMenu, _ title: String, _ sel: Selector?, _ key: String = "", _ mods: NSEvent.ModifierFlags = .command,
                 target: AnyObject? = nil, chain: Bool = false) {
            let i = NSMenuItem(title: title, action: sel, keyEquivalent: key)
            i.keyEquivalentModifierMask = mods
            i.target = chain ? nil : (target ?? self)
            menu.addItem(i)
        }
        func fkey(_ k: Int) -> String { String(Character(UnicodeScalar(UInt16(k)) ?? " ")) }
        let appItem = NSMenuItem(); main.addItem(appItem)
        let appMenu = NSMenu()
        add(appMenu, "About NanoMirror", #selector(NSApplication.orderFrontStandardAboutPanel(_:)), target: NSApp)
        appMenu.addItem(.separator())
        add(appMenu, "Choose Screenshot Folder…", #selector(chooseScreenshotFolder))
        appMenu.addItem(.separator())
        add(appMenu, "Hide NanoMirror", #selector(NSApplication.hide(_:)), "h", target: NSApp)
        add(appMenu, "Quit NanoMirror", #selector(NSApplication.terminate(_:)), "q", target: NSApp)
        appItem.submenu = appMenu

        let fileItem = NSMenuItem(); main.addItem(fileItem)
        let file = NSMenu(title: "File")
        add(file, "Connect to iPhone…", #selector(showPicker), "n")
        add(file, "Send File to iPhone…", #selector(sendFile), "o")
        add(file, "Install Tweak (.deb)…", #selector(installDeb), "i")
        file.addItem(.separator())
        add(file, "Close Window", #selector(NSWindow.performClose(_:)), "w", chain: true)
        fileItem.submenu = file

        let editItem = NSMenuItem(); main.addItem(editItem)
        let edit = NSMenu(title: "Edit")
        add(edit, "Paste Mac Clipboard on iPhone", #selector(pasteToPhone), "v")
        add(edit, "Copy Mac Clipboard to iPhone", #selector(copyToPhone), "v", [.command, .shift])
        editItem.submenu = edit

        let viewItem = NSMenuItem(); main.addItem(viewItem)
        let view = NSMenu(title: "View")
        add(view, "Home Screen", #selector(home), "1")
        add(view, "App Switcher", #selector(switcher), "2")
        add(view, "Spotlight", #selector(spotlight), "3")
        view.addItem(.separator())
        add(view, "Take Screenshot", #selector(screenshot), "s")
        view.addItem(.separator())
        add(view, "Bigger", #selector(bigger), "+")
        add(view, "Smaller", #selector(smaller), "-")
        add(view, "Actual Size", #selector(actualSize), "0")
        view.addItem(.separator())
        let q = NSMenuItem(title: "Video Quality", action: nil, keyEquivalent: "")
        let qm = NSMenu()
        for (i, preset) in QualityPreset.all.enumerated() {
            let it = NSMenuItem(title: preset.name, action: #selector(setQuality(_:)), keyEquivalent: "")
            it.tag = i; it.target = self
            qm.addItem(it)
        }
        q.submenu = qm
        view.addItem(q)
        viewItem.submenu = view

        let devItem = NSMenuItem(); main.addItem(devItem)
        let dev = NSMenu(title: "iPhone")
        add(dev, "Lock / Wake", #selector(lock), "l")
        add(dev, "Volume Up", #selector(volUp), fkey(NSUpArrowFunctionKey), [.command])
        add(dev, "Volume Down", #selector(volDown), fkey(NSDownArrowFunctionKey), [.command])
        add(dev, "Siri", #selector(siri), "")
        dev.addItem(.separator())
        add(dev, "Turn Off iPhone Screen While Mirroring", #selector(toggleScreenOff), "")
        dev.addItem(.separator())
        add(dev, "Respring", #selector(respring), "r", [.command, .shift])
        devItem.submenu = dev

        let winItem = NSMenuItem(); main.addItem(winItem)
        let win = NSMenu(title: "Window")
        add(win, "Minimize", #selector(NSWindow.performMiniaturize(_:)), "m", chain: true)
        add(win, "Stay on Top", #selector(toggleOnTop), "t", [.command, .option])
        winItem.submenu = win
        NSApp.windowsMenu = win

        NSApp.mainMenu = main
    }

    @objc func home() { front?.connection?.press(.home) }
    @objc func switcher() { front?.connection?.press(.switcher) }
    @objc func spotlight() { front?.connection?.press(.spotlight) }
    @objc func lock() { front?.connection?.press(.lock) }
    @objc func volUp() { front?.connection?.press(.volumeUp) }
    @objc func volDown() { front?.connection?.press(.volumeDown) }
    @objc func siri() { front?.connection?.press(.siri) }
    @objc func respring() { front?.respring() }
    @objc func screenshot() { front?.takeScreenshot() }
    @objc func sendFile() { front?.pickFiles(install: false) }
    @objc func installDeb() { front?.pickFiles(install: true) }
    @objc func pasteToPhone() { front?.pasteClipboard(andPaste: true) }
    @objc func copyToPhone() { front?.pasteClipboard(andPaste: false) }
    @objc func bigger() { front?.zoom(by: 1.12) }
    @objc func smaller() { front?.zoom(by: 1 / 1.12) }
    @objc func actualSize() { front?.zoomToNatural() }
    @objc func setQuality(_ sender: NSMenuItem) { front?.apply(QualityPreset.all[sender.tag]) }
    @objc func toggleScreenOff() {
        let on = !(UserDefaults.standard.object(forKey: "screenOff") as? Bool ?? true)
        UserDefaults.standard.set(on, forKey: "screenOff")
        for m in mirrors { m.connection?.setScreenOff(on) }
    }
    @objc func toggleOnTop() {
        guard let w = front?.window else { return }
        w.level = w.level == .floating ? .normal : .floating
    }
    @objc func chooseScreenshotFolder() {
        let p = NSOpenPanel()
        p.canChooseDirectories = true; p.canChooseFiles = false; p.prompt = "Use Folder"
        p.directoryURL = Screenshots.folder
        if p.runModal() == .OK, let u = p.url { UserDefaults.standard.set(u.path, forKey: "screenshotFolder") }
    }
}

struct QualityPreset {
    let name: String, fps: Int, kbps: Int, jpeg: Bool
    static let all = [
        QualityPreset(name: "Smooth (60 fps)", fps: 60, kbps: 14000, jpeg: false),
        QualityPreset(name: "Balanced (30 fps)", fps: 30, kbps: 9000, jpeg: false),
        QualityPreset(name: "Data Saver", fps: 20, kbps: 3000, jpeg: false),
        QualityPreset(name: "Compatibility (JPEG)", fps: 15, kbps: 3000, jpeg: true),
    ]
}

enum Screenshots {
    static var folder: URL {
        if let p = UserDefaults.standard.string(forKey: "screenshotFolder") { return URL(fileURLWithPath: p) }
        return FileManager.default.urls(for: .desktopDirectory, in: .userDomainMask)[0]
    }
}

// MARK: - The mirroring window

final class HeaderModel: ObservableObject {
    @Published var title = "iPhone"
    @Published var note: String?
    @Published var noteIsError = false
    @Published var showRespring = false
    @Published var visible = true
}

struct HeaderView: View {
    @ObservedObject var model: HeaderModel
    var action: (String) -> Void

    var body: some View {
        HStack(spacing: 4) {
            Spacer().frame(width: 66)
            if let note = model.note {
                Image(systemName: model.noteIsError ? "exclamationmark.triangle.fill" : "checkmark.circle.fill")
                    .foregroundStyle(model.noteIsError ? .orange : .green)
                Text(note).font(.system(size: 11, weight: .medium)).lineLimit(1).truncationMode(.middle)
                if model.showRespring {
                    Button("Respring") { action("respring") }.controlSize(.small)
                }
            } else {
                Text(model.title).font(.system(size: 12, weight: .semibold)).lineLimit(1)
            }
            Spacer(minLength: 4)
            icon("house", "Home Screen (⌘1)") { action("home") }
            icon("square.on.square", "App Switcher (⌘2)") { action("switcher") }
            icon("camera", "Screenshot (⌘S)") { action("screenshot") }
            Menu {
                Button("Lock / Wake") { action("lock") }
                Button("Spotlight") { action("spotlight") }
                Button("Siri") { action("siri") }
                Button("Volume Up") { action("volup") }
                Button("Volume Down") { action("voldown") }
                Divider()
                Button("Send File…") { action("file") }
                Button("Install Tweak (.deb)…") { action("deb") }
                Button("Paste Mac Clipboard on iPhone") { action("paste") }
                Divider()
                Button("Respring") { action("respring") }
            } label: {
                Image(systemName: "ellipsis.circle").font(.system(size: 13))
            }
            .menuStyle(.borderlessButton)
            .menuIndicator(.hidden)
            .fixedSize()
            .help("More")
        }
        .padding(.horizontal, 8)
        .frame(height: 32)
        .opacity(model.visible || model.note != nil ? 1 : 0)
        .animation(.easeOut(duration: 0.18), value: model.visible)
        .animation(.easeOut(duration: 0.18), value: model.note)
    }

    private func icon(_ name: String, _ tip: String, _ f: @escaping () -> Void) -> some View {
        Button(action: f) { Image(systemName: name).font(.system(size: 13)).frame(width: 24, height: 22) }
            .buttonStyle(.borderless)
            .help(tip)
    }
}

final class MirrorContainer: NSView {
    var onHover: ((Bool) -> Void)?
    override func updateTrackingAreas() {
        super.updateTrackingAreas()
        trackingAreas.forEach(removeTrackingArea)
        addTrackingArea(NSTrackingArea(rect: bounds, options: [.mouseEnteredAndExited, .activeAlways, .inVisibleRect], owner: self))
    }
    override func mouseEntered(with event: NSEvent) { onHover?(true) }
    override func mouseExited(with event: NSEvent) { onHover?(false) }
}

final class MirrorWindowController: NSWindowController, NSWindowDelegate, PhoneConnectionDelegate {
    let target: PhoneEndpoint
    private(set) var connection: PhoneConnection?
    var onClose: (() -> Void)?
    var isConnected: Bool { connection?.isOpen == true }

    private let mirror = MirrorView(frame: NSRect(x: 0, y: 0, width: 300, height: 650))
    private let header = HeaderModel()
    private let status = NSTextField(labelWithString: "")
    private var phoneSize = CGSize(width: 1284, height: 2778)
    private var phoneName = "iPhone"
    private var noteWork: DispatchWorkItem?
    private var retry = 0
    private var sizedOnce = false
    private static let headerH: CGFloat = 32

    init(target: PhoneEndpoint) {
        self.target = target
        let w = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 327, height: 707 + Self.headerH),
                         styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
                         backing: .buffered, defer: false)
        w.titlebarAppearsTransparent = true
        w.titleVisibility = .hidden
        w.isMovableByWindowBackground = true
        w.backgroundColor = .clear
        w.isOpaque = false
        w.hasShadow = true
        w.title = target.name
        super.init(window: w)
        w.delegate = self
        buildContent()
        header.title = target.name
        if let o = UserDefaults.standard.string(forKey: "origin-\(target.name)") { w.setFrameTopLeftPoint(NSPointFromString(o)) } else { w.center() }
    }
    required init?(coder: NSCoder) { fatalError() }

    private func buildContent() {
        guard let w = window else { return }
        let container = MirrorContainer()
        container.wantsLayer = true
        let hv = NSHostingView(rootView: HeaderView(model: header) { [weak self] a in self?.headerAction(a) })
        hv.translatesAutoresizingMaskIntoConstraints = false
        mirror.translatesAutoresizingMaskIntoConstraints = false
        mirror.shadow = NSShadow()
        status.translatesAutoresizingMaskIntoConstraints = false
        status.textColor = .white
        status.alignment = .center
        status.font = .systemFont(ofSize: 13, weight: .medium)
        status.maximumNumberOfLines = 4
        status.preferredMaxLayoutWidth = 240
        container.addSubview(mirror)
        container.addSubview(hv)
        container.addSubview(status)
        NSLayoutConstraint.activate([
            hv.topAnchor.constraint(equalTo: container.topAnchor),
            hv.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            hv.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            hv.heightAnchor.constraint(equalToConstant: Self.headerH),
            mirror.topAnchor.constraint(equalTo: container.topAnchor, constant: Self.headerH),
            mirror.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            mirror.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            mirror.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            status.centerXAnchor.constraint(equalTo: mirror.centerXAnchor),
            status.centerYAnchor.constraint(equalTo: mirror.centerYAnchor),
            status.widthAnchor.constraint(lessThanOrEqualTo: mirror.widthAnchor, constant: -40),
        ])
        container.onHover = { [weak self] inside in self?.setChrome(inside) }
        w.contentView = container
        mirror.onFilesDropped = { [weak self] urls in self?.send(urls: urls, install: nil) }
        applyAspect()
        setChrome(true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
            guard let self, let w = self.window else { return }
            let inside = NSMouseInRect(NSEvent.mouseLocation, w.frame, false)
            self.setChrome(inside)
        }
    }

    private func setChrome(_ on: Bool) {
        header.visible = on
        for b in [NSWindow.ButtonType.closeButton, .miniaturizeButton, .zoomButton] {
            window?.standardWindowButton(b)?.animator().alphaValue = on ? 1 : 0
        }
    }

    /// Same size on screen as Apple's iPhone Mirroring (it shows the iPhone at about 76% of its real size)
    private static let mirroringScale: CGFloat = 0.764
    private func naturalPhoneHeight() -> CGFloat {
        var h = (phoneSize.height / 3 * Self.mirroringScale).rounded()
        if let screen = window?.screen ?? NSScreen.main { h = min(h, screen.visibleFrame.height - Self.headerH - 20) }
        return h
    }

    private func applyAspect(natural: Bool = false) {
        guard let w = window else { return }
        let ratio = phoneSize.width / phoneSize.height
        let phoneH = natural ? naturalPhoneHeight() : max(300, w.frame.height - Self.headerH)
        let width = (phoneH * ratio).rounded()
        w.contentAspectRatio = NSSize(width: width, height: phoneH + Self.headerH)
        var f = w.frame
        let top = f.maxY
        f.size = NSSize(width: width, height: phoneH + Self.headerH)
        f.origin.y = top - f.size.height
        w.setFrame(f, display: true)
        w.minSize = NSSize(width: 180, height: 180 / ratio + Self.headerH)
        updateCorners()
    }

    private func updateCorners() {
        // The 13 Pro Max's screen corners, scaled to the window
        let pts = phoneSize.width / 3
        _ = pts
        mirror.setCornerRadius(max(8, (mirror.bounds.width * 0.15).rounded()))   // the same round corners as iPhone Mirroring
    }

    func windowDidResize(_ notification: Notification) { updateCorners() }
    func windowDidMove(_ notification: Notification) {
        guard let w = window else { return }
        UserDefaults.standard.set(NSStringFromPoint(NSPoint(x: w.frame.minX, y: w.frame.maxY)), forKey: "origin-\(target.name)")
    }

    func zoom(by f: CGFloat) {
        guard let w = window else { return }
        var fr = w.frame
        let h = max(300, (fr.height - Self.headerH) * f) + Self.headerH
        let wd = (h - Self.headerH) * phoneSize.width / phoneSize.height
        fr.origin.y += fr.height - h
        fr.size = NSSize(width: wd, height: h)
        w.setFrame(fr, display: true, animate: true)
    }
    func zoomToNatural() {
        guard let w = window else { return }
        zoom(by: naturalPhoneHeight() / (w.frame.height - Self.headerH))
    }
    func zoom(to scale: CGFloat) {
        guard let w = window, let screen = w.screen else { return }
        let pts = CGSize(width: phoneSize.width / 3, height: phoneSize.height / 3)
        let h = min(pts.height * scale, screen.visibleFrame.height - 40)
        zoom(by: h / (w.frame.height - Self.headerH))
    }

    // MARK: Connecting

    func connect() {
        connection?.delegate = nil
        connection?.stop()
        mirror.reset()
        showStatus("Connecting to \(target.name)…")
        let c = PhoneConnection(target)
        c.delegate = self
        connection = c
        mirror.connection = c
        c.start()
    }

    private func showStatus(_ s: String?) {
        status.stringValue = s ?? ""
        status.isHidden = s == nil
    }

    func phone(_ c: PhoneConnection, hello info: [String: Any]) {
        if let w = info["w"] as? Double, let h = info["h"] as? Double, w > 0, h > 0 { phoneSize = CGSize(width: w, height: h) }
        if !sizedOnce { sizedOnce = true; applyAspect(natural: true) } else { applyAspect() }
        phoneName = info["name"] as? String ?? target.name
        header.title = phoneName
        window?.title = phoneName
        if Pairing.token(for: phoneName) == nil { showStatus("Tap Allow on your iPhone to start mirroring") }
    }

    func phone(_ c: PhoneConnection, authorized ok: Bool, reason: String?) {
        if ok {
            retry = 0
            showStatus(nil)
            c.setScreenOff(UserDefaults.standard.object(forKey: "screenOff") as? Bool ?? true)
            if let i = UserDefaults.standard.object(forKey: "quality") as? Int, QualityPreset.all.indices.contains(i), i != 1 {
                apply(QualityPreset.all[i])
            }
        } else {
            Pairing.setToken(nil, for: phoneName)
            showStatus(reason ?? "The iPhone didn't allow mirroring")
        }
    }

    func phone(_ c: PhoneConnection, videoConfigWidth w: Int, height h: Int, sps: Data, pps: Data) {
        mirror.setVideoConfig(sps: sps, pps: pps)
    }
    func phone(_ c: PhoneConnection, videoFrame avcc: Data, keyframe: Bool) { mirror.enqueue(avcc: avcc, keyframe: keyframe) }
    func phone(_ c: PhoneConnection, jpeg: Data) { mirror.showJPEG(jpeg) }

    func phone(_ c: PhoneConnection, screenshot png: Data) {
        let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd 'at' HH.mm.ss"
        let url = Screenshots.folder.appendingPathComponent("\(phoneName) Screenshot \(f.string(from: Date())).png")
        do {
            try png.write(to: url)
            NSPasteboard.general.clearContents()
            if let img = NSImage(data: png) { NSPasteboard.general.writeObjects([img]) }
            flash()
            showNote("Screenshot saved to \(Screenshots.folder.lastPathComponent) and copied", error: false)
        } catch {
            showNote("Couldn't save the screenshot: \(error.localizedDescription)", error: true)
        }
    }

    func phone(_ c: PhoneConnection, file name: String, data: Data) {
        let dir = FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask)[0]
        var url = dir.appendingPathComponent(name)
        var n = 2
        while FileManager.default.fileExists(atPath: url.path) {
            let base = (name as NSString).deletingPathExtension, ext = (name as NSString).pathExtension
            url = dir.appendingPathComponent(ext.isEmpty ? "\(base) \(n)" : "\(base) \(n).\(ext)"); n += 1
        }
        if (try? data.write(to: url)) != nil {
            showNote("Got \(url.lastPathComponent) from iPhone (in Downloads)", error: false)
            NSWorkspace.shared.activateFileViewerSelecting([url])
        }
    }

    func phone(_ c: PhoneConnection, note kind: String, ok: Bool, text: String) {
        showNote(text, error: !ok, respring: kind == "install" && ok && text.hasPrefix("Installed"))
    }

    func phone(_ c: PhoneConnection, status: String) {
        guard c === connection, !status.isEmpty, self.status.isHidden == false else { return }
        showStatus(status)
    }

    func phoneDisconnected(_ c: PhoneConnection, error: String?) {
        guard c === connection else { return }
        mirror.reset()
        retry += 1
        let wait = min(10.0, Double(retry) * 1.5)
        showStatus("Disconnected\(error.map { ": \($0)" } ?? ""). Trying again…")
        DispatchQueue.main.asyncAfter(deadline: .now() + wait) { [weak self] in
            guard let self, self.window?.isVisible == true, self.connection === c else { return }
            self.connect()
        }
    }

    // MARK: Actions

    private func headerAction(_ a: String) {
        switch a {
        case "home": connection?.press(.home)
        case "switcher": connection?.press(.switcher)
        case "screenshot": takeScreenshot()
        case "lock": connection?.press(.lock)
        case "spotlight": connection?.press(.spotlight)
        case "siri": connection?.press(.siri)
        case "volup": connection?.press(.volumeUp)
        case "voldown": connection?.press(.volumeDown)
        case "file": pickFiles(install: false)
        case "deb": pickFiles(install: true)
        case "paste": pasteClipboard(andPaste: true)
        case "respring": respring()
        default: break
        }
    }

    func takeScreenshot() { connection?.send(.screenshotReq) }

    func respring() {
        connection?.press(.respring)
        showNote("Respringing…", error: false)
    }

    func apply(_ q: QualityPreset) {
        if let i = QualityPreset.all.firstIndex(where: { $0.name == q.name }) { UserDefaults.standard.set(i, forKey: "quality") }
        mirror.reset()
        connection?.setQuality(fps: q.fps, kbps: q.kbps, jpeg: q.jpeg)
    }

    func pasteClipboard(andPaste: Bool) {
        guard let s = NSPasteboard.general.string(forType: .string) else { showNote("The Mac clipboard has no text", error: true); return }
        connection?.paste(s, andPaste: andPaste)
        showNote(andPaste ? "Pasted on iPhone" : "Copied to the iPhone's clipboard", error: false)
    }

    func pickFiles(install: Bool) {
        guard let w = window else { return }
        let p = NSOpenPanel()
        p.allowsMultipleSelection = true
        p.prompt = install ? "Install" : "Send"
        if install, let deb = UTType(filenameExtension: "deb") { p.allowedContentTypes = [deb] }
        p.beginSheetModal(for: w) { [weak self] r in
            if r == .OK { self?.send(urls: p.urls, install: install) }
        }
    }

    /// install: nil asks for .deb files dropped on the window
    func send(urls: [URL], install: Bool?) {
        for u in urls {
            guard let data = try? Data(contentsOf: u) else { continue }
            let isDeb = u.pathExtension.lowercased() == "deb"
            var doInstall = install ?? false
            if install == nil && isDeb {
                let a = NSAlert()
                a.messageText = "Install \(u.lastPathComponent) on \(phoneName)?"
                a.informativeText = "It's installed with dpkg, like opening it in Filza. Respring afterwards to load it."
                a.addButton(withTitle: "Install")
                a.addButton(withTitle: "Just Send")
                doInstall = a.runModal() == .alertFirstButtonReturn
            }
            connection?.sendFile(name: u.lastPathComponent, data: data, install: doInstall && isDeb)
            showNote("Sending \(u.lastPathComponent)…", error: false)
        }
    }

    private func showNote(_ text: String, error: Bool, respring: Bool = false) {
        noteWork?.cancel()
        header.note = text
        header.noteIsError = error
        header.showRespring = respring
        let w = DispatchWorkItem { [weak self] in self?.header.note = nil; self?.header.showRespring = false }
        noteWork = w
        DispatchQueue.main.asyncAfter(deadline: .now() + (respring ? 8 : error ? 6 : 3), execute: w)
    }

    private func flash() {
        let v = NSView(frame: mirror.bounds)
        v.wantsLayer = true
        v.layer?.backgroundColor = NSColor.white.cgColor
        v.autoresizingMask = [.width, .height]
        mirror.addSubview(v)
        NSAnimationContext.runAnimationGroup({ ctx in
            ctx.duration = 0.35
            v.animator().alphaValue = 0
        }, completionHandler: { v.removeFromSuperview() })
    }

    func windowWillClose(_ notification: Notification) {
        connection?.delegate = nil
        connection?.stop()
        connection = nil
        onClose?()
    }
}
