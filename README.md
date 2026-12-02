<p align="center">
  <img src="assets/icon.png" width="128" alt="ScreenClip icon">
</p>

<h1 align="center">ScreenClip</h1>

<p align="center">
  <b>Mac screenshots, straight to your clipboard — just like on Windows.</b>
</p>

<p align="center">
  <a href="https://github.com/Nolek0/ScreenClip/releases/latest"><img src="https://img.shields.io/github/v/release/Nolek0/ScreenClip?label=download&color=3b82f6" alt="Download"></a>
  <img src="https://img.shields.io/badge/macOS-13%2B-black?logo=apple" alt="macOS 13+">
  <img src="https://img.shields.io/badge/Apple%20Silicon%20%2B%20Intel-universal-555" alt="Universal">
  <img src="https://img.shields.io/badge/license-MIT-green" alt="MIT">
</p>

---

ScreenClip is a tiny macOS app that runs quietly in the background. It has no Dock icon and lives only in the menu bar. Every time you take a screenshot, it copies it to your clipboard, so you can paste it anywhere with **⌘V**: Discord, Messages, Slack, Notion, Photoshop…

## ✨ Features

| | Feature | Details |
|---|---|---|
| 📋 | **Auto-copy** | Every screenshot (⌘⇧3, ⌘⇧4, ⌘⇧5) goes straight to the clipboard. |
| 📚 | **Burst mode** | Take several screenshots less than 8 seconds apart and one ⌘V pastes them all, or as a single grid image. |
| 🎥 | **Screen recording** | Press **⌘⇧7** to start recording the screen, again to stop. The video goes to your clipboard (paste it with ⌘V) and to the history. |
| 🕘 | **History** | A submenu shows your last 30 screenshots with a large preview. Click one to copy it again, or right-click it to AirDrop it, show it in Finder, open or delete it, or select several to copy or delete them at once. |
| ⚡ | **Thumbnail on/off** | Show or hide the macOS corner thumbnail. Hiding it makes copying instant (it delays saving by about 5 seconds). |
| 🗑️ | **Delete After Copying** | Moves the file to the Trash once copied, so your Desktop stays clean. |
| 🚀 | **Launch at Login** | ScreenClip starts with your Mac. |
| ✅ | **Visual feedback** | The menu bar icon turns into a checkmark for a second when a copy succeeds. |
| ⚙️ | **Settings window** | A clean settings window for every option, one click away in the menu (⌘,). |
| 🔄 | **Built-in updates** | ScreenClip checks GitHub for new versions and updates itself in one click. No reinstalling. |
| 🌍 | **10 languages** | English, Français, Español, Deutsch, Italiano, Português, 简体中文, 日本語, 한국어, Русский. |

## 📦 Install

1. **[Download the latest `ScreenClip-x.y.z.dmg`](https://github.com/Nolek0/ScreenClip/releases/latest)**.
2. Open the DMG and drag **ScreenClip** onto **Applications**.
3. Open ScreenClip from your Applications folder.

### "ScreenClip can't be opened" warning

ScreenClip isn't signed with a paid Apple Developer certificate, so macOS blocks it the first time. To allow it:

- Go to **System Settings › Privacy & Security**, scroll down, and click **Open Anyway** next to the ScreenClip message.

Or run this once in Terminal:

```bash
xattr -dr com.apple.quarantine /Applications/ScreenClip.app
```

### Desktop access

On first launch, macOS asks **"ScreenClip would like to access files in your Desktop folder."** Click **Allow**: that's where macOS saves your screenshots.

> 💡 Then open **Settings…** and turn on **Launch at login** so you never have to think about it again.

### Updating

You only install ScreenClip once. When a new version is out, the menu shows **Update x.y.z Available**. Click it: ScreenClip downloads the new version, replaces itself and restarts. You can also click **Check for Updates…** at any time, and the menu reopens with the result.

## 🖱️ Usage

1. Take a screenshot as usual: **⌘⇧3** (full screen), **⌘⇧4** (selection) or **⌘⇧5** (toolbar).
2. The 📷 icon in the menu bar briefly turns into a ✅.
3. Paste with **⌘V**.

### Burst mode

Taking several screenshots in a row (thumbnails, a conversation, a series of slides)?

1. Take them less than **8 seconds** apart. The menu bar icon shows how many are grouped (`📷 3`).
2. Press **⌘V** once: they're all pasted at once, in order, in Discord, Messages, Mail, Slack, Finder…
3. Wait more than 8 seconds and the next screenshot starts a new group.

- Turn on **Combine into one image** to paste them as a single image, side by side in a grid.
- Apps that only accept one image get the first screenshot of the burst.
- Settings › General › **Burst**: on/off, delay (3–20 s), grid.

### Screen recording

1. Press **⌘⇧7**. Recording starts right away and the menu bar icon turns into a red dot with a timer (`● 0:12`).
2. Press **⌘⇧7** again to stop. The video is saved next to your screenshots, copied to the clipboard as a file, and added to the history with a `▶ 0:12` badge.
3. Paste it with **⌘V** in Messages, Mail, Discord, Finder…

- It records the screen your mouse is on, with the cursor, without sound (H.264, 30 fps, up to 2560 px wide).
- The first time, macOS asks for **Screen Recording** permission. Allow ScreenClip in **System Settings › Privacy & Security › Screen & System Audio Recording**.
- Change the shortcut (⌘⇧7, ⌘⇧8, ⌘⇧9, ⌃⌥⌘R or ⌥⇧R) or turn the feature off in **Settings › General › Screen Recording**.
- Light on memory: frames go straight from the screen to the Mac's hardware video encoder and onto disk. The clipboard only holds a link to the file, and the history keeps the video without duplicating it on disk.

### The menu

Click the 📷 icon in the menu bar:

```
ScreenClip
Folder: Desktop
──────────────────────────────────
⏺ Start Recording              ⌘⇧7
──────────────────────────────────
🕘 History                       ›
──────────────────────────────────
↻ Check for Updates…
──────────────────────────────────
🎚 General                       ›
     Copy screenshots automatically
     Show screenshot thumbnail
     Delete file after copying
     Group screenshots taken close together
     Record the screen with a shortcut
     Launch at login
⚙ Settings…                     ⌘,
──────────────────────────────────
Quit ScreenClip                ⌘Q
```

- **Check for Updates…** shows the result right in the menu: **You're up to date.** or **Update x.y.z Available**. Click the update line to install it.
- **General ›** gives one-click access to the everyday options. The language and the other options are in **Settings…**.

### Settings

Open **Settings…** from the menu (or open ScreenClip again from your Applications folder).

| Tab | Options |
|---|---|
| **General** | Language · Copy screenshots automatically · Show screenshot thumbnail · Delete file after copying · Screenshot folder · Burst (on/off, delay, grid) · Screen recording on/off and shortcut · Launch at login |
| **History** | Click to copy (off: opens in Preview) · Screenshots shown in the menu (10–50) · Saved screenshot count · Skip Trash when clearing · Clear History |
| **Updates** | Current version · Check Now · What's new · Update Now · Check automatically at launch |
| **About** | Version, link to GitHub |

**Show screenshot thumbnail:** on, macOS shows the corner preview but the copy waits ~5 s. Off, no preview and the copy is instant.

**Language:** follows your Mac by default. Pick any of the 10 languages to switch instantly.

### History

- The **30 most recent** screenshots appear in the menu, newest first (change it in Settings › History).
- ScreenClip keeps its own copy of the **last 200** screenshots in
  `~/Library/Application Support/ScreenClip/History`.
- At the top of the submenu, the red **Clear History** button empties the history. By default the files go to the Trash.
- Tick **Skip Trash (Delete Permanently)** right below it to delete them for good instead. ScreenClip asks for confirmation first, since this can't be undone.
- **Also delete the original screenshots** (on by default): clearing the history, or deleting a screenshot from it, also removes the original screenshot file from your Desktop. Only files macOS tagged as screenshots are touched.
- **Right-click** (or Control-click) a screenshot to show quick actions over its preview: **Copy**, **Open**, **Finder**, **AirDrop** and **Delete**.
- **Select several** screenshots: click the ◯ in the corner of a preview (or ⌘-click it). Once one is selected, clicking other screenshots adds them to the selection. The bar at the top then lets you **Copy** them all (one ⌘V pastes them all, oldest first) or **Delete** them. **Select All** ticks every screenshot shown.
- At the bottom of the submenu: **Open History Folder**.

## ⚙️ How it works

1. ScreenClip reads the folder where macOS saves screenshots (the Desktop by default, or whatever you picked in ⌘⇧5 › Options). If you change it, ScreenClip picks it up within about 10 seconds.
2. It watches that folder. When a new file appears, it checks for the tag macOS puts on every screenshot (`kMDItemIsScreenCapture`). Other files you add to the Desktop are ignored.
3. The image goes to the clipboard, and a copy is saved to the history.

**Why is there sometimes a delay?** By default, macOS shows a thumbnail in the bottom-right corner for about 5 seconds and only saves the file afterwards. Turn off **Show screenshot thumbnail** in Settings to remove it. It's the same as unticking "Show Floating Thumbnail" in ⌘⇧5 › Options.

## 🛠️ Build from source

You need the Xcode command line tools:

```bash
xcode-select --install
```

Then:

```bash
git clone https://github.com/Nolek0/ScreenClip.git && cd ScreenClip
```

```bash
./build.sh          # builds ScreenClip.app (universal: Apple Silicon + Intel)
```

```bash
./build.sh --dmg    # also builds ScreenClip-<version>.dmg
```

```
ScreenClip/
├── main.swift              # App, menu bar, folder watching, clipboard
├── History.swift           # History storage, thumbnails, preview menu rows
├── Settings.swift          # Settings window (SwiftUI)
├── Updater.swift           # GitHub Releases update check and self-install
├── Burst.swift             # Burst mode: grouping, multi-file clipboard, grid
├── Recorder.swift          # Screen recording (ScreenCaptureKit + hardware H.264)
├── HotKey.swift            # Global recording shortcut
├── Localization.swift      # The 10 languages
├── scripts/make_icon.swift # Draws the app icon
└── build.sh                # Builds the .app (ad-hoc signed) and the DMG
```

- No Xcode project and no dependencies: just `swiftc`, AppKit and ServiceManagement.
- `LSUIElement = true` in `Info.plist` is what hides the Dock icon.
- The version number is set at the top of `build.sh`.

> 🔏 Release builds are signed with a self-signed **ScreenClip Signing** certificate, so macOS keeps the Desktop and Screen Recording permissions across updates. Without that certificate in your keychain, `build.sh` falls back to an ad-hoc signature, and macOS will ask for permissions again after each rebuild.

## 🧹 Uninstall

1. In **Settings › General**, turn off **Launch at login**, then choose **Quit ScreenClip** in the menu.
2. Delete the app and its history:

```bash
rm -rf /Applications/ScreenClip.app ~/Library/Application\ Support/ScreenClip
```

3. If you turned the thumbnail off and want it back:

```bash
defaults write com.apple.screencapture show-thumbnail -bool true
```

## 📄 License

[MIT](LICENSE)
