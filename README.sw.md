# CineOliva · Kipakua video kwa Windows na macOS

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Programu ya kompyuta inayopakua video nyingi kwa wakati mmoja kutoka YouTube na tovuti nyingine zaidi ya 1,800. Bandika viungo, chagua video au sauti, kisha ubofye **Pakua**. Hakuna mipangilio wala amri za kuandika: mara ya kwanza unapoifungua, programu husakinisha yenyewe kila inachohitaji.

Imejengwa juu ya [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![Programu kwenye macOS, kwa Kiswahili](docs/captures/sw.png)

## Inachofanya

- Kiungo kimoja kwa kila safu. Safu wima ya kwanza inaonyesha **kichwa** cha kila video, ili ujue umeongeza nini.
- Kwa kila safu, chagua **Video** (ubora wa juu kabisa kila wakati, MP4) na/au **Sauti** (MP3).
- Chagua **folda** kwa kila safu au moja kwa zote. Ukiiacha tupu, faili zinaenda kwenye **Vipakuliwa**.
- Viungo vya YouTube husafishwa vyenyewe: `…watch?v=XXXX&list=…&index=3` inakuwa `…watch?v=XXXX`.
- **Viungo unavyonakili vinaongezwa vyenyewe.** Programu ikiwa wazi, kila kiungo cha video unachonakili kutoka YouTube, Vimeo, TikTok, Instagram, X na tovuti nyingine zinazojulikana kinaingia moja kwa moja kwenye orodha. Viungo vingine haviongezwi vyenyewe ili orodha ibaki safi, lakini unaweza kuvibandika mwenyewe.
- **Inakujulisha toleo jipya linapotoka.** Inapofunguliwa, programu huangalia GitHub; ikiwa kuna toleo jipya zaidi, kiungo kinaonekana chini ya dirisha. Haipakui wala haibadilishi chochote yenyewe.
- Programu ile ile kwa Windows 11 na macOS (Apple Silicon na Intel).

## Pakua

Nenda **[Releases](https://github.com/losimo/CineOliva/releases/latest)** na upakue:

| Mfumo | Faili |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## Mara ya kwanza

Programu bado haina sahihi ya kidijitali, kwa hiyo mfumo utaonyesha onyo mara ya kwanza unapoifungua.

**Windows:** bofya kulia `DescarregadorVideos.exe` → **Sifa** (Properties) → chagua **Ondoa kizuizi** (Unblock) → **Sawa**. Ukiona "Windows imelinda Kompyuta yako": **Maelezo zaidi → Endesha hata hivyo** (More info → Run anyway).

**macOS:**
1. Fungua faili iliyobanwa na uburute programu hadi **Applications**.
2. Ifungue. macOS itasema haiwezi kuthibitisha msanidi programu.
3. Nenda **System Settings → Privacy & Security** na, chini kabisa, bofya **Open Anyway**.

Au kwenye Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Baadaye programu inapakua yenyewe Node.js, yoinks, yt-dlp na FFmpeg kutoka vyanzo vyao rasmi; unaweza kufuatilia kwenye kumbukumbu iliyo chini ya dirisha. yt-dlp inasasishwa kila unapofungua programu, na hilo ndilo linalofanya YouTube iendelee kufanya kazi.

## Matatizo ya kawaida

- **Upakuaji wa YouTube unashindikana:** karibu kila mara ni kwa sababu yt-dlp ni ya zamani. Funga programu na uifungue tena ili isasishwe.
- **Kingavirusi kinafuta `yt-dlp.exe`:** hili ni onyo la uongo la kawaida. Ongeza ruhusa maalum kwa `%USERPROFILE%\.yoinks\bin`.
- **Kumbukumbu ya kuchunguza matatizo:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Ikiwa bado haifanyi kazi, [fungua issue](https://github.com/losimo/CineOliva/issues/new/choose) na uambatishe kumbukumbu.

## Lugha

Programu (kwenye Mac) na ukurasa huu vinapatikana kwa lugha 18. Tafsiri zimefanywa ili kuwafikia watu wengi zaidi na kurahisisha matumizi, si kama kazi iliyokamilika: tunakaribisha maoni na masahihisho, pamoja na wazungumzaji asilia wanaotaka kuwajibika kwa lugha fulani. Tazama [Contributing](CONTRIBUTING.md#translations). Kwenye Windows, kwa sasa programu iko kwa Kikatalani; tafsiri zitakuja katika toleo la baadaye. (macOS haina kiolesura cha Kiswahili; ili kuona programu kwa Kiswahili, chagua Kiswahili kwa programu hii katika System Settings → General → Language & Region.)

## Matumizi halali

Heshimu hakimiliki na masharti ya kila jukwaa. Pakua tu maudhui ambayo una haki ya kuyahifadhi: video zako mwenyewe, maudhui yenye leseni huru, au maudhui ambayo mmiliki ameruhusu. Programu hii haivunji DRM wala kinga nyingine dhidi ya kunakili.

## Leseni

Msimbo: [GNU GPL v3.0 au toleo jipya zaidi](LICENSE). Nyaraka na aikoni: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube ni chapa ya biashara ya Google LLC. CineOliva ni mradi huru, hauna uhusiano na Google, YouTube wala waandishi wa yoinks, yt-dlp na FFmpeg.

Maelezo ya kiufundi na jinsi ya kujenga kutoka msimbo chanzo: [README ya Kiingereza](README.md).

## Msaada

Ikiwa programu imekusaidia, unaweza [kuninunulia kahawa ☕](https://buymeacoffee.com/albertsimo).
