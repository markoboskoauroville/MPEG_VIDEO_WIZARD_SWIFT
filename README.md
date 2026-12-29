# Frame Cut (Mantra)

Install on the Mac (Apple Silicon):

```
gh release download --repo markoboskoauroville/MPEG_VIDEO_WIZARD_SWIFT --pattern app.zip -D /tmp/framecut --clobber
```

```
ditto -x -k /tmp/framecut/app.zip /Applications && codesign --force --deep -s "Mantra Apps" "/Applications/Frame Cut (Mantra).app"
```

Windows (portable, no installation): download `FrameCut-Windows-portable.zip` from the
[latest release](https://github.com/markoboskoauroville/MPEG_VIDEO_WIZARD_SWIFT/releases/latest), unpack the folder
anywhere (a memory stick is fine) and start `FrameCut.exe`.

## What it is

A new, original app for cutting, joining and playing MPEG, VOB (DVD), TS and MP4 video. Put files or a DVD folder on
the timeline, play them (also full screen on a second screen or projector while the timeline stays on the laptop),
cut parts out, export everything as one file. It replaces the discontinued Windows program Womble MPEG Video Wizard
DVD for Marko. It is written from scratch: no code, graphics, icons, name or logo of the old program are used.

| File | For whom |
|---|---|
| `momentaryupdates.md` | Marko's words, verbatim, with dates |
| `TAKEOVER.md` | the state now: a new session starts here |
| `LESSONS.md` | what was learned on the way |
| `docs/FEATURES.md` | everything the old program does (the study) |
| `docs/PROPOSAL.md` | the first plan, and Marko's answer to it |
| `THIRD_PARTY.md` | mpv and FFmpeg inside the app, and their licences |
| `app/`, `build.sh` | the Mac app (Swift) |
| `windows/` | the Windows app (C#), the same design |
| `tests/check_smoke.py` | checks the self-test both builds run on GitHub |
