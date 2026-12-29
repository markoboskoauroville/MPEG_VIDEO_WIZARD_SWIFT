# Takeover: the state now

Read this first. It is rewritten as the state changes; history is in `LESSONS.md` and in git.

## Where the project stands (29.12.2026)

- **Version 1 is released** for Mac (`app.zip`) and Windows (`FrameCut-Windows-portable.zip`) in GitHub release `v1`.
  Both were built and self-tested by GitHub Actions run 52503169400. **Nobody has used either app by hand yet.**
- The app: **Frame Cut (Mantra)** (working name, Marko has not confirmed it). New and original; nothing of Womble MPEG
  Video Wizard is in it.
- What Marko asked for (his second message, `momentaryupdates.md`): open MPEG, VOB, TS, MP4 and DVD folders on a
  timeline, play, edit, export as one file, full screen on a second screen with the timeline and a small picture on
  the laptop. No DVD menus, no burning. Third message: also a portable Windows version, builds stored on GitHub, and
  both apps plus the portable "MatCAD" copied to his memory stick by the session on his MacBook.

## What version 1 does

Add files / add DVD folder (film VOBs in order, menus left out), drag and drop, timeline with clips, click and drag to
move through the film, play/pause, one frame forward/back, mark in / mark out / cut out, split, delete clip, move clip
left/right, undo/redo, save/open project (`.framecut`, JSON), full screen on the second screen (or the only one),
export as one file in two ways: **Copy** (no re-encoding, same-format clips only, each cut starts on the key frame at
or before the chosen frame) and **Exact** (re-encode to H.264 MP4, any mix, frame-exact).

## How it is built

- Mac: `app/*.swift` (AppKit), libmpv for playback (frames drawn in software so two windows show the same frame),
  `ffmpeg`/`ffprobe` beside the executable for reading and export. `build.sh` compiles with `swiftc`, copies the
  Homebrew libraries into the app with `dylibbundler`, removes duplicate library search paths, signs.
- Windows: `windows/*.cs` (.NET 8 WinForms, self-contained), `libmpv-2.dll` (shinchiro build) and FFmpeg (BtbN
  gpl-shared build) downloaded by the workflow. It also compiles in a Claude cloud session:
  `dotnet publish -c Release -p:EnableWindowsTargeting=true` (dotnet 8 from `dot.net/v1/dotnet-install.sh`).
- `.github/workflows/build.yml`: on a push to main that touches `app/`, `windows/`, `tests/`, `build.sh` or the
  workflow. Each job builds, makes two test films with ffmpeg, runs the app with `--smoke`, checks `result.json` with
  `tests/check_smoke.py`, then uploads to release `v<VERSION>`. `VERSION` is `let VERSION = N` in `app/App.swift`,
  for both apps. **Bump it for every change that is released.**
- The Mac job waits for a free GitHub Mac machine; on 29.12.2026 that took from 2 to over 15 minutes, once it gave up.

## What has never been proven

- No real DVD, no real camera or TV file has been opened. Only two short films made by ffmpeg (MPEG-2 PAL with AC-3,
  H.264 720p with AAC).
- Sound was never heard (the tests run silent). Two real screens were never tried (the test machines have one).
- Copy-protected (CSS) DVDs will not open; the app does not remove copy protection.
- Long files, files with broken time stamps, VOB sets where the time stamps jump between files.
- The Mac release is signed ad hoc by GitHub; the README's install line re-signs it "Mantra Apps". Not tried on his Mac.
- Buttons, menus, dialogs, drag and drop, project save/open: written, compiled, not clicked by anyone.

## Not done

- Copy export exactly on the frame (re-encoding only the few frames at each cut). Today Copy snaps to key frames.
- Transitions, fades, titles, extra sound tracks, the old program's tools (see `docs/FEATURES.md`).
- The manifest's remote door (`/health`, `/api`), app icon, update check at start, Mantra design language.
- Memory stick: both apps and the portable MatCAD. Needs the session on his MacBook; it was not found in the
  session list (looked through the 500 newest sessions for "S1", "strategy", "/local/"). Marko was asked which one.

## Rules for this project

- Report to Marko in short plain words: done, not done, needed from him. Never say something works unless seen working.
- No pull requests unless he asks. Finished work goes to `main`.
- Arm64 only on the Mac (MacBook Pro, M1 Pro). The Windows build is x64.
- The old installer is not in this repository and must not be put here. How to fetch it: `LESSONS.md`.
