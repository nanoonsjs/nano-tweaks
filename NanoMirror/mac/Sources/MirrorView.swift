import AppKit
import AVFoundation
import CoreMedia
import VideoToolbox

/// The iPhone's screen. Shows the video and turns clicks, drags, scrolls and keys into touches and key presses.
final class MirrorView: NSView {
    var connection: PhoneConnection?
    var onFilesDropped: (([URL]) -> Void)?

    private let videoLayer = AVSampleBufferDisplayLayer()
    private let jpegLayer = CALayer()
    private var format: CMVideoFormatDescription?
    private var lastInput = Date.distantPast
    private var mouseDownPoint: CGPoint?
    private var pinching = false
    private var heldKeys = Set<UInt16>()
    private var heldModifiers = Set<UInt16>()

    override init(frame: NSRect) {
        super.init(frame: frame)
        wantsLayer = true
        layer?.backgroundColor = NSColor.black.cgColor
        layer?.masksToBounds = true
        videoLayer.videoGravity = .resizeAspect
        videoLayer.frame = bounds
        jpegLayer.contentsGravity = .resizeAspect
        jpegLayer.frame = bounds
        jpegLayer.isHidden = true
        layer?.addSublayer(videoLayer)
        layer?.addSublayer(jpegLayer)
        registerForDraggedTypes([.fileURL])
    }
    required init?(coder: NSCoder) { fatalError() }

    override var isFlipped: Bool { true }
    override var acceptsFirstResponder: Bool { true }
    override var mouseDownCanMoveWindow: Bool { false }   // swipes on the iPhone screen must not drag the Mac window
    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }

    override func layout() {
        super.layout()
        CATransaction.begin(); CATransaction.setDisableActions(true)
        videoLayer.frame = bounds
        jpegLayer.frame = bounds
        CATransaction.commit()
    }

    func setCornerRadius(_ r: CGFloat) {
        layer?.cornerRadius = r
        layer?.cornerCurve = .continuous
    }

    func reset() {
        DispatchQueue.main.async {
            self.videoLayer.flushAndRemoveImage()
            self.jpegLayer.contents = nil
            self.format = nil
        }
    }

    // MARK: Video

    func setVideoConfig(sps: Data, pps: Data) {
        var fd: CMFormatDescription?
        sps.withUnsafeBytes { s in
            pps.withUnsafeBytes { p in
                let ptrs: [UnsafePointer<UInt8>] = [s.bindMemory(to: UInt8.self).baseAddress!, p.bindMemory(to: UInt8.self).baseAddress!]
                let sizes = [sps.count, pps.count]
                CMVideoFormatDescriptionCreateFromH264ParameterSets(allocator: kCFAllocatorDefault, parameterSetCount: 2,
                                                                    parameterSetPointers: ptrs, parameterSetSizes: sizes,
                                                                    nalUnitHeaderLength: 4, formatDescriptionOut: &fd)
            }
        }
        DispatchQueue.main.async { self.format = fd }
    }

    func enqueue(avcc: Data, keyframe: Bool) {
        DispatchQueue.main.async {
            guard let fd = self.format else { if keyframe == false { self.connection?.send(.keyframeReq) }; return }
            var block: CMBlockBuffer?
            let len = avcc.count
            guard CMBlockBufferCreateWithMemoryBlock(allocator: kCFAllocatorDefault, memoryBlock: nil, blockLength: len,
                                                     blockAllocator: kCFAllocatorDefault, customBlockSource: nil, offsetToData: 0,
                                                     dataLength: len, flags: 0, blockBufferOut: &block) == noErr, let block else { return }
            avcc.withUnsafeBytes { raw in
                _ = CMBlockBufferReplaceDataBytes(with: raw.baseAddress!, blockBuffer: block, offsetIntoDestination: 0, dataLength: len)
            }
            var sample: CMSampleBuffer?
            var size = len
            guard CMSampleBufferCreateReady(allocator: kCFAllocatorDefault, dataBuffer: block, formatDescription: fd, sampleCount: 1,
                                            sampleTimingEntryCount: 0, sampleTimingArray: nil, sampleSizeEntryCount: 1,
                                            sampleSizeArray: &size, sampleBufferOut: &sample) == noErr, let sample else { return }
            if let atts = CMSampleBufferGetSampleAttachmentsArray(sample, createIfNecessary: true), CFArrayGetCount(atts) > 0 {
                let dict = unsafeBitCast(CFArrayGetValueAtIndex(atts, 0), to: CFMutableDictionary.self)
                CFDictionarySetValue(dict, Unmanaged.passUnretained(kCMSampleAttachmentKey_DisplayImmediately).toOpaque(),
                                     Unmanaged.passUnretained(kCFBooleanTrue).toOpaque())
            }
            if self.videoLayer.status == .failed {
                self.videoLayer.flush()
                self.connection?.send(.keyframeReq)
                if !keyframe { return }
            }
            self.jpegLayer.isHidden = true
            self.videoLayer.isHidden = false
            self.videoLayer.enqueue(sample)
        }
    }

    func showJPEG(_ data: Data) {
        guard let src = CGImageSourceCreateWithData(data as CFData, nil), let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { return }
        DispatchQueue.main.async {
            CATransaction.begin(); CATransaction.setDisableActions(true)
            self.videoLayer.isHidden = true
            self.jpegLayer.isHidden = false
            self.jpegLayer.contents = img
            CATransaction.commit()
        }
    }

    // MARK: Touches

    private func norm(_ e: NSEvent) -> TouchPoint {
        let p = convert(e.locationInWindow, from: nil)
        return TouchPoint(id: 0, x: Float(max(0, min(1, p.x / max(bounds.width, 1)))), y: Float(max(0, min(1, p.y / max(bounds.height, 1)))))
    }

    /// Option-drag pinches: a second finger mirrored around the middle of the screen.
    private func touches(_ e: NSEvent) -> [TouchPoint] {
        let t = norm(e)
        guard pinching else { return [t] }
        return [t, TouchPoint(id: 1, x: 1 - t.x, y: 1 - t.y)]
    }

    private func wakeIfIdle() {
        if Date().timeIntervalSince(lastInput) > 8 { connection?.press(.wake) }
        lastInput = Date()
    }

    override func mouseDown(with e: NSEvent) {
        window?.makeFirstResponder(self)
        wakeIfIdle()
        pinching = e.modifierFlags.contains(.option)
        mouseDownPoint = convert(e.locationInWindow, from: nil)
        connection?.sendTouch(.began, touches(e))
    }
    override func mouseDragged(with e: NSEvent) { connection?.sendTouch(.moved, touches(e)) }
    override func mouseUp(with e: NSEvent) {
        connection?.sendTouch(.ended, touches(e))
        pinching = false; mouseDownPoint = nil
    }

    // Right click: touch and hold (opens menus, like a long press)
    override func rightMouseDown(with e: NSEvent) {
        wakeIfIdle()
        let t = norm(e)
        connection?.sendTouch(.began, [t])
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) { [weak self] in self?.connection?.sendTouch(.ended, [t]) }
    }

    // Two-finger scrolling on the trackpad (or the mouse wheel) drags a finger on the iPhone.
    private var scrollPoint: CGPoint?
    private var wheelEndWork: DispatchWorkItem?
    override func scrollWheel(with e: NSEvent) {
        if e.momentumPhase != [] { return }   // the iPhone adds its own momentum when the finger lifts
        let start = convert(e.locationInWindow, from: nil)
        let precise = e.hasPreciseScrollingDeltas
        let dx = e.scrollingDeltaX * (precise ? 1 : 12), dy = e.scrollingDeltaY * (precise ? 1 : 12)
        func send(_ ph: TouchPhase, _ p: CGPoint) {
            connection?.sendTouch(ph, [TouchPoint(id: 3, x: Float(max(0, min(1, p.x / bounds.width))), y: Float(max(0, min(1, p.y / bounds.height))))])
        }
        if e.phase.contains(.began) || (scrollPoint == nil && (e.phase != [] || !precise)) {
            wakeIfIdle()
            scrollPoint = start
            send(.began, start)
        }
        guard var p = scrollPoint else { return }
        p.x += dx; p.y += dy
        scrollPoint = p
        if e.phase.contains(.ended) || e.phase.contains(.cancelled) {
            send(.ended, p); scrollPoint = nil; return
        }
        send(.moved, p)
        if e.phase == [] {   // a plain mouse wheel has no end event: lift after a short pause
            wheelEndWork?.cancel()
            let w = DispatchWorkItem { [weak self] in
                guard let self, let q = self.scrollPoint else { return }
                send(.ended, q); self.scrollPoint = nil
            }
            wheelEndWork = w
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.15, execute: w)
        }
    }

    // Trackpad pinch: two fingers spreading from where the pointer is
    private var magnifyCenter: CGPoint?
    private var magnifyDistance: CGFloat = 0
    override func magnify(with e: NSEvent) {
        let c = magnifyCenter ?? convert(e.locationInWindow, from: nil)
        func send(_ ph: TouchPhase) {
            let d = magnifyDistance
            let a = TouchPoint(id: 4, x: Float((c.x - d) / bounds.width), y: Float(c.y / bounds.height))
            let b = TouchPoint(id: 5, x: Float((c.x + d) / bounds.width), y: Float(c.y / bounds.height))
            connection?.sendTouch(ph, [a, b])
        }
        if e.phase.contains(.began) { magnifyCenter = c; magnifyDistance = 40; send(.began); return }
        guard magnifyCenter != nil else { return }
        magnifyDistance = max(8, magnifyDistance * (1 + e.magnification))
        if e.phase.contains(.ended) || e.phase.contains(.cancelled) { send(.ended); magnifyCenter = nil; return }
        send(.moved)
    }

    // MARK: Keyboard

    override func keyDown(with e: NSEvent) {
        if e.modifierFlags.contains(.command) { super.keyDown(with: e); return }   // ⌘ shortcuts go to the menus
        guard let usage = Keymap.usage(for: e.keyCode) else { return }
        wakeIfIdle()
        if !e.isARepeat { heldKeys.insert(usage) }
        connection?.sendKey(page: 7, usage: usage, down: true)
    }
    override func keyUp(with e: NSEvent) {
        guard let usage = Keymap.usage(for: e.keyCode) else { return }
        heldKeys.remove(usage)
        connection?.sendKey(page: 7, usage: usage, down: false)
    }
    override func flagsChanged(with e: NSEvent) {
        guard let usage = Keymap.modifierUsage(for: e.keyCode) else { return }
        let down = !heldModifiers.contains(usage)
        if down { heldModifiers.insert(usage) } else { heldModifiers.remove(usage) }
        if usage == 0xE3 || usage == 0xE7 { return }   // ⌘ stays on the Mac
        connection?.sendKey(page: 7, usage: usage, down: down)
    }
    override func resignFirstResponder() -> Bool {
        for k in heldKeys { connection?.sendKey(page: 7, usage: k, down: false) }
        for k in heldModifiers where k != 0xE3 && k != 0xE7 { connection?.sendKey(page: 7, usage: k, down: false) }
        heldKeys.removeAll(); heldModifiers.removeAll()
        return true
    }

    // MARK: Drag and drop

    override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation { .copy }
    override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
        let urls = sender.draggingPasteboard.readObjects(forClasses: [NSURL.self], options: [.urlReadingFileURLsOnly: true]) as? [URL] ?? []
        guard !urls.isEmpty else { return false }
        onFilesDropped?(urls)
        return true
    }
}
