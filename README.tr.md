# CineOliva · Windows ve macOS için video indirici

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

YouTube ve 1.800'den fazla siteden aynı anda çok sayıda video indiren bir masaüstü uygulaması. Bağlantıları yapıştırın, video veya sesi işaretleyin ve **İndir**'e basın. Ayar yok, komut satırı yok: ilk açılışta uygulama ihtiyaç duyduğu her şeyi kendisi kurar.

Altyapısı: [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![Uygulama macOS'ta, Türkçe](docs/captures/tr.png)

## Neler yapar

- Her satıra bir bağlantı. İlk sütunda her videonun **başlığı** görünür, böylece neyi eklediğinizi görürsünüz.
- Her satır için **Video** (her zaman en iyi kalite, MP4) ve/veya **Ses** (MP3) işaretleyin.
- Her satır için ya da hepsi için bir **klasör** seçin. Boş kalırsa dosyalar **İndirilenler**'e gider.
- YouTube bağlantıları kendiliğinden temizlenir: `…watch?v=XXXX&list=…&index=3` → `…watch?v=XXXX`.
- **Kopyalanan bağlantılar kendiliğinden eklenir.** Uygulama açıkken YouTube, Vimeo, TikTok, Instagram, X ve diğer bilinen sitelerden kopyaladığınız her video bağlantısı doğrudan listeye girer. Liste temiz kalsın diye diğer bağlantılar kendiliğinden eklenmez, ama onları elle yapıştırabilirsiniz.
- **Yeni sürüm çıktığında haber verir.** Uygulama açılışta GitHub'ı kontrol eder; daha yeni bir sürüm varsa pencerenin altında bir bağlantı görünür. Kendi başına hiçbir şey indirmez ya da değiştirmez.
- Windows 11 ve macOS (Apple Silicon ve Intel) için aynı uygulama.

## İndir

**[Releases](https://github.com/losimo/CineOliva/releases/latest)** sayfasına gidip şunu indirin:

| Sistem | Dosya |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## İlk açılış

Uygulamanın henüz dijital imzası yok, bu yüzden sistem ilk açılışta uyarı gösterir.

**Windows:** `DescarregadorVideos.exe` dosyasına sağ tıklayın → **Özellikler** (Properties) → **Engellemeyi kaldır** (Unblock) kutusunu işaretleyin → **Tamam**. "Windows bilgisayarınızı korudu" çıkarsa: **Ek bilgi → Yine de çalıştır** (More info → Run anyway).

**macOS:**
1. Dosyayı açın ve uygulamayı **Uygulamalar** (Applications) klasörüne sürükleyin.
2. Uygulamayı açın. macOS geliştiriciyi doğrulayamadığını söyler.
3. **Sistem Ayarları → Gizlilik ve Güvenlik** (Privacy & Security) bölümüne gidin ve en altta **Yine de Aç** (Open Anyway) düğmesine tıklayın.

Ya da Terminal'de: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Ardından uygulama Node.js, yoinks, yt-dlp ve FFmpeg'i resmi kaynaklarından kendisi indirir. Bunu pencerenin altındaki günlükte izleyebilirsiniz. yt-dlp her açılışta güncellenir; YouTube'un çalışmaya devam etmesini sağlayan budur.

## Sık karşılaşılan sorunlar

- **Bir YouTube indirmesi başarısız oluyor:** neredeyse her zaman eski bir yt-dlp yüzündendir. Güncellenmesi için uygulamayı kapatıp yeniden açın.
- **Virüs programı `yt-dlp.exe`'yi siliyor:** sık görülen bir yanlış alarmdır. `%USERPROFILE%\.yoinks\bin` için istisna ekleyin.
- **Sorun tespiti için günlük:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Hâlâ çalışmıyorsa [bir issue açın](https://github.com/losimo/CineOliva/issues/new/choose) ve günlüğü ekleyin.

## Diller

Uygulama (Mac'te) ve bu sayfa 18 dilde kullanılabilir. Çeviriler daha çok insana ulaşmak ve kullanımı kolaylaştırmak için yapıldı, bitmiş bir iş olarak değil: öneri ve düzeltmelere, ayrıca bir dilin sorumluluğunu almak isteyen anadili konuşanlara açığız. Bkz. [Contributing](CONTRIBUTING.md#translations). Windows'ta uygulama şimdilik Katalanca; çeviriler ilerideki bir sürümde gelecek.

## Yasal kullanım

Telif haklarına ve her platformun kullanım koşullarına saygı gösterin. Yalnızca saklama hakkınız olan içerikleri indirin: kendi videolarınız, özgür lisanslı içerikler ya da sahibinin izin verdiği içerikler. Uygulama DRM'yi veya başka bir kopya korumasını aşmaz.

## Lisans

Kod: [GNU GPL v3.0 veya sonrası](LICENSE). Belgeler ve simge: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube, Google LLC'nin ticari markasıdır. CineOliva bağımsız bir projedir; Google, YouTube veya yoinks, yt-dlp ve FFmpeg'in yazarlarıyla bağlantılı değildir.

Teknik ayrıntılar ve kaynaktan derleme: [İngilizce README](README.md).

## Destek

Uygulama işinize yaradıysa bana [bir kahve ısmarlayabilirsiniz ☕](https://buymeacoffee.com/albertsimo).
