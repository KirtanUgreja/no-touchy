#!/bin/sh
# Builds dist/No Touchy.app, or No Touchy.app in the folder given as $1, so that a No Touchy that is running can be left alone.
# The signature decides whether macOS takes a new build for the same app:
# - SIGN_ID, or the certificate named "Edgeglide Signing" that Eave is signed with too, keeps the camera
#   permission and the Keychain entry between builds. Updates are only taken if they carry it.
# - Without one, the signature fits this exact build only, and macOS asks again after a rebuild.
set -eu
out=${1:-}
case "$out" in ""|/*) ;; *) out="$PWD/$out" ;; esac
cd "$(dirname "$0")"
export PATH="$HOME/.blood/bin:$PATH"
app="${out:-$PWD/dist}/No Touchy.app"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
new="$work/No Touchy.app"
mkdir -p "$new/Contents/MacOS" "$new/Contents/Resources" "$(dirname "$app")"
blood build notouchy.main -o "$new/Contents/MacOS/notouchy"
strip -x "$new/Contents/MacOS/notouchy"
cp Info.plist "$new/Contents/Info.plist"
plutil -replace CFBundleShortVersionString -string "$(./version.sh)" "$new/Contents/Info.plist"
plutil -replace CFBundleVersion -string "$(./version.sh number)" "$new/Contents/Info.plist"
cp sounds/alarm.wav sounds/warning.wav sounds/warning-plain.wav icon/built/Assets.car icon/built/AppIcon.icns "$new/Contents/Resources/"
cp "$HOME/.blood/default/THIRD-PARTY-NOTICES.md" "$HOME/.blood/default/UNICODE-LICENSE.txt" "$new/Contents/Resources/"
id=${SIGN_ID:-$(security find-identity -p codesigning | awk '/"Edgeglide Signing"/ {print $2; exit}')}
# The hardened runtime stops other programs from loading code into No Touchy to borrow its camera permission.
codesign --force --options runtime --entitlements NoTouchy.entitlements --sign "${id:--}" "$new"
codesign --verify --strict --deep "$new"
rm -rf "$app"
mv "$new" "$app"
echo "built $app, version $(./version.sh)"
