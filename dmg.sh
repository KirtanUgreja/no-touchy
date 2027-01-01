#!/bin/sh
# Makes a DMG of an app that bundle.sh built: dmg.sh [path/to/No Touchy.app] [path/to/NoTouchy.dmg]
# It holds the app, a link to Applications to drag it to, and what to do when macOS blocks it.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
app=${1:-$here/dist/No Touchy.app}
out=${2:-$here/dist/NoTouchy.dmg}
codesign --verify --strict --deep "$app"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/in"
ditto --noextattr --noqtn "$app" "$work/in/No Touchy.app"
ln -s /Applications "$work/in/Applications"
cat > "$work/in/If macOS blocks No Touchy.txt" <<'END'
First drag No Touchy to Applications, then double-click it there.

macOS blocks it the first time, because Apple has not checked it.
That needs a paid developer account.

1. Press Done, not Move to Trash.
2. Open System Settings, then Privacy & Security.
3. Scroll down to Security and press Open Anyway.
4. Enter your Mac's password. If macOS asks once more, press Open.

No Open Anyway button? It only appears after you try to open No Touchy and
macOS blocks it, and it goes away after about an hour. Open No Touchy again,
then look again. Leave "Allow applications from" as it is.

You do this once. Only do it for apps you trust.
END
hdiutil create -quiet -volname "No Touchy" -srcfolder "$work/in" -fs APFS -format ULMO -ov "$work/NoTouchy.dmg"
hdiutil verify -quiet "$work/NoTouchy.dmg"
mv -f "$work/NoTouchy.dmg" "$out"
echo "built $out"
