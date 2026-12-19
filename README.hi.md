# CineOliva · Windows और macOS के लिए वीडियो डाउनलोडर

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

एक डेस्कटॉप ऐप जो YouTube और 1,800 से ज़्यादा दूसरी वेबसाइटों से एक साथ कई वीडियो डाउनलोड करता है। लिंक चिपकाएँ, वीडियो या ऑडियो चुनें और **डाउनलोड करें** दबाएँ। न कोई सेटिंग, न कमांड लाइन: पहली बार खोलने पर ऐप ज़रूरी चीज़ें खुद इंस्टॉल कर लेता है।

यह इन पर बना है: [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![macOS पर ऐप, हिन्दी में](docs/captures/hi.png)

## यह क्या करता है

- हर पंक्ति में एक लिंक। पहले कॉलम में हर वीडियो का **शीर्षक** दिखता है, ताकि पता रहे कि क्या जोड़ा गया है।
- हर पंक्ति के लिए **वीडियो** (हमेशा सबसे अच्छी क्वालिटी, MP4) और/या **ऑडियो** (MP3) चुनें।
- हर पंक्ति के लिए या सभी के लिए एक **फ़ोल्डर** चुनें। खाली छोड़ने पर फ़ाइलें **डाउनलोड** फ़ोल्डर में जाती हैं।
- YouTube के लिंक अपने-आप साफ़ हो जाते हैं: `…watch?v=XXXX&list=…&index=3` बन जाता है `…watch?v=XXXX`।
- **कॉपी किए गए लिंक अपने-आप जुड़ जाते हैं।** जब तक ऐप खुला है, YouTube, Vimeo, TikTok, Instagram, X और दूसरी जानी-मानी साइटों से कॉपी किया गया हर वीडियो लिंक सीधे सूची में आ जाता है। बाकी लिंक अपने-आप नहीं जुड़ते, ताकि सूची साफ़ रहे, पर उन्हें आप हाथ से चिपका सकते हैं।
- **नया संस्करण आने पर बताता है।** खुलते समय ऐप GitHub पर जाँच करता है; नया संस्करण हो तो खिड़की के नीचे एक लिंक दिखता है। यह अपने-आप कुछ भी डाउनलोड नहीं करता और न ही कुछ बदलता है।
- Windows 11 और macOS (Apple Silicon और Intel) पर एक ही ऐप।

## डाउनलोड

**[Releases](https://github.com/losimo/CineOliva/releases/latest)** पर जाएँ और डाउनलोड करें:

| सिस्टम | फ़ाइल |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## पहली बार

ऐप पर अभी डिजिटल हस्ताक्षर नहीं है, इसलिए पहली बार खोलने पर सिस्टम चेतावनी दिखाता है।

**Windows:** `DescarregadorVideos.exe` पर राइट-क्लिक करें → **गुण** (Properties) → **अनब्लॉक करें** (Unblock) चुनें → **ठीक है**। अगर "Windows ने आपके PC को सुरक्षित किया" दिखे: **अधिक जानकारी → फिर भी चलाएँ** (More info → Run anyway)।

**macOS:**
1. फ़ाइल को अनज़िप करें और ऐप को **Applications** फ़ोल्डर में खींचें।
2. ऐप खोलें। macOS कहेगा कि वह डेवलपर की जाँच नहीं कर सकता।
3. **सिस्टम सेटिंग्ज़ → गोपनीयता और सुरक्षा** (Privacy & Security) में जाएँ और नीचे **फिर भी खोलें** (Open Anyway) पर क्लिक करें।

या टर्मिनल में: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

इसके बाद ऐप Node.js, yoinks, yt-dlp और FFmpeg को उनके आधिकारिक स्रोतों से खुद डाउनलोड करता है, जिसे आप खिड़की के नीचे लॉग में देख सकते हैं। हर बार ऐप खोलने पर yt-dlp अपडेट होता है, इसी से YouTube चलता रहता है।

## आम समस्याएँ

- **YouTube से डाउनलोड नहीं हो रहा:** लगभग हमेशा कारण पुराना yt-dlp होता है। ऐप बंद करके फिर खोलें ताकि वह अपडेट हो जाए।
- **एंटीवायरस `yt-dlp.exe` को हटा देता है:** यह एक आम ग़लत चेतावनी है। `%USERPROFILE%\.yoinks\bin` के लिए अपवाद जोड़ें।
- **समस्या जाँचने के लिए लॉग:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

फिर भी काम न करे तो [एक issue खोलें](https://github.com/losimo/CineOliva/issues/new/choose) और लॉग जोड़ें।

## भाषाएँ

ऐप (Mac पर) और यह पेज 18 भाषाओं में उपलब्ध हैं। इनका अनुवाद ज़्यादा लोगों तक पहुँचने और इस्तेमाल आसान बनाने के लिए किया गया है, किसी पूरे हो चुके काम की तरह नहीं: सुझावों और सुधारों का स्वागत है, और उन लोगों का भी जो अपनी मातृभाषा की ज़िम्मेदारी लेना चाहें। देखें: [Contributing](CONTRIBUTING.md#translations)। Windows पर ऐप अभी कातालान में है; अनुवाद आगे के किसी संस्करण में आएँगे।

## क़ानूनी इस्तेमाल

कॉपीराइट और हर प्लेटफ़ॉर्म की शर्तों का सम्मान करें। सिर्फ़ वही सामग्री डाउनलोड करें जिसे रखने का आपको अधिकार है: आपके अपने वीडियो, मुक्त लाइसेंस वाली सामग्री, या जिसकी अनुमति उसके मालिक ने दी हो। यह ऐप किसी DRM या कॉपी-सुरक्षा को नहीं तोड़ता।

## लाइसेंस

कोड: [GNU GPL v3.0 या बाद का संस्करण](LICENSE)। दस्तावेज़ और आइकन: [CC BY-SA 4.0](LICENSE-DOCS)।

YouTube, Google LLC का ट्रेडमार्क है। CineOliva एक स्वतंत्र परियोजना है, जिसका Google, YouTube या yoinks, yt-dlp और FFmpeg के लेखकों से कोई संबंध नहीं है।

तकनीकी जानकारी और सोर्स से बनाने का तरीका: [अंग्रेज़ी README](README.md)।

## सहयोग

अगर ऐप आपके काम आया, तो आप मुझे [एक कॉफ़ी पिला सकते हैं ☕](https://buymeacoffee.com/albertsimo)।
