using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.Json;
using System.Threading;

namespace FrameCut
{
    public class MediaInfo
    {
        public double Duration { get; set; }
        /// The time stamp of the file's first frame. DVD and TV files rarely start at zero.
        public double Start { get; set; }
        public string VCodec { get; set; } = "";
        public string ACodec { get; set; } = "";
        public int Width { get; set; }
        public int Height { get; set; }
        public int SarNum { get; set; } = 1;
        public int SarDen { get; set; } = 1;
        public double Fps { get; set; } = 25;
        public bool HasVideo() => VCodec != "";
        public bool HasAudio() => ACodec != "";
        public int DisplayWidth() => SarDen > 0 ? (int)Math.Round((double)Width * SarNum / SarDen) : Width;
    }

    public class Segment
    {
        public string Path { get; set; }
        public double In { get; set; }
        public double Out { get; set; }
        public MediaInfo Info { get; set; }
        public double Duration() => Math.Max(0, Out - In);
        public string Name() => System.IO.Path.GetFileName(Path);
        public Segment Clone() => new Segment { Path = Path, In = In, Out = Out, Info = Info };
    }

    public static class Tools
    {
        public static string Dir => AppContext.BaseDirectory;
        public static string Exe(string name) => System.IO.Path.Combine(Dir, name + ".exe");
        public static string N(double d) => d.ToString("0.0000", CultureInfo.InvariantCulture);

        public static string TimeText(double t)
        {
            t = Math.Max(0, t);
            int s = (int)t;
            return string.Format(CultureInfo.InvariantCulture, "{0}:{1:00}:{2:00}.{3:000}", s / 3600, s % 3600 / 60, s % 60, (int)((t - Math.Floor(t)) * 1000));
        }

        public static (int code, string output, string error) Run(string tool, IEnumerable<string> args)
        {
            var psi = new ProcessStartInfo(Exe(tool)) { RedirectStandardOutput = true, RedirectStandardError = true, UseShellExecute = false, CreateNoWindow = true, StandardOutputEncoding = Encoding.UTF8 };
            foreach (var a in args) psi.ArgumentList.Add(a);
            try
            {
                using var p = Process.Start(psi);
                string err = "";
                var t = new Thread(() => err = p.StandardError.ReadToEnd()); t.Start();
                string o = p.StandardOutput.ReadToEnd();
                p.WaitForExit(); t.Join();
                return (p.ExitCode, o, err);
            }
            catch (Exception e) { return (-1, "", e.Message); }
        }

        static bool Ratio(string s, char sep, out double a, out double b)
        {
            a = b = 0;
            if (s == null) return false;
            var p = s.Split(sep);
            return p.Length == 2 && double.TryParse(p[0], NumberStyles.Float, CultureInfo.InvariantCulture, out a)
                && double.TryParse(p[1], NumberStyles.Float, CultureInfo.InvariantCulture, out b) && b != 0;
        }
        static string Str(JsonElement e, string k) => e.TryGetProperty(k, out var v) && v.ValueKind == JsonValueKind.String ? v.GetString() : null;

        public static MediaInfo Probe(string path)
        {
            var (code, o, _) = Run("ffprobe", new[] { "-v", "error", "-analyzeduration", "20M", "-probesize", "50M", "-show_entries",
                "format=duration,start_time:stream=codec_type,codec_name,width,height,sample_aspect_ratio,r_frame_rate,avg_frame_rate,duration", "-of", "json", path });
            if (code != 0) return null;
            try
            {
                using var doc = JsonDocument.Parse(o);
                var info = new MediaInfo();
                if (doc.RootElement.TryGetProperty("format", out var f) && double.TryParse(Str(f, "duration"), NumberStyles.Float, CultureInfo.InvariantCulture, out var d)) info.Duration = d;
                if (doc.RootElement.TryGetProperty("format", out var f2) && double.TryParse(Str(f2, "start_time"), NumberStyles.Float, CultureInfo.InvariantCulture, out var st)) info.Start = st;
                if (doc.RootElement.TryGetProperty("streams", out var streams))
                    foreach (var s in streams.EnumerateArray())
                    {
                        string type = Str(s, "codec_type") ?? "", codec = Str(s, "codec_name") ?? "";
                        if (type == "video" && info.VCodec == "" && codec != "mjpeg" && codec != "png" && codec != "dvd_nav_packet")
                        {
                            info.VCodec = codec;
                            if (s.TryGetProperty("width", out var w)) info.Width = w.GetInt32();
                            if (s.TryGetProperty("height", out var h)) info.Height = h.GetInt32();
                            if (Ratio(Str(s, "sample_aspect_ratio"), ':', out var a, out var b) && a > 0) { info.SarNum = (int)a; info.SarDen = (int)b; }
                            if (Ratio(Str(s, "avg_frame_rate"), '/', out a, out b) && a > 0) info.Fps = a / b;
                            else if (Ratio(Str(s, "r_frame_rate"), '/', out a, out b) && a > 0) info.Fps = a / b;
                            if (info.Fps > 61 || info.Fps < 1) info.Fps = 25;
                            if (info.Duration <= 0 && double.TryParse(Str(s, "duration"), NumberStyles.Float, CultureInfo.InvariantCulture, out var sd)) info.Duration = sd;
                        }
                        else if (type == "audio" && info.ACodec == "") info.ACodec = codec;
                    }
                return info.Duration > 0 && (info.HasVideo() || info.HasAudio()) ? info : null;
            }
            catch { return null; }
        }

        /// The film files of a DVD folder: VTS_xx_1.VOB and up, in order. Menus are left out.
        public static List<string> DvdFiles(string folder)
        {
            string sub = System.IO.Path.Combine(folder, "VIDEO_TS");
            if (Directory.Exists(sub)) folder = sub;
            return Directory.GetFiles(folder).Where(p =>
            {
                string n = System.IO.Path.GetFileName(p).ToUpperInvariant();
                return n.StartsWith("VTS_") && n.EndsWith(".VOB") && !n.EndsWith("_0.VOB");
            }).OrderBy(p => System.IO.Path.GetFileName(p).ToUpperInvariant(), StringComparer.Ordinal).ToList();
        }

        public static List<Segment> Removing(List<Segment> segs, double a, double b)
        {
            var res = new List<Segment>(); double start = 0;
            foreach (var s in segs)
            {
                double end = start + s.Duration();
                if (b <= start || a >= end) res.Add(s);
                else
                {
                    if (a > start) { var l = s.Clone(); l.Out = s.In + (a - start); res.Add(l); }
                    if (b < end) { var r = s.Clone(); r.In = s.In + (b - start); res.Add(r); }
                }
                start = end;
            }
            return res.Where(x => x.Duration() > 0.001).ToList();
        }
    }

    public enum ExportMode { Copy, Exact }

    /// Writes the timeline as one file with ffmpeg. See the Mac app's Export.swift: the same two ways.
    public sealed class Exporter
    {
        readonly List<Segment> segs; readonly ExportMode mode; readonly string output; readonly string work;
        Process process; volatile bool cancelled;
        public string Log = "";
        public Exporter(List<Segment> s, ExportMode m, string o)
        {
            segs = s; mode = m; output = o;
            work = System.IO.Path.Combine(System.IO.Path.GetTempPath(), "framecut-export-" + Guid.NewGuid().ToString("N"));
        }

        public static string CopyProblem(List<Segment> s)
        {
            if (s.Count == 0) return "The timeline is empty.";
            var f = s[0];
            foreach (var x in s)
                if (x.Info.VCodec != f.Info.VCodec || x.Info.Width != f.Info.Width || x.Info.Height != f.Info.Height)
                    return $"Copy without re-encoding needs all clips to have the same picture format. \"{x.Name()}\" is {x.Info.VCodec} {x.Info.Width}×{x.Info.Height}, the first clip is {f.Info.VCodec} {f.Info.Width}×{f.Info.Height}. Use the exact export instead.";
            return null;
        }
        public static string SuggestedExtension(List<Segment> s, ExportMode m)
        {
            if (m == ExportMode.Exact) return "mp4";
            string v = s.Count > 0 ? s[0].Info.VCodec : "";
            return v == "mpeg2video" || v == "mpeg1video" ? "mpg" : "mp4";
        }
        public void Cancel() { cancelled = true; try { process?.Kill(); } catch { } }

        public string Run(Action<double> progress)
        {
            Directory.CreateDirectory(work);
            try
            {
                double total = Math.Max(0.001, segs.Sum(s => s.Duration()));
                string e;
                if (mode == ExportMode.Copy)
                {
                    double done = 0; var list = new StringBuilder();
                    for (int i = 0; i < segs.Count; i++)
                    {
                        var s = segs[i];
                        string part = System.IO.Path.Combine(work, $"part{i}.ts");
                        var a = new List<string> { "-y", "-hide_banner", "-nostats", "-progress", "pipe:1", "-fflags", "+genpts",
                            "-ss", Tools.N(s.In), "-i", s.Path, "-t", Tools.N(s.Duration()), "-map", "0:v:0?", "-map", "0:a:0?", "-c:v", "copy" };
                        a.AddRange(s.Info.ACodec.StartsWith("pcm") ? new[] { "-c:a", "ac3", "-b:a", "384k" } : new[] { "-c:a", "copy" });
                        a.AddRange(new[] { "-avoid_negative_ts", "make_zero", "-f", "mpegts", part });
                        double b = done;
                        if ((e = Ffmpeg(a, t => progress(Math.Min(1, (b + t) / total) * 0.9))) != null) return e;
                        done += s.Duration();
                        list.Append("file '").Append(part.Replace('\\', '/').Replace("'", "'\\''")).Append("'\n");
                    }
                    string listFile = System.IO.Path.Combine(work, "list.txt");
                    File.WriteAllText(listFile, list.ToString(), new UTF8Encoding(false));
                    var c = new List<string> { "-y", "-hide_banner", "-nostats", "-progress", "pipe:1", "-fflags", "+genpts",
                        "-f", "concat", "-safe", "0", "-i", listFile, "-map", "0", "-c", "copy" };
                    string ext = System.IO.Path.GetExtension(output).ToLowerInvariant();
                    if (ext == ".mpg" || ext == ".mpeg" || ext == ".vob") c.AddRange(new[] { "-f", "vob" });
                    if (ext == ".mp4" || ext == ".mov" || ext == ".m4v") c.AddRange(new[] { "-movflags", "+faststart" });
                    c.Add(output);
                    if ((e = Ffmpeg(c, t => progress(0.9 + 0.1 * Math.Min(1, t / total)))) != null) return e;
                }
                else
                {
                    var vs = segs.Where(s => s.Info.HasVideo()).ToList();
                    if (vs.Count == 0) return "No clip with a picture.";
                    var f = vs[0];
                    int w = Math.Max(2, f.Info.DisplayWidth()) & ~1, h = Math.Max(2, f.Info.Height) & ~1;
                    string fps = f.Info.Fps.ToString("0.000", CultureInfo.InvariantCulture);
                    var a = new List<string> { "-y", "-hide_banner", "-nostats", "-progress", "pipe:1" };
                    var filter = new StringBuilder(); var pads = new StringBuilder(); int n = 0;
                    for (int i = 0; i < vs.Count; i++)
                    {
                        var s = vs[i]; string d = Tools.N(s.Duration());
                        a.AddRange(new[] { "-ss", Tools.N(s.In), "-t", d, "-i", s.Path });
                        int vi = n++;
                        filter.Append($"[{vi}:v:0]yadif=deint=1,scale='trunc(iw*if(gt(sar,0),sar,1)/2)*2':ih,setsar=1,scale={w}:{h}:force_original_aspect_ratio=decrease,pad={w}:{h}:(ow-iw)/2:(oh-ih)/2,setsar=1,fps={fps},format=yuv420p,setpts=PTS-STARTPTS[v{i}];");
                        if (s.Info.HasAudio()) filter.Append($"[{vi}:a:0]aresample=48000,aformat=sample_fmts=fltp:channel_layouts=stereo,asetpts=PTS-STARTPTS[a{i}];");
                        else
                        {
                            a.AddRange(new[] { "-f", "lavfi", "-t", d, "-i", "anullsrc=r=48000:cl=stereo" });
                            filter.Append($"[{n}:a:0]aformat=sample_fmts=fltp:channel_layouts=stereo[a{i}];"); n++;
                        }
                        pads.Append($"[v{i}][a{i}]");
                    }
                    filter.Append($"{pads}concat=n={vs.Count}:v=1:a=1[v][a]");
                    a.AddRange(new[] { "-filter_complex", filter.ToString(), "-map", "[v]", "-map", "[a]", "-c:v", "libx264", "-preset", "veryfast", "-crf", "19",
                        "-c:a", "aac", "-b:a", "192k", "-movflags", "+faststart", output });
                    if ((e = Ffmpeg(a, t => progress(Math.Min(1, t / total)))) != null) return e;
                }
                progress(1);
                return null;
            }
            finally { try { Directory.Delete(work, true); } catch { } }
        }

        string Ffmpeg(List<string> args, Action<double> time)
        {
            if (cancelled) return "Stopped.";
            var psi = new ProcessStartInfo(Tools.Exe("ffmpeg")) { RedirectStandardOutput = true, RedirectStandardError = true, UseShellExecute = false, CreateNoWindow = true };
            foreach (var a in args) psi.ArgumentList.Add(a);
            string err = "";
            try
            {
                using var p = Process.Start(psi);
                process = p;
                var t = new Thread(() => err = p.StandardError.ReadToEnd()); t.Start();
                string line;
                while ((line = p.StandardOutput.ReadLine()) != null)
                    if ((line.StartsWith("out_time_us=") || line.StartsWith("out_time_ms=")) && double.TryParse(line.Substring(12), NumberStyles.Float, CultureInfo.InvariantCulture, out var v)) time(v / 1000000);
                p.WaitForExit(); t.Join();
                Log += "ffmpeg " + string.Join(" ", args) + "\n" + err + "\n";
                if (cancelled) return "Stopped.";
                if (p.ExitCode != 0) return $"ffmpeg failed ({p.ExitCode}):\n" + string.Join("\n", err.Split('\n').Where(l => l.Trim() != "").TakeLast(6));
                return null;
            }
            catch (Exception ex) { return "ffmpeg could not start: " + ex.Message; }
        }
    }
}
