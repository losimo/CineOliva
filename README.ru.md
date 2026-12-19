# CineOliva · Загрузчик видео для Windows и macOS

[![Release](https://img.shields.io/github/v/release/losimo/CineOliva)](https://github.com/losimo/CineOliva/releases/latest) [![GPL-3.0](https://img.shields.io/github/license/losimo/CineOliva)](LICENSE) [![Windows 11](https://img.shields.io/badge/Windows-11-0078D4)](https://github.com/losimo/CineOliva/releases/latest) [![macOS 13+](https://img.shields.io/badge/macOS-13%2B-555555?logo=apple)](https://github.com/losimo/CineOliva/releases/latest) [![Downloads](https://img.shields.io/github/downloads/losimo/CineOliva/total)](https://github.com/losimo/CineOliva/releases) [![18 languages](https://img.shields.io/badge/languages-18-2ea44f)](CONTRIBUTING.md#translations) [![yt-dlp](https://img.shields.io/badge/built_on-yoinks_%C2%B7_yt--dlp-red)](https://github.com/yt-dlp/yt-dlp) [![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_a_Coffee-%E2%98%95-FFDD00)](https://buymeacoffee.com/albertsimo)

[Català](README.ca.md) · [English](README.md) · [Español](README.es.md) · [Português](README.pt-BR.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [Italiano](README.it.md) · [Русский](README.ru.md) · [Türkçe](README.tr.md) · [العربية](README.ar.md) · [فارسی](README.fa.md) · [हिन्दी](README.hi.md) · [Bahasa Indonesia](README.id.md) · [Tiếng Việt](README.vi.md) · [简体中文](README.zh-Hans.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Kiswahili](README.sw.md)

Приложение для компьютера, которое скачивает сразу много видео с YouTube и ещё более чем 1800 сайтов. Вставьте ссылки, отметьте видео или аудио и нажмите **Скачать**. Ничего не нужно настраивать и не нужна командная строка: при первом запуске приложение само устанавливает всё необходимое.

Работает на [yoinks](https://github.com/pablostanley/yoinks) · [yt-dlp](https://github.com/yt-dlp/yt-dlp) · [FFmpeg](https://ffmpeg.org) · [Node.js](https://nodejs.org).

![Приложение в macOS, на русском](docs/captures/ru.png)

## Что оно умеет

- Одна ссылка в строке. В первом столбце показывается **название** каждого видео, чтобы было видно, что уже добавлено.
- Для каждой строки отметьте **Видео** (всегда в лучшем качестве, MP4) и/или **Аудио** (MP3).
- Можно выбрать **папку** для каждой строки или одну для всех. Если оставить пусто, файлы попадут в **Загрузки**.
- Ссылки YouTube очищаются сами: `…watch?v=XXXX&list=…&index=3` превращается в `…watch?v=XXXX`.
- **Скопированные ссылки добавляются сами.** Пока приложение открыто, каждая ссылка на видео, которую вы копируете с YouTube, Vimeo, TikTok, Instagram, X и других известных сайтов, сразу попадает в список. Другие ссылки сами не добавляются, чтобы список оставался чистым, но их можно вставить вручную.
- **Сообщает о новой версии.** При запуске приложение проверяет GitHub; если вышла новая версия, внизу окна появляется ссылка. Само оно ничего не скачивает и не меняет.
- Одно и то же приложение для Windows 11 и macOS (Apple Silicon и Intel).

## Скачать

Откройте **[Releases](https://github.com/losimo/CineOliva/releases/latest)** и скачайте:

| Система | Файл |
|---|---|
| Windows 11 | [⬇ DescarregadorVideos.exe](https://github.com/losimo/CineOliva/releases/latest/download/DescarregadorVideos.exe) |
| macOS 13+ | [⬇ Descarregador-de-videos-macOS.zip](https://github.com/losimo/CineOliva/releases/latest/download/Descarregador-de-videos-macOS.zip) |

## Первый запуск

У приложения пока нет цифровой подписи, поэтому при первом запуске система показывает предупреждение.

**Windows:** щёлкните правой кнопкой по `DescarregadorVideos.exe` → **Свойства** (Properties) → отметьте **Разблокировать** (Unblock) → **ОК**. Если появится «Система Windows защитила ваш компьютер»: **Подробнее → Выполнить в любом случае** (More info → Run anyway).

**macOS:**
1. Распакуйте файл и перетащите приложение в **Программы** (Applications).
2. Откройте его. macOS сообщит, что не может проверить разработчика.
3. Откройте **Системные настройки → Конфиденциальность и безопасность** (Privacy & Security) и внизу нажмите **Всё равно открыть** (Open Anyway).

Или в Терминале: `xattr -dr com.apple.quarantine "/Applications/Descarregador de vídeos.app"`

Затем приложение само скачивает Node.js, yoinks, yt-dlp и FFmpeg с их официальных сайтов. За этим можно следить в журнале внизу окна. yt-dlp обновляется при каждом запуске, поэтому YouTube продолжает работать.

## Частые проблемы

- **Не скачивается видео с YouTube:** почти всегда виноват устаревший yt-dlp. Закройте приложение и откройте снова, чтобы он обновился.
- **Антивирус удаляет `yt-dlp.exe`:** это частое ложное срабатывание. Добавьте исключение для `%USERPROFILE%\.yoinks\bin`.
- **Журнал для диагностики:**
  - Windows: `%LOCALAPPDATA%\DescarregadorVideos\errors.log`
  - Mac: `~/Library/Logs/CineOliva/descarregador.log`

Если не помогает, [создайте issue](https://github.com/losimo/CineOliva/issues/new/choose) и приложите журнал.

## Языки

Приложение (на Mac) и эта страница доступны на 18 языках. Их перевели, чтобы приложение стало доступнее для большего числа людей, а не как законченную работу: мы рады замечаниям и исправлениям, а также носителям языка, которые хотят взять язык на себя. Подробнее: [Contributing](CONTRIBUTING.md#translations). В Windows приложение пока на каталанском, переводы появятся в одной из следующих версий.

## Законное использование

Уважайте авторское право и условия каждой платформы. Скачивайте только то, что вы вправе хранить: свои видео, материалы со свободной лицензией или то, что разрешил владелец. Приложение не обходит DRM и другую защиту от копирования.

## Лицензия

Код: [GNU GPL v3.0 или новее](LICENSE). Документация и значок: [CC BY-SA 4.0](LICENSE-DOCS).

YouTube — товарный знак Google LLC. CineOliva — независимый проект, не связанный с Google, YouTube или авторами yoinks, yt-dlp и FFmpeg.

Технические подробности и сборка из исходников: [README на английском](README.md).

## Поддержка

Если приложение вам пригодилось, можете [угостить меня кофе ☕](https://buymeacoffee.com/albertsimo).
