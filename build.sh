#!/bin/bash
# Builds "Frame Cut (Mantra).app" for arm64. Needs Homebrew with: mpv ffmpeg dylibbundler.
# SIGN=-  signs ad hoc (GitHub). Default signs with the "Mantra Apps" certificate (the Mac).
set -euo pipefail
cd "$(dirname "$0")"
APP="Frame Cut (Mantra)"
EXE="FrameCut"
BREW="$(brew --prefix)"
V=$(sed -n 's/^let VERSION = \([0-9]*\)/\1/p' app/App.swift)
B="build/$APP.app/Contents"
rm -rf build
mkdir -p "$B/MacOS" "$B/Frameworks" "$B/Resources/licenses"

swiftc -O -target arm64-apple-macos14.0 app/*.swift -import-objc-header app/bridge.h \
  -I"$BREW/include" -L"$BREW/lib" -lmpv -o "$B/MacOS/$EXE"

cp "$BREW/bin/ffmpeg" "$BREW/bin/ffprobe" "$B/MacOS/"
chmod u+w "$B/MacOS/"*

cat > "$B/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>$APP</string>
  <key>CFBundleDisplayName</key><string>$APP</string>
  <key>CFBundleIdentifier</key><string>org.mantra.framecut</string>
  <key>CFBundleExecutable</key><string>$EXE</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$V</string>
  <key>CFBundleVersion</key><string>$V</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSPrincipalClass</key><string>NSApplication</string>
</dict></plist>
PLIST

# Copy every library the three programs need into the app, so it runs on a Mac without Homebrew.
dylibbundler -of -b -x "$B/MacOS/$EXE" -x "$B/MacOS/ffmpeg" -x "$B/MacOS/ffprobe" \
  -d "$B/Frameworks/" -p @executable_path/../Frameworks/ > build/dylibbundler.log 2>&1 || { tail -40 build/dylibbundler.log; exit 1; }

# dylibbundler can write the same search path twice into a file; macOS then refuses to load it. Keep one.
for f in "$B/MacOS/"* "$B/Frameworks/"*; do
  otool -l "$f" | awk '/LC_RPATH/{getline;getline;print $2}' | sort | uniq -d | while read -r r; do
    n=$(otool -l "$f" | awk '/LC_RPATH/{getline;getline;print $2}' | grep -cxF "$r")
    while [ "$n" -gt 1 ]; do install_name_tool -delete_rpath "$r" "$f" 2>/dev/null || break; n=$((n-1)); done
  done
done

for f in "$(brew --prefix mpv)"/{LICENSE.GPL,LICENSE.LGPL,Copyright} "$(brew --prefix ffmpeg)"/{COPYING.GPLv3,COPYING.GPLv2,COPYING.LGPLv2.1,LICENSE.md}; do
  [ -f "$f" ] && cp "$f" "$B/Resources/licenses/$(basename "$(dirname "$f")")-$(basename "$f")" || true
done
cp THIRD_PARTY.md "$B/Resources/licenses/" 2>/dev/null || true

find "$B/Frameworks" -type f -exec codesign --force -s "${SIGN:-Mantra Apps}" {} \; 2>/dev/null
codesign --force -s "${SIGN:-Mantra Apps}" "$B/MacOS/ffmpeg" "$B/MacOS/ffprobe"
codesign --force -s "${SIGN:-Mantra Apps}" "build/$APP.app"
echo "Built build/$APP.app v$V ($(du -sh "build/$APP.app" | cut -f1))"
