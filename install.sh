#!/bin/sh
# Installs Blink, or updates it:
#   curl -fsSL https://raw.githubusercontent.com/funyboi08/Blink/main/install.sh | sh
#
# It downloads the latest release, checks it, puts Blink.app in /Applications and opens it.
# It never uses sudo and changes no system settings. Optional:
#   BLINK_DIR=FOLDER   install somewhere else
#   BLINK_OPEN=0       don't open Blink afterwards
#   BLINK_FROM=URL     download from another address
set -eu

fail() { echo "Blink: $1" >&2; exit 1; }

# Downloads address $1 to file $2. A slow or dropped connection gets three tries; a missing file gets one.
get() {
    for try in 1 2 3; do
        code=0
        curl -fL --progress-bar --connect-timeout 20 --speed-limit 1000 --speed-time 20 -o "$2" "$1" || code=$?
        [ "$code" != 0 ] || return 0
        [ "$code" != 22 ] || return 1
        [ "$try" = 3 ] || echo "Trying again..."
    done
    return 1
}

main() {
    [ "$(uname -s)" = Darwin ] || fail "this app is only for macOS."
    [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" = 1 ] || fail "this download needs a Mac with Apple silicon (M1 or later)."
    version=$(sw_vers -productVersion)
    [ "${version%%.*}" -ge 26 ] || fail "needs macOS 26 or later. This Mac has $version."

    from=${BLINK_FROM:-https://github.com/funyboi08/Blink/releases/latest/download}
    dir=${BLINK_DIR:-/Applications}
    if [ -z "${BLINK_DIR:-}" ] && [ ! -w "$dir" ]; then dir="$HOME/Applications"; fi
    mkdir -p "$dir"
    app="$dir/Blink.app"

    # The new copy is unpacked beside the old one, so the swap at the end is quick.
    tmp=$(mktemp -d "$dir/.blink-install.XXXXXX")
    trap 'rm -rf "$tmp"' EXIT
    trap 'exit 1' HUP INT TERM

    echo "Downloading Blink..."
    get "$from/Blink.zip" "$tmp/Blink.zip" || fail "the download failed. Nothing was changed."
    get "$from/Blink.zip.sha256" "$tmp/Blink.zip.sha256" || fail "the download failed. Nothing was changed."
    (cd "$tmp" && shasum -a 256 -c Blink.zip.sha256 >/dev/null 2>&1) || fail "the download is damaged. Nothing was changed."
    ditto -x -k "$tmp/Blink.zip" "$tmp/new"
    codesign --verify --strict "$tmp/new/Blink.app" 2>/dev/null || fail "the app is damaged. Nothing was changed."

    if [ -e "$app" ]; then
        pkill -f "^$app/Contents/MacOS/blink" 2>/dev/null && sleep 1 || true
        mv "$app" "$tmp/old"
    fi
    if ! mv "$tmp/new/Blink.app" "$app"; then
        [ ! -e "$tmp/old" ] || mv "$tmp/old" "$app"
        fail "could not write to $dir."
    fi

    echo "Installed: $app"
    [ "${BLINK_OPEN:-1}" = 0 ] || open "$app"
    cat <<END

Open it with Option+Space. For Cmd+Space, first turn off Spotlight's shortcut in
System Settings > Keyboard > Keyboard Shortcuts > Spotlight, then quit Blink (Cmd+Q) and open it again.

Optional:
  Start at login:             "$app/Contents/MacOS/blink" --login on
  Keep screenshots in Blink:  "$app/Contents/MacOS/blink" --screenshots on
END
}

main
