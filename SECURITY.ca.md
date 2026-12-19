# Política de seguretat

[Català](SECURITY.ca.md) · [English](SECURITY.md) · [Español](SECURITY.es.md)

CineOliva baixa i executa altres programes a l'ordinador de l'usuari (Node.js, yoinks, yt-dlp, FFmpeg) i, a Windows, canvia la política d'execució de PowerShell de l'usuari actual. La majoria de persones que la fan servir no són tècniques, i confien que l'aplicació ho fa de manera segura. Els informes de seguretat responsables es prenen seriosament.

## Versions amb suport

| Versió | Suport de seguretat |
|---|---|
| 1.2.x (última versió) | Sí |
| Versions anteriors | No |

## Com informar d'una vulnerabilitat

No obris incidències ni pull requests públiques per a vulnerabilitats.

Canals privats, per ordre de preferència:

1. GitHub → **Security** → **Report a vulnerability**, en aquest repositori.
2. Correu: albert@losimo.cat

## Què ha d'incloure l'informe

- La versió de l'aplicació i la de Windows o macOS.
- Una descripció clara de la vulnerabilitat i del seu impacte.
- Els passos per reproduir-la, o una prova de concepte si en tens.

No enviïs contrasenyes, tokens ni dades privades que no siguin estrictament necessàries.

## Compromís de resposta

Aquest projecte es manté en temps personal. No hi ha cap SLA formal, però el compromís és:

- Confirmar que s'ha rebut, normalment en una setmana.
- Fer una primera valoració i proposar un pla, normalment en 30 dies.
- Acordar amb tu la correcció i la publicació abans de cap anunci públic.

## Què es considera una vulnerabilitat

Entre d'altres:

- Un enllaç, un títol de vídeo o un nom de carpeta que fa que l'aplicació executi una ordre, escrigui fora de la carpeta triada o sobreescrigui fitxers que no hauria de tocar.
- Baixar una dependència d'un lloc que no sigui la seva font oficial, o amb una connexió insegura.
- Qualsevol cosa que permeti a un altre programa o usuari del mateix ordinador substituir els binaris que executa l'aplicació (yt-dlp, FFmpeg, Node.js).
- Deixar la política d'execució de Windows més oberta que `RemoteSigned` per a l'usuari actual.
- Que surtin dades de l'ordinador a part de les necessàries per descarregar els vídeos i les dependències.

## Limitacions conegudes

- Les dependències es baixen per HTTPS de les seves fonts oficials, però encara no se'n comprova la suma de verificació. Una contribució que ho faci és benvinguda: Node.js publica `SHASUMS256.txt` i yt-dlp publica `SHA2-256SUMS`.
- El `.exe` i l'aplicació de macOS encara no estan signats digitalment, i per això el sistema avisa la primera vegada. Està documentat i no és, per si sol, una vulnerabilitat.

## Fora d'abast

- Les vulnerabilitats de yoinks, yt-dlp, FFmpeg o Node.js: informa'n els seus projectes.
- Un ordinador que ja està compromès.
- Els falsos positius de l'antivirus amb `yt-dlp.exe`.

Si no saps si una cosa és un problema de seguretat, fes servir igualment el canal privat.
