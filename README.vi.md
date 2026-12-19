# CineOliva · Trình tải video cho Windows và macOS

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Ứng dụng máy tính giúp tải nhiều video cùng lúc từ YouTube và hơn 1.800 trang web khác. Dán liên kết, chọn video hoặc âm thanh rồi bấm **Tải xuống**. Không cần cài đặt gì, không cần dòng lệnh: lần đầu mở, ứng dụng tự cài mọi thứ cần thiết.

Xây dựng trên [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![Ứng dụng trên macOS, bằng tiếng Việt](docs/captures/vi.png)

## Ứng dụng làm được gì

- Mỗi dòng một liên kết. Cột đầu tiên hiện **tiêu đề** của từng video để bạn biết mình đã thêm những gì.
- Ở mỗi dòng, chọn **Video** (luôn ở chất lượng cao nhất, MP4) và/hoặc **Âm thanh** (MP3).
- Chọn **thư mục** cho từng dòng hoặc một thư mục chung. Để trống thì tệp sẽ vào **Tải về**.
- Liên kết YouTube được tự làm gọn: `…watch?v=XXXX&list=…&index=3` thành `…watch?v=XXXX`.
- **Liên kết đã sao chép tự được thêm.** Khi ứng dụng đang mở, mọi liên kết video bạn sao chép từ YouTube, Vimeo, TikTok, Instagram, X và các trang quen thuộc khác sẽ vào thẳng danh sách. Các liên kết khác không tự thêm để danh sách gọn gàng, nhưng bạn vẫn dán tay được.
- **Báo khi có phiên bản mới.** Khi mở, ứng dụng kiểm tra trên GitHub; nếu có phiên bản mới hơn, một liên kết sẽ hiện ở cuối cửa sổ. Ứng dụng không tự tải hay thay đổi gì.
- Cùng một ứng dụng cho Windows 11 và macOS (Apple Silicon và Intel).

## Tải về

Vào **[Releases](https://github.com/losimo/CineOliva/releases/latest)** và tải:

| Hệ điều hành | Tệp |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## Lần đầu tiên

Ứng dụng chưa có chữ ký số, nên hệ thống sẽ cảnh báo vào lần đầu mở.

**Windows:** nhấp chuột phải vào `DescarregadorVideos.exe` → **Thuộc tính** (Properties) → đánh dấu **Bỏ chặn** (Unblock) → **OK**. Nếu thấy "Windows đã bảo vệ PC của bạn": **Thông tin bổ sung → Vẫn chạy** (More info → Run anyway).

**macOS:**
1. Giải nén tệp và kéo ứng dụng vào **Ứng dụng** (Applications).
2. Mở ứng dụng. macOS sẽ báo không thể xác minh nhà phát triển.
3. Vào **Cài đặt hệ thống → Quyền riêng tư & Bảo mật** (Privacy & Security), rồi ở cuối trang bấm **Vẫn mở** (Open Anyway).

Hoặc trong Terminal: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Sau đó ứng dụng tự tải Node.js, yoinks, yt-dlp và FFmpeg từ nguồn chính thức; bạn có thể theo dõi trong nhật ký ở cuối cửa sổ. yt-dlp được cập nhật mỗi lần mở ứng dụng, nhờ vậy YouTube luôn hoạt động.

## Sự cố thường gặp

- **Tải từ YouTube bị lỗi:** hầu như luôn do yt-dlp đã cũ. Đóng rồi mở lại ứng dụng để nó cập nhật.
- **Phần mềm diệt virus xóa `yt-dlp.exe`:** đây là cảnh báo nhầm thường gặp. Thêm ngoại lệ cho `%USERPROFILE%\.yoinks\bin`.
- **Nhật ký để chẩn đoán:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Nếu vẫn không được, hãy [mở một issue](https://github.com/losimo/CineOliva/issues/new/choose) và đính kèm nhật ký.

## Ngôn ngữ

Ứng dụng (trên Mac) và trang này có 18 ngôn ngữ. Bản dịch được làm để đến với nhiều người hơn và giúp việc sử dụng dễ dàng hơn, chứ không phải một công việc đã hoàn chỉnh: chúng tôi luôn chào đón góp ý, chỉnh sửa và những người bản ngữ muốn phụ trách một ngôn ngữ. Xem [Contributing](CONTRIBUTING.md#translations). Trên Windows, ứng dụng tạm thời vẫn bằng tiếng Catalan; bản dịch sẽ có ở một phiên bản sau.

## Sử dụng hợp pháp

Hãy tôn trọng bản quyền và điều khoản của từng nền tảng. Chỉ tải nội dung bạn có quyền lưu giữ: video của chính bạn, nội dung có giấy phép tự do, hoặc nội dung được chủ sở hữu cho phép. Ứng dụng không vượt qua DRM hay bất kỳ cơ chế chống sao chép nào.

## Giấy phép

Mã nguồn: [GNU GPL v3.0 hoặc mới hơn](LICENSE). Tài liệu và biểu tượng: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube là nhãn hiệu của Google LLC. CineOliva là dự án độc lập, không liên kết với Google, YouTube hay tác giả của yoinks, yt-dlp và FFmpeg.

Chi tiết kỹ thuật và cách tự biên dịch: [README tiếng Anh](README.md).

## Ủng hộ

Nếu ứng dụng hữu ích với bạn, bạn có thể [mời tôi một ly cà phê ☕](https://buymeacoffee.com/albertsimo).
