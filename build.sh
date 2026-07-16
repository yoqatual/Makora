#!/bin/bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
app="$root/Makora.app"
contents="$app/Contents"
macos="$contents/MacOS"
resources="$contents/Resources"

green=$'\033[38;5;114m'
mauve=$'\033[38;5;183m'
reset=$'\033[0m'

step() { printf '%s>%s %s\n' "$mauve" "$reset" "$1"; }
done_() { printf '%s✓%s %s\n' "$green" "$reset" "$1"; }

require() {
  [ -f "$root/$1" ] || { printf 'missing %s\n' "$1" >&2; exit 1; }
}

require Pekora2021.exe
require logo.png

step "cleaning old build"
rm -rf "$app"
mkdir -p "$macos" "$resources"

step "building icon"
scratch="$(mktemp -d)"
iconset="$scratch/Makora.iconset"
square="$scratch/square.png"
mkdir -p "$iconset"
width="$(sips -g pixelWidth "$root/logo.png" | awk '/pixelWidth:/ {print $2}')"
height="$(sips -g pixelHeight "$root/logo.png" | awk '/pixelHeight:/ {print $2}')"
side="$width"
[ "$height" -gt "$side" ] && side="$height"
sips --padToHeightWidth "$side" "$side" "$root/logo.png" --out "$square" >/dev/null
for size in 16 32 128 256 512; do
  sips -z "$size" "$size" "$square" --out "$iconset/icon_${size}x${size}.png" >/dev/null
  sips -z "$((size * 2))" "$((size * 2))" "$square" --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
done
iconutil -c icns "$iconset" -o "$resources/Makora.icns"

step "packaging it up"
cp "$root/src/Info.plist" "$contents/Info.plist"
cp "$root/src/launcher" "$macos/Makora"
cp "$root/src/console" "$resources/console"
cp "$root/Pekora2021.exe" "$resources/Pekora2021.exe"
cp "$root/logo.png" "$resources/logo.png"

chmod +x "$macos/Makora" "$resources/console"

step "signing"
codesign --force --deep --sign - "$app" >/dev/null 2>&1 || true

done_ "built $app"
