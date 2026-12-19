# Changelog

Every release, newest first, a few lines each. Windows and macOS share the version number.

## 1.3.0 (2026-12-19)

- **New: notice of new versions.** On start-up the app asks GitHub which version is the latest. If there is a newer one, a highlighted link appears in the footer ("⬆ New version X: download it") and a line in the log; it opens the release page, with the downloads and what is new. It does not download or replace anything by itself, and it sends nothing about you or your downloads. Without a connection it says nothing.
- The Mac zip keeps the same name in every release (`Descarregador-de-videos-macOS.zip`), so `releases/latest/download/…` links always point to the newest version.
- If you have 1.2.0 or earlier, download this version by hand once: those versions do not have the notice yet.

## 1.2.0 (2026-12-19)

- **New: copied links are added by themselves.** While the app is open, a video link copied in any other app (YouTube, Vimeo, TikTok, Instagram, X, Twitch, SoundCloud and other well-known sites) goes straight into the list. Other links are not added by themselves, to keep the list clean: paste them as before. A checkbox at the top turns it off; it is on every time the app opens. On macOS 15.4 or later the app checks that the clipboard holds a link before reading it, so macOS does not ask for permission and nothing else is read.
- **New (macOS): 18 languages.** The Mac app follows the system language: Catalan, English, Spanish, Brazilian Portuguese, French, German, Italian, Russian, Simplified Chinese, Japanese, Korean, Hindi, Indonesian, Vietnamese, Turkish, Arabic, Persian and Swahili. Arabic and Persian lay the window out right to left. The texts live in `lang/*.strings`, one file per language. Windows is still in Catalan only.
- The README is translated into the same 18 languages, with a screenshot of the app in each one.
- The log writes `~` instead of the home folder, so a log can be shared without showing the user name.
- **Fix (Windows):** the argument quoting introduced in 1.1.0 is now tested against the real Windows rules, and doubles the backslashes before a closing quote.

## 1.1.0 (2026-12-19)

The second digit: the list now shows what each link is, and there is a Mac version.

- **New: macOS app.** Same features and the same window as the Windows one, for macOS 13 or later on Apple Silicon and Intel. It installs everything into the user's folders, with no password: Node.js into `~/Library/Application Support/CineOliva`, and yoinks globally or, when the global npm folder is not the user's, into the app's own folder.
- **New: Title column.** The first column shows the title of each video, or the name of the playlist, a few seconds after the link is added.
- The footer links to the source code on GitHub and to Buy Me a Coffee.
- The Mac app keeps a copy of its log in `~/Library/Logs/CineOliva/descarregador.log`.
- **Fix (Windows):** a link or folder ending in a backslash, or with a backslash before a quote, could reach yt-dlp altered. Arguments are now quoted following the Windows rules.

## 1.0.3 (2026-12-19)

- YouTube links are cleaned when pasted: `&list=`, `&index=`, `&t=`, `?si=` and the like are removed, and `youtu.be`, `shorts`, `live` and `embed` links become `watch?v=`. Playlists, channels and other sites are left as they are.
- **Fix:** pasting the first link could fail with "No row can be added to a DataGridView control that does not have columns". The columns are now added one by one, and if one fails the reason is written to the log.
- Version number in the window title and in the `.exe` properties.

## 1.0.0 (2026-12-18)

- First version, Windows 11 only: a list of links with Video (best quality, MP4) and Audio (MP3) per row, a folder per row or for all of them (Downloads if empty), and automatic setup of Node.js, yoinks, FFmpeg and yt-dlp.
- Handles the npm "running scripts is disabled" error, npm cache and permission errors, SSL problems behind proxies, antivirus removing `yt-dlp.exe`, and a Downloads folder moved to OneDrive.
- Single `.exe` that carries the app inside and runs it without depending on the PowerShell execution policy.
