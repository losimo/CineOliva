# CineOliva · Video-Downloader für Windows und macOS

[![Neueste Version](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![Lizenz: GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#herunterladen) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#herunterladen) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Eine Desktop-App, mit der Sie viele Videos auf einmal herunterladen, von YouTube und von über 1.800 weiteren Websites. Links einfügen, Video oder Audio ankreuzen, **Herunterladen** drücken. Nichts einzurichten, keine Kommandozeile: Beim ersten Start installiert die App selbst, was sie braucht.

Sie basiert auf [yoinks](https://github.com/pablostanley/yoinks) und dessen Motor, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![Die App unter macOS, auf Deutsch](docs/captures/de.png)

## Was sie kann

- Ein Link pro Zeile. Die erste Spalte zeigt den **Titel** jedes Videos, damit Sie sehen, was schon drin ist und was noch fehlt.
- Pro Zeile **Video** (immer in der besten verfügbaren Qualität, MP4) und/oder **Audio** (MP3) ankreuzen.
- Eine ganze Spalte auf einmal an- oder abwählen.
- Einen **Ordner** pro Zeile oder einen für alle wählen. Bleibt er leer, landen die Dateien in **Downloads**.
- YouTube-Links werden automatisch bereinigt: aus `…watch?v=XXXX&list=…&index=3` wird `…watch?v=XXXX`.
- **Kopierte Links landen von selbst in der Liste.** Solange die App geöffnet ist, kommt jeder Video-Link, den Sie bei YouTube, Vimeo, TikTok, Instagram, X und anderen bekannten Websites kopieren, direkt in die Liste. Andere Links werden nicht automatisch hinzugefügt, damit die Liste sauber bleibt, Sie können sie aber weiterhin von Hand einfügen. Abschalten lässt sich das mit dem Kästchen **Kopierte Links hinzufügen**.
- **Sie meldet neue Versionen.** Beim Start fragt die App bei GitHub nach; gibt es eine neuere Version, erscheint unten im Fenster ein Link. Sie lädt und ändert nichts von selbst.
- Dieselbe App mit demselben Verhalten unter Windows 11 und macOS (Apple Silicon und Intel).

## Herunterladen

Unter **[Releases](https://github.com/losimo/CineOliva/releases/latest)** herunterladen:

| System | Datei |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 oder neuer | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## Beim ersten Mal

Die App ist noch nicht digital signiert. Deshalb warnt Ihr System beim ersten Öffnen.

**Windows:** Rechtsklick auf `DescarregadorVideos.exe` → **Eigenschaften** → **Zulassen** ankreuzen → **OK**. Wenn „Der Computer wurde durch Windows geschützt“ erscheint: **Weitere Informationen → Trotzdem ausführen**.

**macOS:**
1. Die Datei entpacken und die App in **Programme** ziehen.
2. Öffnen. macOS meldet, dass der Entwickler nicht überprüft werden kann.
3. **Systemeinstellungen → Datenschutz & Sicherheit** öffnen und ganz unten auf **Dennoch öffnen** klicken.

Oder im Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Danach richtet die App ihre Abhängigkeiten selbst ein. Sie können das im Protokoll unten im Fenster verfolgen:

| | Windows | macOS |
|---|---|---|
| Node.js 18 oder neuer | `winget` oder der offizielle Installer (fragt nach Administratorrechten) | Wird nach `~/Library/Application Support/CineOliva` geladen (ohne Passwort) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (oder in den Ordner der App, wenn der globale nicht Ihnen gehört) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (dieselben Ordner wie yoinks) |
| FFmpeg | Kommt mit yoinks (`ffmpeg-static`) | Kommt mit yoinks (`ffmpeg-static`) |

Alles wird von der offiziellen Quelle geladen. yt-dlp aktualisiert sich bei jedem Start der App, und genau das hält YouTube am Laufen.

## Bedienung

| Um... | So geht's |
|---|---|
| Links hinzuzufügen | Kopieren (einer pro Zeile) und auf **Enganxar URL** (einfügen) klicken, oder Strg+V (Windows) / ⌘V in der Liste (Mac) drücken. Sie können sie auch eintippen. |
| Video oder Audio zu wählen | Die Kästchen jeder Zeile ankreuzen. Ein Klick auf die Spaltenüberschrift **Vídeo** oder **Àudio** schaltet die ganze Spalte um. |
| Den Ordner zu wählen | Ein Name (`Konzerte`) legt `Downloads/Konzerte` an. Ein vollständiger Pfad (`D:\Videos`, `/Volumes/Platte/Videos`) wird unverändert verwendet. |
| Herunterzuladen | **Descarregar** (herunterladen). Die Spalte **Estat** (Status) zeigt Prozent, Geschwindigkeit und Ergebnis. |

> Auf dem Mac verwendet die App die Systemsprache. Unter Windows ist sie vorerst auf Katalanisch (die Übersetzungen kommen mit einer späteren Version), deshalb stehen in dieser Tabelle die katalanischen Bezeichnungen.

> **4K-Videos auf dem Mac:** Die beste Qualität bei YouTube ist oft AV1 oder VP9, die QuickTime nicht immer abspielen kann. Verwenden Sie [IINA](https://iina.io) oder [VLC](https://www.videolan.org).

## Sprachen

Die App (auf dem Mac) und diese Seite gibt es in 18 Sprachen. Sie wurden übersetzt, um mehr Menschen zu erreichen und die Bedienung zu erleichtern, nicht als fertige Arbeit: Rückmeldungen und Verbesserungen sind sehr willkommen, ebenso Muttersprachler, die eine Sprache betreuen möchten. Siehe [Contributing](CONTRIBUTING.md#translations).

## Häufige Probleme

- **„Die Ausführung von Skripts ist auf diesem System deaktiviert“** (npm unter Windows): Die App ist nicht darauf angewiesen und behebt es außerdem für Ihren Benutzer.
- **`EACCES` bei der Installation mit npm** (Mac): Die App installiert yoinks stattdessen in ihren eigenen Ordner.
- **Ein YouTube-Download schlägt fehl:** Fast immer ist yt-dlp veraltet. App schließen und neu öffnen, damit es sich aktualisiert.
- **Das Antivirenprogramm löscht `yt-dlp.exe`:** ein häufiger Fehlalarm. Fügen Sie eine Ausnahme für `%USERPROFILE%\.yoinks\bin` hinzu.
- **Protokoll zur Fehlersuche:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Wenn es danach immer noch nicht funktioniert, [eröffnen Sie ein Issue](https://github.com/losimo/CineOliva/issues/new/choose) und hängen Sie das Protokoll an.

## Warum nicht einfach `yoinks` ausführen?

yoinks (v0.3.1) ist interaktiv: Man wählt das Format per Tastatur, und es gibt noch keine Optionen zur Automatisierung (`--best`, `--mp3` und `-o Ordner` stehen auf seiner Roadmap). Deshalb installiert die App yoinks und steuert dessen Motor (yt-dlp + FFmpeg) direkt, mit den Optionen für beste Qualität und Zielordner.

## Selbst kompilieren

**Windows** (`windows/`): Doppelklick auf `Compilar-EXE.bat`, das den mit Windows gelieferten C#-Compiler verwendet. Oder mit dem .NET SDK auf jedem System:

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`): Sie brauchen nur Xcode oder die Command Line Tools (`xcode-select --install`):

```
./macos/build-app.sh        # erzeugt macos/dist/Descarregador de vídeos.app und die .zip
```

## Legal nutzen

Respektieren Sie das Urheberrecht und die Nutzungsbedingungen jeder Plattform. Laden Sie nur Inhalte herunter, die Sie behalten dürfen: eigene Videos, frei lizenzierte Inhalte oder Inhalte, deren Rechteinhaber das erlaubt. Die App umgeht weder DRM noch einen anderen Kopierschutz.

## Mitmachen

Fehlerberichte, Übersetzungen und Korrekturen sind willkommen. Lesen Sie den [Leitfaden für Beiträge](CONTRIBUTING.md) und den [Verhaltenskodex](CODE_OF_CONDUCT.md) (auf Englisch). Sicherheitslücken melden Sie bitte gemäß der [Sicherheitsrichtlinie](SECURITY.md), nicht in einem öffentlichen Issue.

## Lizenz

- Code: [GNU General Public License v3.0 oder später](LICENSE). Sie dürfen ihn nutzen, untersuchen, weitergeben und verändern. Wer eine veränderte Version verbreitet, muss sie unter derselben Lizenz und mit Quellcode weitergeben.
- Dokumentation und App-Symbol: [CC BY-SA 4.0](LICENSE-DOCS).

## Marken

YouTube ist eine Marke der Google LLC. CineOliva ist ein unabhängiges Projekt, weder mit Google, YouTube noch den Autoren von yoinks, yt-dlp oder FFmpeg verbunden oder von ihnen unterstützt. Ihre Namen werden nur genannt, um zu sagen, womit die App arbeitet.

## Danksagungen

Die App enthält keines dieser Programme. Sie lädt sie beim ersten Start von ihren offiziellen Quellen herunter.

- [yoinks](https://github.com/pablostanley/yoinks), von Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), über [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Unterstützung

Wenn Ihnen die App nützt, können Sie mir [einen Kaffee spendieren ☕](https://buymeacoffee.com/albertsimo).
