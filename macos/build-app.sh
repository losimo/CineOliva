#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
# ---------------------------------------------------------------------------
# Compila "Descarregador de vídeos.app" (universal: Apple Silicon + Intel)
# i crea el .zip per distribuir-lo. Només cal Xcode o les Command Line Tools:
#   xcode-select --install
# Resultat: macos/dist/
# ---------------------------------------------------------------------------
set -euo pipefail
cd "$(dirname "$0")"

APP_NAME="Descarregador de vídeos"
EXE="Descarregador"
VERSION=$(sed -n 's/.*static let version = "\([^"]*\)".*/\1/p' Sources/Descarregador/App.swift)
[ -n "$VERSION" ] || { echo "No trobo la versió a App.swift"; exit 1; }
echo "== Versió $VERSION"

BINS=()
for ARCH in arm64 x86_64; do
  echo "== Compilant per a $ARCH..."
  swift build -c release --triple "$ARCH-apple-macosx13.0" --scratch-path ".build/$ARCH" 2>&1 | grep -v "ld: warning: search path" || true
  BIN="$(swift build -c release --triple "$ARCH-apple-macosx13.0" --scratch-path ".build/$ARCH" --show-bin-path)/$EXE"
  [ -x "$BIN" ] || { echo "No s'ha pogut compilar per a $ARCH"; exit 1; }
  BINS+=("$BIN")
done

rm -rf dist && mkdir -p dist
APP="dist/$APP_NAME.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
lipo -create -output "$APP/Contents/MacOS/$EXE" "${BINS[@]}"
cp Resources/AppIcon.icns "$APP/Contents/Resources/"
# Idiomes: lang/<idioma>.strings → <idioma>.lproj/Localizable.strings (macOS tria el del sistema)
for F in ../lang/*.strings; do
  L=$(basename "$F" .strings)
  mkdir -p "$APP/Contents/Resources/$L.lproj"
  cp "$F" "$APP/Contents/Resources/$L.lproj/Localizable.strings"
done
sed "s/__VERSION__/$VERSION/g" Resources/Info.plist > "$APP/Contents/Info.plist"
printf 'APPL????' > "$APP/Contents/PkgInfo"

# Signatura "ad hoc" (sense certificat): necessària perquè funcioni als Mac amb Apple Silicon
codesign --force --deep --sign - "$APP"

ZIP="dist/Descarregador-de-videos-macOS.zip"   # nom fix: els README hi enllacen amb releases/latest/download
ditto -c -k --sequesterRsrc --keepParent "$APP" "$ZIP"
echo "== Fet:"
lipo -info "$APP/Contents/MacOS/$EXE"
ls -la dist
