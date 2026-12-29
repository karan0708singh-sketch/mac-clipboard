# Mac Clipboard

A tiny clipboard history for the macOS menu bar, like Windows' Win+V.

- Keeps your **last 20 copied texts**. Older ones are deleted automatically. Pinned items are never deleted.
- **⌘B** or **⌘⇧V** (or click the menu bar icon) opens a small panel at the **top right** of the screen.
- About 5 items are visible at a time; the rest scroll. Search box at the top.
- **Copy** puts an item back on the clipboard; it turns green and stays where it is. The panel **stays open** after copying.
- **–** (or Esc, or the shortcut again) minimizes it.
- ⌘1–⌘9 copy item 1–9. Hover an item to **pin** or **delete** it (deleted cards flash red, shake and dissolve). "…" → Clear all (keeps pinned) / Quit.
- Skips anything password managers mark as concealed.
- Liquid Glass look on macOS 26 (frosted glass on older macOS). Each item shows the time it was copied.
- Text only. History is a small JSON file in `~/Library/Application Support/Mac Clipboard/`. The app is about 400 KB and needs no permissions.

## Build and install

Needs the Xcode command line tools (`xcode-select --install`).

```sh
./build.sh           # builds build/Mac Clipboard.app
./build.sh install   # copies it to /Applications and starts it at login
```

To remove it: quit from the "…" menu, delete `/Applications/Mac Clipboard.app` and `~/Library/LaunchAgents/app.macclipboard.plist`.

Note: while Mac Clipboard runs, ⌘B opens it in every app, so ⌘B no longer does Bold elsewhere.

Why not ⌘V? ⌘V is paste in every app; taking it over would break pasting. ⌘⇧V is the usual clipboard-history shortcut on the Mac.
