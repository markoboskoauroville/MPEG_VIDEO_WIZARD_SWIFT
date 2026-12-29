import AppKit
import UniformTypeIdentifiers

final class Stopper: NSObject { var f: (() -> Void)?; @objc func go() { f?() } }

final class Controller: NSObject, NSWindowDelegate {
    let player: Player
    var window: NSWindow!
    let monitor = VideoView(frame: .zero)
    let timeline = TimelineView(frame: .zero)
    let timeLabel = NSTextField(labelWithString: "0:00:00.000 / 0:00:00.000")
    let statusLabel = NSTextField(labelWithString: "")
    var playButton: NSButton!
    var fullButton: NSButton!

    var fullWindow: NSWindow?
    var fullView: VideoView?
    var lastFrame: CGImage?

    private(set) var segments: [Segment] = []
    var selected: Int? = nil
    var markInT: Double? = nil
    var markOutT: Double? = nil
    private(set) var position: Double = 0
    private var undoStack: [[Segment]] = []
    private var redoStack: [[Segment]] = []
    private let edlURL = FileManager.default.temporaryDirectory.appendingPathComponent("framecut-\(getpid()).edl")
    private var keyMonitor: Any?

    var total: Double { segments.reduce(0) { $0 + $1.duration } }

    override init() {
        player = Player(silent: CommandLine.arguments.contains("--smoke"))
        super.init()
        player.onFrame = { [weak self] img in
            guard let s = self else { return }
            s.lastFrame = img
            s.monitor.show(img); s.fullView?.show(img)
        }
        player.onTime = { [weak self] t in
            guard let s = self else { return }
            s.position = t; s.refreshTime(); s.timeline.needsDisplay = true
        }
        player.onPause = { [weak self] p in self?.playButton?.title = p ? "▶ Play" : "❚❚ Pause" }
    }

    // MARK: window

    func show() {
        window = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 1100, height: 760),
                          styleMask: [.titled, .closable, .miniaturizable, .resizable], backing: .buffered, defer: false)
        window.title = "\(APP_NAME) v\(VERSION)"
        window.minSize = NSSize(width: 760, height: 480)
        window.delegate = self
        window.isReleasedWhenClosed = false

        func button(_ title: String, _ sel: Selector, _ tip: String) -> NSButton {
            let b = NSButton(title: title, target: self, action: sel)
            b.bezelStyle = .rounded; b.toolTip = tip; b.refusesFirstResponder = true
            return b
        }
        playButton = button("▶ Play", #selector(playPause), "Play or pause (Space)")
        fullButton = button("Second Screen", #selector(toggleFullScreen), "Full screen playback on the second screen, or on this one if there is no second (F)")
        let transport = NSStackView(views: [
            button("Add Files", #selector(openFiles), "Add video files to the end of the timeline (⌘O)"),
            button("Add DVD", #selector(openDVD), "Add the film files of a DVD folder (⌘D)"),
            button("◀ Frame", #selector(frameBack), "One frame back (←)"),
            playButton,
            button("Frame ▶", #selector(frameForward), "One frame forward (→)"),
            button("Mark In", #selector(markIn), "Start of the range to cut out (I)"),
            button("Mark Out", #selector(markOut), "End of the range to cut out (O)"),
            button("Cut Out", #selector(cutRange), "Remove the marked range (X)"),
            button("Split", #selector(split), "Split the clip at the playhead (S)"),
            button("Delete Clip", #selector(deleteSelected), "Remove the selected clip (Delete)"),
            button("Undo", #selector(undo), "Undo (⌘Z)"),
            fullButton,
            button("Export", #selector(export), "Write the timeline as one file (⌘E)"),
        ])
        transport.orientation = .horizontal; transport.spacing = 6
        timeLabel.font = .monospacedDigitSystemFont(ofSize: 13, weight: .medium)
        statusLabel.textColor = .secondaryLabelColor; statusLabel.lineBreakMode = .byTruncatingMiddle
        statusLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        let info = NSStackView(views: [timeLabel, statusLabel]); info.orientation = .horizontal; info.spacing = 16

        let content = NSView()
        for v in [monitor, transport, info, timeline] as [NSView] {
            v.translatesAutoresizingMaskIntoConstraints = false; content.addSubview(v)
        }
        NSLayoutConstraint.activate([
            monitor.topAnchor.constraint(equalTo: content.topAnchor),
            monitor.leadingAnchor.constraint(equalTo: content.leadingAnchor),
            monitor.trailingAnchor.constraint(equalTo: content.trailingAnchor),
            transport.topAnchor.constraint(equalTo: monitor.bottomAnchor, constant: 8),
            transport.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 10),
            transport.trailingAnchor.constraint(lessThanOrEqualTo: content.trailingAnchor, constant: -10),
            info.topAnchor.constraint(equalTo: transport.bottomAnchor, constant: 6),
            info.leadingAnchor.constraint(equalTo: content.leadingAnchor, constant: 12),
            info.trailingAnchor.constraint(equalTo: content.trailingAnchor, constant: -12),
            timeline.topAnchor.constraint(equalTo: info.bottomAnchor, constant: 6),
            timeline.leadingAnchor.constraint(equalTo: content.leadingAnchor),
            timeline.trailingAnchor.constraint(equalTo: content.trailingAnchor),
            timeline.bottomAnchor.constraint(equalTo: content.bottomAnchor),
            timeline.heightAnchor.constraint(equalToConstant: 120),
            monitor.heightAnchor.constraint(greaterThanOrEqualToConstant: 160),
        ])
        timeline.controller = self
        window.contentView = content
        window.center()
        window.makeKeyAndOrderFront(nil)
        updateRenderSize()

        keyMonitor = NSEvent.addLocalMonitorForEvents(matching: .keyDown) { [weak self] e in
            (self?.handleKey(e) ?? false) ? nil : e
        }
        if !player.ok { status("The player could not start. Playback will not work.") }
    }

    func windowDidResize(_ n: Notification) { updateRenderSize() }
    func windowWillClose(_ n: Notification) {
        if (n.object as? NSWindow) === window { closeFullScreen() }
    }

    private func updateRenderSize() {
        var (w, h) = monitor.pixelSize
        if let f = fullView { let (fw, fh) = f.pixelSize; w = max(w, fw); h = max(h, fh) }
        player.setViewPixels(w, h)
    }

    private func handleKey(_ e: NSEvent) -> Bool {
        if e.window !== window && e.window !== fullWindow { return false }
        if e.window?.attachedSheet != nil { return false }
        let mods = e.modifierFlags.intersection([.command, .option, .control])
        if !mods.isEmpty { return false }
        let shift = e.modifierFlags.contains(.shift)
        switch e.keyCode {
        case 49: playPause(); return true                         // space
        case 123: shift ? jump(-1) : frameBack(); return true     // left
        case 124: shift ? jump(1) : frameForward(); return true   // right
        case 51, 117: deleteSelected(); return true               // delete
        case 53: if fullWindow != nil { closeFullScreen(); return true }; return false  // esc
        case 115: scrub(to: 0, final: true); return true          // home
        case 119: scrub(to: total, final: true); return true      // end
        default: break
        }
        switch e.charactersIgnoringModifiers?.lowercased() {
        case "i": markIn(); return true
        case "o": markOut(); return true
        case "x": cutRange(); return true
        case "s": split(); return true
        case "f": toggleFullScreen(); return true
        default: return false
        }
    }

    func status(_ s: String) { statusLabel.stringValue = s }
    private func refreshTime() { timeLabel.stringValue = "\(timeText(position)) / \(timeText(total))" }

    // MARK: timeline model

    private func change(_ new: [Segment], keepPosition: Double? = nil) {
        undoStack.append(segments); if undoStack.count > 200 { undoStack.removeFirst() }
        redoStack.removeAll()
        apply(new, at: keepPosition ?? position)
    }

    private func apply(_ new: [Segment], at pos: Double) {
        segments = new.filter { $0.duration > 0.001 }
        if let s = selected, s >= segments.count { selected = nil }
        position = min(max(0, pos), max(0, total - 0.001))
        reload()
        refreshTime(); timeline.needsDisplay = true
    }

    func setSegmentsForTest(_ s: [Segment]) { apply(s, at: 0) }

    private func reload() {
        if segments.isEmpty { player.stop(); monitor.show(nil); fullView?.show(nil); return }
        var edl = "# mpv EDL v0\n"
        for s in segments {
            let bytes = s.path.utf8.count
            edl += "%\(bytes)%\(s.path),\(String(format: "%.6f", s.inT + s.info.start)),\(String(format: "%.6f", s.duration))\n"
        }
        try? edl.write(to: edlURL, atomically: true, encoding: .utf8)
        player.pause()
        player.load(edl: edlURL, at: position)
    }

    private func index(at t: Double) -> (Int, Double)? {   // clip index and its start time on the timeline
        var start = 0.0
        for (i, s) in segments.enumerated() {
            if t < start + s.duration || i == segments.count - 1 { return (i, start) }
            start += s.duration
        }
        return nil
    }

    func select(at t: Double) { selected = index(at: t)?.0; timeline.needsDisplay = true }

    func scrub(to t: Double, final: Bool) {
        guard !segments.isEmpty else { return }
        position = min(max(0, t), total)
        player.seek(position, exact: final)
        refreshTime(); timeline.needsDisplay = true
    }

    func addFiles(_ urls: [URL]) {
        var files: [URL] = []
        for u in urls {
            var isDir: ObjCBool = false
            if FileManager.default.fileExists(atPath: u.path, isDirectory: &isDir), isDir.boolValue { files += dvdFiles(in: u) }
            else { files.append(u) }
        }
        guard !files.isEmpty else { status("No video files found there."); return }
        status("Reading \(files.count) file(s)…")
        DispatchQueue.global(qos: .userInitiated).async {
            var new: [Segment] = [], bad: [String] = []
            for f in files {
                if let info = probe(f), info.hasVideo { new.append(Segment(path: f.path, inT: 0, outT: info.duration, info: info)) }
                else { bad.append(f.lastPathComponent) }
            }
            DispatchQueue.main.async {
                if !new.isEmpty { self.change(self.segments + new) }
                self.status(bad.isEmpty ? "Added \(new.count) clip(s)." : "Added \(new.count). Could not read: \(bad.joined(separator: ", "))")
            }
        }
    }

    // MARK: actions

    @objc func about() {
        let a = NSAlert()
        a.messageText = "\(APP_NAME) v\(VERSION)"
        a.informativeText = "Cut, join and play MPEG, VOB, TS and MP4 video.\n\nPlayback uses mpv, export uses FFmpeg. Both are free software under the GNU GPL; their licences are in the app, in Contents/Resources/licenses."
        a.runModal()
    }

    @objc func openFiles() {
        let p = NSOpenPanel()
        p.allowsMultipleSelection = true; p.canChooseDirectories = true; p.canChooseFiles = true
        p.message = "Choose video files (MPEG, VOB, TS, MP4…) or a DVD folder"
        p.beginSheetModal(for: window) { r in if r == .OK { self.addFiles(p.urls) } }
    }
    @objc func openDVD() {
        let p = NSOpenPanel()
        p.canChooseDirectories = true; p.canChooseFiles = false
        p.message = "Choose the DVD or its VIDEO_TS folder"
        p.beginSheetModal(for: window) { r in if r == .OK { self.addFiles(p.urls) } }
    }
    @objc func playPause() {
        guard !segments.isEmpty else { return }
        if player.paused && position >= total - 0.05 { player.seek(0, exact: true) }
        player.toggle()
    }
    @objc func frameForward() { player.pause(); player.stepForward() }
    @objc func frameBack() { player.pause(); player.stepBack() }
    func jump(_ d: Double) { scrub(to: position + d, final: true) }

    @objc func markIn() { markInT = position; if let o = markOutT, o <= position { markOutT = nil }; timeline.needsDisplay = true }
    @objc func markOut() { markOutT = position; if let i = markInT, i >= position { markInT = nil }; timeline.needsDisplay = true }
    @objc func clearMarks() { markInT = nil; markOutT = nil; timeline.needsDisplay = true }

    static func removing(_ segs: [Segment], from a: Double, to b: Double) -> [Segment] {
        var out: [Segment] = [], start = 0.0
        for s in segs {
            let end = start + s.duration
            if b <= start || a >= end { out.append(s) }
            else {
                if a > start { var l = s; l.outT = s.inT + (a - start); out.append(l) }
                if b < end { var r = s; r.inT = s.inT + (b - start); out.append(r) }
            }
            start = end
        }
        return out.filter { $0.duration > 0.001 }
    }

    @objc func cutRange() {
        guard let a = markInT, let b = markOutT, b > a else { status("Set Mark In (I) and Mark Out (O) first."); return }
        let new = Controller.removing(segments, from: a, to: b)
        markInT = nil; markOutT = nil
        change(new, keepPosition: a)
        status("Cut out \(timeText(b - a)).")
    }

    @objc func split() {
        guard let (i, start) = index(at: position) else { return }
        let s = segments[i], off = position - start
        guard off > 0.02, off < s.duration - 0.02 else { status("The playhead is at the edge of a clip."); return }
        var l = s, r = s
        l.outT = s.inT + off; r.inT = s.inT + off
        var new = segments; new.replaceSubrange(i...i, with: [l, r])
        change(new); selected = i + 1; timeline.needsDisplay = true
    }

    @objc func deleteSelected() {
        guard let i = selected, i < segments.count else { status("Click a clip first."); return }
        var new = segments; new.remove(at: i)
        var start = 0.0; for s in segments.prefix(i) { start += s.duration }
        selected = nil
        change(new, keepPosition: start)
    }
    @objc func moveLeft() { move(-1) }
    @objc func moveRight() { move(1) }
    private func move(_ d: Int) {
        guard let i = selected, i + d >= 0, i + d < segments.count else { return }
        var new = segments; new.swapAt(i, i + d)
        selected = i + d
        change(new)
    }

    @objc func undo() {
        guard let last = undoStack.popLast() else { return }
        redoStack.append(segments); selected = nil; apply(last, at: position)
    }
    @objc func redo() {
        guard let next = redoStack.popLast() else { return }
        undoStack.append(segments); selected = nil; apply(next, at: position)
    }

    // MARK: project

    @objc func saveProject() {
        let p = NSSavePanel()
        p.nameFieldStringValue = "Timeline.framecut"
        p.beginSheetModal(for: window) { r in
            guard r == .OK, let u = p.url, let d = try? JSONEncoder().encode(self.segments) else { return }
            do { try d.write(to: u); self.status("Saved \(u.lastPathComponent).") } catch { self.status("Could not save: \(error.localizedDescription)") }
        }
    }
    @objc func openProject() {
        let p = NSOpenPanel()
        p.beginSheetModal(for: window) { r in
            guard r == .OK, let u = p.url else { return }
            guard let d = try? Data(contentsOf: u), let s = try? JSONDecoder().decode([Segment].self, from: d) else {
                self.status("That is not a Frame Cut project."); return
            }
            let missing = s.filter { !FileManager.default.fileExists(atPath: $0.path) }.map { $0.name }
            self.change(s.filter { FileManager.default.fileExists(atPath: $0.path) }, keepPosition: 0)
            self.status(missing.isEmpty ? "Opened \(u.lastPathComponent)." : "Opened. Missing files left out: \(Set(missing).sorted().joined(separator: ", "))")
        }
    }

    // MARK: second screen

    @objc func toggleFullScreen() { fullWindow == nil ? openFullScreen() : closeFullScreen() }

    private func openFullScreen() {
        let screens = NSScreen.screens
        let screen = screens.first { $0 != window.screen } ?? window.screen ?? screens[0]
        let w = NSWindow(contentRect: screen.frame, styleMask: [.borderless], backing: .buffered, defer: false)
        w.setFrame(screen.frame, display: true)
        w.level = .statusBar
        w.backgroundColor = .black
        w.isReleasedWhenClosed = false
        w.collectionBehavior = [.fullScreenAuxiliary, .canJoinAllSpaces]
        let v = VideoView(frame: NSRect(origin: .zero, size: screen.frame.size))
        v.autoresizingMask = [.width, .height]
        w.contentView = v
        v.show(lastFrame)
        fullWindow = w; fullView = v
        w.orderFrontRegardless()
        if screen == window.screen { w.makeKey(); NSCursor.setHiddenUntilMouseMoves(true) }
        fullButton.title = "Close Second Screen"
        updateRenderSize()
        status(screens.count > 1 ? "Full screen on the second screen. Esc or F closes it." : "Only one screen found: full screen here. Esc or F closes it.")
    }

    func closeFullScreen() {
        fullWindow?.orderOut(nil); fullWindow = nil; fullView = nil
        fullButton?.title = "Second Screen"
        updateRenderSize()
        window?.makeKeyAndOrderFront(nil)
    }

    // MARK: export

    @objc func export() {
        guard !segments.isEmpty else { status("The timeline is empty."); return }
        player.pause()
        let a = NSAlert()
        a.messageText = "Export the timeline as one file"
        let problem = Exporter.copyProblem(segments)
        a.informativeText = "Copy (fast, no quality loss): the picture and sound are copied as they are. Each cut starts on the key frame at or before the frame you chose, so a kept part can begin up to about half a second earlier.\n\nExact (re-encode to MP4): every cut is exactly on the frame you chose and clips of different formats can be mixed. Slower, and the picture is compressed again."
            + (problem.map { "\n\nCopy is not possible here: \($0)" } ?? "")
        if problem == nil { a.addButton(withTitle: "Copy") }
        a.addButton(withTitle: "Exact")
        a.addButton(withTitle: "Cancel")
        a.beginSheetModal(for: window) { r in
            let idx = r.rawValue - NSApplication.ModalResponse.alertFirstButtonReturn.rawValue
            let choices: [ExportMode?] = problem == nil ? [.copy, .exact, nil] : [.exact, nil]
            guard idx >= 0, idx < choices.count, let mode = choices[idx] else { return }
            DispatchQueue.main.async { self.askOutput(mode) }
        }
    }

    private func askOutput(_ mode: ExportMode) {
        let p = NSSavePanel()
        p.nameFieldStringValue = "Export." + Exporter.suggestedExtension(segments, mode)
        p.beginSheetModal(for: window) { r in
            guard r == .OK, let u = p.url else { return }
            DispatchQueue.main.async { self.runExport(mode, u) }
        }
    }

    private func runExport(_ mode: ExportMode, _ url: URL) {
        let ex = Exporter(segments: segments, mode: mode, output: url)
        let sheet = NSWindow(contentRect: NSRect(x: 0, y: 0, width: 420, height: 110), styleMask: [.titled], backing: .buffered, defer: false)
        let bar = NSProgressIndicator(frame: NSRect(x: 20, y: 50, width: 380, height: 20))
        bar.isIndeterminate = false; bar.minValue = 0; bar.maxValue = 1
        let label = NSTextField(labelWithString: "Exporting \(url.lastPathComponent)…"); label.frame = NSRect(x: 20, y: 78, width: 380, height: 18)
        let stop = NSButton(title: "Stop", target: nil, action: nil); stop.frame = NSRect(x: 320, y: 10, width: 80, height: 30)
        let stopper = Stopper(); stopper.f = { ex.cancel() }
        stop.target = stopper; stop.action = #selector(Stopper.go)
        objc_setAssociatedObject(sheet, "stopper", stopper, .OBJC_ASSOCIATION_RETAIN)
        sheet.contentView?.addSubview(bar); sheet.contentView?.addSubview(label); sheet.contentView?.addSubview(stop)
        window.beginSheet(sheet)
        let began = Date()
        DispatchQueue.global(qos: .userInitiated).async {
            let err = ex.run { p in DispatchQueue.main.async { bar.doubleValue = p } }
            DispatchQueue.main.async {
                self.window.endSheet(sheet)
                if let err = err {
                    if err != "Stopped." {
                        let a = NSAlert(); a.alertStyle = .warning; a.messageText = "The export did not finish"; a.informativeText = err
                        a.beginSheetModal(for: self.window)
                    }
                    self.status("Export: \(err.split(separator: "\n").first ?? "")")
                } else {
                    self.status(String(format: "Exported %@ in %.0f s.", url.lastPathComponent, Date().timeIntervalSince(began)))
                    NSWorkspace.shared.activateFileViewerSelecting([url])
                }
            }
        }
    }
}
