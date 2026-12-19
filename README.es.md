# CineOliva · Descargador de vídeos para Windows y macOS

[![Última versión](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![Licencia: GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#descargar) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#descargar) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Aplicación de escritorio para descargar muchos vídeos a la vez, de YouTube y de más de 1.800 webs. Pegas los enlaces, marcas vídeo o audio y pulsas **Descargar**. No hay nada que configurar ni línea de comandos: la primera vez que la abres, instala sola lo que necesita.

Usa [yoinks](https://github.com/pablostanley/yoinks) y su motor, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![La aplicación en macOS, en español](docs/captures/es.png)

## Qué hace

- Un enlace por fila. En la primera columna aparece el **título** de cada vídeo, para que veas qué has añadido y qué te falta.
- En cada fila eliges **Vídeo** (siempre en la máxima calidad, MP4) y/o **Audio** (MP3).
- Puedes marcar o desmarcar una columna entera de una vez.
- Puedes elegir una **carpeta** para cada fila o una para todas. Si la dejas vacía, se guarda en **Descargas**.
- Los enlaces de YouTube se limpian solos: `…watch?v=XXXX&list=…&index=3` queda como `…watch?v=XXXX`.
- **Los enlaces copiados se añaden solos.** Mientras la aplicación está abierta, cada enlace de vídeo que copies de YouTube, Vimeo, TikTok, Instagram, X y otras webs conocidas entra directamente en la lista. Los demás enlaces no se añaden solos, para que la lista no se ensucie, pero puedes seguir pegándolos a mano. Puedes desactivarlo con la casilla **Añadir los enlaces copiados**.
- **Te avisa cuando hay una versión nueva.** Al abrirse, la app lo consulta en GitHub; si hay una más nueva, aparece un enlace al pie de la ventana. No descarga ni cambia nada por sí sola.
- La misma aplicación, con el mismo funcionamiento, en Windows 11 y en macOS (Apple Silicon e Intel).

## Descargar

Ve a **[Releases](https://github.com/losimo/CineOliva/releases/latest)** y descarga:

| Sistema | Archivo |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 o posterior | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## La primera vez

La aplicación todavía no está firmada digitalmente, por eso el sistema avisa la primera vez que la abres.

**Windows:** clic derecho en `DescarregadorVideos.exe` → **Propiedades** → marca **Desbloquear** → **Aceptar**. Si aparece "Windows protegió su PC": **Más información → Ejecutar de todas formas**.

**macOS:**
1. Descomprime el archivo y arrastra la aplicación a **Aplicaciones**.
2. Ábrela. macOS dirá que no puede comprobar el desarrollador.
3. Ve a **Ajustes del Sistema → Privacidad y seguridad** y, abajo del todo, pulsa **Abrir igualmente**.

También desde el Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Después, la aplicación prepara sola las dependencias. Lo verás en el registro de la parte de abajo de la ventana:

| | Windows | macOS |
|---|---|---|
| Node.js 18 o posterior | `winget` o el instalador oficial (pide permiso de administrador) | Se descarga en `~/Library/Application Support/CineOliva` (sin contraseña) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (o en la carpeta de la aplicación, si la global no es tuya) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (las mismas carpetas que usa yoinks) |
| FFmpeg | Viene con yoinks (`ffmpeg-static`) | Viene con yoinks (`ffmpeg-static`) |

Todo se descarga de su fuente oficial. yt-dlp se actualiza cada vez que abres la aplicación, y eso es lo que hace que YouTube siga funcionando.

## Cómo se usa

| Para... | Haz esto |
|---|---|
| Añadir enlaces | Cópialos (uno por línea) y pulsa **Enganxar URL** (pegar), o pulsa Ctrl+V (Windows) / ⌘V en la lista (Mac). También puedes escribirlos. |
| Elegir vídeo o audio | Marca las casillas de cada fila. Pulsa la cabecera **Vídeo** o **Àudio** para cambiar toda la columna. |
| Elegir la carpeta | Un nombre (`Conciertos`) crea `Descargas/Conciertos`. Una ruta completa (`D:\Vídeos`, `/Volumes/Disco/Vídeos`) se usa tal cual. |
| Descargar | **Descarregar** (descargar). La columna **Estat** (estado) muestra el porcentaje, la velocidad y el resultado. |

> En el Mac la aplicación usa el idioma del sistema. En Windows, de momento, está en catalán (las traducciones llegarán en una versión posterior), por eso los nombres de los botones de esta tabla son los catalanes.

> **Vídeos en 4K en el Mac:** la máxima calidad de YouTube suele ser AV1 o VP9, y QuickTime no siempre puede abrirlos. Usa [IINA](https://iina.io) o [VLC](https://www.videolan.org).

## Idiomas

La aplicación (en el Mac) y esta página están disponibles en 18 idiomas. Se han traducido con el objetivo de llegar a más gente y facilitar su uso, no como un trabajo terminado: estamos abiertos a recibir propuestas de mejora, y también personas nativas que quieran responsabilizarse de un idioma. Consulta la [guía para contribuir](CONTRIBUTING.es.md#traducciones).

## Problemas habituales

- **"La ejecución de scripts está deshabilitada en este sistema"** (npm en Windows): la aplicación no depende de ello, y además lo arregla para tu usuario.
- **`EACCES` al instalar con npm** (Mac): la aplicación instala yoinks en su propia carpeta.
- **Falla una descarga de YouTube:** casi siempre es porque yt-dlp está desactualizado. Cierra la aplicación y vuelve a abrirla para que se actualice.
- **El antivirus borra `yt-dlp.exe`:** es un falso positivo habitual. Añade una excepción para `%USERPROFILE%\.yoinks\bin`.
- **Registro para diagnosticar:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Si sigue sin funcionar, [abre una incidencia](https://github.com/losimo/CineOliva/issues/new/choose) y adjunta el registro.

## ¿Por qué no se ejecuta directamente `yoinks`?

yoinks (v0.3.1) es interactivo: eliges el formato con el teclado, y todavía no tiene opciones para automatizarlo (`--best`, `--mp3` y `-o carpeta` están en su hoja de ruta). Por eso la aplicación lo instala y usa directamente su motor (yt-dlp + FFmpeg) con las opciones de máxima calidad y de carpeta.

## Compilarlo tú mismo

**Windows** (`windows/`): doble clic en `Compilar-EXE.bat`, que usa el compilador de C# que trae Windows. O bien, con el SDK de .NET, desde cualquier sistema:

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`): solo necesitas Xcode o las Command Line Tools (`xcode-select --install`):

```
./macos/build-app.sh        # crea macos/dist/Descarregador de vídeos.app y el .zip
```

## Úsala de forma legal

Respeta los derechos de autor y las condiciones de uso de cada plataforma. Descarga solo contenido que tengas derecho a guardar: tus vídeos, contenido con licencia libre o contenido cuyo propietario lo permita. La aplicación no se salta ningún DRM ni ninguna otra protección anticopia.

## Contribuir

Los informes de errores, las traducciones y las correcciones son bienvenidos. Lee la [guía para contribuir](CONTRIBUTING.es.md) y el [código de conducta](docs/conduct.es.md). Para informar de una vulnerabilidad, consulta la [política de seguridad](SECURITY.es.md) en lugar de abrir una incidencia pública.

## Licencia

- Código: [GNU General Public License v3.0 o posterior](LICENSE). Puedes usarlo, estudiarlo, compartirlo y modificarlo. Si distribuyes una versión modificada, debe mantener la misma licencia e ir acompañada del código fuente.
- Documentación e icono de la aplicación: [CC BY-SA 4.0](LICENSE-DOCS).

## Marcas

YouTube es una marca de Google LLC. CineOliva es un proyecto independiente, sin relación con Google, YouTube ni los autores de yoinks, yt-dlp o FFmpeg, ni avalado por ellos. Sus nombres solo se usan para decir con qué funciona la aplicación.

## Créditos

La aplicación no incluye ninguno de estos programas: los descarga de sus fuentes oficiales la primera vez que la abres.

- [yoinks](https://github.com/pablostanley/yoinks), de Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), a través de [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Apoyo

Si la aplicación te resulta útil, puedes [invitarme a un café ☕](https://buymeacoffee.com/albertsimo).
