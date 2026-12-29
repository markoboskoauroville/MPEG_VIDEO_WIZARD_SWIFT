# Third-party software inside the app

The app's own code is in this repository. Two free programs are packed into the app, unchanged, as Homebrew builds them:

| Part | Used for | Licence | Source |
|---|---|---|---|
| mpv (libmpv) and the libraries it needs | playback | GNU GPL v2 or later (Homebrew build) | https://mpv.io, https://github.com/mpv-player/mpv |
| FFmpeg (`ffmpeg`, `ffprobe`) and the libraries it needs | reading files, export | GNU GPL v3 (Homebrew build with GPL parts) | https://ffmpeg.org |

Because the app links libmpv in its GPL build, the app as a whole is under the GNU GPL when it is given to anyone:
whoever receives the app must be able to get its source code (this repository) under the GPL. For Marko's own use
nothing more is needed. Before the app is given to other people, either publish this source under the GPL or switch
to LGPL builds of mpv and FFmpeg.

Nothing of Womble MPEG Video Wizard is in the app: no code, no graphics, no icons, no texts.
