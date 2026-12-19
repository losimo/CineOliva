# CineOliva · 适用于 Windows 和 macOS 的视频下载器

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

一款桌面应用，可以一次下载很多视频，支持 YouTube 以及其他 1800 多个网站。粘贴链接，勾选视频或音频，点击**下载**即可。无需设置，也不用命令行：第一次打开时，应用会自动安装所需的一切。

基于 [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![macOS 上的应用（简体中文）](docs/captures/zh-Hans.png)

## 功能

- 每行一个链接。第一列显示每个视频的**标题**，方便你看清已经添加了哪些。
- 每一行都可以勾选**视频**（始终为最佳画质，MP4）和/或**音频**（MP3）。
- 可以为每一行单独选择**文件夹**，也可以统一设置。留空时，文件保存到**下载**文件夹。
- YouTube 链接会自动清理：`…watch?v=XXXX&list=…&index=3` 会变成 `…watch?v=XXXX`。
- **复制的链接会自动加入。** 应用打开期间，你从 YouTube、Vimeo、TikTok、Instagram、X 等常见网站复制的视频链接会直接进入列表。其他链接不会自动加入，以保持列表整洁，但仍可手动粘贴。
- **有新版本时会提醒你。** 应用打开时会查询 GitHub；如果有更新的版本，窗口底部会出现一个链接。它不会自行下载或更改任何内容。
- 同一款应用，适用于 Windows 11 和 macOS（Apple Silicon 与 Intel）。

## 下载

前往 **[Releases](https://github.com/losimo/CineOliva/releases/latest)** 下载：

| 系统 | 文件 |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## 第一次使用

应用暂时还没有数字签名，所以第一次打开时系统会发出提示。

**Windows:** 右键点击 `DescarregadorVideos.exe` → **属性**（Properties）→ 勾选**解除锁定**（Unblock）→ **确定**。如果出现“Windows 已保护你的电脑”：**更多信息 → 仍要运行**（More info → Run anyway）。

**macOS:**
1. 解压文件，把应用拖到**应用程序**（Applications）文件夹。
2. 打开应用。macOS 会提示无法验证开发者。
3. 前往**系统设置 → 隐私与安全性**（Privacy & Security），在页面底部点击**仍要打开**（Open Anyway）。

也可以在“终端”中运行： `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

之后，应用会从官方来源自动下载 Node.js、yoinks、yt-dlp 和 FFmpeg，进度显示在窗口底部的日志里。每次打开应用时 yt-dlp 都会更新，这样 YouTube 才能一直正常使用。

## 常见问题

- **YouTube 下载失败：** 几乎总是因为 yt-dlp 版本太旧。关闭应用再重新打开，它就会更新。
- **杀毒软件删除了 `yt-dlp.exe`：** 这是常见的误报。请把 `%USERPROFILE%\.yoinks\bin` 加入例外。
- **用于排查问题的日志：**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

如果还是不行，请[提交 issue](https://github.com/losimo/CineOliva/issues/new/choose) 并附上日志。

## 语言

应用（Mac 版）和本页面提供 18 种语言。翻译的目的是让更多人用得上、用得方便，并不是一项已经完成的工作：欢迎提出改进意见和修正，也欢迎母语使用者负责某一种语言。详见 [Contributing](CONTRIBUTING.md#translations)。Windows 版目前仍是加泰罗尼亚语，翻译将在之后的版本中加入。

## 合法使用

请尊重版权和各平台的使用条款。只下载你有权保存的内容：你自己的视频、自由许可的内容，或所有者允许下载的内容。本应用不会绕过任何 DRM 或其他防复制保护。

## 许可证

代码：[GNU GPL v3.0 或更高版本](LICENSE)。文档和图标：[CC BY-SA 4.0](LICENSE-DOCS)。

YouTube 是 Google LLC 的商标。CineOliva 是独立项目，与 Google、YouTube 以及 yoinks、yt-dlp 和 FFmpeg 的作者均无关联。

技术细节和从源码构建：[英文 README](README.md)。

## 支持

如果这个应用对你有帮助，可以[请我喝杯咖啡 ☕](https://buymeacoffee.com/albertsimo)。
