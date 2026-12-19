# Security Policy

[Català](SECURITY.ca.md) · [English](SECURITY.md) · [Español](SECURITY.es.md)

CineOliva downloads and runs other programs on the user's computer (Node.js, yoinks, yt-dlp, FFmpeg), and on Windows it changes the PowerShell execution policy for the current user. The people who use it are mostly not technical, so they trust the app to do this safely. Responsible security reports are taken seriously.

## Supported versions

| Version | Security support |
|---|---|
| 1.3.x (latest release) | Yes |
| Earlier versions | No |

## How to report a vulnerability

Do not open public issues or pull requests for security vulnerabilities.

Private channels, in order of preference:

1. GitHub → **Security** → **Report a vulnerability**, in this repository.
2. Email: albert@losimo.cat

## What the report should include

- App version, and Windows or macOS version.
- A clear description of the vulnerability and its impact.
- Steps to reproduce it, or a proof of concept if you have one.

Do not send passwords, tokens or private data that are not strictly necessary.

## Response commitment

This project is maintained on personal time. There is no formal SLA, but the commitment is to:

- Acknowledge receipt, normally within a week.
- Make an initial assessment and propose a plan, normally within 30 days.
- Agree on the fix and the disclosure with you before any public announcement.

## What counts as a vulnerability

Among others:

- A link, a video title or a folder name that makes the app run a command, write outside the chosen folder or overwrite files it should not touch.
- Downloading a dependency from somewhere other than its official source, or over an insecure connection.
- Anything that lets another program or user on the same computer replace the binaries the app runs (yt-dlp, FFmpeg, Node.js).
- The Windows execution policy left more open than `RemoteSigned` for the current user.
- Data leaving the computer other than what is needed to download the videos and the dependencies.

## Known limitations

- Dependencies are downloaded over HTTPS from their official sources, but their checksums are not verified yet. A contribution that checks them (Node.js publishes `SHASUMS256.txt`, yt-dlp publishes `SHA2-256SUMS`) is welcome.
- The `.exe` and the macOS app are not digitally signed yet, so the system shows a warning the first time. That is documented and is not a vulnerability by itself.

## Out of scope

- Vulnerabilities in yoinks, yt-dlp, FFmpeg or Node.js themselves: report them to their projects.
- A computer that is already compromised.
- Antivirus false positives on `yt-dlp.exe`.

If you are not sure whether something is a security issue, use the private channel anyway.
