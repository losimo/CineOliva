# CineOliva · Scaricatore di video per Windows e macOS

[![Ultima versione](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![Licenza: GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#scaricare) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#scaricare) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Un'app desktop per scaricare molti video in una volta, da YouTube e da oltre 1.800 altri siti. Incolla i link, spunta video o audio, premi **Scarica**. Niente da configurare e nessuna riga di comando: la prima volta che la apri, installa da sola ciò che le serve.

Si basa su [yoinks](https://github.com/pablostanley/yoinks) e sul suo motore, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![L'app su macOS, in italiano](docs/captures/it.png)

## Cosa fa

- Un link per riga. La prima colonna mostra il **titolo** di ogni video, così vedi cosa hai aggiunto e cosa manca.
- Per ogni riga, spunta **Video** (sempre alla massima qualità, MP4) e/o **Audio** (MP3).
- Spunta o togli la spunta a un'intera colonna in un colpo solo.
- Scegli una **cartella** per ogni riga, oppure una per tutte. Se resta vuota, i file vanno in **Download**.
- I link di YouTube si puliscono da soli: `…watch?v=XXXX&list=…&index=3` diventa `…watch?v=XXXX`.
- **I link copiati si aggiungono da soli.** Mentre l'app è aperta, ogni link video che copi da YouTube, Vimeo, TikTok, Instagram, X e altri siti noti entra direttamente nell'elenco. Gli altri link non vengono aggiunti da soli, così l'elenco resta pulito, ma puoi sempre incollarli a mano. Puoi disattivarlo con la casella **Aggiungi i link copiati**.
- **Ti avvisa quando c'è una nuova versione.** All'avvio l'app controlla su GitHub; se ce n'è una più recente, compare un link in fondo alla finestra. Non scarica né cambia nulla da sola.
- La stessa app, con lo stesso funzionamento, su Windows 11 e su macOS (Apple Silicon e Intel).

## Scaricare

Vai su **[Releases](https://github.com/losimo/CineOliva/releases/latest)** e scarica:

| Sistema | File |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 o successivo | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## La prima volta

L'app non è ancora firmata digitalmente, per questo il sistema ti avvisa la prima volta che la apri.

**Windows:** clic destro su `DescarregadorVideos.exe` → **Proprietà** → spunta **Annulla blocco** → **OK**. Se compare "PC protetto da Windows": **Ulteriori informazioni → Esegui comunque**.

**macOS:**
1. Decomprimi il file e trascina l'app in **Applicazioni**.
2. Aprila. macOS dice che non può verificare lo sviluppatore.
3. Vai in **Impostazioni di Sistema → Privacy e sicurezza** e, in fondo, fai clic su **Apri comunque**.

Oppure dal Terminale: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Poi l'app prepara da sola le sue dipendenze. Puoi seguirla nel registro in fondo alla finestra:

| | Windows | macOS |
|---|---|---|
| Node.js 18 o successivo | `winget` o il programma di installazione ufficiale (chiede i permessi di amministratore) | Scaricato in `~/Library/Application Support/CineOliva` (senza password) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (o nella cartella dell'app, se quella globale non è tua) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (le stesse cartelle che usa yoinks) |
| FFmpeg | Incluso con yoinks (`ffmpeg-static`) | Incluso con yoinks (`ffmpeg-static`) |

Tutto viene scaricato dalla fonte ufficiale. yt-dlp si aggiorna ogni volta che apri l'app, ed è questo che fa continuare a funzionare YouTube.

## Come si usa

| Per... | Fai così |
|---|---|
| Aggiungere link | Copiali (uno per riga) e fai clic su **Enganxar URL** (incolla), oppure premi Ctrl+V (Windows) / ⌘V sull'elenco (Mac). Puoi anche scriverli a mano. |
| Scegliere video o audio | Spunta le caselle di ogni riga. Fai clic sull'intestazione **Vídeo** o **Àudio** per cambiare tutta la colonna. |
| Scegliere la cartella | Un nome (`Concerti`) crea `Download/Concerti`. Un percorso completo (`D:\Video`, `/Volumes/Disco/Video`) viene usato così com'è. |
| Scaricare | **Descarregar** (scarica). La colonna **Estat** (stato) mostra la percentuale, la velocità e il risultato. |

> Su Mac l'app usa la lingua del sistema. Su Windows per ora è in catalano (le traduzioni arriveranno in una versione successiva), per questo i nomi dei pulsanti in questa tabella sono quelli catalani.

> **Video 4K su Mac:** la massima qualità di YouTube è spesso AV1 o VP9, che QuickTime non sempre riesce ad aprire. Usa [IINA](https://iina.io) o [VLC](https://www.videolan.org).

## Lingue

L'app (su Mac) e questa pagina sono disponibili in 18 lingue. Sono state tradotte per raggiungere più persone e rendere l'uso più semplice, non come un lavoro finito: suggerimenti e correzioni sono benvenuti, così come le persone madrelingua che vogliono occuparsi di una lingua. Vedi [Contributing](CONTRIBUTING.md#translations).

## Problemi comuni

- **"L'esecuzione di script è disabilitata nel sistema"** (npm su Windows): l'app non ne dipende, e in più lo sistema per il tuo utente.
- **`EACCES` durante l'installazione con npm** (Mac): l'app installa yoinks nella propria cartella.
- **Un download da YouTube non riesce:** quasi sempre perché yt-dlp non è aggiornato. Chiudi l'app e riaprila perché si aggiorni.
- **L'antivirus elimina `yt-dlp.exe`:** è un falso positivo frequente. Aggiungi un'eccezione per `%USERPROFILE%\.yoinks\bin`.
- **Registro per la diagnosi:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Se continua a non funzionare, [apri una segnalazione](https://github.com/losimo/CineOliva/issues/new/choose) e allega il registro.

## Perché non eseguire direttamente `yoinks`?

yoinks (v0.3.1) è interattivo: scegli il formato con la tastiera, e non ha ancora opzioni per automatizzarlo (`--best`, `--mp3` e `-o cartella` sono nella sua roadmap). Per questo l'app lo installa e usa direttamente il suo motore (yt-dlp + FFmpeg), con le opzioni di massima qualità e di cartella.

## Compilarla da te

**Windows** (`windows/`): doppio clic su `Compilar-EXE.bat`, che usa il compilatore C# incluso in Windows. Oppure, con il .NET SDK su qualsiasi sistema:

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`): servono solo Xcode o i Command Line Tools (`xcode-select --install`):

```
./macos/build-app.sh        # crea macos/dist/Descarregador de vídeos.app e il .zip
```

## Usala in modo legale

Rispetta il diritto d'autore e le condizioni d'uso di ogni piattaforma. Scarica solo contenuti che hai il diritto di conservare: i tuoi video, contenuti con licenza libera o contenuti il cui proprietario lo consente. L'app non aggira alcun DRM né altre protezioni dalla copia.

## Contribuire

Segnalazioni di bug, traduzioni e correzioni sono benvenute. Leggi la [guida per contribuire](CONTRIBUTING.md) e il [codice di condotta](CODE_OF_CONDUCT.md) (in inglese). Per segnalare una vulnerabilità, consulta la [politica di sicurezza](SECURITY.md) invece di aprire una segnalazione pubblica.

## Licenza

- Codice: [GNU General Public License v3.0 o successiva](LICENSE). Puoi usarlo, studiarlo, condividerlo e modificarlo. Se distribuisci una versione modificata, deve restare con la stessa licenza e con il codice sorgente.
- Documentazione e icona dell'app: [CC BY-SA 4.0](LICENSE-DOCS).

## Marchi

YouTube è un marchio di Google LLC. CineOliva è un progetto indipendente, non affiliato né approvato da Google, YouTube o dagli autori di yoinks, yt-dlp o FFmpeg. I loro nomi sono usati solo per indicare con cosa funziona l'app.

## Riconoscimenti

L'app non include nessuno di questi programmi: li scarica dalle loro fonti ufficiali la prima volta che la apri.

- [yoinks](https://github.com/pablostanley/yoinks), di Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), tramite [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Sostegno

Se l'app ti è utile, puoi [offrirmi un caffè ☕](https://buymeacoffee.com/albertsimo).
