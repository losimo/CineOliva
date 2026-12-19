# CineOliva · Windows와 macOS용 동영상 다운로더

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

YouTube를 비롯한 1,800개 이상의 사이트에서 여러 동영상을 한 번에 내려받는 데스크톱 앱입니다. 링크를 붙여넣고, 동영상이나 오디오를 선택한 뒤 **다운로드**를 누르면 됩니다. 설정도 명령줄도 필요 없습니다. 처음 열 때 필요한 것을 앱이 알아서 설치합니다.

사용 기술: [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![macOS용 앱, 한국어](docs/captures/ko.png)

## 할 수 있는 일

- 한 줄에 링크 하나. 첫 번째 열에 각 동영상의 **제목**이 표시되어 무엇을 추가했는지 알 수 있습니다.
- 줄마다 **동영상**(항상 최고 화질, MP4)과/또는 **오디오**(MP3)를 선택하세요.
- 줄마다 또는 전체에 **폴더**를 지정할 수 있습니다. 비워 두면 파일은 **다운로드** 폴더에 저장됩니다.
- YouTube 링크는 자동으로 정리됩니다: `…watch?v=XXXX&list=…&index=3`이 `…watch?v=XXXX`가 됩니다.
- **복사한 링크가 자동으로 추가됩니다.** 앱이 열려 있는 동안 YouTube, Vimeo, TikTok, Instagram, X 등 잘 알려진 사이트에서 복사한 동영상 링크는 바로 목록에 들어갑니다. 다른 링크는 목록이 지저분해지지 않도록 자동으로 추가되지 않지만, 직접 붙여넣을 수 있습니다.
- **새 버전이 나오면 알려 줍니다.** 앱을 열 때 GitHub를 확인하고, 더 새로운 버전이 있으면 창 아래쪽에 링크가 나타납니다. 스스로 아무것도 내려받거나 바꾸지 않습니다.
- Windows 11과 macOS(Apple Silicon, Intel)에서 같은 앱을 사용합니다.

## 다운로드

**[Releases](https://github.com/losimo/CineOliva/releases/latest)**에서 다음 파일을 내려받으세요:

| 시스템 | 파일 |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## 처음 사용할 때

앱에 아직 디지털 서명이 없어서 처음 열 때 시스템이 경고를 표시합니다.

**Windows:** `DescarregadorVideos.exe`를 마우스 오른쪽 버튼으로 클릭 → **속성**(Properties) → **차단 해제**(Unblock) 선택 → **확인**. "Windows의 PC 보호" 창이 나타나면: **추가 정보 → 실행**(More info → Run anyway).

**macOS:**
1. 파일의 압축을 풀고 앱을 **응용 프로그램**(Applications) 폴더로 끌어다 놓으세요.
2. 앱을 엽니다. macOS가 개발자를 확인할 수 없다고 알립니다.
3. **시스템 설정 → 개인정보 보호 및 보안**(Privacy & Security)으로 가서 아래쪽의 **그래도 열기**(Open Anyway)를 클릭하세요.

또는 터미널에서: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

그다음 앱이 Node.js, yoinks, yt-dlp, FFmpeg를 공식 배포처에서 직접 내려받으며, 진행 상황은 창 아래쪽 로그에서 볼 수 있습니다. 앱을 열 때마다 yt-dlp가 업데이트되기 때문에 YouTube를 계속 사용할 수 있습니다.

## 자주 있는 문제

- **YouTube 다운로드가 실패함:** 거의 항상 yt-dlp가 오래된 것이 원인입니다. 앱을 닫았다가 다시 열면 업데이트됩니다.
- **백신이 `yt-dlp.exe`를 삭제함:** 흔한 오탐입니다. `%USERPROFILE%\.yoinks\bin`을 예외로 추가하세요.
- **문제 진단용 로그:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

그래도 안 되면 [issue를 열고](https://github.com/losimo/CineOliva/issues/new/choose) 로그를 첨부해 주세요.

## 언어

앱(Mac용)과 이 페이지는 18개 언어로 제공됩니다. 번역은 더 많은 사람에게 닿고 사용을 쉽게 하려는 목적으로 만든 것이며, 완성된 작업이 아닙니다. 개선 제안과 수정, 그리고 한 언어를 맡아 주실 원어민을 환영합니다. 자세한 내용은 [Contributing](CONTRIBUTING.md#translations)을 참고하세요. Windows용은 아직 카탈루냐어로만 되어 있으며, 번역은 이후 버전에 추가됩니다.

## 합법적인 사용

저작권과 각 플랫폼의 이용 약관을 지켜 주세요. 보관할 권리가 있는 콘텐츠만 내려받으세요: 직접 만든 동영상, 자유 라이선스 콘텐츠, 또는 소유자가 허락한 콘텐츠. 이 앱은 DRM이나 다른 복제 방지 기술을 우회하지 않습니다.

## 라이선스

코드: [GNU GPL v3.0 이상](LICENSE). 문서와 아이콘: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube는 Google LLC의 상표입니다. CineOliva는 독립 프로젝트이며 Google, YouTube 또는 yoinks, yt-dlp, FFmpeg의 제작자와 관련이 없습니다.

기술적인 세부 사항과 소스에서 빌드하는 방법: [영어 README](README.md).

## 후원

앱이 도움이 되었다면 [커피 한 잔 사 주세요 ☕](https://buymeacoffee.com/albertsimo).
