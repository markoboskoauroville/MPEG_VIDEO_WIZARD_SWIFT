import AppKit

/// Plays the timeline with libmpv. Frames are drawn in software into a picture that any number of views can show,
/// so the small monitor and the full-screen second screen show the same frame.
final class Player {
    private var mpv: OpaquePointer?
    private var rctx: OpaquePointer?
    private let renderQueue = DispatchQueue(label: "framecut.render")
    private let lock = NSLock()
    private var targetW = 640, targetH = 360
    private let apiType = strdup("sw")
    private let pixFormat = strdup("bgr0")

    private(set) var time: Double = 0
    private(set) var paused = true
    private(set) var videoW = 0, videoH = 0
    private(set) var framesRendered = 0
    var onFrame: ((CGImage) -> Void)?
    var onTime: ((Double) -> Void)?
    var onPause: ((Bool) -> Void)?
    var onLoaded: (() -> Void)?

    init(silent: Bool) {
        mpv = mpv_create()
        guard mpv != nil else { NSLog("mpv_create failed"); return }
        let opts: [(String, String)] = [
            ("vo", "libmpv"), ("hwdec", "no"), ("keep-open", "always"), ("idle", "yes"), ("pause", "yes"),
            ("hr-seek", "yes"), ("hr-seek-demuxer-offset", "1.5"), ("deinterlace", "auto"), ("video-timing-offset", "0"), ("osc", "no"),
            ("input-default-bindings", "no"), ("terminal", "no"), ("audio-display", "no"), ("ytdl", "no"),
            ("ao", silent ? "null" : "coreaudio"), ("demuxer-lavf-analyzeduration", "10"),
        ]
        for (k, v) in opts {
            if mpv_set_option_string(mpv, k, v) < 0 { NSLog("mpv option refused: \(k)=\(v)") }
        }
        if mpv_initialize(mpv) < 0 { NSLog("mpv_initialize failed"); return }
        let me = Unmanaged.passUnretained(self).toOpaque()
        mpv_observe_property(mpv, 0, "time-pos", MPV_FORMAT_DOUBLE)
        mpv_observe_property(mpv, 0, "pause", MPV_FORMAT_FLAG)
        mpv_observe_property(mpv, 0, "dwidth", MPV_FORMAT_INT64)
        mpv_observe_property(mpv, 0, "dheight", MPV_FORMAT_INT64)
        mpv_set_wakeup_callback(mpv, { raw in
            guard let raw = raw else { return }
            let p = Unmanaged<Player>.fromOpaque(raw).takeUnretainedValue()
            DispatchQueue.main.async { p.drain() }
        }, me)

        var params = [mpv_render_param(type: MPV_RENDER_PARAM_API_TYPE, data: UnsafeMutableRawPointer(apiType)),
                      mpv_render_param(type: MPV_RENDER_PARAM_INVALID, data: nil)]
        var ctx: OpaquePointer?
        let r = mpv_render_context_create(&ctx, mpv, &params)
        if r < 0 { NSLog("mpv_render_context_create failed: \(r)"); return }
        rctx = ctx
        mpv_render_context_set_update_callback(rctx, { raw in
            guard let raw = raw else { return }
            let p = Unmanaged<Player>.fromOpaque(raw).takeUnretainedValue()
            p.renderQueue.async { p.renderFrame() }
        }, me)
    }

    var ok: Bool { mpv != nil && rctx != nil }

    /// The largest size, in pixels, any view shows the picture at.
    func setViewPixels(_ w: Int, _ h: Int) {
        lock.lock(); viewW = max(160, w); viewH = max(90, h); lock.unlock()
        updateTarget()
    }
    private var viewW = 640, viewH = 360

    private func updateTarget() {
        lock.lock()
        let vw = max(1, videoW), vh = max(1, videoH)
        let scale = min(Double(viewW) / Double(vw), Double(viewH) / Double(vh), 2.0)
        var w = Int(Double(vw) * scale), h = Int(Double(vh) * scale)
        w = max(16, min(w, 3840)) & ~1; h = max(16, min(h, 2160)) & ~1
        let changed = (w != targetW || h != targetH)
        targetW = w; targetH = h
        lock.unlock()
        if changed { renderQueue.async { self.renderFrame(force: true) } }
    }

    private func renderFrame(force: Bool = false) {
        guard let rctx = rctx else { return }
        let flags = mpv_render_context_update(rctx)
        if !force && (flags & 1) == 0 { return }
        lock.lock(); let w = targetW, h = targetH; lock.unlock()
        var stride: Int = w * 4
        guard let data = NSMutableData(length: stride * h) else { return }
        var size: [Int32] = [Int32(w), Int32(h)]
        var result: Int32 = -1
        size.withUnsafeMutableBufferPointer { sp in
            withUnsafeMutablePointer(to: &stride) { stp in
                var params = [
                    mpv_render_param(type: MPV_RENDER_PARAM_SW_SIZE, data: UnsafeMutableRawPointer(sp.baseAddress)),
                    mpv_render_param(type: MPV_RENDER_PARAM_SW_FORMAT, data: UnsafeMutableRawPointer(pixFormat)),
                    mpv_render_param(type: MPV_RENDER_PARAM_SW_STRIDE, data: UnsafeMutableRawPointer(stp)),
                    mpv_render_param(type: MPV_RENDER_PARAM_SW_POINTER, data: data.mutableBytes),
                    mpv_render_param(type: MPV_RENDER_PARAM_INVALID, data: nil),
                ]
                result = mpv_render_context_render(rctx, &params)
            }
        }
        guard result >= 0, let provider = CGDataProvider(data: data as CFData) else { return }
        let info = CGBitmapInfo(rawValue: CGImageAlphaInfo.noneSkipFirst.rawValue | CGBitmapInfo.byteOrder32Little.rawValue)
        guard let img = CGImage(width: w, height: h, bitsPerComponent: 8, bitsPerPixel: 32, bytesPerRow: w * 4,
                                space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: info, provider: provider,
                                decode: nil, shouldInterpolate: true, intent: .defaultIntent) else { return }
        DispatchQueue.main.async {
            self.framesRendered += 1
            self.onFrame?(img)
        }
    }

    private func drain() {
        guard let mpv = mpv else { return }
        while true {
            guard let ev = mpv_wait_event(mpv, 0) else { break }
            let id = ev.pointee.event_id
            if id == MPV_EVENT_NONE { break }
            if id == MPV_EVENT_FILE_LOADED { onLoaded?() }
            if id == MPV_EVENT_PROPERTY_CHANGE, let raw = ev.pointee.data {
                let p = raw.assumingMemoryBound(to: mpv_event_property.self).pointee
                guard let cname = p.name, let d = p.data else { continue }
                let name = String(cString: cname)
                if p.format == MPV_FORMAT_DOUBLE, name == "time-pos" {
                    time = d.assumingMemoryBound(to: Double.self).pointee
                    onTime?(time)
                } else if p.format == MPV_FORMAT_FLAG, name == "pause" {
                    paused = d.assumingMemoryBound(to: Int32.self).pointee != 0
                    onPause?(paused)
                } else if p.format == MPV_FORMAT_INT64 {
                    let v = Int(d.assumingMemoryBound(to: Int64.self).pointee)
                    if name == "dwidth" { videoW = v } else if name == "dheight" { videoH = v }
                    updateTarget()
                }
            }
        }
    }

    func command(_ args: [String]) {
        guard let mpv = mpv else { return }
        var cargs: [UnsafePointer<CChar>?] = args.map { UnsafePointer(strdup($0)) }
        cargs.append(nil)
        let r = mpv_command(mpv, &cargs)
        if r < 0 { NSLog("mpv command \(args) failed: \(r)") }
        for p in cargs { if let p = p { free(UnsafeMutablePointer(mutating: p)) } }
    }

    func set(_ name: String, _ value: String) {
        guard let mpv = mpv else { return }
        mpv_set_property_string(mpv, name, value)
    }

    /// Loads an mpv EDL file (the whole timeline as one film) and stops on the frame at `start`.
    func load(edl: URL, at start: Double) {
        set("start", String(format: "%.4f", max(0, start)))
        command(["loadfile", edl.path, "replace"])
    }
    func stop() { command(["stop"]) }
    func play() { set("pause", "no") }
    func pause() { set("pause", "yes") }
    func toggle() { paused ? play() : pause() }
    func seek(_ t: Double, exact: Bool) {
        command(["seek", String(format: "%.4f", max(0, t)), exact ? "absolute+exact" : "absolute+keyframes"])
    }
    func stepForward() { command(["frame-step"]) }
    func stepBack() { command(["frame-back-step"]) }
}

/// Shows the current frame. Black where there is no picture.
final class VideoView: NSView {
    override init(frame: NSRect) {
        super.init(frame: frame)
        wantsLayer = true
        layer?.backgroundColor = NSColor.black.cgColor
        layer?.contentsGravity = .resizeAspect
        layer?.actions = ["contents": NSNull()]
    }
    required init?(coder: NSCoder) { fatalError() }
    func show(_ img: CGImage?) { layer?.contents = img }
    var pixelSize: (Int, Int) {
        let b = convertToBacking(bounds)
        return (Int(b.width), Int(b.height))
    }
}
