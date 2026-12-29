import AppKit

/// The timeline: clips in a row, the playhead, and the marked range.
final class TimelineView: NSView {
    weak var controller: Controller?
    private let rulerH: CGFloat = 20
    private let pad: CGFloat = 8

    override init(frame: NSRect) {
        super.init(frame: frame)
        registerForDraggedTypes([.fileURL])
    }
    required init?(coder: NSCoder) { fatalError() }
    override var isFlipped: Bool { true }

    private var total: Double { max(controller?.total ?? 0, 0.001) }
    private func x(_ t: Double) -> CGFloat { pad + CGFloat(t / total) * (bounds.width - 2 * pad) }
    private func t(_ x: CGFloat) -> Double {
        let w = bounds.width - 2 * pad
        return min(total, max(0, Double((x - pad) / max(1, w)) * total))
    }

    override func draw(_ dirty: NSRect) {
        NSColor(calibratedWhite: 0.13, alpha: 1).setFill(); bounds.fill()
        guard let c = controller else { return }
        let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.monospacedDigitSystemFont(ofSize: 10, weight: .regular),
                                                    .foregroundColor: NSColor(calibratedWhite: 0.75, alpha: 1)]
        if c.segments.isEmpty {
            let s = "Drop video files or a DVD folder here, or use File ▸ Add Video Files…" as NSString
            s.draw(at: NSPoint(x: pad + 4, y: bounds.midY - 8), withAttributes:
                [.font: NSFont.systemFont(ofSize: 13), .foregroundColor: NSColor(calibratedWhite: 0.6, alpha: 1)])
            return
        }
        // ruler
        let steps: [Double] = [1, 2, 5, 10, 30, 60, 120, 300, 600, 1800, 3600]
        let step = steps.first { CGFloat($0 / total) * bounds.width > 70 } ?? 7200
        var tt = 0.0
        while tt <= total {
            let xx = x(tt)
            NSColor(calibratedWhite: 0.4, alpha: 1).setFill()
            NSRect(x: xx, y: rulerH - 5, width: 1, height: 5).fill()
            (String(timeText(tt).dropLast(4)) as NSString).draw(at: NSPoint(x: xx + 3, y: 3), withAttributes: attrs)
            tt += step
        }
        // clips
        let trackY = rulerH + 4, trackH = bounds.height - rulerH - 12
        var start = 0.0
        for (i, s) in c.segments.enumerated() {
            let r = NSRect(x: x(start), y: trackY, width: max(2, x(start + s.duration) - x(start) - 1), height: trackH)
            let base = i % 2 == 0 ? NSColor(calibratedRed: 0.20, green: 0.38, blue: 0.62, alpha: 1)
                                  : NSColor(calibratedRed: 0.24, green: 0.46, blue: 0.56, alpha: 1)
            (i == c.selected ? base.blended(withFraction: 0.35, of: .white) ?? base : base).setFill()
            NSBezierPath(roundedRect: r, xRadius: 3, yRadius: 3).fill()
            if i == c.selected {
                NSColor.white.setStroke()
                let p = NSBezierPath(roundedRect: r.insetBy(dx: 0.5, dy: 0.5), xRadius: 3, yRadius: 3); p.lineWidth = 1.5; p.stroke()
            }
            if r.width > 40 {
                NSGraphicsContext.saveGraphicsState()
                NSBezierPath(rect: r.insetBy(dx: 4, dy: 2)).addClip()
                (s.name as NSString).draw(at: NSPoint(x: r.minX + 5, y: r.minY + 4), withAttributes:
                    [.font: NSFont.systemFont(ofSize: 11, weight: .medium), .foregroundColor: NSColor.white])
                (timeText(s.duration) as NSString).draw(at: NSPoint(x: r.minX + 5, y: r.minY + 19), withAttributes: attrs)
                NSGraphicsContext.restoreGraphicsState()
            }
            start += s.duration
        }
        // marked range
        if let a = c.markInT, let b = c.markOutT, b > a {
            NSColor(calibratedRed: 1, green: 0.3, blue: 0.2, alpha: 0.35).setFill()
            NSRect(x: x(a), y: rulerH, width: x(b) - x(a), height: bounds.height - rulerH).fill()
        }
        for (m, label) in [(c.markInT, "I"), (c.markOutT, "O")] {
            guard let m = m else { continue }
            NSColor(calibratedRed: 1, green: 0.45, blue: 0.2, alpha: 1).setFill()
            NSRect(x: x(m), y: rulerH, width: 1.5, height: bounds.height - rulerH).fill()
            (label as NSString).draw(at: NSPoint(x: x(m) + 3, y: bounds.height - 16), withAttributes:
                [.font: NSFont.boldSystemFont(ofSize: 10), .foregroundColor: NSColor.orange])
        }
        // playhead
        NSColor.white.setFill()
        NSRect(x: x(c.position) - 0.75, y: 0, width: 1.5, height: bounds.height).fill()
    }

    override func mouseDown(with e: NSEvent) {
        guard let c = controller, !c.segments.isEmpty else { return }
        let time = t(convert(e.locationInWindow, from: nil).x)
        c.select(at: time)
        c.scrub(to: time, final: false)
    }
    override func mouseDragged(with e: NSEvent) {
        guard let c = controller, !c.segments.isEmpty else { return }
        c.scrub(to: t(convert(e.locationInWindow, from: nil).x), final: false)
    }
    override func mouseUp(with e: NSEvent) {
        guard let c = controller, !c.segments.isEmpty else { return }
        c.scrub(to: t(convert(e.locationInWindow, from: nil).x), final: true)
    }

    override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation { .copy }
    override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
        let urls = (sender.draggingPasteboard.readObjects(forClasses: [NSURL.self]) as? [URL]) ?? []
        controller?.addFiles(urls)
        return !urls.isEmpty
    }
}
