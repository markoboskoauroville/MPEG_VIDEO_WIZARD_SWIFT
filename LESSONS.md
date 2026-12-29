# Lessons

Added to as they are learned. Newest at the bottom.

- 29.12.2026. The Drive link is shared to anyone with the link, so the installer downloads with plain `curl` from
  `drive.usercontent.google.com/download?id=<id>&export=download&confirm=t`. The Drive connector would return the 14 MB
  file as text into the conversation, which is too big.
- 29.12.2026. The installer is Inno Setup 5.3.3. `innoextract` unpacks it without running it. The help is `app/help.chm`;
  `7z x` unpacks it into HTML pages. `app/Language/English.ini` (UTF-16) holds every menu, dialog and message text.
  These two are enough to describe the whole program; no code needs to be looked at.
- 29.12.2026. The manifest's `modules/compile-on-github.md` is marked superseded by `boot/rules/built-on-this-mac.md`
  (25.12.2026: every build on the Mac). The brief for this project says GitHub Actions. Asked Marko which holds here.
- 29.12.2026. A Swift AppKit app cannot be compiled in a Claude cloud session (Linux). The Windows C# app can
  (`-p:EnableWindowsTargeting=true`), but it cannot be run there; the run is proven on GitHub's Windows machine.
- 29.12.2026. GitHub's Mac arm64 machines were short that day: one build waited 15 minutes and was cancelled by GitHub
  ("job was not acquired by Runner"). Re-run it; Windows machines started at once.
- 29.12.2026. mpv's EDL takes the file's own time stamps, not "seconds from the start". A DVD-style MPEG file started
  at 0.53 s, so every clip was half a second off. The clip start in the EDL is `in + start_time` (from ffprobe).
  ffmpeg's `-ss` before `-i` is already relative to the start, so export needs no correction.
- 29.12.2026. In MPEG-2 program streams an exact jump landed on the next key frame (0.28 s late) until
  `hr-seek-demuxer-offset=1.5` was set. After that: 3.005 s for a jump to 3.000 s (one frame is 0.040 s).
- 29.12.2026. mpv calls the wake-up callback only when its message queue goes from empty to filled. On Windows the
  first call came before the window existed and was dropped, so no message was ever read. Read the queue on a timer too.
- 29.12.2026. dylibbundler wrote the same `LC_RPATH` twice into the executable; macOS 15 refuses to load it
  ("duplicate LC_RPATH"). `build.sh` deletes the duplicates and the workflow checks for them.
- 29.12.2026. The self-test (`--smoke`) found three real faults on its first day. A fault it cannot see: anything that
  needs a hand, an ear or a second screen.
