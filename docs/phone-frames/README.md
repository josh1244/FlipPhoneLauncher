# Phone frames

`frame.sh` puts raw screenshots into photos of the phone and writes the README images for Flip
Music and FlipPhone Launcher. It needs ImageMagick.

```sh
docs/phone-frames/frame.sh
```

To update a picture:

1. Open the phone, go to the screen, and take a 240x320 screenshot:
   `adb -s <serial> exec-out screencap -p > docs/phone-frames/raw/music/queue.png`
2. Run `frame.sh`. Edit the raw files, never the ones in `apps/*/screenshots`, which it overwrites.

- `raw/music/` and `raw/launcher/` hold the plain screenshots. Which ones go together in a picture
  is listed in `frame.sh`.
- `raw/music/outer-mockup.png` is a drawing, because the phone can't capture its outer screen.
- `phone-open.png` and `phone-closed.png` are product photos from a
  [store listing](https://www.cellphonebeast.com/products/4g-lte-alcatel-go-flip-v-verizon-wireless-flip-basic-cellular-cell-phone-page-plus).
  If you replace them, update the crop and screen positions in `frame.sh`.
- Flip Music's `icon.png` isn't made by this script.
