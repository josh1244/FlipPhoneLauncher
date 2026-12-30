#!/usr/bin/env bash
# Rebuild Flip Messages from the decompiled source in app/ -> FlipMessages.apk
#
# Toolchain (override via env): apktool 2.11+, Android build-tools, JDK 17+.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
APKTOOL="${APKTOOL:-$HOME/android-toolchain/apktool.jar}"
BT="${BT:-$HOME/android-toolchain/sdk/build-tools/36.0.0}"
JAVA="$(command -v "${JAVA:-java}" || true)"
KS="$HERE/../basic-messaging/bmkey.jks"   # shared throwaway key (store/key pass: android)

[ -f "$APKTOOL" ] || { echo "apktool not found at $APKTOOL (set APKTOOL=...)"; exit 1; }
[ -n "$JAVA" ] || { echo "java not found (set JAVA=...)"; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp -r "$HERE/app/." "$work/src/"
# The app's resources build against the phone's own framework, kept in framework/.
"$JAVA" -jar "$APKTOOL" if "$HERE/framework/framework-res.apk" -t gflip2 -p "$work/fw" >/dev/null
"$JAVA" -jar "$APKTOOL" b -f -p "$work/fw" -o "$work/out.apk" "$work/src"
"$BT/zipalign" -f -p 4 "$work/out.apk" "$work/aligned.apk"
"$BT/apksigner" sign --ks "$KS" --ks-pass pass:android --key-pass pass:android \
  --out "$HERE/FlipMessages.apk" "$work/aligned.apk"
echo "built $HERE/FlipMessages.apk"
