<div dir="rtl">

# CineOliva · أداة تنزيل الفيديو لنظامي Windows وmacOS

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

تطبيق لسطح المكتب ينزّل فيديوهات كثيرة دفعة واحدة من YouTube ومن أكثر من 1800 موقع آخر. الصق الروابط، وحدد فيديو أو صوت، ثم اضغط **تنزيل**. لا إعدادات ولا سطر أوامر: في أول مرة تفتحه يثبّت التطبيق بنفسه كل ما يحتاج إليه.

يعتمد على [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![التطبيق على macOS باللغة العربية](docs/captures/ar.png)

## ماذا يفعل

- رابط واحد في كل صف. يعرض العمود الأول **عنوان** كل فيديو لتعرف ما أضفته.
- لكل صف، حدد **فيديو** (دائمًا بأفضل جودة، MP4) و/أو **صوت** (MP3).
- اختر **مجلدًا** لكل صف أو مجلدًا واحدًا للجميع. إن تركته فارغًا تذهب الملفات إلى **التنزيلات**.
- تُنظَّف روابط YouTube تلقائيًا: `…watch?v=XXXX&list=…&index=3` يصبح `…watch?v=XXXX`.
- **الروابط المنسوخة تُضاف وحدها.** ما دام التطبيق مفتوحًا، يدخل كل رابط فيديو تنسخه من YouTube وVimeo وTikTok وInstagram وX ومواقع معروفة أخرى إلى القائمة مباشرة. أما الروابط الأخرى فلا تُضاف وحدها حتى تبقى القائمة نظيفة، ويمكنك لصقها يدويًا.
- **ينبّهك عند صدور إصدار جديد.** عند فتحه يتحقق التطبيق من GitHub، وإن وُجد إصدار أحدث يظهر رابط أسفل النافذة. لا ينزّل أي شيء ولا يغيّره من تلقاء نفسه.
- التطبيق نفسه على Windows 11 وmacOS ‏(Apple Silicon وIntel).

## التنزيل

اذهب إلى **[Releases](https://github.com/losimo/CineOliva/releases/latest)** ونزّل:

| النظام | الملف |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## أول مرة

التطبيق غير موقّع رقميًا بعد، لذلك ينبّهك النظام في أول مرة تفتحه.

**Windows:** انقر بزر الفأرة الأيمن على `DescarregadorVideos.exe` ← **خصائص** (Properties) ← حدد **إلغاء الحظر** (Unblock) ← **موافق**. إذا ظهرت رسالة «قام Windows بحماية الكمبيوتر»: **مزيد من المعلومات ← تشغيل على أي حال** (More info → Run anyway).

**macOS:**
1. فك ضغط الملف واسحب التطبيق إلى **التطبيقات** (Applications).
2. افتحه. سيقول macOS إنه لا يستطيع التحقق من المطوّر.
3. اذهب إلى **إعدادات النظام ← الخصوصية والأمن** (Privacy & Security) وانقر في الأسفل على **فتح على أي حال** (Open Anyway).

أو من الطرفية (Terminal): `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

بعد ذلك ينزّل التطبيق بنفسه Node.js وyoinks وyt-dlp وFFmpeg من مصادرها الرسمية، ويمكنك متابعة ذلك في السجل أسفل النافذة. يتحدّث yt-dlp في كل مرة تفتح فيها التطبيق، وهذا ما يُبقي YouTube يعمل.

## مشكلات شائعة

- **فشل تنزيل من YouTube:** السبب في الغالب نسخة قديمة من yt-dlp. أغلق التطبيق وافتحه من جديد ليتحدّث.
- **برنامج الحماية يحذف `yt-dlp.exe`:** هذا إنذار كاذب شائع. أضف استثناءً للمجلد `%USERPROFILE%\.yoinks\bin`.
- **السجل لتشخيص المشكلات:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

إن لم تُحل المشكلة، [افتح بلاغًا](https://github.com/losimo/CineOliva/issues/new/choose) وأرفق السجل.

## اللغات

التطبيق (على Mac) وهذه الصفحة متاحان بـ 18 لغة. تُرجما بهدف الوصول إلى عدد أكبر من الناس وتسهيل الاستخدام، لا بوصفه عملًا مكتملًا: نرحّب بالملاحظات والتصحيحات، وبالناطقين الأصليين الذين يرغبون في تولّي إحدى اللغات. راجع [Contributing](CONTRIBUTING.md#translations). على Windows ما زال التطبيق بالكتالونية حاليًا، وستصل الترجمات في إصدار لاحق.

## الاستخدام القانوني

احترم حقوق المؤلف وشروط استخدام كل منصة. لا تنزّل إلا المحتوى الذي يحق لك الاحتفاظ به: فيديوهاتك، أو المحتوى ذو الترخيص الحر، أو المحتوى الذي يسمح مالكه بذلك. لا يتجاوز التطبيق أي DRM أو حماية أخرى ضد النسخ.

## الترخيص

الشفرة: [GNU GPL الإصدار 3.0 أو أحدث](LICENSE). التوثيق والأيقونة: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube علامة تجارية لشركة Google LLC. ‏CineOliva مشروع مستقل لا علاقة له بـ Google أو YouTube أو مؤلفي yoinks وyt-dlp وFFmpeg.

التفاصيل التقنية والبناء من المصدر: [README بالإنجليزية](README.md).

## الدعم

إن أفادك التطبيق، يمكنك أن [تدعوني إلى فنجان قهوة ☕](https://buymeacoffee.com/albertsimo).

</div>
