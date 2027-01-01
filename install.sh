#!/bin/sh
# Installs No Touchy, or updates it:
#   curl -fsSL https://raw.githubusercontent.com/KirtanUgreja/no-touchy/main/install.sh | sh
# Removes it:
#   curl -fsSL https://raw.githubusercontent.com/KirtanUgreja/no-touchy/main/install.sh | sh -s -- --remove
#
# It never asks for your password. It downloads the app from this project's GitHub releases,
# checks that it arrived whole and carries this project's signature, and puts it in Applications.
set -eu

main() {
    from=${NOTOUCHY_FROM:-https://github.com/KirtanUgreja/no-touchy/releases/latest/download}
    signer='identifier "io.github.kirtanugreja.notouchy" and certificate leaf = H"9e5e5278e3bb525d8df7adde44db96e3adb0c33b"'

    [ "$(uname -s)" = Darwin ] || stop "No Touchy is a Mac app."
    [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ] || stop "No Touchy needs a Mac with Apple silicon."
    [ "$(sw_vers -productVersion | cut -d. -f1)" -ge 15 ] || stop "No Touchy needs macOS 15 or later."

    folder=${NOTOUCHY_TO:-/Applications}
    [ -w "$folder" ] || { folder="$HOME/Applications"; mkdir -p "$folder"; }
    app="$folder/No Touchy.app"

    if [ "${1:-}" = --remove ]; then
        [ -d "$app" ] || stop "No Touchy is not in $folder."
        quit
        rm -rf "$app"
        echo "No Touchy is removed. Your photos and settings are still in ~/Library/Application Support/No Touchy."
        return
    fi

    work=$(mktemp -d)
    trap 'rm -rf "$work"' EXIT
    echo "Downloading No Touchy..."
    curl -fsSL "$from/NoTouchy.zip" -o "$work/NoTouchy.zip" || stop "The download failed. Check your connection and try again."
    curl -fsSL "$from/NoTouchy.zip.sha256" -o "$work/NoTouchy.zip.sha256" || stop "The checksum could not be downloaded."
    (cd "$work" && shasum -a 256 -c NoTouchy.zip.sha256 >/dev/null 2>&1) || stop "The download is damaged. Nothing was installed."
    ditto -x -k "$work/NoTouchy.zip" "$work/new"
    codesign --verify --strict -R="$signer" "$work/new/No Touchy.app" 2>/dev/null || stop "The app is not signed by this project. Nothing was installed."

    quit
    rm -rf "$app"
    ditto "$work/new/No Touchy.app" "$app"
    echo "No Touchy is in $folder. macOS asks for the camera the first time you open it."
    [ -n "${NOTOUCHY_TO:-}" ] || open "$app"
}

# Only the copy being replaced is asked to quit.
quit() {
    pkill -f "^$app/Contents/MacOS/notouchy" 2>/dev/null || return 0
    sleep 1
}

stop() { echo "$1" >&2; exit 1; }

main "$@"
