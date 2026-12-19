# CineOliva · Descarregador de vídeos per a Windows i macOS

[![Última versió](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![Llicència: GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#baixar) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#baixar) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Aplicació d'escriptori per descarregar molts vídeos de cop, de YouTube i de més de 1.800 webs. Enganxes els enllaços, marques vídeo o àudio i prems **Descarregar**. No cal configurar res ni fer servir la línia d'ordres: la primera vegada que l'obres, instal·la sola el que necessita.

Fa servir [yoinks](https://github.com/pablostanley/yoinks) i el seu motor, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![L'aplicació a macOS, en català](docs/captures/ca.png)

## Què fa

- Un enllaç per fila. A la primera columna surt el **títol** de cada vídeo, perquè vegis què has afegit i què et falta.
- A cada fila tries **Vídeo** (sempre a la màxima qualitat, MP4) i/o **Àudio** (MP3).
- Pots marcar o desmarcar una columna sencera de cop.
- Pots triar una **carpeta** per a cada fila o una per a totes. Si la deixes buida, es guarda a **Descàrregues**.
- Les URL de YouTube es netegen soles: `…watch?v=XXXX&list=…&index=3` queda com `…watch?v=XXXX`.
- **Els enllaços copiats s'afegeixen sols.** Mentre l'aplicació és oberta, cada enllaç de vídeo que copiïs de YouTube, Vimeo, TikTok, Instagram, X i altres webs conegudes entra directament a la llista. Els altres enllaços no s'afegeixen sols, perquè la llista no s'embruti, però els pots continuar enganxant a mà. Ho pots desactivar amb la casella **Afegir els enllaços copiats**.
- **T'avisa quan hi ha una versió nova.** En obrir-se, l'app ho consulta a GitHub; si n'hi ha una de més nova, surt un enllaç al peu de la finestra. No baixa ni canvia res tota sola.
- La mateixa aplicació, amb el mateix funcionament, a Windows 11 i a macOS (Apple Silicon i Intel).

## Baixar

Ves a **[Releases](https://github.com/losimo/CineOliva/releases/latest)** i baixa:

| Sistema | Fitxer |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 o posterior | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## La primera vegada

L'aplicació encara no està signada digitalment, per això el sistema avisa la primera vegada que l'obres.

**Windows:** clic dret a `DescarregadorVideos.exe` → **Propietats** → marca **Desbloqueja** → **D'acord**. Si apareix "El Windows ha protegit l'ordinador": **Més informació → Executa igualment**.

**macOS:**
1. Descomprimeix el fitxer i arrossega l'aplicació a **Aplicacions**.
2. Obre-la. macOS dirà que no pot comprovar-ne el desenvolupador.
3. Ves a **Configuració del Sistema → Privadesa i seguretat** i, a baix de tot, clica **Obre igualment**.

També ho pots fer des del Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Després, l'aplicació prepara sola les dependències. Ho veuràs al registre de la part de baix de la finestra:

| | Windows | macOS |
|---|---|---|
| Node.js 18 o posterior | `winget` o l'instal·lador oficial (demana permís d'administrador) | Es baixa a `~/Library/Application Support/CineOliva` (sense contrasenya) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (o a la carpeta de l'aplicació, si la global no és teva) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (les mateixes carpetes que fa servir yoinks) |
| FFmpeg | Ve amb yoinks (`ffmpeg-static`) | Ve amb yoinks (`ffmpeg-static`) |

Tot es baixa de la font oficial. yt-dlp s'actualitza cada vegada que obres l'aplicació, i això és el que fa que YouTube continuï funcionant.

## Com es fa servir

| Per... | Fes això |
|---|---|
| Afegir enllaços | Copia'ls (un per línia) i clica **Enganxar URL**, o prem Ctrl+V (Windows) / ⌘V a la llista (Mac). També els pots escriure a mà. |
| Triar vídeo o àudio | Marca les caselles de cada fila. Clica la capçalera **Vídeo** o **Àudio** per canviar tota la columna. |
| Triar la carpeta | Un nom (`Concerts`) crea `Descàrregues/Concerts`. Una ruta completa (`D:\Vídeos`, `/Volumes/Disc/Vídeos`) es fa servir tal qual. |
| Descarregar | **Descarregar**. La columna **Estat** mostra el percentatge, la velocitat i el resultat. |

> **Vídeos en 4K al Mac:** la màxima qualitat de YouTube sovint és AV1 o VP9, i QuickTime no sempre els pot obrir. Fes servir [IINA](https://iina.io) o [VLC](https://www.videolan.org).

## Idiomes

L'aplicació (al Mac) i aquesta pàgina estan disponibles en 18 idiomes. S'han traduït amb l'objectiu d'arribar a més gent i facilitar-ne l'ús, no com una feina acabada: estem oberts a rebre propostes de millora, i també persones natives que es vulguin responsabilitzar d'un idioma. Mira la [guia per contribuir](CONTRIBUTING.ca.md#traduccions).

A Windows, de moment, l'aplicació és en català; les traduccions hi arribaran a la propera versió.

## Problemes habituals

- **"L'execució d'scripts està desactivada en aquest sistema"** (npm a Windows): l'aplicació no en depèn, i a més ho arregla per al teu usuari.
- **`EACCES` en instal·lar amb npm** (Mac): l'aplicació instal·la yoinks a la seva pròpia carpeta.
- **Una descàrrega de YouTube falla:** gairebé sempre és perquè yt-dlp és antic. Tanca l'aplicació i torna-la a obrir perquè s'actualitzi.
- **L'antivirus esborra `yt-dlp.exe`:** és un fals positiu habitual. Afegeix una excepció per a `%USERPROFILE%\.yoinks\bin`.
- **Registre per diagnosticar:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Si continua sense funcionar, [obre una incidència](https://github.com/losimo/CineOliva/issues/new/choose) i adjunta-hi el registre. Hi ha més detalls de Windows a [windows/LLEGEIX-ME.md](windows/LLEGEIX-ME.md).

## Per què no s'executa directament `yoinks`?

yoinks (v0.3.1) és interactiu: tries el format amb el teclat, i encara no té opcions per automatitzar-lo (`--best`, `--mp3` i `-o carpeta` són al seu full de ruta). Per això l'aplicació l'instal·la i fa servir directament el seu motor (yt-dlp + FFmpeg) amb les opcions de màxima qualitat i de carpeta.

## Compilar-ho tu mateix

**Windows** (`windows/`): doble clic a `Compilar-EXE.bat`, que fa servir el compilador de C# que porta Windows. O bé, amb el SDK de .NET, des de qualsevol sistema:

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`): només cal Xcode o les Command Line Tools (`xcode-select --install`):

```
./macos/build-app.sh        # crea macos/dist/Descarregador de vídeos.app i el .zip
```

## Fes-ne un ús legal

Respecta els drets d'autor i les condicions d'ús de cada plataforma. Descarrega només contingut que tinguis dret a guardar: els teus vídeos, contingut amb llicència lliure o contingut que el propietari permeti descarregar. L'aplicació no salta cap DRM ni cap altra protecció contra còpia.

## Contribuir

Els informes d'errors, les traduccions i les correccions són benvinguts. Llegeix la [guia per contribuir](CONTRIBUTING.ca.md) i el [codi de conducta](docs/conduct.ca.md). Per informar d'una vulnerabilitat, consulta la [política de seguretat](SECURITY.ca.md) en lloc d'obrir una incidència pública.

## Llicència

- Codi: [GNU General Public License v3.0 o posterior](LICENSE). El pots fer servir, estudiar, compartir i modificar. Si distribueixes una versió modificada, ha de mantenir la mateixa llicència i anar amb el codi font.
- Documentació i icona de l'aplicació: [CC BY-SA 4.0](LICENSE-DOCS).

## Marques

YouTube és una marca de Google LLC. CineOliva és un projecte independent, sense cap relació amb Google, YouTube ni els autors de yoinks, yt-dlp o FFmpeg, ni avalat per ells. Els seus noms només s'utilitzen per dir amb què funciona l'aplicació.

## Crèdits

L'aplicació no inclou cap d'aquests programes: els baixa de les seves fonts oficials la primera vegada que l'obres.

- [yoinks](https://github.com/pablostanley/yoinks), de Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), a través de [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Suport

Si l'aplicació t'és útil, pots [convidar-me a un cafè ☕](https://buymeacoffee.com/albertsimo).
