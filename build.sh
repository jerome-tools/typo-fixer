#!/bin/bash
# Builds "Typo Fixer.app" next to this script (runs on Apple Silicon and Intel Macs).
#   ./build.sh            build only
#   ./build.sh install    build, copy into /Applications and relaunch
#   ./build.sh zip        build and make Typo-Fixer.zip for sharing
set -euo pipefail
cd "$(dirname "$0")"

APP="Typo Fixer.app"
TMP="${TMPDIR:-/tmp}"
BIN="$APP/Contents/MacOS/TypoFixer"

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
for arch in arm64 x86_64; do
  swiftc -O -target "$arch-apple-macos13.0" main.swift -o "$TMP/TypoFixer-$arch" \
    -module-cache-path "$TMP/typofixer-cache"
done
lipo -create "$TMP/TypoFixer-arm64" "$TMP/TypoFixer-x86_64" -output "$BIN"
cp Info.plist "$APP/Contents/Info.plist"
codesign --force --sign - "$APP" >/dev/null 2>&1

echo "Built $(pwd)/$APP"

case "${1:-}" in
  install)
    osascript -e 'quit app "Typo Fixer"' 2>/dev/null || true
    sleep 1
    rm -rf "/Applications/$APP"
    cp -R "$APP" /Applications/
    open "/Applications/$APP"
    echo "Installed to /Applications and launched"
    ;;
  zip)
    rm -f Typo-Fixer.zip
    ditto -c -k --keepParent "$APP" Typo-Fixer.zip
    echo "Made $(pwd)/Typo-Fixer.zip"
    ;;
esac
