# Contributing Guide

[Català](CONTRIBUTING.ca.md) · [English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md)

CineOliva is a small app with one clear goal: let someone who is not technical download videos without ever opening a terminal. Every contribution is measured against that goal. Good faith is the starting point, but openness does not mean accepting any change.

## Before you start

Pick the right channel:

| You have... | Do... |
|---|---|
| Something that does not work | Open a bug report (there is a form). |
| A question about using it | Open a blank issue. |
| An idea or a new feature | Open a blank issue and describe it before writing code. |
| A translation | See [Translations](#translations). |
| A vulnerability | Never a public issue: see [SECURITY.md](SECURITY.md). |

For small, obvious bugs, a direct pull request is welcome. For anything larger, open an issue first. A well-made pull request that has to be turned down over a decision that could have been settled in two lines of an issue is the worst outcome for everybody.

## What is welcome

- Bug fixes, ideally with a test.
- Translations of the app and of the documentation.
- Documentation improvements, especially for the problems people actually run into.
- Fixes for new versions of Windows, macOS, Node.js, yoinks or yt-dlp.

## Red lines

These are not negotiated through a pull request:

1. **The interface stays simple.** One window, one list, one button to download. A new option needs a very good reason, and a new setting screen needs an even better one.
2. **Windows and macOS behave the same.** A change in how links are cleaned, how folders are chosen or which yt-dlp options are used goes into both apps in the same pull request, with its test on both.
3. **No password unless it cannot be avoided.** On macOS everything installs into the user's folders. On Windows only the Node.js installer asks for administrator rights.
4. **Dependencies come from their official sources, at run time.** No binaries in the repository and none inside the app: yoinks, yt-dlp, FFmpeg and Node.js are downloaded the first time it opens.
5. **Nothing leaves the computer** except what is needed to download the videos and the dependencies, and one anonymous request to GitHub at start-up to see if there is a newer version. No telemetry, no analytics, no accounts.

## Changes that always need an issue first

- The dependency setup: what is installed, from where and with which permissions.
- The Windows execution policy change and the in-process PowerShell host of the `.exe`.
- How processes are started and stopped (cancelling must never leave anything running).
- New dependencies of any kind.

## Pull requests

Every pull request should say:

- What changes and why.
- How you tested it, and on which systems (Windows 11, macOS on Apple Silicon or Intel).
- Whether the user will see any difference.

If the change alters something the README describes, update the README in the same pull request (the English one is enough; the other languages follow).

## Translations

The app (on Mac) and the README are in 18 languages: Catalan, English, Spanish, Brazilian Portuguese, French, German, Italian, Russian, Simplified Chinese, Japanese, Korean, Hindi, Indonesian, Vietnamese, Turkish, Arabic, Persian and Swahili. English, Catalan and Spanish are maintained by the author. The rest were translated with the help of an AI assistant, to reach more people and make the app easier to use, not as finished work. That is why we welcome feedback and corrections, and native speakers who want to take care of a language: whoever does gets named here.

**How to translate the app.** No programming needed. Each language is one text file in [`lang/`](lang/), named with its code (`fr.strings`, `zh-Hans.strings`…). Each line pairs the Catalan text, which is the key and must not change, with its translation:

```
"Descarregar" = "Télécharger";
```

- Keep `%@`, `%1$@`, `%2$@` as they are: the app puts a name, a path or a number there. In `%1$@`/`%2$@` you can swap the order if your language needs it.
- Keep the brand names (YouTube, yt-dlp, FFmpeg, Node.js) and keyboard symbols (⌘, ⇧).
- For the usual words (Cancel, Paste, Browse, Downloads…), use the ones the operating system already uses in your language. [translatewiki.net](https://translatewiki.net/) and your language's style guide help.
- Check the file with `python3 lang/comprova.py`: it reports missing or extra keys and mismatched `%@`.
- A new language: copy `en.strings`, translate it, and add its code to `CFBundleLocalizations` in `macos/Resources/Info.plist`.

**See it in your language.** After `macos/build-app.sh`, open the app forcing a language:

```bash
open -n "macos/dist/Descarregador de vídeos.app" --args -AppleLanguages '(fr)'
```

To regenerate a screenshot for the README (it adds a few Creative Commons videos, downloads them to `~/Downloads/CineOliva` and saves the window): add `-CineOlivaCaptura "$PWD/docs/captures/fr.png"`.

**Windows.** For now the Windows app is in Catalan only. The next version will read the same `lang/*.strings` files, so a translation done for the Mac will also serve Windows.

**The README.** Each language has its `README.<code>.md`. Corrections are welcome as a pull request; if a change in the English README is not yet in yours, say so in the pull request.

## Code language

Code comments, variable names and the app's text are in Catalan, because that is how the project started. Issues and pull requests in English, Catalan or Spanish are all fine.

## Version numbers

The project follows [semantic versioning](https://semver.org). The question that settles it is what the number tells somebody deciding whether to update: nothing they will notice goes in the third number, something that looks or behaves differently goes in the second, and something they rely on possibly being gone goes in the first.

Windows and macOS share the version number. It lives in three places, and all three change together:

- `windows/DescarregadorVideos.ps1` (`$script:AppVersion`)
- `windows/exe/Launcher.cs` (`AssemblyVersion`, `AssemblyFileVersion`, `AssemblyInformationalVersion`)
- `macos/Sources/Descarregador/App.swift` (`AppInfo.version`)

Every release gets an entry in [CHANGELOG.md](CHANGELOG.md).

## Tests

The link cleaning has the same 15 test cases on both platforms. If you change it, add the new case to both files.

```bash
# Windows script: syntax check and link-cleaning tests (needs the .NET SDK, works on any system)
dotnet run -c Release --project windows/eines/pscheck -- windows/DescarregadorVideos.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Get-CleanUrl windows/eines/pstest/proves-cleanurl.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Q windows/eines/pstest/proves-quote.ps1   # Mac/Linux (/usr/bin/printf)
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Test-AutoAddUrl windows/eines/pstest/proves-autoadd.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Test-NewerVersion windows/eines/pstest/proves-versions.ps1

# macOS: link cleaning and destination folders
python3 lang/comprova.py
cd macos && swiftc -parse-as-library -o /tmp/proves Sources/Descarregador/UrlTools.swift Tests/*.swift && /tmp/proves
```

## Final note

Reviews will be clear and frank. Proposals are judged on what they do for the person using the app, not on the effort that went into them. If you are not sure whether an idea fits, ask in an issue before writing code.
