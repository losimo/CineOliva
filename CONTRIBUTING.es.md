# Guía para contribuir

[Català](CONTRIBUTING.ca.md) · [English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md)

CineOliva es una aplicación pequeña con un objetivo claro: que una persona que no es técnica pueda descargar vídeos sin abrir nunca un terminal. Cada contribución se valora según ese objetivo. La buena fe es el punto de partida, pero que el proyecto sea abierto no significa que se acepte cualquier cambio.

## Antes de empezar

Elige el canal adecuado:

| Tienes... | Haz... |
|---|---|
| Algo que no funciona | Abre un informe de error (hay un formulario). |
| Una duda sobre cómo usarla | Abre una incidencia en blanco. |
| Una idea o una función nueva | Abre una incidencia en blanco y explícala antes de escribir código. |
| Una traducción | Consulta [Traducciones](#traducciones). |
| Una vulnerabilidad | Nunca una incidencia pública: consulta [SECURITY.es.md](SECURITY.es.md). |

Para errores pequeños y evidentes, una pull request directa es bienvenida. Para cualquier cosa más grande, abre antes una incidencia. Una pull request bien hecha que hay que rechazar por una decisión que se podía aclarar en dos líneas de una incidencia es el peor resultado para todos.

## Qué es bienvenido

- Correcciones de errores, mejor si llevan una prueba.
- Traducciones de la aplicación y de la documentación.
- Mejoras de la documentación, sobre todo para los problemas que la gente se encuentra de verdad.
- Adaptaciones a versiones nuevas de Windows, macOS, Node.js, yoinks o yt-dlp.

## Líneas rojas

Esto no se negocia con una pull request:

1. **La interfaz sigue siendo simple.** Una ventana, una lista y un botón para descargar. Una opción nueva necesita una muy buena razón, y una pantalla de configuración nueva, todavía más.
2. **Windows y macOS funcionan igual.** Un cambio en cómo se limpian los enlaces, cómo se eligen las carpetas o qué opciones de yt-dlp se usan va a las dos aplicaciones en la misma pull request, con su prueba en ambas.
3. **Ninguna contraseña si no es inevitable.** En macOS todo se instala en las carpetas del usuario. En Windows solo el instalador de Node.js pide permiso de administrador.
4. **Las dependencias vienen de sus fuentes oficiales, en tiempo de ejecución.** Ningún binario en el repositorio ni dentro de la aplicación: yoinks, yt-dlp, FFmpeg y Node.js se descargan la primera vez que se abre.
5. **No sale nada del ordenador** aparte de lo necesario para descargar los vídeos y las dependencias, y una consulta anónima a GitHub al abrirse para saber si hay una versión nueva. Sin telemetría, sin analíticas, sin cuentas.

## Cambios que siempre necesitan una incidencia antes

- La preparación de las dependencias: qué se instala, desde dónde y con qué permisos.
- El cambio de la directiva de ejecución de Windows y el anfitrión de PowerShell que lleva dentro el `.exe`.
- Cómo se inician y se detienen los procesos (cancelar no puede dejar nunca nada en marcha).
- Dependencias nuevas de cualquier tipo.

## Pull requests

Cada pull request debe decir:

- Qué cambia y por qué.
- Cómo lo has probado, y en qué sistemas (Windows 11, macOS con Apple Silicon o Intel).
- Si el usuario notará alguna diferencia.

Si el cambio modifica algo que describe el README, actualiza el README en la misma pull request (basta con el inglés; los demás idiomas se actualizan después).

## Traducciones

La aplicación (en Mac) y el README están en 18 idiomas: catalán, inglés, castellano, portugués de Brasil, francés, alemán, italiano, ruso, chino simplificado, japonés, coreano, hindi, indonesio, vietnamita, turco, árabe, persa y suajili. El inglés, el catalán y el castellano los mantiene el autor. El resto se han traducido con la ayuda de un asistente de IA, con el objetivo de llegar a más gente y facilitar la tarea, no como un trabajo terminado. Por eso estamos abiertos a recibir comentarios y correcciones, y personas nativas que quieran responsabilizarse de un idioma: quien lo haga aparecerá aquí con su nombre.

**Cómo traducir la aplicación.** No hace falta saber programar. Cada idioma es un archivo de texto en [`lang/`](lang/), con su código (`fr.strings`, `zh-Hans.strings`…). Cada línea empareja el texto en catalán, que es la clave y no debe cambiarse, con la traducción:

```
"Descarregar" = "Télécharger";
```

- Deja `%@`, `%1$@`, `%2$@` tal cual: la app pone ahí un nombre, una ruta o un número. Con `%1$@`/`%2$@` puedes cambiar el orden si tu idioma lo pide.
- Deja los nombres de marca (YouTube, yt-dlp, FFmpeg, Node.js) y los símbolos del teclado (⌘, ⇧).
- Para las palabras habituales (Cancelar, Pegar, Explorar, Descargas…), usa las que ya usa el sistema operativo en tu idioma. Te ayudan [translatewiki.net](https://translatewiki.net/) y el libro de estilo de tu idioma.
- Comprueba el archivo con `python3 lang/comprova.py`: avisa si faltan o sobran claves o si no cuadran los `%@`.
- Un idioma nuevo: copia `en.strings`, tradúcelo y añade su código a `CFBundleLocalizations` de `macos/Resources/Info.plist`.

**Verla en tu idioma.** Después de `macos/build-app.sh`, abre la app forzando el idioma:

```bash
open -n "macos/dist/Descarregador de vídeos.app" --args -AppleLanguages '(fr)'
```

Para rehacer la captura del README (añade unos cuantos vídeos Creative Commons, los descarga en `~/Downloads/CineOliva` y guarda la ventana): añade `-CineOlivaCaptura "$PWD/docs/captures/fr.png"`.

**Windows.** De momento la app de Windows solo está en catalán. Una versión posterior leerá los mismos archivos `lang/*.strings`, así que una traducción hecha para el Mac también servirá para Windows.

**El README.** Cada idioma tiene su `README.<código>.md`. Las correcciones son bienvenidas como pull request; si un cambio del README inglés aún no está en el tuyo, dilo en la pull request.

## Idioma del código

Los comentarios, los nombres de variables y los textos de la aplicación están en catalán, porque el proyecto empezó así. Las incidencias y las pull requests en inglés, catalán o castellano son todas bienvenidas.

## Números de versión

El proyecto sigue el [versionado semántico](https://semver.org). La pregunta que lo decide es qué le dice el número a quien tiene que decidir si actualiza: lo que no notará va en el tercer número, lo que se verá o funcionará diferente va en el segundo, y lo que puede dejar de funcionar como antes va en el primero.

Windows y macOS comparten el número de versión. Está en tres sitios, y los tres cambian a la vez:

- `windows/DescarregadorVideos.ps1` (`$script:AppVersion`)
- `windows/exe/Launcher.cs` (`AssemblyVersion`, `AssemblyFileVersion`, `AssemblyInformationalVersion`)
- `macos/Sources/Descarregador/App.swift` (`AppInfo.version`)

Cada versión tiene una entrada en [CHANGELOG.md](CHANGELOG.md).

## Pruebas

La limpieza de enlaces tiene los mismos 15 casos de prueba en las dos plataformas. Si la cambias, añade el caso nuevo a los dos archivos.

```bash
# Script de Windows: sintaxis y limpieza de enlaces (requiere el SDK de .NET, funciona en cualquier sistema)
dotnet run -c Release --project windows/eines/pscheck -- windows/DescarregadorVideos.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Get-CleanUrl windows/eines/pstest/proves-cleanurl.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Q windows/eines/pstest/proves-quote.ps1   # Mac/Linux (/usr/bin/printf)
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Test-AutoAddUrl windows/eines/pstest/proves-autoadd.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Test-NewerVersion windows/eines/pstest/proves-versions.ps1

# macOS: limpieza de enlaces y carpetas de destino
python3 lang/comprova.py
cd macos && swiftc -parse-as-library -o /tmp/proves Sources/Descarregador/UrlTools.swift Tests/*.swift && /tmp/proves
```

## Nota final

Las revisiones serán claras y francas. Las propuestas se valoran por lo que aportan a quien usa la aplicación, no por el esfuerzo dedicado. Si no sabes si una idea encaja, pregúntalo en una incidencia antes de escribir código.
