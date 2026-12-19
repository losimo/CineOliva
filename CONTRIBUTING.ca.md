# Guia per contribuir

[Català](CONTRIBUTING.ca.md) · [English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md)

CineOliva és una aplicació petita amb un objectiu clar: que una persona que no és tècnica pugui descarregar vídeos sense obrir mai un terminal. Cada contribució es valora segons aquest objectiu. La bona fe és el punt de partida, però que el projecte sigui obert no vol dir que s'accepti qualsevol canvi.

## Abans de començar

Tria el canal adequat:

| Tens... | Fes... |
|---|---|
| Alguna cosa que no funciona | Obre un informe d'error (hi ha un formulari). |
| Un dubte sobre com fer-la servir | Obre una incidència en blanc. |
| Una idea o una funció nova | Obre una incidència en blanc i explica-la abans d'escriure codi. |
| Una traducció | Mira [Traduccions](#traduccions). |
| Una vulnerabilitat | Mai una incidència pública: mira [SECURITY.ca.md](SECURITY.ca.md). |

Per a errors petits i evidents, una pull request directa és benvinguda. Per a qualsevol cosa més gran, obre abans una incidència. Una pull request ben feta que s'ha de rebutjar per una decisió que es podia aclarir en dues línies d'una incidència és el pitjor resultat per a tothom.

## Què és benvingut

- Correccions d'errors, millor si porten una prova.
- Traduccions de l'aplicació i de la documentació.
- Millores de la documentació, sobretot per als problemes que la gent es troba de debò.
- Adaptacions a versions noves de Windows, macOS, Node.js, yoinks o yt-dlp.

## Línies vermelles

Això no es negocia amb una pull request:

1. **La interfície continua sent simple.** Una finestra, una llista i un botó per descarregar. Una opció nova necessita una molt bona raó, i una pantalla de configuració nova, encara més.
2. **Windows i macOS funcionen igual.** Un canvi en com es netegen els enllaços, com es trien les carpetes o quines opcions de yt-dlp es fan servir va a les dues aplicacions a la mateixa pull request, amb la seva prova a totes dues.
3. **Cap contrasenya si no és inevitable.** A macOS tot s'instal·la a les carpetes de l'usuari. A Windows només l'instal·lador de Node.js demana permís d'administrador.
4. **Les dependències venen de les seves fonts oficials, en temps d'execució.** Cap binari al repositori ni dins de l'aplicació: yoinks, yt-dlp, FFmpeg i Node.js es baixen la primera vegada que s'obre.
5. **No surt res de l'ordinador** a part del que cal per descarregar els vídeos i les dependències, i una consulta anònima a GitHub en obrir-se per saber si hi ha una versió nova. Sense telemetria, sense analítiques, sense comptes.

## Canvis que sempre necessiten una incidència abans

- La preparació de les dependències: què s'instal·la, d'on i amb quins permisos.
- El canvi de la política d'execució de Windows i l'amfitrió de PowerShell que porta dins el `.exe`.
- Com s'inicien i s'aturen els processos (cancel·lar no pot deixar mai res en marxa).
- Dependències noves de qualsevol mena.

## Pull requests

Cada pull request ha de dir:

- Què canvia i per què.
- Com ho has provat, i en quins sistemes (Windows 11, macOS amb Apple Silicon o Intel).
- Si l'usuari hi notarà alguna diferència.

Si el canvi modifica alguna cosa que descriu el README, actualitza el README a la mateixa pull request (n'hi ha prou amb l'anglès; els altres idiomes s'actualitzen després).

## Traduccions

L'aplicació (al Mac) i el README són en 18 idiomes: català, anglès, castellà, portuguès del Brasil, francès, alemany, italià, rus, xinès simplificat, japonès, coreà, hindi, indonesi, vietnamita, turc, àrab, persa i suahili. L'anglès, el català i el castellà els manté l'autor. La resta s'han traduït amb l'ajuda d'un assistent d'IA, amb l'objectiu d'arribar a més gent i facilitar la tasca, no com una feina acabada. Per això estem oberts a rebre comentaris i correccions, i persones natives que es vulguin responsabilitzar d'un idioma: qui ho faci sortirà aquí amb el seu nom.

**Com traduir l'aplicació.** No cal saber programar. Cada idioma és un fitxer de text a [`lang/`](lang/), amb el seu codi (`fr.strings`, `zh-Hans.strings`…). Cada línia aparella el text en català, que és la clau i no s'ha de canviar, amb la traducció:

```
"Descarregar" = "Télécharger";
```

- Deixa `%@`, `%1$@`, `%2$@` tal com són: l'app hi posa un nom, una ruta o un número. Amb `%1$@`/`%2$@` pots canviar-ne l'ordre si el teu idioma ho demana.
- Deixa els noms de marca (YouTube, yt-dlp, FFmpeg, Node.js) i els símbols del teclat (⌘, ⇧).
- Per a les paraules habituals (Cancel·la, Enganxa, Navega, Baixades…), fes servir les que ja fa servir el sistema operatiu en el teu idioma. T'hi ajuden [translatewiki.net](https://translatewiki.net/) i el llibre d'estil del teu idioma.
- Comprova el fitxer amb `python3 lang/comprova.py`: avisa si falten o sobren claus o si no quadren els `%@`.
- Un idioma nou: copia `en.strings`, tradueix-lo i afegeix el codi a `CFBundleLocalizations` de `macos/Resources/Info.plist`.

**Veure-la en el teu idioma.** Després de `macos/build-app.sh`, obre l'app forçant l'idioma:

```bash
open -n "macos/dist/Descarregador de vídeos.app" --args -AppleLanguages '(fr)'
```

Per tornar a fer la captura del README (afegeix uns quants vídeos Creative Commons, els baixa a `~/Downloads/CineOliva` i desa la finestra): afegeix `-CineOlivaCaptura "$PWD/docs/captures/fr.png"`.

**Windows.** De moment l'app de Windows només és en català. Una versió posterior llegirà els mateixos fitxers `lang/*.strings`, de manera que una traducció feta per al Mac també servirà per a Windows.

**El README.** Cada idioma té el seu `README.<codi>.md`. Les correccions són benvingudes com a pull request; si un canvi del README anglès encara no és al teu, digues-ho a la pull request.

## Idioma del codi

Els comentaris, els noms de variables i els textos de l'aplicació són en català, perquè el projecte va començar així. Les incidències i les pull requests en anglès, català o castellà són totes benvingudes.

## Números de versió

El projecte segueix el [versionat semàntic](https://semver.org). La pregunta que ho decideix és què diu el número a qui ha de decidir si actualitza: el que no notarà va al tercer número, el que es veurà o funcionarà diferent va al segon, i el que pot deixar de funcionar com abans va al primer.

Windows i macOS comparteixen el número de versió. És en tres llocs, i tots tres canvien alhora:

- `windows/DescarregadorVideos.ps1` (`$script:AppVersion`)
- `windows/exe/Launcher.cs` (`AssemblyVersion`, `AssemblyFileVersion`, `AssemblyInformationalVersion`)
- `macos/Sources/Descarregador/App.swift` (`AppInfo.version`)

Cada versió té una entrada a [CHANGELOG.md](CHANGELOG.md).

## Proves

La neteja d'enllaços té els mateixos 15 casos de prova a les dues plataformes. Si la canvies, afegeix el cas nou als dos fitxers.

```bash
# Script de Windows: sintaxi i neteja d'enllaços (cal el SDK de .NET, funciona a qualsevol sistema)
dotnet run -c Release --project windows/eines/pscheck -- windows/DescarregadorVideos.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Get-CleanUrl windows/eines/pstest/proves-cleanurl.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Q windows/eines/pstest/proves-quote.ps1   # Mac/Linux (/usr/bin/printf)
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Test-AutoAddUrl windows/eines/pstest/proves-autoadd.ps1
dotnet run -c Release --project windows/eines/pstest -- windows/DescarregadorVideos.ps1 Test-NewerVersion windows/eines/pstest/proves-versions.ps1

# macOS: neteja d'enllaços i carpetes de destinació
python3 lang/comprova.py
cd macos && swiftc -parse-as-library -o /tmp/proves Sources/Descarregador/UrlTools.swift Tests/*.swift && /tmp/proves
```

## Nota final

Les revisions seran clares i franques. Les propostes es valoren pel que aporten a qui fa servir l'aplicació, no per l'esforç que hi has dedicat. Si no saps si una idea encaixa, pregunta-ho en una incidència abans d'escriure codi.
