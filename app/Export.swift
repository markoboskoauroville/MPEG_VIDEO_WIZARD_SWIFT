import Foundation

enum ExportMode { case copy, exact }

/// Writes the timeline as one file with ffmpeg.
/// copy:  the picture and sound are copied, not compressed again. Fast, no loss. Each cut starts on the key frame
///        at or before the chosen frame. All clips must have the same kind of picture.
/// exact: everything is compressed again into H.264 MP4. Slower, cuts are exact, any mix of clips.
final class Exporter {
    let segments: [Segment]
    let mode: ExportMode
    let output: URL
    private var process: Process?
    private var cancelled = false
    private let work: URL
    var log = ""

    init(segments: [Segment], mode: ExportMode, output: URL) {
        self.segments = segments; self.mode = mode; self.output = output
        work = FileManager.default.temporaryDirectory.appendingPathComponent("framecut-export-\(UUID().uuidString)")
    }

    static func copyProblem(_ segs: [Segment]) -> String? {
        guard let f = segs.first else { return "The timeline is empty." }
        for s in segs where s.info.vcodec != f.info.vcodec || s.info.width != f.info.width || s.info.height != f.info.height {
            return "Copy without re-encoding needs all clips to have the same picture format. \"\(s.name)\" is \(s.info.vcodec) \(s.info.width)×\(s.info.height), the first clip is \(f.info.vcodec) \(f.info.width)×\(f.info.height). Use the exact export instead."
        }
        return nil
    }
    static func suggestedExtension(_ segs: [Segment], _ mode: ExportMode) -> String {
        if mode == .exact { return "mp4" }
        let v = segs.first?.info.vcodec ?? ""
        return (v == "mpeg2video" || v == "mpeg1video") ? "mpg" : "mp4"
    }

    func cancel() { cancelled = true; process?.terminate() }

    /// Runs on a background queue. progress is 0...1. Returns nil on success, or what went wrong.
    func run(progress: @escaping (Double) -> Void) -> String? {
        try? FileManager.default.createDirectory(at: work, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: work) }
        let total = max(0.001, segments.reduce(0) { $0 + $1.duration })
        switch mode {
        case .copy:
            var done = 0.0
            var list = ""
            for (i, s) in segments.enumerated() {
                let part = work.appendingPathComponent("part\(i).ts")
                var a = ["-y", "-hide_banner", "-nostats", "-progress", "pipe:1", "-fflags", "+genpts",
                         "-ss", String(format: "%.4f", s.inT), "-i", s.path, "-t", String(format: "%.4f", s.duration),
                         "-map", "0:v:0?", "-map", "0:a:0?", "-c:v", "copy"]
                a += s.info.acodec.hasPrefix("pcm") ? ["-c:a", "ac3", "-b:a", "384k"] : ["-c:a", "copy"]
                a += ["-avoid_negative_ts", "make_zero", "-f", "mpegts", part.path]
                let base = done
                if let e = ffmpeg(a, { t in progress(min(1, (base + t) / total) * 0.9) }) { return e }
                done += s.duration
                list += "file '\(part.path.replacingOccurrences(of: "'", with: "'\\''"))'\n"
            }
            let listFile = work.appendingPathComponent("list.txt")
            try? list.write(to: listFile, atomically: true, encoding: .utf8)
            var a = ["-y", "-hide_banner", "-nostats", "-progress", "pipe:1", "-fflags", "+genpts",
                     "-f", "concat", "-safe", "0", "-i", listFile.path, "-map", "0", "-c", "copy"]
            let ext = output.pathExtension.lowercased()
            if ext == "mpg" || ext == "mpeg" || ext == "vob" { a += ["-f", "vob"] }
            if ext == "mp4" || ext == "mov" || ext == "m4v" { a += ["-movflags", "+faststart"] }
            a.append(output.path)
            if let e = ffmpeg(a, { t in progress(0.9 + 0.1 * min(1, t / total)) }) { return e }
        case .exact:
            guard let f = segments.first(where: { $0.info.hasVideo }) else { return "No clip with a picture." }
            let w = max(2, f.info.displayWidth) & ~1, h = max(2, f.info.height) & ~1
            let fps = String(format: "%.3f", f.info.fps)
            var a = ["-y", "-hide_banner", "-nostats", "-progress", "pipe:1"]
            var filter = "", pads = "", n = 0
            for (i, s) in segments.enumerated() {
                guard s.info.hasVideo else { continue }
                let d = String(format: "%.4f", s.duration)
                a += ["-ss", String(format: "%.4f", s.inT), "-t", d, "-i", s.path]
                let vi = n; n += 1
                filter += "[\(vi):v:0]yadif=deint=1,scale='trunc(iw*if(gt(sar,0),sar,1)/2)*2':ih,setsar=1," +
                          "scale=\(w):\(h):force_original_aspect_ratio=decrease,pad=\(w):\(h):(ow-iw)/2:(oh-ih)/2," +
                          "setsar=1,fps=\(fps),format=yuv420p,setpts=PTS-STARTPTS[v\(i)];"
                if s.info.hasAudio {
                    filter += "[\(vi):a:0]aresample=48000,aformat=sample_fmts=fltp:channel_layouts=stereo,asetpts=PTS-STARTPTS[a\(i)];"
                } else {
                    a += ["-f", "lavfi", "-t", d, "-i", "anullsrc=r=48000:cl=stereo"]
                    filter += "[\(n):a:0]aformat=sample_fmts=fltp:channel_layouts=stereo[a\(i)];"
                    n += 1
                }
                pads += "[v\(i)][a\(i)]"
            }
            let count = segments.filter { $0.info.hasVideo }.count
            filter += "\(pads)concat=n=\(count):v=1:a=1[v][a]"
            let rate = (w * h > 1280 * 720) ? "12M" : (w * h > 720 * 576 ? "8M" : "5M")
            a += ["-filter_complex", filter, "-map", "[v]", "-map", "[a]",
                  "-c:v", "h264_videotoolbox", "-allow_sw", "1", "-b:v", rate, "-c:a", "aac", "-b:a", "192k",
                  "-movflags", "+faststart", output.path]
            if let e = ffmpeg(a, { t in progress(min(1, t / total)) }) { return e }
        }
        progress(1)
        return nil
    }

    private func ffmpeg(_ args: [String], _ time: @escaping (Double) -> Void) -> String? {
        if cancelled { return "Stopped." }
        let p = Process()
        p.executableURL = tool("ffmpeg")
        p.arguments = args
        let out = Pipe(), err = Pipe()
        p.standardOutput = out; p.standardError = err
        var errText = ""
        let g = DispatchGroup()
        g.enter()
        DispatchQueue.global().async {
            errText = String(decoding: err.fileHandleForReading.readDataToEndOfFile(), as: UTF8.self); g.leave()
        }
        out.fileHandleForReading.readabilityHandler = { h in
            let s = String(decoding: h.availableData, as: UTF8.self)
            for line in s.split(separator: "\n") where line.hasPrefix("out_time_us=") || line.hasPrefix("out_time_ms=") {
                if let v = Double(line.split(separator: "=")[1]) { time(v / 1_000_000) }
            }
        }
        do { try p.run() } catch { return "ffmpeg could not start: \(error.localizedDescription)" }
        process = p
        p.waitUntilExit()
        out.fileHandleForReading.readabilityHandler = nil
        g.wait()
        log += "ffmpeg " + args.joined(separator: " ") + "\n" + errText + "\n"
        if cancelled { return "Stopped." }
        if p.terminationStatus != 0 {
            let tail = errText.split(separator: "\n").suffix(6).joined(separator: "\n")
            return "ffmpeg failed (\(p.terminationStatus)):\n\(tail)"
        }
        return nil
    }
}
