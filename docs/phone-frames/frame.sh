#!/usr/bin/env bash
# Puts the raw screenshots into photos of the phone and writes the README images.
# Usage: docs/phone-frames/frame.sh    (needs ImageMagick 6 or 7)
set -euo pipefail
cd "$(dirname "$0")"

MUSIC=../../apps/music/screenshots
LAUNCHER=../../apps/launcher/screenshots
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

if command -v magick >/dev/null; then im() { magick "$@"; }
elif command -v convert >/dev/null; then im() { convert "$@"; }
else echo "ImageMagick not found: expected 'magick' or 'convert' on PATH" >&2; exit 1
fi

require_size() { # file, expected WxH
    [ -f "$1" ] || { echo "Missing $1: expected a $2 PNG" >&2; exit 1; }
    local size; size=$(im "$1" -format '%wx%h' info:)
    [ "$size" = "$2" ] || { echo "$1 is $size: expected $2" >&2; exit 1; }
}

# The photos have solid white strips beside the phone's cut-out; keep only the phone's columns.
prepare_photo() { # photo, first column, width, scaled size, output
    require_size "$1" 450x450
    im "$1" -crop "$3x450+$2+0" +repage -background none -gravity NorthWest -splice "$2x0" \
        -extent 450x450 "PNG32:$TMP/cut.png"
    im "$TMP/cut.png" -filter Mitchell -resize "$4x$4" "PNG32:$5"
}

frame_open() { # raw screenshot, output: top half of the open phone, 304x562
    require_size "$1" 240x320
    im "$TMP/open.png" \( "$1" -alpha off \) -geometry +422+87 -compose over -composite \
        -crop 304x562+391+0 +repage -strip -depth 8 "PNG32:$2"
}

frame_closed() { # raw 128x128 outer screen, output: the closed phone
    require_size "$1" 128x128
    im "$TMP/closed.png" \( "$1" -alpha off -filter Mitchell -resize '226x235!' \) \
        -geometry +336+352 -compose over -composite -crop 470x900+215+0 +repage \
        -resize 62% -trim +repage -strip -depth 8 "PNG32:$2"
}

pair() { # back screen, front screen, output
    im -size 484x580 xc:none \( "$TMP/$1.png" -resize 86% \) -geometry +0+79 -composite \
        "$TMP/$2.png" -geometry +180+0 -composite -trim +repage -strip -depth 8 "PNG32:$3"
}

trio() { # left screen, front screen, right screen, output
    im -size 720x580 xc:none \( "$TMP/$1.png" -resize 86% \) -geometry +0+79 -composite \
        \( "$TMP/$3.png" -resize 86% \) -geometry +458+79 -composite \
        "$TMP/$2.png" -geometry +208+0 -composite -trim +repage -strip -depth 8 "PNG32:$4"
}

prepare_photo phone-open.png 165 120 1086 "$TMP/open.png"
prepare_photo phone-closed.png 110 230 900 "$TMP/closed.png"

for raw in raw/music/*.png; do
    name=$(basename "$raw" .png)
    [ "$name" = outer-mockup ] || frame_open "$raw" "$TMP/$name.png"
done
trio menu playing queue "$MUSIC/hero.png"
pair queues queue "$MUSIC/queues.png"
pair search-box search "$MUSIC/search.png"
pair playing-options playlists "$MUSIC/playlists.png"
pair sort folders "$MUSIC/folders.png"
pair settings restore "$MUSIC/backup.png"
frame_closed raw/music/outer-mockup.png "$MUSIC/outer-screen.png"

for raw in raw/launcher/*.png; do
    frame_open "$raw" "$TMP/launcher-$(basename "$raw")"
done
trio launcher-appmenu_list launcher-home launcher-appmenu_grid "$LAUNCHER/hero.png"
pair launcher-appmenu_grid launcher-folder "$LAUNCHER/folders.png"
pair launcher-home launcher-shortcuts "$LAUNCHER/shortcuts.png"
pair launcher-arrange launcher-move "$LAUNCHER/arrange.png"
pair launcher-settings launcher-add "$LAUNCHER/add-screen.png"
echo "Wrote the images in apps/music/screenshots and apps/launcher/screenshots"
