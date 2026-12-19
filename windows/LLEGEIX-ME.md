# Descarregador de vídeos (Windows 11)

Aplicació d'escriptori per descarregar molts vídeos de cop, de YouTube i de més de 1.800 webs.
Fa servir [yoinks](https://github.com/pablostanley/yoinks) i el seu motor, **yt-dlp** + **ffmpeg**.
Forma part de [CineOliva](https://github.com/losimo/CineOliva), que també té versió per a macOS.

## L'executable (.exe)

**`DescarregadorVideos.exe`** ja està compilat i porta l'aplicació a dins. Només cal copiar aquest fitxer al PC amb Windows 11 (on vulguis: Escriptori, `Program Files`...). Funciona amb .NET Framework 4.8, que ja ve amb Windows 11.

Si canvies `DescarregadorVideos.ps1`, cal tornar a compilar-lo:
- **A Windows:** doble clic a **`Compilar-EXE.bat`**. Fa servir el compilador que porta Windows i no cal instal·lar res.
- **Amb el SDK de .NET (Windows, Mac o Linux):** `dotnet build exe/Descarregador.csproj -c Release -o bin-build`

Si l'aplicació falla en arrencar, l'error es mostra en una finestra i es guarda a `%LOCALAPPDATA%\DescarregadorVideos\errors.log`.

> Si portes l'exe a **un altre** ordinador, és possible que SmartScreen o l'antivirus l'avisin perquè no està signat digitalment. Si el compiles al mateix PC on el fas servir, això no passa.

## Primera execució

1. Obre **`DescarregadorVideos.exe`** (o, si no vols l'exe, **`Iniciar-Descarregador.bat`**).
2. La primera vegada, l'aplicació comprova i instal·la el que falti (el progrés surt a la part de baix):
   - **Node.js LTS** (amb `winget` o, si no hi és, amb l'instal·lador oficial). Windows demanarà permís d'administrador.
   - **yoinks** (`npm install -g yoinks`).
   - **ffmpeg** (ve amb yoinks a través de `ffmpeg-static`; si no, amb `winget`).
   - **yt-dlp** (a `%USERPROFILE%\.yoinks\bin`, la mateixa carpeta que fa servir yoinks). Cada vegada que obres l'aplicació, s'actualitza.

> Si Windows SmartScreen diu "Windows ha protegit l'ordinador": *Més informació → Executa igualment*.

## Com es fa servir

| Acció | Com |
|---|---|
| Afegir URL | Copia-les (una per línia) i clica **Enganxar URL** o prem **Ctrl+V** a la finestra. També les pots escriure a l'última fila. Les URL de YouTube es netegen soles (sense `&list=`, `&t=`...). |
| Títol | La primera columna mostra el títol de cada vídeo (o el nom de la llista), perquè sàpigues què hi ha a cada fila. Triga uns segons a sortir. |
| Vídeo / Àudio | Marca les caselles de cada fila. El vídeo sempre es baixa a la **màxima qualitat** (MP4) i l'àudio en **MP3** de la millor qualitat. |
| Marcar-ho tot | **Seleccionar-ho tot** / **Desseleccionar-ho tot**, o clica la capçalera *Vídeo* o *Àudio* per canviar només aquella columna. |
| Carpeta | Columna **Carpeta** (per fila) o camp **Carpeta per a totes**. Un nom (`Concerts`) crea `Descàrregues\Concerts`. Una ruta completa (`D:\Vídeos`) es fa servir tal qual. **Si queda buit → Descàrregues.** |
| Descarregar | **Descarregar**. La columna *Estat* mostra el percentatge, la velocitat i el resultat. |

## Problemes previstos i com es resolen

| Problema | Què fa l'aplicació |
|---|---|
| *"npm.ps1 no se puede cargar… la ejecución de scripts está deshabilitada"* | El `.bat` obre l'aplicació amb `-ExecutionPolicy Bypass` (només per a aquesta execució) i crida `npm.cmd`, no `npm.ps1`. A més, posa la política de l'usuari a `RemoteSigned` perquè `npm` també funcioni a PowerShell. Si la fixa l'empresa (GPO), ho diu i continua. |
| Node.js no instal·lat o anterior a la v18 | Instal·la Node.js LTS. |
| `ENOENT … AppData\Roaming\npm` | Crea la carpeta. |
| `EPERM` / `EBUSY` / `EINTEGRITY` en instal·lar | Fa `npm cache clean --force` i torna a provar. |
| Certificats SSL (proxy corporatiu o antivirus) i errors de xarxa | Ho diagnostica i explica què cal configurar. |
| L'antivirus esborra `yt-dlp.exe` o `ffmpeg.exe` | Ho detecta i diu quina carpeta cal afegir a les excepcions. |
| "Node instal·lat però no es troba" | Torna a llegir el PATH del registre sense reiniciar. |
| La carpeta Descàrregues és a OneDrive o en un altre disc | Llegeix la ubicació real des del registre de Windows. |
| YouTube falla perquè yt-dlp és antic | `yt-dlp -U` cada vegada que s'obre l'aplicació. |
| Caràcters no permesos al nom de la carpeta | Els substitueix per `_`. |

Si alguna cosa falla i no es veu cap finestra, executa `Iniciar-Descarregador.bat debug` des d'una consola (`cmd`) per veure l'error.

## Per què no s'executa l'ordre `yoinks` directament?

yoinks (v0.3.1) és interactiu: tries el format amb el teclat, i encara no té opcions per automatitzar-lo (`--best`, `--mp3`, `-o carpeta` són al seu full de ruta). Per això l'aplicació fa servir directament el seu motor (yt-dlp + ffmpeg). Quan yoinks tingui aquestes opcions, es podrà canviar.

> Respecta els drets d'autor i les condicions de cada plataforma.

## Proves (per a desenvolupadors)

- Comprovar la sintaxi de l'script: `dotnet run -c Release --project eines/pscheck -- DescarregadorVideos.ps1`
- Provar la neteja d'URL: `dotnet run -c Release --project eines/pstest -- DescarregadorVideos.ps1 Get-CleanUrl eines/pstest/proves-cleanurl.ps1`
- Provar com es passen els arguments a yt-dlp (cometes i barres invertides): `dotnet run -c Release --project eines/pstest -- DescarregadorVideos.ps1 Q eines/pstest/proves-quote.ps1` (fa servir `/usr/bin/printf`: executa-ho a Mac o Linux)

## Suport

Si l'aplicació t'és útil, pots [convidar-me a un cafè ☕](https://buymeacoffee.com/albertsimo).
