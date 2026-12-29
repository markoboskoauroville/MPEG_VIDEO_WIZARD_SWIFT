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
