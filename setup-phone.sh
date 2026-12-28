#!/usr/bin/env bash
# Sets up a stock Alcatel 4051S: apps first, then the launcher, then defaults and permissions.
# Safe to run again: anything already right is skipped, and no app data is cleared.
#   ./setup-phone.sh SERIAL           set the phone up
#   ./setup-phone.sh --check SERIAL   only report; changes nothing
set -euo pipefail
cd "$(dirname "$0")"

CHECK=0
[ "${1:-}" = --check ] && { CHECK=1; shift; }
SERIAL="${1:-}"
[ $# -eq 1 ] && [ -n "$SERIAL" ] || { echo "Usage: $0 [--check] SERIAL   (find it with: adb devices)" >&2; exit 2; }

ADB="${ADB:-$(command -v adb || echo "$HOME/android-toolchain/sdk/platform-tools/adb")}"
REPO=josh1244/FlipPhoneLauncher
LAUNCHER=com.ham.flipphonelauncher
MUSIC=com.ham.flipmusic
WEATHER=com.basicphones.weather
TT9=io.github.sspanak.tt9
# Pinned: this is the TT9 version known to work on this phone.
TT9_URL=https://github.com/sspanak/tt9/releases/download/v56.0/tt9-v56.0.apk
TT9_SHA=d2f7ac3d3c336033cdbe1135f4992573c13e2296e73122ecf10ef4a652244921
IME=$TT9/.ime.TraditionalT9

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
TODO=0

fail() { echo "Stopped: $*" >&2; exit 1; }
# stdin is closed so adb can't swallow a loop's input.
phone() { "$ADB" -s "$SERIAL" shell "$@" </dev/null | tr -d '\r'; }
ok() { echo "  ok       $1"; }

# change WHAT COMMAND...: runs the command, or only reports it with --check.
change() {
    local what="$1"; shift
    TODO=$((TODO + 1))
    if [ $CHECK = 1 ]; then echo "  to do    $what"; return; fi
    "$@" >"$TMP/log" 2>&1 || fail "$what: $(tail -1 "$TMP/log")"
    echo "  done     $what"
}

apk_path() { { phone pm path "$1" || true; } | sed -n 's/^package://p' | head -1; }

installed_sha() {
    local path; path="$(apk_path "$1")"
    [ -z "$path" ] || phone sha256sum "$path" | cut -d' ' -f1
}

# install NAME PACKAGE APK: updates in place, so data is kept. Android refuses downgrades and other signers.
install() {
    if [ "$(installed_sha "$2")" = "$(sha256sum "$3" | cut -d' ' -f1)" ]; then ok "$1"; return; fi
    change "install $1" "$ADB" -s "$SERIAL" install -r "$3"
}

# grant PACKAGE PERMISSION
grant() {
    if phone dumpsys package "$1" | grep -q "android.permission.$2: granted=true"; then ok "$1 $2"; return; fi
    change "allow $1 $2" "$ADB" -s "$SERIAL" shell pm grant "$1" "android.permission.$2"
}

echo "Phone"
"$ADB" -s "$SERIAL" get-state >/dev/null 2>&1 ||
    fail "$SERIAL isn't ready. Turn on USB debugging and accept the prompt on the phone, then see: adb devices"
MODEL="$(phone getprop ro.product.model)"
[ "$MODEL" = 4051S ] || fail "$SERIAL is a \"$MODEL\", expected a 4051S"
ok "4051S, Android $(phone getprop ro.build.version.release)"

echo "Apps"
if [ -n "$(apk_path $TT9)" ]; then
    ok "TT9 keyboard"
else
    curl -fsSL -o "$TMP/tt9.apk" "$TT9_URL"
    sha="$(sha256sum "$TMP/tt9.apk" | cut -d' ' -f1)"
    [ "$sha" = $TT9_SHA ] || fail "TT9 download has SHA-256 $sha, expected $TT9_SHA"
    install "TT9 keyboard" $TT9 "$TMP/tt9.apk"
fi

MUSIC_APK=apps/music/app/build/outputs/apk/debug/app-debug.apk
[ -f $MUSIC_APK ] || fail "$MUSIC_APK is missing. Build it with: cd apps/music && ./gradlew assembleDebug"
install "Flip Music" $MUSIC $MUSIC_APK

WEATHER_APK=apps/basic-weather/BasicWeather.apk
if [ -f $WEATHER_APK ]; then install "Basic Weather" $WEATHER $WEATHER_APK
else echo "  skipped  Basic Weather: build it first with apps/basic-weather/build.sh"; fi

# Last, so the launcher finds every other app the first time it sorts them into folders.
# Local builds have the wrong signature, so this is always the latest GitHub release.
curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" >"$TMP/release.json"
URL="$(grep -oE '"browser_download_url": *"[^"]+\.apk"' "$TMP/release.json" | head -1 | cut -d'"' -f4)"
[ -n "$URL" ] || fail "the latest release of $REPO has no APK"
curl -fsSL -o "$TMP/launcher.apk" "$URL"
install "$(basename "$URL" .apk)" $LAUNCHER "$TMP/launcher.apk"

echo "Permissions"
grant $MUSIC READ_EXTERNAL_STORAGE
if [ -n "$(apk_path $WEATHER)" ] || [ -f $WEATHER_APK ]; then
    for p in ACCESS_FINE_LOCATION ACCESS_COARSE_LOCATION READ_PHONE_STATE; do grant $WEATHER $p; done
fi
for p in READ_EXTERNAL_STORAGE ACCESS_FINE_LOCATION ACCESS_COARSE_LOCATION WRITE_SECURE_SETTINGS; do grant $LAUNCHER $p; done
if phone settings get secure enabled_notification_policy_access_packages | tr ':' '\n' | grep -qx $LAUNCHER; then ok "Do Not Disturb access"
else change "allow Do Not Disturb access" "$ADB" -s "$SERIAL" shell cmd notification allow_dnd $LAUNCHER; fi
if phone appops get $LAUNCHER WRITE_SETTINGS | grep -q 'WRITE_SETTINGS: allow'; then ok "brightness control"
else change "allow brightness control" "$ADB" -s "$SERIAL" shell appops set $LAUNCHER WRITE_SETTINGS allow; fi

echo "Defaults"
if [ "$(phone settings get secure default_input_method)" = $IME ]; then ok "TT9 is the keyboard"
else change "make TT9 the keyboard" "$ADB" -s "$SERIAL" shell "ime enable $IME && ime set $IME"; fi
HOME_APP="$(phone cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.HOME | tail -1)"
if [ "$HOME_APP" = $LAUNCHER/.HomeActivity ]; then ok "the launcher is the home screen"
else change "make the launcher the home screen" "$ADB" -s "$SERIAL" shell cmd package set-home-activity $LAUNCHER/.HomeActivity; fi

echo
if [ $CHECK = 1 ]; then echo "$TODO to do. Nothing was changed."; exit; fi
cat <<'NEXT'
Set up. The rest is done on the phone:
  1. Put in the SD card with your music and Backups folder.
  2. Launcher settings (folder 9) > Restore backup, for your own layout.
  3. Flip Music > Settings > Restore, for queues, playlists and play counts.
  4. The first time you back up in each app, press Right, then OK, to allow access to the card.
  5. If TT9 asks to load a dictionary the first time you type, let it.
NEXT
