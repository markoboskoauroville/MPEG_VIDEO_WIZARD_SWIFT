using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.Runtime.InteropServices;
using System.Text;
using System.Threading;

namespace FrameCut
{
    /// Plays the timeline with libmpv. Frames are drawn in software into a bitmap that several windows can show,
    /// so the small monitor and the full-screen second screen show the same frame.
    public sealed class Player : IDisposable
    {
        const string Lib = "libmpv-2.dll";
        [DllImport(Lib)] static extern IntPtr mpv_create();
        [DllImport(Lib)] static extern int mpv_initialize(IntPtr h);
        [DllImport(Lib)] static extern void mpv_terminate_destroy(IntPtr h);
        [DllImport(Lib)] static extern int mpv_set_option_string(IntPtr h, byte[] name, byte[] value);
        [DllImport(Lib)] static extern int mpv_set_property_string(IntPtr h, byte[] name, byte[] value);
        [DllImport(Lib)] static extern int mpv_command(IntPtr h, IntPtr[] args);
        [DllImport(Lib)] static extern int mpv_observe_property(IntPtr h, ulong userdata, byte[] name, int format);
        [DllImport(Lib)] static extern IntPtr mpv_wait_event(IntPtr h, double timeout);
        [DllImport(Lib)] static extern void mpv_set_wakeup_callback(IntPtr h, Callback cb, IntPtr d);
        [DllImport(Lib)] static extern int mpv_render_context_create(out IntPtr ctx, IntPtr h, RenderParam[] p);
        [DllImport(Lib)] static extern void mpv_render_context_set_update_callback(IntPtr ctx, Callback cb, IntPtr d);
        [DllImport(Lib)] static extern ulong mpv_render_context_update(IntPtr ctx);
        [DllImport(Lib)] static extern int mpv_render_context_render(IntPtr ctx, RenderParam[] p);
        [DllImport(Lib)] static extern void mpv_render_context_free(IntPtr ctx);

        [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate void Callback(IntPtr d);
        [StructLayout(LayoutKind.Sequential)] struct RenderParam { public int type; public IntPtr data; }
        [StructLayout(LayoutKind.Sequential)] struct MpvEvent { public int id; public int error; public ulong userdata; public IntPtr data; }
        [StructLayout(LayoutKind.Sequential)] struct EventProperty { public IntPtr name; public int format; public IntPtr data; }

        IntPtr mpv, rctx;
        readonly Callback wakeCb, updateCb;      // kept so the garbage collector does not free them
        readonly Thread renderThread;
        readonly AutoResetEvent renderSignal = new AutoResetEvent(false);
        readonly object sync = new object();
        volatile bool closing, force;
        int viewW = 640, viewH = 360, targetW = 640, targetH = 360;
        readonly IntPtr apiType = Marshal.StringToHGlobalAnsi("sw"), pixFormat = Marshal.StringToHGlobalAnsi("bgr0");

        public double Time { get; private set; }
        public bool Paused { get; private set; } = true;
        public int VideoW { get; private set; }
        public int VideoH { get; private set; }
        public int FramesRendered;
        public Action<Bitmap> OnFrame;
        public Action<double> OnTime;
        public Action<bool> OnPause;
        public Action Wake;                      // set by the window: runs Drain on the UI thread
        public bool Ok => mpv != IntPtr.Zero && rctx != IntPtr.Zero;
        public string Error = "";

        static byte[] Z(string s) => Encoding.UTF8.GetBytes(s + "\0");

        public Player(bool silent)
        {
            wakeCb = _ => { var w = Wake; if (w != null) w(); };
            updateCb = _ => renderSignal.Set();
            try
            {
                mpv = mpv_create();
                if (mpv == IntPtr.Zero) { Error = "mpv_create failed"; return; }
                var opts = new[] {
                    ("vo", "libmpv"), ("hwdec", "no"), ("keep-open", "always"), ("idle", "yes"), ("pause", "yes"),
                    ("hr-seek", "yes"), ("hr-seek-demuxer-offset", "1.5"), ("deinterlace", "auto"), ("video-timing-offset", "0"), ("osc", "no"),
                    ("input-default-bindings", "no"), ("terminal", "no"), ("audio-display", "no"), ("ytdl", "no"),
                    ("ao", silent ? "null" : "wasapi"), ("demuxer-lavf-analyzeduration", "10") };
                foreach (var (k, v) in opts) mpv_set_option_string(mpv, Z(k), Z(v));
                if (mpv_initialize(mpv) < 0) { Error = "mpv_initialize failed"; return; }
                mpv_observe_property(mpv, 0, Z("time-pos"), 5);
                mpv_observe_property(mpv, 0, Z("pause"), 3);
                mpv_observe_property(mpv, 0, Z("dwidth"), 4);
                mpv_observe_property(mpv, 0, Z("dheight"), 4);
                mpv_set_wakeup_callback(mpv, wakeCb, IntPtr.Zero);
                var p = new[] { new RenderParam { type = 1, data = apiType }, new RenderParam { type = 0 } };
                int r = mpv_render_context_create(out rctx, mpv, p);
                if (r < 0) { Error = "mpv_render_context_create failed: " + r; rctx = IntPtr.Zero; return; }
                mpv_render_context_set_update_callback(rctx, updateCb, IntPtr.Zero);
            }
            catch (Exception e) { Error = e.Message; mpv = IntPtr.Zero; return; }
            renderThread = new Thread(RenderLoop) { IsBackground = true, Name = "render" };
            renderThread.Start();
        }

        public void SetViewPixels(int w, int h)
        {
            lock (sync) { viewW = Math.Max(160, w); viewH = Math.Max(90, h); }
            UpdateTarget();
        }

        void UpdateTarget()
        {
            bool changed;
            lock (sync)
            {
                int vw = Math.Max(1, VideoW), vh = Math.Max(1, VideoH);
                double scale = Math.Min(Math.Min((double)viewW / vw, (double)viewH / vh), 2.0);
                int w = Math.Max(16, Math.Min((int)(vw * scale), 3840)) & ~1;
                int h = Math.Max(16, Math.Min((int)(vh * scale), 2160)) & ~1;
                changed = w != targetW || h != targetH;
                targetW = w; targetH = h;
            }
            if (changed) { force = true; renderSignal.Set(); }
        }

        void RenderLoop()
        {
            var size = Marshal.AllocHGlobal(8);
            var stride = Marshal.AllocHGlobal(IntPtr.Size);
            while (!closing)
            {
                renderSignal.WaitOne(500);
                if (closing || rctx == IntPtr.Zero) continue;
                ulong flags = mpv_render_context_update(rctx);
                bool f = force; force = false;
                if (!f && (flags & 1) == 0) continue;
                int w, h;
                lock (sync) { w = targetW; h = targetH; }
                var bmp = new Bitmap(w, h, PixelFormat.Format32bppRgb);
                var bd = bmp.LockBits(new Rectangle(0, 0, w, h), ImageLockMode.WriteOnly, PixelFormat.Format32bppRgb);
                Marshal.WriteInt32(size, 0, w); Marshal.WriteInt32(size, 4, h);
                Marshal.WriteIntPtr(stride, (IntPtr)bd.Stride);
                var p = new[] {
                    new RenderParam { type = 17, data = size }, new RenderParam { type = 18, data = pixFormat },
                    new RenderParam { type = 19, data = stride }, new RenderParam { type = 20, data = bd.Scan0 },
                    new RenderParam { type = 0 } };
                int r = mpv_render_context_render(rctx, p);
                bmp.UnlockBits(bd);
                if (r < 0) { bmp.Dispose(); continue; }
                Interlocked.Increment(ref FramesRendered);
                var cb = OnFrame;
                if (cb != null) cb(bmp); else bmp.Dispose();
            }
        }

        /// Called on the UI thread.
        public void Drain()
        {
            if (mpv == IntPtr.Zero) return;
            while (true)
            {
                IntPtr evp = mpv_wait_event(mpv, 0);
                if (evp == IntPtr.Zero) break;
                var ev = Marshal.PtrToStructure<MpvEvent>(evp);
                if (ev.id == 0) break;
                if (ev.id == 22 && ev.data != IntPtr.Zero)
                {
                    var p = Marshal.PtrToStructure<EventProperty>(ev.data);
                    if (p.data == IntPtr.Zero) continue;
                    string name = Marshal.PtrToStringAnsi(p.name);
                    if (p.format == 5 && name == "time-pos") { Time = BitConverter.Int64BitsToDouble(Marshal.ReadInt64(p.data)); OnTime?.Invoke(Time); }
                    else if (p.format == 3 && name == "pause") { Paused = Marshal.ReadInt32(p.data) != 0; OnPause?.Invoke(Paused); }
                    else if (p.format == 4)
                    {
                        int v = (int)Marshal.ReadInt64(p.data);
                        if (name == "dwidth") VideoW = v; else if (name == "dheight") VideoH = v;
                        UpdateTarget();
                    }
                }
            }
        }

        public void Command(params string[] args)
        {
            if (mpv == IntPtr.Zero) return;
            var ptrs = new IntPtr[args.Length + 1];
            for (int i = 0; i < args.Length; i++)
            {
                var b = Z(args[i]);
                ptrs[i] = Marshal.AllocHGlobal(b.Length);
                Marshal.Copy(b, 0, ptrs[i], b.Length);
            }
            mpv_command(mpv, ptrs);
            for (int i = 0; i < args.Length; i++) Marshal.FreeHGlobal(ptrs[i]);
        }
        public void Set(string name, string value) { if (mpv != IntPtr.Zero) mpv_set_property_string(mpv, Z(name), Z(value)); }

        static string N(double d) => d.ToString("0.0000", System.Globalization.CultureInfo.InvariantCulture);
        public void Load(string edl, double start) { Set("start", N(Math.Max(0, start))); Command("loadfile", edl, "replace"); }
        public void Stop() => Command("stop");
        public void Play() => Set("pause", "no");
        public void Pause() => Set("pause", "yes");
        public void Toggle() { if (Paused) Play(); else Pause(); }
        public void Seek(double t, bool exact) => Command("seek", N(Math.Max(0, t)), exact ? "absolute+exact" : "absolute+keyframes");
        public void StepForward() => Command("frame-step");
        public void StepBack() => Command("frame-back-step");

        public void Dispose()
        {
            closing = true; renderSignal.Set();
            try { renderThread?.Join(1000); } catch { }
            if (rctx != IntPtr.Zero) { mpv_render_context_free(rctx); rctx = IntPtr.Zero; }
            if (mpv != IntPtr.Zero) { mpv_terminate_destroy(mpv); mpv = IntPtr.Zero; }
        }
    }
}
