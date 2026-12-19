<div dir="rtl">

# CineOliva · دانلودر ویدئو برای Windows و macOS

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

یک برنامهٔ رومیزی برای دانلود هم‌زمان ویدئوهای زیاد از YouTube و بیش از ۱۸۰۰ سایت دیگر. پیوندها را بچسبانید، ویدئو یا صدا را تیک بزنید و روی **دانلود** بزنید. نه تنظیماتی لازم است و نه خط فرمان: بار اول که برنامه را باز می‌کنید، خودش هر چه لازم دارد نصب می‌کند.

بر پایهٔ [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![برنامه در macOS، به فارسی](docs/captures/fa.png)

## چه کار می‌کند

- هر ردیف یک پیوند. ستون اول **عنوان** هر ویدئو را نشان می‌دهد تا ببینید چه چیزهایی اضافه کرده‌اید.
- برای هر ردیف **ویدئو** (همیشه با بهترین کیفیت، MP4) و/یا **صدا** (MP3) را تیک بزنید.
- برای هر ردیف یا برای همه یک **پوشه** انتخاب کنید. اگر خالی بماند، فایل‌ها به **دانلودها** می‌روند.
- پیوندهای YouTube خودبه‌خود مرتب می‌شوند: `…watch?v=XXXX&list=…&index=3` می‌شود `…watch?v=XXXX`.
- **پیوندهای کپی‌شده خودشان اضافه می‌شوند.** تا وقتی برنامه باز است، هر پیوند ویدئویی که از YouTube، Vimeo، TikTok، Instagram، X و سایت‌های شناخته‌شدهٔ دیگر کپی کنید مستقیم وارد فهرست می‌شود. پیوندهای دیگر خودبه‌خود اضافه نمی‌شوند تا فهرست شلوغ نشود، اما می‌توانید آن‌ها را دستی بچسبانید.
- **از نسخهٔ جدید خبرتان می‌کند.** برنامه هنگام باز شدن GitHub را بررسی می‌کند؛ اگر نسخهٔ تازه‌تری باشد، پیوندی پایین پنجره نمایش داده می‌شود. خودش چیزی دانلود یا عوض نمی‌کند.
- همان برنامه برای Windows 11 و macOS ‏(Apple Silicon و Intel).

## دانلود

به **[Releases](https://github.com/losimo/CineOliva/releases/latest)** بروید و این را دانلود کنید:

| سیستم | فایل |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## بار اول

برنامه هنوز امضای دیجیتال ندارد، برای همین سیستم بار اول هشدار می‌دهد.

**Windows:** روی `DescarregadorVideos.exe` راست‌کلیک کنید ← **Properties** ← گزینهٔ **Unblock** را تیک بزنید ← **OK**. اگر پیام «Windows protected your PC» آمد: **More info ← Run anyway**.

**macOS:**
1. فایل را از حالت فشرده خارج کنید و برنامه را به **Applications** بکشید.
2. برنامه را باز کنید. macOS می‌گوید نمی‌تواند توسعه‌دهنده را بررسی کند.
3. به **System Settings ← Privacy & Security** بروید و پایین صفحه روی **Open Anyway** بزنید.

یا در Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

سپس برنامه خودش Node.js، yoinks، yt-dlp و FFmpeg را از منابع رسمی‌شان دانلود می‌کند و می‌توانید روند کار را در گزارش پایین پنجره ببینید. yt-dlp هر بار که برنامه را باز می‌کنید به‌روز می‌شود و همین باعث می‌شود YouTube کار کند.

## مشکل‌های رایج

- **دانلود از YouTube انجام نمی‌شود:** تقریباً همیشه به خاطر قدیمی بودن yt-dlp است. برنامه را ببندید و دوباره باز کنید تا به‌روز شود.
- **آنتی‌ویروس فایل `yt-dlp.exe` را پاک می‌کند:** این هشدار اشتباهِ رایجی است. برای `%USERPROFILE%\.yoinks\bin` استثنا تعریف کنید.
- **گزارش برای عیب‌یابی:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

اگر باز هم کار نکرد، [یک issue باز کنید](https://github.com/losimo/CineOliva/issues/new/choose) و گزارش را پیوست کنید.

## زبان‌ها

برنامه (در Mac) و این صفحه به ۱۸ زبان در دسترس‌اند. ترجمه‌ها برای رسیدن به آدم‌های بیشتر و آسان‌تر کردن کار انجام شده‌اند، نه به‌عنوان کاری تمام‌شده: از پیشنهادها و اصلاح‌ها استقبال می‌کنیم، و همچنین از فارسی‌زبانانی که بخواهند مسئولیت این زبان را بپذیرند. ببینید: [Contributing](CONTRIBUTING.md#translations). در Windows برنامه فعلاً به زبان کاتالان است و ترجمه‌ها در یکی از نسخه‌های بعدی می‌آیند. (macOS رابط فارسی ندارد؛ برای دیدن برنامه به فارسی، در System Settings ← General ← Language & Region زبان فارسی را برای این برنامه انتخاب کنید.)

## استفادهٔ قانونی

به حق نشر و شرایط استفادهٔ هر سرویس احترام بگذارید. فقط محتوایی را دانلود کنید که حق نگه‌داشتنش را دارید: ویدئوهای خودتان، محتوای دارای مجوز آزاد، یا محتوایی که صاحبش اجازه داده است. این برنامه هیچ DRM یا محافظت ضد کپی دیگری را دور نمی‌زند.

## مجوز

کد: [GNU GPL نسخهٔ ۳٫۰ یا بالاتر](LICENSE). مستندات و آیکون: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube علامت تجاری Google LLC است. CineOliva پروژه‌ای مستقل است و هیچ ارتباطی با Google، YouTube یا نویسندگان yoinks، yt-dlp و FFmpeg ندارد.

جزئیات فنی و ساختن برنامه از کد منبع: [README انگلیسی](README.md).

## حمایت

اگر برنامه به کارتان آمد، می‌توانید [مهمانم کنید به یک قهوه ☕](https://buymeacoffee.com/albertsimo).

</div>
