import AppKit

/// Self-test run by the GitHub build: `--smoke <dir>` with a.mpg and b.mp4 in <dir>. Writes <dir>/result.json.
final class Smoke {
    let c: Controller, dir: URL, hold: Double
    var result: [String: Any] = ["version": VERSION]
    init(controller: Controller, dir: URL, hold: Double) { c = controller; self.dir = dir; self.hold = hold }

    func finish() {
        let d = (try? JSONSerialization.data(withJSONObject: result, options: [.prettyPrinted, .sortedKeys])) ?? Data()
        try? d.write(to: dir.appendingPathComponent("result.json"))
        DispatchQueue.main.asyncAfter(deadline: .now() + hold) { exit(0) }
    }
    func wait(_ seconds: Double, until cond: @escaping () -> Bool, then: @escaping (Bool) -> Void) {
        let end = Date().addingTimeInterval(seconds)
        func poll() {
            if cond() { then(true) } else if Date() > end { then(false) }
            else { DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { poll() } }
        }
        poll()
    }

    func run() {
        let a = dir.appendingPathComponent("a.mpg"), b = dir.appendingPathComponent("b.mp4")
        guard let ia = probe(a), let ib = probe(b) else { result["error"] = "probe failed"; finish(); return }
        result["start_a"] = ia.start
        result["probe_a"] = "\(ia.vcodec) \(ia.width)x\(ia.height) sar \(ia.sarNum):\(ia.sarDen) \(ia.acodec) \(ia.duration)"
        result["probe_b"] = "\(ib.vcodec) \(ib.width)x\(ib.height) \(ib.acodec) \(ib.duration)"
        result["player_ok"] = c.player.ok
        let sa = Segment(path: a.path, inT: 0, outT: ia.duration, info: ia)
        let sb = Segment(path: b.path, inT: 0, outT: ib.duration, info: ib)
        // timeline: a whole, then cut 2..4 out of it -> two pieces of a
        let cut = Controller.removing([sa], from: 2, to: 4)
        result["cut_pieces"] = cut.count
        c.setSegmentsForTest(cut + [sb])
        result["timeline_total"] = c.total
        wait(20, until: { self.c.player.framesRendered > 0 && self.c.player.videoW > 0 }) { ok in
            self.result["first_frame"] = ok
            self.result["video_size"] = "\(self.c.player.videoW)x\(self.c.player.videoH)"
            let tStart = self.c.player.time
            let n0 = self.c.player.framesRendered
            self.c.scrub(to: 3.0, final: true)      // inside the second piece of a
            self.wait(10, until: { self.c.player.framesRendered > n0 && abs(self.c.player.time - 3.0) < 0.2 }) { ok in
                self.result["seek_ok"] = ok
                self.result["seek_time"] = self.c.player.time
                self.result["time_at_start"] = tStart
                let n1 = self.c.player.framesRendered, t1 = self.c.player.time
                self.c.frameForward()
                self.wait(10, until: { self.c.player.framesRendered > n1 && self.c.player.time > t1 }) { ok in
                    self.result["step_ok"] = ok
                    self.result["step_delta"] = self.c.player.time - t1
                    self.c.toggleFullScreen()
                    self.result["fullscreen_open"] = self.c.fullWindow != nil
                    self.c.player.play()
                    let t2 = self.c.player.time
                    self.wait(10, until: { self.c.player.time > t2 + 1.0 }) { ok in
                        self.result["play_ok"] = ok
                        self.c.player.pause()
                        self.c.closeFullScreen()
                        self.c.scrub(to: self.c.total - 1.0, final: true)   // inside b: crossing to another file
                        self.wait(10, until: { abs(self.c.player.time - (self.c.total - 1.0)) < 0.2 }) { ok in
                            self.result["cross_file_seek_ok"] = ok
                            self.exports(cut, cut + [sb])
                        }
                    }
                }
            }
        }
    }

    func exports(_ same: [Segment], _ mixed: [Segment]) {
        DispatchQueue.global().async {
            let o1 = self.dir.appendingPathComponent("out_copy.mpg")
            let e1 = Exporter(segments: same, mode: .copy, output: o1)
            let r1 = e1.run { _ in }
            let o2 = self.dir.appendingPathComponent("out_exact.mp4")
            let e2 = Exporter(segments: mixed, mode: .exact, output: o2)
            let r2 = e2.run { _ in }
            try? (e1.log + "\n=====\n" + e2.log).write(to: self.dir.appendingPathComponent("ffmpeg.log"), atomically: true, encoding: .utf8)
            DispatchQueue.main.async {
                self.result["copy_error"] = r1 ?? ""
                self.result["exact_error"] = r2 ?? ""
                self.result["copy_problem_mixed"] = Exporter.copyProblem(mixed) != nil
                if let i = probe(o1) { self.result["copy_out"] = "\(i.vcodec) \(i.width)x\(i.height) \(i.acodec) \(i.duration)"; self.result["copy_duration"] = i.duration }
                if let i = probe(o2) { self.result["exact_out"] = "\(i.vcodec) \(i.width)x\(i.height) \(i.acodec) \(i.duration)"; self.result["exact_duration"] = i.duration }
                self.result["expected_copy_duration"] = same.reduce(0) { $0 + $1.duration }
                self.result["expected_exact_duration"] = mixed.reduce(0) { $0 + $1.duration }
                self.finish()
            }
        }
    }
}
