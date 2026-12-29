using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace FrameCut
{
    static class Program
    {
        [STAThread]
        static void Main(string[] args)
        {
            Application.SetHighDpiMode(HighDpiMode.PerMonitorV2);
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            int si = Array.IndexOf(args, "--smoke");
            var form = new MainForm(si >= 0);
            if (si >= 0 && si + 1 < args.Length)
            {
                double hold = 0; int hi = Array.IndexOf(args, "--hold");
                if (hi >= 0 && hi + 1 < args.Length) double.TryParse(args[hi + 1], out hold);
                form.Shown += async (s, e) => { try { await new Smoke(form, args[si + 1], hold).Run(); } catch (Exception ex) { File.WriteAllText(Path.Combine(args[si + 1], "result.json"), JsonSerializer.Serialize(new { error = ex.ToString() })); Environment.Exit(1); } };
            }
            else
            {
                var files = args.Where(a => File.Exists(a) || Directory.Exists(a)).ToList();
                if (files.Count > 0) form.Shown += (s, e) => form.AddFiles(files);
            }
            Application.Run(form);
        }
    }

    /// Self-test run by the GitHub build: --smoke <dir> with a.mpg and b.mp4 in <dir>. Writes <dir>/result.json.
    sealed class Smoke
    {
        readonly MainForm c; readonly string dir; readonly double hold;
        readonly Dictionary<string, object> r = new Dictionary<string, object>();
        public Smoke(MainForm f, string d, double h) { c = f; dir = d; hold = h; }

        async Task<bool> Wait(double seconds, Func<bool> cond)
        {
            var end = DateTime.Now.AddSeconds(seconds);
            while (DateTime.Now < end) { if (cond()) return true; await Task.Delay(100); }
            return cond();
        }
        async Task Finish()
        {
            File.WriteAllText(Path.Combine(dir, "result.json"), JsonSerializer.Serialize(r, new JsonSerializerOptions { WriteIndented = true }));
            await Task.Delay((int)(hold * 1000));
            Environment.Exit(0);
        }
        static string D(MediaInfo i) => $"{i.VCodec} {i.Width}x{i.Height} sar {i.SarNum}:{i.SarDen} {i.ACodec} {i.Duration}";

        public async Task Run()
        {
            r["version"] = MainForm.Version;
            string a = Path.Combine(dir, "a.mpg"), b = Path.Combine(dir, "b.mp4");
            var ia = Tools.Probe(a); var ib = Tools.Probe(b);
            if (ia == null || ib == null) { r["error"] = "probe failed"; await Finish(); return; }
            r["probe_a"] = D(ia); r["probe_b"] = D(ib);
            r["player_ok"] = c.Player.Ok; r["player_error"] = c.Player.Error;
            var sa = new Segment { Path = a, In = 0, Out = ia.Duration, Info = ia };
            var sb = new Segment { Path = b, In = 0, Out = ib.Duration, Info = ib };
            var cut = Tools.Removing(new List<Segment> { sa }, 2, 4);
            r["cut_pieces"] = cut.Count;
            var mixed = cut.Concat(new[] { sb }).ToList();
            c.SetSegmentsForTest(mixed);
            r["timeline_total"] = c.Total;
            r["first_frame"] = await Wait(20, () => c.Player.FramesRendered > 0 && c.Player.VideoW > 0);
            r["time_at_start"] = c.Player.Time; r["start_a"] = ia.Start;
            r["video_size"] = $"{c.Player.VideoW}x{c.Player.VideoH}";
            int n0 = c.Player.FramesRendered;
            c.Scrub(3.0, true);
            r["seek_ok"] = await Wait(10, () => c.Player.FramesRendered > n0 && Math.Abs(c.Player.Time - 3.0) < 0.2);
            r["seek_time"] = c.Player.Time;
            int n1 = c.Player.FramesRendered; double t1 = c.Player.Time;
            c.FrameForward();
            r["step_ok"] = await Wait(10, () => c.Player.FramesRendered > n1 && c.Player.Time > t1);
            r["step_delta"] = c.Player.Time - t1;
            c.ToggleFullScreen();
            r["fullscreen_open"] = c.FullWindow != null;
            c.Player.Play(); double t2 = c.Player.Time;
            r["play_ok"] = await Wait(10, () => c.Player.Time > t2 + 1.0);
            c.Player.Pause(); c.CloseFullScreen();
            c.Scrub(c.Total - 1.0, true);
            r["cross_file_seek_ok"] = await Wait(10, () => Math.Abs(c.Player.Time - (c.Total - 1.0)) < 0.2);
            string o1 = Path.Combine(dir, "out_copy.mpg"), o2 = Path.Combine(dir, "out_exact.mp4");
            var e1 = new Exporter(cut, ExportMode.Copy, o1); var e2 = new Exporter(mixed, ExportMode.Exact, o2);
            string r1 = await Task.Run(() => e1.Run(_ => { })); string r2 = await Task.Run(() => e2.Run(_ => { }));
            File.WriteAllText(Path.Combine(dir, "ffmpeg.log"), e1.Log + "\n=====\n" + e2.Log);
            r["copy_error"] = r1 ?? ""; r["exact_error"] = r2 ?? "";
            r["copy_problem_mixed"] = Exporter.CopyProblem(mixed) != null;
            var p1 = Tools.Probe(o1); var p2 = Tools.Probe(o2);
            if (p1 != null) { r["copy_out"] = D(p1); r["copy_duration"] = p1.Duration; }
            if (p2 != null) { r["exact_out"] = D(p2); r["exact_duration"] = p2.Duration; }
            r["expected_copy_duration"] = cut.Sum(s => s.Duration());
            r["expected_exact_duration"] = mixed.Sum(s => s.Duration());
            await Finish();
        }
    }
}
