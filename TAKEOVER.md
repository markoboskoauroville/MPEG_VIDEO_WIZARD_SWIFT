# Takeover: the state now

Read this first. It is rewritten as the state changes; history is in `LESSONS.md` and in git.

## Where the project stands (29.12.2026)

- **Stage: proposal sent, waiting for Marko's answers.** No app code exists. No workflow exists.
- The goal: a new, original Mac app in Swift that does what Womble MPEG Video Wizard DVD 5.0.1.112 does.
  Not a decompilation and not a port. We study what the old program does, never its code. Nothing of the old
  program (code, graphics, icons, name, logo) goes into the app.
- Done: his words saved (`momentaryupdates.md`); the installer identified and unpacked (never run); the feature
  study `docs/FEATURES.md`; the plan `docs/PROPOSAL.md`.
- Waiting on Marko, the five questions at the end of `docs/PROPOSAL.md`: what he uses the old program for, which
  files he cuts (and sample files), DVD or not, the app's name, and where it is built (GitHub Actions as the brief
  says, or on his Mac as his rule of 25.12.2026 says).

## The installer

- Drive file id `1stDLYoULr8K3ofF49h8C12R-mfLgFCUb`, name `dvd5.exe`, 14,334,218 bytes,
  sha256 `3398586db4700e29b6437e75379ced002229c5b23bcf9a70564b6302e7dc750f`.
- It is not in this repository and must not be put here (it is copyrighted). How to fetch and unpack it again is in
  `LESSONS.md`. Treat it as untrusted: unpack in an empty folder, never run it.

## Next steps, after his answers

1. Read the manifest modules for a Mac app before writing code: `README.md`, `modules/four-tests.md`,
   `modules/remote-door.md`, `modules/the-machine.md`, `modules/mantra-design-language.md`,
   `modules/workflow-interface.md`, `modules/versioning.md`, `modules/app-icon.md`, `modules/never-back-to-zero.md`.
2. Set up the build he chooses (`workflows/mac-swift.yml` from the manifest if GitHub).
3. Version 1 as in the proposal: open, monitor, frame step, mark in/out, cut, save without re-encoding. First prove
   the lossless cut on his real files with FFmpeg before building the windows around it.

## Rules for this project

- Report to Marko in short plain words: done, not done, needed from him. Never say something works unless seen working.
- No pull requests unless he asks. Finished work goes to `main`.
- Arm64 only (MacBook Pro, M1 Pro).
