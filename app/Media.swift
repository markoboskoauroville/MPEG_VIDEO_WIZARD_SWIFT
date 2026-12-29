import Foundation

struct MediaInfo: Codable {
    var duration: Double = 0
    /// The time stamp of the file's first frame. DVD and TV files rarely start at zero.
    var start: Double = 0
    var vcodec: String = ""
    var acodec: String = ""
    var width: Int = 0
    var height: Int = 0
    var sarNum: Int = 1
    var sarDen: Int = 1
    var fps: Double = 25
    var hasVideo: Bool { !vcodec.isEmpty }
    var hasAudio: Bool { !acodec.isEmpty }
    var displayWidth: Int { sarDen > 0 ? Int((Double(width) * Double(sarNum) / Double(sarDen)).rounded()) : width }
}

struct Segment: Codable {
    var path: String
    var inT: Double
    var outT: Double
    var info: MediaInfo
    var duration: Double { max(0, outT - inT) }
    var name: String { URL(fileURLWithPath: path).lastPathComponent }
}

func runTool(_ name: String, _ args: [String]) -> (Int32, Data, String) {
    let p = Process()
    p.executableURL = tool(name)
    p.arguments = args
    let out = Pipe(), err = Pipe()
    p.standardOutput = out; p.standardError = err
    do { try p.run() } catch { return (-1, Data(), "\(error)") }
    var errData = Data()
    let g = DispatchGroup()
    g.enter()
    DispatchQueue.global().async { errData = err.fileHandleForReading.readDataToEndOfFile(); g.leave() }
    let data = out.fileHandleForReading.readDataToEndOfFile()
    g.wait()
    p.waitUntilExit()
    return (p.terminationStatus, data, String(decoding: errData, as: UTF8.self))
}

func ratio(_ s: String?, sep: Character) -> (Double, Double)? {
    guard let s = s else { return nil }
    let p = s.split(separator: sep)
    guard p.count == 2, let a = Double(p[0]), let b = Double(p[1]), b != 0 else { return nil }
    return (a, b)
}

func probe(_ url: URL) -> MediaInfo? {
    let (code, data, _) = runTool("ffprobe", ["-v", "error", "-analyzeduration", "20M", "-probesize", "50M",
        "-show_entries", "format=duration,start_time:stream=codec_type,codec_name,width,height,sample_aspect_ratio,r_frame_rate,avg_frame_rate,duration",
        "-of", "json", url.path])
    guard code == 0, let j = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else { return nil }
    var info = MediaInfo()
    if let f = j["format"] as? [String: Any], let d = f["duration"] as? String { info.duration = Double(d) ?? 0 }
    if let f = j["format"] as? [String: Any], let st = f["start_time"] as? String { info.start = Double(st) ?? 0 }
    for s in (j["streams"] as? [[String: Any]]) ?? [] {
        let type = s["codec_type"] as? String ?? ""
        let codec = s["codec_name"] as? String ?? ""
        if type == "video", info.vcodec.isEmpty, codec != "mjpeg", codec != "png", codec != "dvd_nav_packet" {
            info.vcodec = codec
            info.width = s["width"] as? Int ?? 0
            info.height = s["height"] as? Int ?? 0
            if let r = ratio(s["sample_aspect_ratio"] as? String, sep: ":"), r.0 > 0 { info.sarNum = Int(r.0); info.sarDen = Int(r.1) }
            if let r = ratio(s["avg_frame_rate"] as? String, sep: "/"), r.0 > 0 { info.fps = r.0 / r.1 }
            else if let r = ratio(s["r_frame_rate"] as? String, sep: "/"), r.0 > 0 { info.fps = r.0 / r.1 }
            if info.fps > 61 || info.fps < 1 { info.fps = 25 }
            if info.duration <= 0, let d = s["duration"] as? String { info.duration = Double(d) ?? 0 }
        } else if type == "audio", info.acodec.isEmpty {
            info.acodec = codec
        }
    }
    guard info.duration > 0, info.hasVideo || info.hasAudio else { return nil }
    return info
}

/// The film files of a DVD folder: VTS_xx_1.VOB and up, in order. Menus (VTS_xx_0.VOB, VIDEO_TS.VOB) are left out.
func dvdFiles(in folder: URL) -> [URL] {
    let fm = FileManager.default
    var dir = folder
    let sub = folder.appendingPathComponent("VIDEO_TS")
    if fm.fileExists(atPath: sub.path) { dir = sub }
    let all = (try? fm.contentsOfDirectory(at: dir, includingPropertiesForKeys: nil)) ?? []
    return all.filter { u in
        let n = u.lastPathComponent.uppercased()
        return n.hasPrefix("VTS_") && n.hasSuffix(".VOB") && !n.hasSuffix("_0.VOB")
    }.sorted { $0.lastPathComponent.uppercased() < $1.lastPathComponent.uppercased() }
}
