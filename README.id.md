# CineOliva · Pengunduh video untuk Windows dan macOS

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Aplikasi desktop untuk mengunduh banyak video sekaligus dari YouTube dan lebih dari 1.800 situs lainnya. Tempel tautannya, centang video atau audio, lalu tekan **Unduh**. Tanpa pengaturan dan tanpa baris perintah: saat pertama dibuka, aplikasi memasang sendiri semua yang dibutuhkan.

Dibangun di atas [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![Aplikasi di macOS, dalam bahasa Indonesia](docs/captures/id.png)

## Yang bisa dilakukan

- Satu tautan per baris. Kolom pertama menampilkan **judul** setiap video, jadi Anda tahu apa saja yang sudah ditambahkan.
- Di setiap baris, centang **Video** (selalu kualitas terbaik, MP4) dan/atau **Audio** (MP3).
- Pilih **folder** untuk setiap baris atau satu untuk semuanya. Jika dikosongkan, berkas masuk ke **Unduhan**.
- Tautan YouTube dibersihkan otomatis: `…watch?v=XXXX&list=…&index=3` menjadi `…watch?v=XXXX`.
- **Tautan yang disalin masuk sendiri.** Selama aplikasi terbuka, setiap tautan video yang Anda salin dari YouTube, Vimeo, TikTok, Instagram, X, dan situs terkenal lainnya langsung masuk ke daftar. Tautan lain tidak ditambahkan otomatis agar daftar tetap rapi, tetapi tetap bisa ditempel manual.
- **Memberi tahu saat ada versi baru.** Saat dibuka, aplikasi memeriksa GitHub; jika ada versi yang lebih baru, tautan muncul di bagian bawah jendela. Aplikasi tidak mengunduh atau mengubah apa pun sendiri.
- Aplikasi yang sama untuk Windows 11 dan macOS (Apple Silicon dan Intel).

## Unduh

Buka **[Releases](https://github.com/losimo/CineOliva/releases/latest)** lalu unduh:

| Sistem | Berkas |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## Pertama kali

Aplikasi ini belum memiliki tanda tangan digital, jadi sistem akan memberi peringatan saat pertama dibuka.

**Windows:** klik kanan `DescarregadorVideos.exe` → **Properti** (Properties) → centang **Buka blokir** (Unblock) → **OK**. Jika muncul "Windows melindungi PC Anda": **Info selengkapnya → Tetap jalankan** (More info → Run anyway).

**macOS:**
1. Ekstrak berkasnya dan seret aplikasi ke **Aplikasi** (Applications).
2. Buka aplikasinya. macOS akan bilang tidak bisa memverifikasi pengembangnya.
3. Buka **Pengaturan Sistem → Privasi & Keamanan** (Privacy & Security), lalu di bagian bawah klik **Tetap Buka** (Open Anyway).

Atau lewat Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Setelah itu aplikasi mengunduh sendiri Node.js, yoinks, yt-dlp, dan FFmpeg dari sumber resminya; prosesnya terlihat di log di bagian bawah jendela. yt-dlp diperbarui setiap kali aplikasi dibuka, itulah yang membuat YouTube tetap berfungsi.

## Masalah umum

- **Unduhan YouTube gagal:** hampir selalu karena yt-dlp versi lama. Tutup lalu buka lagi aplikasinya agar diperbarui.
- **Antivirus menghapus `yt-dlp.exe`:** ini alarm palsu yang umum. Tambahkan pengecualian untuk `%USERPROFILE%\.yoinks\bin`.
- **Log untuk diagnosis:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Jika masih tidak berhasil, [buka issue](https://github.com/losimo/CineOliva/issues/new/choose) dan lampirkan log-nya.

## Bahasa

Aplikasi (di Mac) dan halaman ini tersedia dalam 18 bahasa. Terjemahan dibuat agar menjangkau lebih banyak orang dan memudahkan penggunaan, bukan sebagai pekerjaan yang sudah selesai: kami terbuka untuk masukan dan koreksi, serta penutur asli yang ingin bertanggung jawab atas suatu bahasa. Lihat [Contributing](CONTRIBUTING.md#translations). Di Windows, aplikasi untuk sementara masih berbahasa Katalan; terjemahannya hadir di salah satu versi mendatang.

## Penggunaan yang sah

Hormati hak cipta dan ketentuan setiap platform. Unduh hanya konten yang berhak Anda simpan: video milik sendiri, konten berlisensi bebas, atau konten yang diizinkan pemiliknya. Aplikasi ini tidak menembus DRM atau perlindungan salinan lainnya.

## Lisensi

Kode: [GNU GPL v3.0 atau yang lebih baru](LICENSE). Dokumentasi dan ikon: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube adalah merek dagang Google LLC. CineOliva adalah proyek independen yang tidak berafiliasi dengan Google, YouTube, maupun pembuat yoinks, yt-dlp, dan FFmpeg.

Detail teknis dan cara membangun dari kode sumber: [README bahasa Inggris](README.md).

## Dukungan

Jika aplikasi ini bermanfaat, Anda bisa [mentraktir saya kopi ☕](https://buymeacoffee.com/albertsimo).
