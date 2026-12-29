using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Text.Json;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace FrameCut
{
    /// Shows the current frame, fitted, black around it.
    public sealed class VideoPanel : Control
    {
        Bitmap frame;
        public VideoPanel() { DoubleBuffered = true; BackColor = Color.Black; ResizeRedraw = true; }
        public void Show(Bitmap b) { frame = b; Invalidate(); }
        protected override void OnPaint(PaintEventArgs e)
        {
            e.Graphics.Clear(Color.Black);
            var f = frame;
            if (f == null) return;
            try
            {
                double s = Math.Min((double)Width / f.Width, (double)Height / f.Height);
                int w = (int)(f.Width * s), h = (int)(f.Height * s);
                e.Graphics.InterpolationMode = System.Drawing.Drawing2D.InterpolationMode.Bilinear;
                e.Graphics.DrawImage(f, (Width - w) / 2, (Height - h) / 2, w, h);
            }
            catch { }
        }
    }

    /// The timeline: clips in a row, the playhead, and the marked range.
    public sealed class TimelinePanel : Control
    {
        public MainForm C;
        const int RulerH = 20, Pad = 8;
        public TimelinePanel() { DoubleBuffered = true; ResizeRedraw = true; AllowDrop = true; }
        double Total => Math.Max(C.Total, 0.001);
        float X(double t) => Pad + (float)(t / Total) * (Width - 2 * Pad);
        double T(int x) => Math.Min(Total, Math.Max(0, (double)(x - Pad) / Math.Max(1, Width - 2 * Pad) * Total));

        protected override void OnPaint(PaintEventArgs e)
        {
            var g = e.Graphics;
            g.Clear(Color.FromArgb(33, 33, 33));
            using var small = new Font("Consolas", 8f); using var name = new Font("Segoe UI", 8.5f, FontStyle.Bold);
            using var grey = new SolidBrush(Color.FromArgb(190, 190, 190));
            if (C.Segments.Count == 0)
            {
                using var big = new Font("Segoe UI", 10f);
                g.DrawString("Drop video files or a DVD folder here, or use File ▸ Add Video Files…", big, grey, Pad + 4, Height / 2 - 10);
                return;
            }
            double[] steps = { 1, 2, 5, 10, 30, 60, 120, 300, 600, 1800, 3600 };
            double step = steps.FirstOrDefault(s => s / Total * Width > 70); if (step == 0) step = 7200;
            for (double t = 0; t <= Total; t += step)
            {
                g.FillRectangle(Brushes.Gray, X(t), RulerH - 5, 1, 5);
                string tx = Tools.TimeText(t); g.DrawString(tx.Substring(0, tx.Length - 4), small, grey, X(t) + 2, 3);
            }
            int trackY = RulerH + 4, trackH = Height - RulerH - 12; double start = 0;
            for (int i = 0; i < C.Segments.Count; i++)
            {
                var s = C.Segments[i];
                var r = new RectangleF(X(start), trackY, Math.Max(2, X(start + s.Duration()) - X(start) - 1), trackH);
                var col = i % 2 == 0 ? Color.FromArgb(51, 97, 158) : Color.FromArgb(61, 117, 143);
                if (i == C.Selected) col = ControlPaint.Light(col, 0.5f);
                using (var b = new SolidBrush(col)) g.FillRectangle(b, r);
                if (i == C.Selected) g.DrawRectangle(Pens.White, r.X, r.Y, r.Width - 1, r.Height - 1);
                if (r.Width > 40)
                {
                    var clip = g.Clip; g.SetClip(RectangleF.Inflate(r, -4, -2));
                    g.DrawString(s.Name(), name, Brushes.White, r.X + 4, r.Y + 3);
                    g.DrawString(Tools.TimeText(s.Duration()), small, grey, r.X + 4, r.Y + 20);
                    g.Clip = clip;
                }
                start += s.Duration();
            }
            if (C.MarkIn.HasValue && C.MarkOut.HasValue && C.MarkOut > C.MarkIn)
                using (var b = new SolidBrush(Color.FromArgb(90, 255, 77, 51))) g.FillRectangle(b, X(C.MarkIn.Value), RulerH, X(C.MarkOut.Value) - X(C.MarkIn.Value), Height - RulerH);
            foreach (var (m, label) in new[] { (C.MarkIn, "I"), (C.MarkOut, "O") })
                if (m.HasValue) { g.FillRectangle(Brushes.Orange, X(m.Value), RulerH, 1.5f, Height - RulerH); g.DrawString(label, name, Brushes.Orange, X(m.Value) + 2, Height - 16); }
            g.FillRectangle(Brushes.White, X(C.Position) - 0.75f, 0, 1.5f, Height);
        }
        protected override void OnMouseDown(MouseEventArgs e) { if (C.Segments.Count == 0) return; C.SelectAt(T(e.X)); C.Scrub(T(e.X), false); }
        protected override void OnMouseMove(MouseEventArgs e) { if (e.Button == MouseButtons.Left && C.Segments.Count > 0) C.Scrub(T(e.X), false); }
        protected override void OnMouseUp(MouseEventArgs e) { if (C.Segments.Count > 0) C.Scrub(T(e.X), true); }
        protected override void OnDragEnter(DragEventArgs e) { if (e.Data.GetDataPresent(DataFormats.FileDrop)) e.Effect = DragDropEffects.Copy; }
        protected override void OnDragDrop(DragEventArgs e) { if (e.Data.GetData(DataFormats.FileDrop) is string[] f) C.AddFiles(f); }
    }

    public sealed class MainForm : Form
    {
        public const string AppName = "Frame Cut (Mantra)";
        public static int Version => typeof(MainForm).Assembly.GetName().Version.Major;

        public readonly Player Player;
        readonly VideoPanel monitor = new VideoPanel { Dock = DockStyle.Fill };
        readonly TimelinePanel timeline = new TimelinePanel { Dock = DockStyle.Bottom, Height = 120 };
        readonly Label timeLabel = new Label { AutoSize = true, Font = new Font("Consolas", 10f, FontStyle.Bold), Margin = new Padding(8, 6, 16, 4) };
        readonly Label statusLabel = new Label { AutoSize = true, ForeColor = SystemColors.GrayText, Margin = new Padding(0, 7, 0, 4) };
        Button playButton, fullButton;
        public Form FullWindow; VideoPanel fullView; Bitmap lastFrame;

        public List<Segment> Segments = new List<Segment>();
        public int Selected = -1;
        public double? MarkIn, MarkOut;
        public double Position;
        readonly List<List<Segment>> undo = new List<List<Segment>>(), redo = new List<List<Segment>>();
        readonly string edl = Path.Combine(Path.GetTempPath(), $"framecut-{Environment.ProcessId}.edl");
        public double Total => Segments.Sum(s => s.Duration());

        public MainForm(bool silent)
        {
            Text = $"{AppName} v{Version}";
            ClientSize = new Size(1100, 760); MinimumSize = new Size(760, 480); StartPosition = FormStartPosition.CenterScreen;
            KeyPreview = true;
            Player = new Player(silent);
            Player.Wake = () => { try { if (IsHandleCreated) BeginInvoke((Action)Player.Drain); } catch { } };
            Player.OnFrame = bmp => { try { BeginInvoke((Action)(() => ShowFrame(bmp))); } catch { bmp.Dispose(); } };
            Player.OnTime = t => { Position = t; RefreshTime(); timeline.Invalidate(); };
            Player.OnPause = p => { if (playButton != null) playButton.Text = p ? "▶ Play" : "❚❚ Pause"; };

            var bar = new FlowLayoutPanel { Dock = DockStyle.Bottom, AutoSize = true, WrapContents = true, Padding = new Padding(6, 4, 6, 0) };
            var tips = new ToolTip();
            Button B(string text, Action act, string tip)
            {
                var b = new Button { Text = text, AutoSize = true, TabStop = false, Margin = new Padding(2) };
                b.Click += (s, e) => { act(); ActiveControl = null; };
                tips.SetToolTip(b, tip); bar.Controls.Add(b); return b;
            }
            B("Add Files", OpenFiles, "Add video files to the end of the timeline (Ctrl+O)");
            B("Add DVD", OpenDvd, "Add the film files of a DVD folder (Ctrl+D)");
            B("◀ Frame", FrameBack, "One frame back (←)");
            playButton = B("▶ Play", PlayPause, "Play or pause (Space)");
            B("Frame ▶", FrameForward, "One frame forward (→)");
            B("Mark In", DoMarkIn, "Start of the range to cut out (I)");
            B("Mark Out", DoMarkOut, "End of the range to cut out (O)");
            B("Cut Out", CutRange, "Remove the marked range (X)");
            B("Split", Split, "Split the clip at the playhead (S)");
            B("Delete Clip", DeleteSelected, "Remove the selected clip (Delete)");
            B("Undo", Undo, "Undo (Ctrl+Z)");
            fullButton = B("Second Screen", ToggleFullScreen, "Full screen playback on the second screen, or on this one if there is no second (F)");
            B("Export", Export, "Write the timeline as one file (Ctrl+E)");
            var info = new FlowLayoutPanel { Dock = DockStyle.Bottom, AutoSize = true, WrapContents = false };
            info.Controls.Add(timeLabel); info.Controls.Add(statusLabel);

            var menu = new MenuStrip();
            ToolStripMenuItem M(string t, params ToolStripItem[] items) { var m = new ToolStripMenuItem(t); m.DropDownItems.AddRange(items); return m; }
            ToolStripMenuItem I(string t, Action a, Keys k = Keys.None) { var i = new ToolStripMenuItem(t, null, (s, e) => a()); if (k != Keys.None) i.ShortcutKeys = k; return i; }
            menu.Items.Add(M("File", I("Add Video Files…", OpenFiles, Keys.Control | Keys.O), I("Add DVD Folder…", OpenDvd, Keys.Control | Keys.D), new ToolStripSeparator(),
                I("Open Project…", OpenProject, Keys.Control | Keys.Shift | Keys.O), I("Save Project…", SaveProject, Keys.Control | Keys.S), new ToolStripSeparator(),
                I("Export as One File…", Export, Keys.Control | Keys.E), new ToolStripSeparator(), I("Exit", Close)));
            menu.Items.Add(M("Edit", I("Undo", Undo, Keys.Control | Keys.Z), I("Redo", Redo, Keys.Control | Keys.Shift | Keys.Z), new ToolStripSeparator(),
                I("Split at Playhead (S)", Split), I("Mark In (I)", DoMarkIn), I("Mark Out (O)", DoMarkOut), I("Cut Out Marked Range (X)", CutRange),
                I("Clear Marks", () => { MarkIn = MarkOut = null; timeline.Invalidate(); }), I("Delete Selected Clip (Delete)", DeleteSelected),
                I("Move Clip Left", () => MoveClip(-1), Keys.Control | Keys.Left), I("Move Clip Right", () => MoveClip(1), Keys.Control | Keys.Right)));
            menu.Items.Add(M("Play", I("Play / Pause (Space)", PlayPause), I("Full Screen on Second Screen (F)", ToggleFullScreen, Keys.Control | Keys.F)));
            menu.Items.Add(M("Help", I("About", About)));

            timeline.C = this;
            Controls.Add(monitor); Controls.Add(bar); Controls.Add(info); Controls.Add(timeline); Controls.Add(menu);
            MainMenuStrip = menu;
            monitor.Resize += (s, e) => UpdateRenderSize();
            // mpv only signals when its message queue goes from empty to filled, so a signal lost before the window
            // exists would never come again: read the queue on a timer as well.
            var pump = new Timer { Interval = 30 }; pump.Tick += (s, e) => Player.Drain(); pump.Start();
            Shown += (s, e) => { Player.Drain(); UpdateRenderSize(); RefreshTime(); if (!Player.Ok) Status("The player could not start: " + Player.Error); };
            FormClosed += (s, e) => { CloseFullScreen(); Player.Dispose(); try { File.Delete(edl); } catch { } };
        }

        void ShowFrame(Bitmap bmp)
        {
            var old = lastFrame; lastFrame = bmp;
            monitor.Show(bmp); fullView?.Show(bmp);
            monitor.Update(); fullView?.Update();
            old?.Dispose();
        }
        void UpdateRenderSize()
        {
            int w = monitor.Width, h = monitor.Height;
            if (fullView != null) { w = Math.Max(w, fullView.Width); h = Math.Max(h, fullView.Height); }
            Player.SetViewPixels(w, h);
        }
        public void Status(string s) => statusLabel.Text = s;
        void RefreshTime() => timeLabel.Text = $"{Tools.TimeText(Position)} / {Tools.TimeText(Total)}";

        protected override bool ProcessCmdKey(ref Message msg, Keys keyData) => HandleKey(keyData) || base.ProcessCmdKey(ref msg, keyData);
        public bool HandleKey(Keys k)
        {
            switch (k)
            {
                case Keys.Space: PlayPause(); return true;
                case Keys.Left: FrameBack(); return true;
                case Keys.Right: FrameForward(); return true;
                case Keys.Shift | Keys.Left: Scrub(Position - 1, true); return true;
                case Keys.Shift | Keys.Right: Scrub(Position + 1, true); return true;
                case Keys.Delete: case Keys.Back: DeleteSelected(); return true;
                case Keys.Escape: if (FullWindow != null) { CloseFullScreen(); return true; } return false;
                case Keys.Home: Scrub(0, true); return true;
                case Keys.End: Scrub(Total, true); return true;
                case Keys.I: DoMarkIn(); return true;
                case Keys.O: DoMarkOut(); return true;
                case Keys.X: CutRange(); return true;
                case Keys.S: Split(); return true;
                case Keys.F: ToggleFullScreen(); return true;
            }
            return false;
        }

        // ---- timeline model
        void Change(List<Segment> n, double? keep = null)
        {
            undo.Add(Segments); if (undo.Count > 200) undo.RemoveAt(0);
            redo.Clear(); Apply(n, keep ?? Position);
        }
        void Apply(List<Segment> n, double pos)
        {
            Segments = n.Where(s => s.Duration() > 0.001).ToList();
            if (Selected >= Segments.Count) Selected = -1;
            Position = Math.Min(Math.Max(0, pos), Math.Max(0, Total - 0.001));
            Reload(); RefreshTime(); timeline.Invalidate();
        }
        public void SetSegmentsForTest(List<Segment> s) => Apply(s, 0);
        void Reload()
        {
            if (Segments.Count == 0) { Player.Stop(); monitor.Show(null); fullView?.Show(null); return; }
            var sb = new StringBuilder("# mpv EDL v0\n");
            foreach (var s in Segments)
                sb.Append('%').Append(Encoding.UTF8.GetByteCount(s.Path)).Append('%').Append(s.Path).Append(',')
                  .Append((s.In + s.Info.Start).ToString("0.000000", System.Globalization.CultureInfo.InvariantCulture)).Append(',')
                  .Append(s.Duration().ToString("0.000000", System.Globalization.CultureInfo.InvariantCulture)).Append('\n');
            File.WriteAllText(edl, sb.ToString(), new UTF8Encoding(false));
            Player.Pause(); Player.Load(edl, Position);
        }
        (int, double) IndexAt(double t)
        {
            double start = 0;
            for (int i = 0; i < Segments.Count; i++)
            {
                if (t < start + Segments[i].Duration() || i == Segments.Count - 1) return (i, start);
                start += Segments[i].Duration();
            }
            return (-1, 0);
        }
        public void SelectAt(double t) { Selected = IndexAt(t).Item1; timeline.Invalidate(); }
        public void Scrub(double t, bool final)
        {
            if (Segments.Count == 0) return;
            Position = Math.Min(Math.Max(0, t), Total);
            Player.Seek(Position, final); RefreshTime(); timeline.Invalidate();
        }
        public void AddFiles(IEnumerable<string> paths)
        {
            var files = new List<string>();
            foreach (var p in paths) { if (Directory.Exists(p)) files.AddRange(Tools.DvdFiles(p)); else files.Add(p); }
            if (files.Count == 0) { Status("No video files found there."); return; }
            Status($"Reading {files.Count} file(s)…");
            Task.Run(() =>
            {
                var n = new List<Segment>(); var bad = new List<string>();
                foreach (var f in files)
                {
                    var i = Tools.Probe(f);
                    if (i != null && i.HasVideo()) n.Add(new Segment { Path = f, In = 0, Out = i.Duration, Info = i }); else bad.Add(Path.GetFileName(f));
                }
                BeginInvoke((Action)(() =>
                {
                    if (n.Count > 0) Change(Segments.Concat(n).ToList());
                    Status(bad.Count == 0 ? $"Added {n.Count} clip(s)." : $"Added {n.Count}. Could not read: {string.Join(", ", bad)}");
                }));
            });
        }

        // ---- actions
        void About() => MessageBox.Show(this, "Cut, join and play MPEG, VOB, TS and MP4 video.\n\nPlayback uses mpv, export uses FFmpeg. Both are free software under the GNU GPL; their licences are in the licenses folder next to the program.", $"{AppName} v{Version}");
        void OpenFiles()
        {
            using var d = new OpenFileDialog { Multiselect = true, Title = "Choose video files (MPEG, VOB, TS, MP4…)", Filter = "Video|*.mpg;*.mpeg;*.vob;*.ts;*.m2ts;*.mts;*.mp4;*.m4v;*.mov;*.mkv;*.avi;*.m2v|All files|*.*" };
            if (d.ShowDialog(this) == DialogResult.OK) AddFiles(d.FileNames);
        }
        void OpenDvd()
        {
            using var d = new FolderBrowserDialog { Description = "Choose the DVD or its VIDEO_TS folder", UseDescriptionForTitle = true };
            if (d.ShowDialog(this) == DialogResult.OK) AddFiles(new[] { d.SelectedPath });
        }
        void PlayPause()
        {
            if (Segments.Count == 0) return;
            if (Player.Paused && Position >= Total - 0.05) Player.Seek(0, true);
            Player.Toggle();
        }
        public void FrameForward() { Player.Pause(); Player.StepForward(); }
        void FrameBack() { Player.Pause(); Player.StepBack(); }
        void DoMarkIn() { MarkIn = Position; if (MarkOut <= Position) MarkOut = null; timeline.Invalidate(); }
        void DoMarkOut() { MarkOut = Position; if (MarkIn >= Position) MarkIn = null; timeline.Invalidate(); }
        void CutRange()
        {
            if (!(MarkIn.HasValue && MarkOut.HasValue && MarkOut > MarkIn)) { Status("Set Mark In (I) and Mark Out (O) first."); return; }
            double a = MarkIn.Value, b = MarkOut.Value; MarkIn = MarkOut = null;
            Change(Tools.Removing(Segments, a, b), a); Status($"Cut out {Tools.TimeText(b - a)}.");
        }
        void Split()
        {
            var (i, start) = IndexAt(Position); if (i < 0) return;
            var s = Segments[i]; double off = Position - start;
            if (off <= 0.02 || off >= s.Duration() - 0.02) { Status("The playhead is at the edge of a clip."); return; }
            var l = s.Clone(); var r = s.Clone(); l.Out = s.In + off; r.In = s.In + off;
            var n = Segments.ToList(); n[i] = l; n.Insert(i + 1, r);
            Change(n); Selected = i + 1; timeline.Invalidate();
        }
        void DeleteSelected()
        {
            if (Selected < 0 || Selected >= Segments.Count) { Status("Click a clip first."); return; }
            double start = Segments.Take(Selected).Sum(s => s.Duration());
            var n = Segments.ToList(); n.RemoveAt(Selected); Selected = -1; Change(n, start);
        }
        void MoveClip(int d)
        {
            int i = Selected; if (i < 0 || i + d < 0 || i + d >= Segments.Count) return;
            var n = Segments.ToList(); (n[i], n[i + d]) = (n[i + d], n[i]); Selected = i + d; Change(n);
        }
        void Undo() { if (undo.Count == 0) return; var l = undo[undo.Count - 1]; undo.RemoveAt(undo.Count - 1); redo.Add(Segments); Selected = -1; Apply(l, Position); }
        void Redo() { if (redo.Count == 0) return; var l = redo[redo.Count - 1]; redo.RemoveAt(redo.Count - 1); undo.Add(Segments); Selected = -1; Apply(l, Position); }

        void SaveProject()
        {
            using var d = new SaveFileDialog { FileName = "Timeline.framecut", Filter = "Frame Cut project|*.framecut" };
            if (d.ShowDialog(this) != DialogResult.OK) return;
            try { File.WriteAllText(d.FileName, JsonSerializer.Serialize(Segments)); Status("Saved " + Path.GetFileName(d.FileName) + "."); }
            catch (Exception e) { Status("Could not save: " + e.Message); }
        }
        void OpenProject()
        {
            using var d = new OpenFileDialog { Filter = "Frame Cut project|*.framecut|All files|*.*" };
            if (d.ShowDialog(this) != DialogResult.OK) return;
            try
            {
                var s = JsonSerializer.Deserialize<List<Segment>>(File.ReadAllText(d.FileName));
                var missing = s.Where(x => !File.Exists(x.Path)).Select(x => x.Name()).Distinct().ToList();
                Change(s.Where(x => File.Exists(x.Path)).ToList(), 0);
                Status(missing.Count == 0 ? "Opened " + Path.GetFileName(d.FileName) + "." : "Opened. Missing files left out: " + string.Join(", ", missing));
            }
            catch { Status("That is not a Frame Cut project."); }
        }

        // ---- second screen
        public void ToggleFullScreen() { if (FullWindow == null) OpenFullScreen(); else CloseFullScreen(); }
        void OpenFullScreen()
        {
            var mine = Screen.FromControl(this);
            var screen = Screen.AllScreens.FirstOrDefault(s => !s.Equals(mine)) ?? mine;
            fullView = new VideoPanel { Dock = DockStyle.Fill };
            FullWindow = new Form { FormBorderStyle = FormBorderStyle.None, StartPosition = FormStartPosition.Manual, Bounds = screen.Bounds, BackColor = Color.Black, TopMost = true, ShowInTaskbar = false, KeyPreview = true };
            FullWindow.Controls.Add(fullView);
            FullWindow.KeyDown += (s, e) => { if (HandleKey(e.KeyData)) e.Handled = true; };
            fullView.DoubleClick += (s, e) => CloseFullScreen();
            FullWindow.Show(this); FullWindow.Bounds = screen.Bounds;
            fullView.Show(lastFrame);
            fullButton.Text = "Close Second Screen";
            UpdateRenderSize();
            if (!screen.Equals(mine)) Activate();
            Status(Screen.AllScreens.Length > 1 ? "Full screen on the second screen. Esc or F closes it." : "Only one screen found: full screen here. Esc or F closes it.");
        }
        public void CloseFullScreen()
        {
            if (FullWindow == null) return;
            var w = FullWindow; FullWindow = null; fullView = null;
            w.Close(); w.Dispose();
            if (fullButton != null) fullButton.Text = "Second Screen";
            if (!IsDisposed) { UpdateRenderSize(); Activate(); }
        }

        // ---- export
        void Export()
        {
            if (Segments.Count == 0) { Status("The timeline is empty."); return; }
            Player.Pause();
            string problem = Exporter.CopyProblem(Segments);
            string text = "Copy (fast, no quality loss): the picture and sound are copied as they are. Each cut starts on the key frame at or before the frame you chose, so a kept part can begin up to about half a second earlier.\n\n" +
                          "Exact (re-encode to MP4): every cut is exactly on the frame you chose and clips of different formats can be mixed. Slower, and the picture is compressed again.\n\n";
            ExportMode mode;
            if (problem == null)
            {
                var r = MessageBox.Show(this, text + "Yes = Copy.   No = Exact.", "Export the timeline as one file", MessageBoxButtons.YesNoCancel, MessageBoxIcon.Question);
                if (r == DialogResult.Cancel) return;
                mode = r == DialogResult.Yes ? ExportMode.Copy : ExportMode.Exact;
            }
            else
            {
                if (MessageBox.Show(this, text + "Copy is not possible here: " + problem + "\n\nOK = Exact.", "Export the timeline as one file", MessageBoxButtons.OKCancel) != DialogResult.OK) return;
                mode = ExportMode.Exact;
            }
            string ext = Exporter.SuggestedExtension(Segments, mode);
            using var d = new SaveFileDialog { FileName = "Export." + ext, Filter = $"Video (*.{ext})|*.{ext}|All files|*.*" };
            if (d.ShowDialog(this) != DialogResult.OK) return;
            string output = d.FileName;
            var ex = new Exporter(Segments.ToList(), mode, output);
            var dlg = new Form { Text = "Exporting " + Path.GetFileName(output), ClientSize = new Size(420, 90), FormBorderStyle = FormBorderStyle.FixedDialog, StartPosition = FormStartPosition.CenterParent, ControlBox = false };
            var bar = new ProgressBar { Bounds = new Rectangle(20, 15, 380, 22), Maximum = 1000 };
            var stop = new Button { Text = "Stop", Bounds = new Rectangle(320, 50, 80, 28) };
            stop.Click += (s, e) => ex.Cancel();
            dlg.Controls.Add(bar); dlg.Controls.Add(stop);
            var began = DateTime.Now; string err = null;
            dlg.Shown += (s, e) => Task.Run(() =>
            {
                err = ex.Run(p => { try { BeginInvoke((Action)(() => bar.Value = (int)(Math.Min(1, Math.Max(0, p)) * 1000))); } catch { } });
                BeginInvoke((Action)dlg.Close);
            });
            dlg.ShowDialog(this); dlg.Dispose();
            if (err != null)
            {
                if (err != "Stopped.") MessageBox.Show(this, err, "The export did not finish", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                Status("Export: " + err.Split('\n')[0]);
            }
            else
            {
                Status($"Exported {Path.GetFileName(output)} in {(DateTime.Now - began).TotalSeconds:0} s.");
                try { System.Diagnostics.Process.Start("explorer.exe", "/select,\"" + output + "\""); } catch { }
            }
        }
    }
}
