# CineOliva · Video downloader for Windows and macOS

[![Latest release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![License: GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#download) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#download) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

A desktop app for downloading many videos at once, from YouTube and from more than 1,800 other sites. Paste the links, tick video or audio, press **Download**. Nothing to configure and no command line: the first time you open it, it installs what it needs by itself.

It is built on [yoinks](https://github.com/pablostanley/yoinks) and its engine, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![The app on macOS, in English](docs/captures/en.png)

## What it does

- One link per row. The first column shows the **title** of each video, so you can see what you have added and what is missing.
- For each row, tick **Video** (always the best quality available, MP4) and/or **Audio** (MP3).
- Tick or untick a whole column at once.
- Choose a **folder** for each row, or one for all of them. Left empty, files go to **Downloads**.
- YouTube links are cleaned up on their own: `…watch?v=XXXX&list=…&index=3` becomes `…watch?v=XXXX`.
- **Copied links are added by themselves.** While the app is open, every video link you copy from YouTube, Vimeo, TikTok, Instagram, X and other well-known sites goes straight into the list. Other links are not added on their own, so the list stays clean, but you can still paste them by hand. You can switch it off with the **Add copied links** box.
- **It tells you when there is a new version.** On start-up the app checks GitHub; if there is a newer version, a link appears at the bottom of the window. It does not download or change anything by itself.
- The same app, with the same behaviour, on Windows 11 and on macOS (Apple Silicon and Intel).

## Download

Go to **[Releases](https://github.com/losimo/CineOliva/releases/latest)** and download:

| System | File |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 or later | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## The first time

The app is not digitally signed yet, so your system warns you the first time you open it.

**Windows:** right-click `DescarregadorVideos.exe` → **Properties** → tick **Unblock** → **OK**. If "Windows protected your PC" appears: **More info → Run anyway**.

**macOS:**
1. Unzip the file and drag the app to **Applications**.
2. Open it. macOS says it cannot verify the developer.
3. Go to **System Settings → Privacy & Security** and, at the bottom, click **Open Anyway**.

Or, from Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Then the app gets its dependencies ready by itself. You can follow it in the log at the bottom of the window:

| | Windows | macOS |
|---|---|---|
| Node.js 18 or later | `winget` or the official installer (asks for administrator permission) | Downloaded to `~/Library/Application Support/CineOliva` (no password) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (or into the app's folder if the global one is not yours) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (the same folders yoinks uses) |
| FFmpeg | Comes with yoinks (`ffmpeg-static`) | Comes with yoinks (`ffmpeg-static`) |

Everything is downloaded from its official source. yt-dlp updates itself every time you open the app, which is what keeps YouTube working.

## How to use it

| To... | Do this |
|---|---|
| Add links | Copy them (one per line) and click **Enganxar URL** (paste), or press Ctrl+V (Windows) / ⌘V on the list (Mac). You can also type them. |
| Choose video or audio | Tick the boxes on each row. Click the **Vídeo** or **Àudio** header to switch the whole column. |
| Choose a folder | A name (`Concerts`) creates `Downloads/Concerts`. A full path (`D:\Videos`, `/Volumes/Disk/Videos`) is used as it is. |
| Download | **Descarregar**. The **Estat** (status) column shows the percentage, the speed and the result. |

> On a Mac the app uses your system language. On Windows it is in Catalan for now (the translations will arrive in a later version), so the button names in this table are the Catalan ones.

> **4K videos on a Mac:** YouTube's best quality is often AV1 or VP9, which QuickTime cannot always play. Use [IINA](https://iina.io) or [VLC](https://www.videolan.org).

## Languages

The app (on Mac) and this page are available in 18 languages. They were translated to reach more people and make the app easier to use, not as finished work: feedback and corrections are very welcome, and so are native speakers who want to take care of a language. See [Contributing](CONTRIBUTING.md#translations).

## Common problems

- **"Running scripts is disabled on this system"** (npm on Windows): the app does not depend on it, and it fixes it for your user as well.
- **`EACCES` when installing with npm** (Mac): the app installs yoinks into its own folder instead.
- **A YouTube download fails:** almost always an old yt-dlp. Close the app and open it again so it updates.
- **The antivirus deletes `yt-dlp.exe`:** a common false positive. Add an exception for `%USERPROFILE%\.yoinks\bin`.
- **Log for diagnosing problems:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

If it is still not working, [open an issue](https://github.com/losimo/CineOliva/issues/new/choose) and attach the log.

## Why not just run `yoinks`?

yoinks (v0.3.1) is interactive: you choose the format with the keyboard, and it has no options to automate it yet (`--best`, `--mp3` and `-o folder` are on its roadmap). So the app installs it and drives its engine (yt-dlp + FFmpeg) directly, with the best-quality and folder options.

## Build it yourself

**Windows** (`windows/`): double-click `Compilar-EXE.bat`, which uses the C# compiler that comes with Windows. Or, with the .NET SDK on any system:

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`): you only need Xcode or the Command Line Tools (`xcode-select --install`):

```
./macos/build-app.sh        # creates macos/dist/Descarregador de vídeos.app and the .zip
```

## Use it legally

Respect copyright and the terms of use of each platform. Download only content you have the right to keep: your own videos, content under a free licence, or content whose owner allows it. This app does not bypass DRM or any other copy protection.

## Contributing

Bug reports, translations and fixes are welcome. Read the [contributing guide](CONTRIBUTING.md) and the [code of conduct](CODE_OF_CONDUCT.md). To report a vulnerability, see the [security policy](SECURITY.md) instead of opening a public issue.

## License

- Code: [GNU General Public License v3.0 or later](LICENSE). You can use, study, share and modify it. If you distribute a modified version, it must stay under the same licence, with its source code.
- Documentation and the app icon: [CC BY-SA 4.0](LICENSE-DOCS).

## Trademarks

YouTube is a trademark of Google LLC. CineOliva is an independent project, not affiliated with or endorsed by Google, YouTube or the authors of yoinks, yt-dlp or FFmpeg. Their names are used only to say what the app works with.

## Credits

The app does not include any of these programs. It downloads them from their official sources the first time you open it.

- [yoinks](https://github.com/pablostanley/yoinks), by Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), through [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Support

If the app is useful to you, you can [buy me a coffee ☕](https://buymeacoffee.com/albertsimo).
