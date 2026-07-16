#!/bin/bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
app="$root/Makora.app"
contents="$app/Contents"
resources="$contents/Resources"
plist="$contents/Info.plist"
buddy=/usr/libexec/PlistBuddy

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

step "building app"
osacompile -o "$app" "$root/src/makora.applescript"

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

step "building handler helper"
clang -arch x86_64 -arch arm64 -o "$resources/sethandler" "$root/src/sethandler.m" -framework CoreServices -Wno-deprecated-declarations 2>/dev/null \
  || clang -o "$resources/sethandler" "$root/src/sethandler.m" -framework CoreServices -Wno-deprecated-declarations

step "packaging it up"
cp "$root/src/common" "$resources/common"
cp "$root/src/console" "$resources/console"
cp "$root/src/play" "$resources/play"
cp "$root/src/splash.js" "$resources/splash.js"
cp "$root/Pekora2021.exe" "$resources/Pekora2021.exe"
cp "$root/logo.png" "$resources/logo.png"
chmod +x "$resources/common" "$resources/console" "$resources/play"

set_string() {
  $buddy -c "Set :$1 $2" "$plist" 2>/dev/null || $buddy -c "Add :$1 string $2" "$plist"
}

step "writing metadata"
set_string CFBundleName Makora
set_string CFBundleDisplayName Makora
set_string CFBundleIdentifier net.qatual.makora
set_string CFBundleIconFile Makora
set_string LSMinimumSystemVersion 11.0
$buddy -c "Add :CFBundleURLTypes array" "$plist"
$buddy -c "Add :CFBundleURLTypes:0 dict" "$plist"
$buddy -c "Add :CFBundleURLTypes:0:CFBundleURLName string net.qatual.makora.pekora" "$plist"
$buddy -c "Add :CFBundleURLTypes:0:CFBundleURLSchemes array" "$plist"
$buddy -c "Add :CFBundleURLTypes:0:CFBundleURLSchemes:0 string pekora-player" "$plist"

step "signing"
codesign --force --deep --sign - "$app" >/dev/null 2>&1 || true

done_ "built $app"
