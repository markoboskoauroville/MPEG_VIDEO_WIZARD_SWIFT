# Proposal for the Mac app

29.12.2026. This was the plan before building. **Marko answered the same day** (second message in `momentaryupdates.md`): no DVD menus, no burning; open MPEG, VOB, TS, MP4 and DVDs on a timeline, play (also full screen on a second screen), edit, export as one file. Version 1 was built to that; the current state is in `TAKEOVER.md`. One thing below turned out differently: the app uses the GPL builds of mpv and FFmpeg (see `THIRD_PARTY.md`), not LGPL ones.

## What the old program is

Womble MPEG Video Wizard DVD, version 5.0.1.112 (October 2015), for Windows. Its strong point: you step through an
MPEG film frame by frame, mark what to keep or throw away, and the result is written out almost as fast as a file
copy, because the picture is copied and not compressed again. Only the few frames around a cut, a fade, a transition
or a title are compressed again. Everything it does is written down in [`FEATURES.md`](FEATURES.md).

## What the new app is

A Mac app written from scratch that does the same work. Its own name, its own look. Working name until you choose:
**Frame Cut (Mantra)**.

## What comes first

| Version | What you can do with it |
|---|---|
| 1 | Open a video file. See it in a monitor. Play, scrub fast, step frame by frame. Mark in and mark out. Cut segments out (the "edit out commercials" way of working). Save the result without re-encoding. |
| 2 | A timeline: several clips in a row, trim, split, move, delete. Join files into one. A coloured strip that shows which parts are copied and which are re-encoded. |
| 3 | Fades and transitions between clips. Titles (text over picture). |
| 4 | Two extra sound tracks for voice and music, volume line, sound fades, normalization. |
| 5 | The tools: split a file into picture and sound, put them together, convert the container, repair a broken file. Batch export. Bookmarks. |
| later, only if you want it | DVD menus and DVD burning. Export presets for old devices. |

## What it is built on

- Swift, with SwiftUI and AppKit for the windows.
- **FFmpeg libraries inside the app** for reading, cutting and writing. Apple's own video system (AVFoundation)
  cannot open most MPEG-2 files (`.mpg`, `.vob`, `.ts`) and cannot write them, so it cannot do this job alone.
  FFmpeg is free and open; it is used in its LGPL form, with its licence text shipped in the app, and the app links it
  in the way that licence allows.
- For the few frames that must be re-encoded at a cut: FFmpeg's own MPEG-2 encoder for MPEG-2 files, and the Mac's
  built-in encoder (VideoToolbox) for H.264 files. No GPL parts.
- Arm64 only (your M1 Pro).

## What I cannot promise yet

- Cutting exactly on any frame without re-encoding the whole file is the hard part. For MPEG-2 it is well understood.
  For H.264 files (MP4, AVCHD, most cameras and phones today) it is harder, and some files may need a longer piece
  re-encoded around the cut, or cutting only at certain frames. I will know after the first tests on your real files.
- The old program reads encrypted commercial DVDs only as far as its help says; the new app will not remove copy
  protection.

## What I need from you

1. **What do you mainly use the old program for?** For example: cutting commercials out of TV recordings, trimming
   camera files, joining files, making DVDs. This decides what version 1 is.
2. **Which files do you cut?** `.mpg`, `.vob`, `.ts`, `.m2ts`, `.mp4`, `.mov`? From which camera or recorder? Two or
   three short real files in a Drive folder would let me test on the real thing.
3. **DVD menus and burning: needed, or leave out?**
4. **The name.** Frame Cut (Mantra), or yours.
5. **Where it is built.** The brief for this project says GitHub builds it on every push. Your rule of 25.12.2026
   says every app is built on your Mac. Which one for this app?
