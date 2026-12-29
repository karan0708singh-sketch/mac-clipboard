#!/bin/sh
# Builds "Mac Clipboard.app" into ./build. Usage: ./build.sh [install]
#   install → copies it to /Applications and starts it at login (LaunchAgent).
set -e
cd "$(dirname "$0")"
APP="build/Mac Clipboard.app"
rm -rf "$APP"; mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
swiftc -O -o "$APP/Contents/MacOS/MacClipboard" Sources/main.swift
cat > "$APP/Contents/Info.plist" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleName</key><string>Mac Clipboard</string>
  <key>CFBundleDisplayName</key><string>Mac Clipboard</string>
  <key>CFBundleIdentifier</key><string>app.macclipboard</string>
  <key>CFBundleExecutable</key><string>MacClipboard</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>CFBundleVersion</key><string>1</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>LSUIElement</key><true/>
</dict></plist>
PL
codesign --force -s - "$APP" >/dev/null
echo "built $APP ($(du -sh "$APP" | cut -f1))"

if [ "$1" = install ]; then
  pkill -x MacClipboard 2>/dev/null || true
  rm -rf "/Applications/Mac Clipboard.app"; cp -R "$APP" /Applications/
  PL="$HOME/Library/LaunchAgents/app.macclipboard.plist"
  cat > "$PL" <<LA
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>app.macclipboard</string>
  <key>ProgramArguments</key><array><string>/usr/bin/open</string><string>-a</string><string>/Applications/Mac Clipboard.app</string></array>
  <key>RunAtLoad</key><true/>
</dict></plist>
LA
  launchctl bootout gui/$(id -u)/app.macclipboard 2>/dev/null || true
  launchctl bootstrap gui/$(id -u) "$PL"
  echo "installed in /Applications, starts at login"
fi
