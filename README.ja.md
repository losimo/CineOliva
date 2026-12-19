# CineOliva · Windows・macOS 用の動画ダウンローダー

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

YouTube をはじめ 1,800 以上のサイトから、たくさんの動画をまとめてダウンロードできるデスクトップアプリです。リンクを貼り付けて、動画か音声にチェックを入れ、**ダウンロード**を押すだけ。設定もコマンドラインも不要で、初回起動時に必要なものを自動でインストールします。

使用しているもの： [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![macOS 版アプリ（日本語）](docs/captures/ja.png)

## できること

- 1行に1つのリンク。1列目に各動画の**タイトル**が表示されるので、何を追加したかがひと目でわかります。
- 行ごとに**動画**（常に最高画質、MP4）と**音声**（MP3）を選べます。
- 行ごとに、またはまとめて**フォルダ**を指定できます。空欄なら**ダウンロード**フォルダに保存されます。
- YouTube のリンクは自動で整理されます：`…watch?v=XXXX&list=…&index=3` は `…watch?v=XXXX` になります。
- **コピーしたリンクが自動で追加されます。** アプリを開いている間、YouTube、Vimeo、TikTok、Instagram、X などのよく知られたサイトからコピーした動画リンクは、そのままリストに入ります。それ以外のリンクはリストが散らからないよう自動では追加されませんが、手動で貼り付けられます。
- **新しいバージョンが出るとお知らせします。** 起動時に GitHub を確認し、新しいバージョンがあればウインドウの下部にリンクが表示されます。自動でダウンロードしたり変更したりはしません。
- Windows 11 と macOS（Apple Silicon・Intel）で同じアプリが使えます。

## ダウンロード

**[Releases](https://github.com/losimo/CineOliva/releases/latest)** から次のファイルをダウンロードしてください：

| システム | ファイル |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## 初めて使うとき

アプリにはまだデジタル署名がないため、初回起動時にシステムが警告を表示します。

**Windows:** `DescarregadorVideos.exe` を右クリック → **プロパティ**（Properties）→ **許可する**（Unblock）にチェック → **OK**。「Windows によって PC が保護されました」と表示されたら：**詳細情報 → 実行**（More info → Run anyway）。

**macOS:**
1. ファイルを展開し、アプリを**アプリケーション**（Applications）フォルダにドラッグします。
2. アプリを開きます。macOS が開発元を確認できないと表示します。
3. **システム設定 → プライバシーとセキュリティ**（Privacy & Security）を開き、下のほうにある**このまま開く**（Open Anyway）をクリックします。

またはターミナルで： `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

その後、アプリが Node.js、yoinks、yt-dlp、FFmpeg を公式の配布元から自動でダウンロードします。進み具合はウインドウ下部のログで確認できます。yt-dlp はアプリを開くたびに更新されるので、YouTube を使い続けられます。

## よくある問題

- **YouTube のダウンロードに失敗する：** ほとんどの場合、yt-dlp が古いのが原因です。アプリを閉じてもう一度開くと更新されます。
- **ウイルス対策ソフトが `yt-dlp.exe` を削除する：** よくある誤検知です。`%USERPROFILE%\.yoinks\bin` を除外に追加してください。
- **問題を調べるためのログ：**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

それでも解決しない場合は、[issue を作成](https://github.com/losimo/CineOliva/issues/new/choose)してログを添付してください。

## 言語

アプリ（Mac 版）とこのページは 18 言語で利用できます。翻訳は、より多くの人に届けて使いやすくするために用意したもので、完成品ではありません。改善の提案や修正、そして言語を担当してくださるネイティブスピーカーの方を歓迎します。詳しくは [Contributing](CONTRIBUTING.md#translations) をご覧ください。Windows 版は今のところカタルーニャ語のみで、翻訳は今後のバージョンで追加されます。

## 合法的な利用

著作権と各プラットフォームの利用規約を守ってください。保存する権利があるものだけをダウンロードしてください：自分の動画、自由なライセンスのコンテンツ、または所有者が許可しているものです。このアプリは DRM などのコピー防止を回避しません。

## ライセンス

コード：[GNU GPL v3.0 以降](LICENSE)。ドキュメントとアイコン：[CC BY-SA 4.0](LICENSE-DOCS)。

YouTube は Google LLC の商標です。CineOliva は独立したプロジェクトであり、Google、YouTube、および yoinks、yt-dlp、FFmpeg の作者とは関係ありません。

技術的な詳細とソースからのビルド方法：[英語の README](README.md)。

## 応援

このアプリが役に立ったら、[コーヒーを一杯おごってください ☕](https://buymeacoffee.com/albertsimo)。
