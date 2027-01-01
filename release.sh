#!/bin/sh
# Builds what a GitHub release needs, in dist/: NoTouchy.dmg for people, and NoTouchy.zip with its checksum for
# install.sh and for updates.
# Publishing them is what tells people about the new version, so each release needs one of its own.
set -eu
cd "$(dirname "$0")"
security find-identity -p codesigning | grep -q '"Edgeglide Signing"' || { echo "release.sh: the Edgeglide Signing certificate is not in this keychain" >&2; exit 1; }
version=$(./version.sh)
[ -z "$(git ls-remote --tags https://github.com/KirtanUgreja/no-touchy "v$version")" ] || { echo "release.sh: $version is already released. Raise it: ./version.sh patch (or minor, or major)" >&2; exit 1; }
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
./bundle.sh "$work"
mkdir -p dist
rm -f dist/NoTouchy.dmg dist/NoTouchy.zip dist/NoTouchy.zip.sha256
ditto -c -k --norsrc --keepParent "$work/No Touchy.app" dist/NoTouchy.zip
./dmg.sh "$work/No Touchy.app" dist/NoTouchy.dmg
(cd dist && shasum -a 256 NoTouchy.zip > NoTouchy.zip.sha256 && cat NoTouchy.zip.sha256)
echo "Once this version is pushed, publish it with:"
echo "  gh release create v$version --repo KirtanUgreja/no-touchy dist/NoTouchy.dmg dist/NoTouchy.zip dist/NoTouchy.zip.sha256 --title 'No Touchy $version' --generate-notes"
