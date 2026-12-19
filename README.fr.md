# CineOliva · Téléchargeur de vidéos pour Windows et macOS

[![Dernière version](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![Licence : GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](#télécharger) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](#télécharger) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Une application de bureau pour télécharger beaucoup de vidéos d'un coup, depuis YouTube et plus de 1 800 autres sites. Collez les liens, cochez vidéo ou audio, appuyez sur **Télécharger**. Rien à configurer, pas de ligne de commande : la première fois que vous l'ouvrez, elle installe toute seule ce dont elle a besoin.

Elle s'appuie sur [yoinks](https://github.com/pablostanley/yoinks) et son moteur, [yt-dlp](https://github.com/yt-dlp/yt-dlp) + [FFmpeg](https://ffmpeg.org).

![L'application sur macOS, en français](docs/captures/fr.png)

## Ce qu'elle fait

- Un lien par ligne. La première colonne affiche le **titre** de chaque vidéo, pour voir ce que vous avez ajouté et ce qui manque.
- Pour chaque ligne, cochez **Vidéo** (toujours en meilleure qualité, MP4) et/ou **Audio** (MP3).
- Cochez ou décochez une colonne entière d'un coup.
- Choisissez un **dossier** par ligne, ou un seul pour toutes. S'il reste vide, les fichiers vont dans **Téléchargements**.
- Les liens YouTube se nettoient tout seuls : `…watch?v=XXXX&list=…&index=3` devient `…watch?v=XXXX`.
- **Les liens copiés s'ajoutent tout seuls.** Tant que l'application est ouverte, chaque lien vidéo que vous copiez depuis YouTube, Vimeo, TikTok, Instagram, X et d'autres sites connus entre directement dans la liste. Les autres liens ne s'ajoutent pas tout seuls, pour garder la liste propre, mais vous pouvez toujours les coller à la main. Vous pouvez le désactiver avec la case **Ajouter les liens copiés**.
- **Elle vous prévient quand une nouvelle version sort.** À l'ouverture, l'application consulte GitHub ; s'il existe une version plus récente, un lien apparaît en bas de la fenêtre. Elle ne télécharge ni ne modifie rien d'elle-même.
- La même application, avec le même fonctionnement, sur Windows 11 et sur macOS (Apple Silicon et Intel).

## Télécharger

Allez dans **[Releases](https://github.com/losimo/CineOliva/releases/latest)** et téléchargez :

| Système | Fichier |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13 ou plus récent | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## La première fois

L'application n'est pas encore signée numériquement, c'est pourquoi le système vous avertit la première fois que vous l'ouvrez.

**Windows :** clic droit sur `DescarregadorVideos.exe` → **Propriétés** → cochez **Débloquer** → **OK**. Si « Windows a protégé votre ordinateur » apparaît : **Informations complémentaires → Exécuter quand même**.

**macOS :**
1. Décompressez le fichier et glissez l'application dans **Applications**.
2. Ouvrez-la. macOS indique qu'il ne peut pas vérifier le développeur.
3. Allez dans **Réglages Système → Confidentialité et sécurité** et, tout en bas, cliquez sur **Ouvrir quand même**.

Ou, depuis le Terminal : `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Ensuite, l'application prépare ses dépendances toute seule. Vous pouvez suivre l'opération dans le journal en bas de la fenêtre :

| | Windows | macOS |
|---|---|---|
| Node.js 18 ou plus récent | `winget` ou l'installateur officiel (demande l'autorisation d'administrateur) | Téléchargé dans `~/Library/Application Support/CineOliva` (sans mot de passe) |
| yoinks | `npm install -g yoinks` | `npm install -g yoinks` (ou dans le dossier de l'application si le dossier global ne vous appartient pas) |
| yt-dlp | `%USERPROFILE%\.yoinks\bin` | `~/.yoinks/bin` (les mêmes dossiers que yoinks) |
| FFmpeg | Fourni avec yoinks (`ffmpeg-static`) | Fourni avec yoinks (`ffmpeg-static`) |

Tout est téléchargé depuis sa source officielle. yt-dlp se met à jour à chaque ouverture de l'application, et c'est ce qui permet à YouTube de continuer à fonctionner.

## Utilisation

| Pour... | Faites ceci |
|---|---|
| Ajouter des liens | Copiez-les (un par ligne) et cliquez sur **Enganxar URL** (coller), ou appuyez sur Ctrl+V (Windows) / ⌘V sur la liste (Mac). Vous pouvez aussi les saisir. |
| Choisir vidéo ou audio | Cochez les cases de chaque ligne. Cliquez sur l'en-tête **Vídeo** ou **Àudio** pour changer toute la colonne. |
| Choisir le dossier | Un nom (`Concerts`) crée `Téléchargements/Concerts`. Un chemin complet (`D:\Vidéos`, `/Volumes/Disque/Vidéos`) est utilisé tel quel. |
| Télécharger | **Descarregar** (télécharger). La colonne **Estat** (état) affiche le pourcentage, la vitesse et le résultat. |

> Sur Mac, l'application utilise la langue du système. Sous Windows, elle est pour l'instant en catalan (les traductions arriveront dans une version ultérieure) : les noms des boutons de ce tableau sont donc en catalan.

> **Vidéos 4K sur Mac :** la meilleure qualité de YouTube est souvent en AV1 ou VP9, que QuickTime ne sait pas toujours lire. Utilisez [IINA](https://iina.io) ou [VLC](https://www.videolan.org).

## Langues

L'application (sur Mac) et cette page sont disponibles en 18 langues. Elles ont été traduites pour toucher plus de monde et faciliter l'utilisation, pas comme un travail terminé : vos retours et corrections sont les bienvenus, tout comme les locuteurs natifs qui voudraient prendre en charge une langue. Voir [Contributing](CONTRIBUTING.md#translations).

## Problèmes courants

- **« L'exécution de scripts est désactivée sur ce système »** (npm sous Windows) : l'application n'en dépend pas, et elle corrige aussi le problème pour votre utilisateur.
- **`EACCES` lors de l'installation avec npm** (Mac) : l'application installe yoinks dans son propre dossier.
- **Un téléchargement YouTube échoue :** presque toujours parce que yt-dlp n'est plus à jour. Fermez l'application et rouvrez-la pour qu'il se mette à jour.
- **L'antivirus supprime `yt-dlp.exe` :** c'est un faux positif courant. Ajoutez une exception pour `%USERPROFILE%\.yoinks\bin`.
- **Journal pour diagnostiquer :**
  - Windows : `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac : `~/Library/Logs/CineOliva/descarregador.log`

Si cela ne fonctionne toujours pas, [ouvrez un ticket](https://github.com/losimo/CineOliva/issues/new/choose) en joignant le journal.

## Pourquoi ne pas lancer `yoinks` directement ?

yoinks (v0.3.1) est interactif : on choisit le format au clavier, et il n'a pas encore d'options pour l'automatiser (`--best`, `--mp3` et `-o dossier` sont dans sa feuille de route). L'application l'installe donc et pilote directement son moteur (yt-dlp + FFmpeg), avec les options de meilleure qualité et de dossier.

## La compiler vous-même

**Windows** (`windows/`) : double-cliquez sur `Compilar-EXE.bat`, qui utilise le compilateur C# fourni avec Windows. Ou bien, avec le SDK .NET sur n'importe quel système :

```
dotnet build windows/exe/Descarregador.csproj -c Release -o windows/bin-build
```

**macOS** (`macos/`) : il suffit d'avoir Xcode ou les Command Line Tools (`xcode-select --install`) :

```
./macos/build-app.sh        # crée macos/dist/Descarregador de vídeos.app et le .zip
```

## Utilisation légale

Respectez le droit d'auteur et les conditions d'utilisation de chaque plateforme. Ne téléchargez que des contenus que vous avez le droit de conserver : vos propres vidéos, des contenus sous licence libre ou des contenus dont le propriétaire l'autorise. L'application ne contourne aucun DRM ni aucune autre protection contre la copie.

## Contribuer

Les signalements de bugs, les traductions et les corrections sont les bienvenus. Lisez le [guide de contribution](CONTRIBUTING.md) et le [code de conduite](CODE_OF_CONDUCT.md) (en anglais). Pour signaler une vulnérabilité, consultez la [politique de sécurité](SECURITY.md) au lieu d'ouvrir un ticket public.

## Licence

- Code : [GNU General Public License v3.0 ou ultérieure](LICENSE). Vous pouvez l'utiliser, l'étudier, le partager et le modifier. Si vous distribuez une version modifiée, elle doit rester sous la même licence, avec son code source.
- Documentation et icône de l'application : [CC BY-SA 4.0](LICENSE-DOCS).

## Marques

YouTube est une marque de Google LLC. CineOliva est un projet indépendant, sans lien avec Google, YouTube ni les auteurs de yoinks, yt-dlp ou FFmpeg, et non approuvé par eux. Leurs noms ne sont utilisés que pour indiquer avec quoi l'application fonctionne.

## Crédits

L'application n'inclut aucun de ces programmes : elle les télécharge depuis leurs sources officielles la première fois que vous l'ouvrez.

- [yoinks](https://github.com/pablostanley/yoinks), de Pablo Stanley (MIT)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense)
- [FFmpeg](https://ffmpeg.org), via [ffmpeg-static](https://github.com/eugeneware/ffmpeg-static) (LGPL/GPL)
- [Node.js](https://nodejs.org) (MIT)

## Soutien

Si l'application vous est utile, vous pouvez [m'offrir un café ☕](https://buymeacoffee.com/albertsimo).
