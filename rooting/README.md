# Rooting the Alcatel Go Flip 2 (4051S)

Staging only. Nothing here has been run against the phone yet. This folder documents
the plan and stages the tooling so a root attempt can be made later, deliberately.

## Why

Root would unblock things this project has hit a wall on without it:

- Set Basic Camera as the **default camera** (the `pm disable-user` on the OEM camera
  failed with "Shell cannot change component state").
- Cleanly **disable/hide OEM components** instead of working around them in the launcher.
- Remove the **forced navigation bar** at the system level instead of per-app
  `windowTranslucentNavigation` hacks.
- Write **secure settings** freely (accessibility binding, default SMS, etc.) without the
  reboot-to-rebind dance.

It does **not** fix the MMS received-image quality. That is Verizon-side transcoding keyed
to the device identity on the line; we confirmed the phone already puts a high-capability
MMS profile on the wire and Verizon ignores it. Root changes nothing there.

## Device facts (probed 2026-09-23)

| | |
|---|---|
| Model | 4051S (`gflip2` / `gflip2_vzw`) |
| Android | 8.1.0, security patch 2019-11-05, `user`/`release-key` |
| SoC | Qualcomm **MSM8909** (Snapdragon 210) |
| eMMC | ~7.6 GB (`mmcblk0`) |
| Bootloader | **locked** (`ro.boot.flash.locked=1`, `verifiedbootstate=green`, `veritymode=enforcing`) |
| OEM unlock | supported by HW (`ro.oem_unlock_supported=true`) but **disallowed** (`sys.oem_unlock_allowed=0`) |
| Existing root | none (`su` absent, `adbd` not root) |

`partition-map.txt` has the full 45-partition by-name → block map. Key ones: `boot`
(`mmcblk0p11`), `system` (`p43`), `recovery` (`p39`), `userdata` (`p45`), `aboot` (`p19`).
There is no `vbmeta` partition, so dm-verity is configured via the fstab in the boot
ramdisk (older dm-verity, not AVB), which matters for the patch step.

## Why the normal route is out

Verizon forces the "OEM Unlocking" toggle off (`sys.oem_unlock_allowed=0`), so the
bootloader cannot be unlocked. The usual "unlock → `fastboot flash boot magisk.img`" path
is not available.

## The route: Qualcomm EDL + firehose

MSM8909 exposes **EDL (Emergency Download) mode** (USB `05c6:9008`, "Qualcomm HS-USB
QDLoader 9008"). A signed **firehose** programmer for 8909 talks to the phone in EDL and
reads/writes partitions directly, below and around the locked bootloader. This is the
documented path for the sibling Go Flip 3 (4052) on the BananaHackers wiki.

### Prerequisites

- Linux host with USB (this repo's dev box works). `setup.sh` installs the tooling into a
  local venv.
- A **firehose loader for 8909** (`prog_emmc_firehose_8909*.mbn`). Not committed here (it is
  proprietary and model-specific). Get it from the BananaHackers MSM8905/8909 loader
  collection and drop it in `loaders/` (gitignored). May take a couple of tries to find the
  one that handshakes with the 4051S.
- Stock firmware is not strictly required up front because step 2 backs up everything, but
  having it is a safety net.

### Step 0 — set up the host

```bash
cd rooting
./setup.sh          # creates .venv, installs bkerler's edlclient (provides `edl`)
# Linux: install the udev rule so the 9008 device is accessible without sudo (setup.sh prints it)
```

### Step 1 — enter EDL

```bash
adb reboot edl      # screen goes black; that is expected
lsusb | grep -i 05c6:9008   # confirm the device enumerated
```

If `adb reboot edl` does not work, EDL entry falls back to a hardware method (test point or
an EDL/deep-flash cable). Resolve that before proceeding.

### Step 2 — full backup FIRST (non-negotiable, read-only)

This is the un-brick net. Read every partition except the big data ones.

```bash
source .venv/bin/activate
FH=loaders/prog_emmc_firehose_8909.mbn   # the loader that handshakes

edl --loader "$FH" printgpt                       # sanity: lists partitions
edl --loader "$FH" rl backup --skip=userdata,cache --genxml   # dump all partitions to backup/
# or single critical ones:
edl --loader "$FH" r boot   backup/boot.img
edl --loader "$FH" r aboot  backup/aboot.img
edl --loader "$FH" r recovery backup/recovery.img
```

Keep `backup/` safe off-device. `backup/boot.img` is the stock boot we patch and the exact
image to restore if anything goes wrong.

### Step 3 — patch boot for root

Primary (Magisk, no TWRP needed):

1. Boot the phone normally, install the Magisk APK.
2. Push the stock `backup/boot.img` to the phone, Magisk > Install > "Select and Patch a
   File" > pick `boot.img` > it writes `magisk_patched-*.img` to Download.
3. Pull that back to `patched/boot-magisk.img`.

Magisk handles dm-verity/forceencrypt patching in the ramdisk fstab, which is what we need
since verity is fstab-based here.

Alternative (manual, from the 4052 writeup) if Magisk misbehaves on this old ramdisk:
unpack `boot.img`, set the ramdisk to permissive and disable verity
(`androidboot.selinux=permissive` on the kernel cmdline, remove `verify` from the fstab
`fs_mgr_flags`, add `su`), repack.

### Step 4 — flash the patched boot via EDL

```bash
edl --loader "$FH" w boot patched/boot-magisk.img
edl --loader "$FH" reset
```

**Critical unknown to resolve here:** the bootloader is `verifiedbootstate=green`
(enforcing). A locked bootloader may refuse an unsigned modified `boot` (drop to a red
state / refuse to boot). The 4052 method deals with this; whether the 4051S accepts a
modified boot over EDL, or also needs `aboot`/verification handling, is the main thing to
work out during execution. Do not flash a modified `aboot` without its verified backup on
hand.

### Recovery / un-brick

- Soft failure (bootloop): re-enter EDL, `edl --loader "$FH" w boot backup/boot.img`, reset.
- Anything worse: restore the relevant partition(s) from `backup/` over EDL. This is why
  step 2 comes first.

## Risks

- Bricking. EDL is usually also the recovery path, so a full backup makes most failures
  recoverable, but there is no guarantee.
- Warranty void; the device may fail carrier device checks.
- The 4051S is not individually documented; we are adapting the 4052 (same SoC). Expect
  trial and error, especially at the verified-boot step.

## Sources

- Alcatel Go Flip 3 (4052), BananaHackers wiki: https://wiki.bananahackers.net/devices/tcl/alcatel-4052
- MSM8905/8909 firehose loader collection: https://groups.google.com/g/bananahackers/c/T2RmKKGvGNI/m/VhOSdej8AwAJ
- Firehose for Alcatel 4052R (Go Flip 3): https://groups.google.com/g/bananahackers/c/6lrACuHLBnQ
- Go/quick flip crack thread: https://groups.google.com/d/topic/bananahackers/2bMtsPpdo5I
- bkerler edlclient (the `edl` tool): https://github.com/bkerler/edl
- Alcatel 8909 firehose variants (fallbacks): https://github.com/OneLabsTools/Programmers

## Resume point (paused 2026-09-23)

**Do not resume.** The steps below predate the 2026-09-24 conclusion at the end of this file: secure
boot and VIP block EDL rooting on this phone.

**Stop before resuming (2026-12-28):** `868ed282` is now the everyday phone and the former primary
(`13599bb3`) is broken, so there is no spare. The notes below were written when it was safe to
experiment on.

Target was the **spare** Alcatel 4051S (serial `868ed282`, build XVC8) — same model as the
primary. **Nothing has been written to it; all steps so far were
read-only.**

Staged and confirmed working:
- `rooting/.venv` has bkerler `edl` (edlclient 3.62): `source rooting/.venv/bin/activate`.
- `rooting/loaders/prog_emmc_firehose_8909_ddr.mbn` — **confirmed it Sahara-handshakes**
  (detects MSM8909, 32-bit, begins firehose upload). Alcatel `_alc*` variants at OneLabsTools
  are the fallback if it ever stops handshaking.
- udev rule `/etc/udev/rules.d/51-edl.rules` installed (9008 accessible without sudo).

**Key lesson (what bit us):** never wrap an `edl` command in a killing `timeout`. It cuts the
firehose upload mid-stream and corrupts the EDL session — the device then gets stuck in EDL
and needs a manual power-button hold (~15-20s) to recover. Run each `edl` op in the
**background with no timeout** and let it finish (~1-2 min; the firehose upload is the slow
part).

Resume steps:
1. If booted: `adb -s 868ed282 reboot edl`; confirm `lsusb | grep 05c6:9008`. If it's still in
   EDL from before, skip.
2. `source rooting/.venv/bin/activate`
3. Read GPT (no timeout): `edl printgpt --loader=rooting/loaders/prog_emmc_firehose_8909_ddr.mbn`
4. **Targeted backup first:** `boot`, `recovery`, `aboot`, `sbl1`, `rpm`, `tz`, `modem`,
   `persist` (all small) — `edl r <part> backup/<part>.img --loader=...`.
5. Patch `backup/boot.img` (Magisk app: Install > Select and Patch a File; or manual ramdisk
   patch), pull to `patched/boot.img`.
6. `edl w boot patched/boot.img --loader=...` then `edl reset --loader=...`.
7. **Verified-boot caveat:** the locked bootloader (verifiedbootstate green) may reject a
   modified `boot` and refuse to boot. That's recoverable — restore `backup/boot.img` over
   EDL. It may mean this approach can't root the device without also handling aboot/verified
   boot.

### Progress update (2026-09-24, EDL session — corrected diagnosis)

Device PK_HASH: `0x62ab1adaae4069268f569f20194f8e784de84c19b1c0389e930ec9f99187901d`.

**Correction of the earlier note:** `_alcF` was NOT accepted. edl's error
`Unknown host error received in HELLO_RESP` is a mislabeled string for Sahara NAK code
**`0x14 = SAHARA_NAK_INVALID_ELF_HDR`** (see `edlclient/Library/sahara_defs.py`). The device was
rejecting `_alcF` because it is **not a valid ELF** — the file leads with the ASCII bytes
`"data "` and has no ELF magic anywhere. It (and `_alc9`.._alcH`, `_Alc_OT_9001XX`) are corrupt/
non-ELF blobs in the OneLabsTools repo. There was never a firehose handshake bug.

Real state of the loaders:

- **Unsigned ELF loaders** (`prog_emmc_firehose_8909.mbn`, `_ddr`, `_alc`, and `_alc4`.._alc8`):
  valid ELF32 ARM, but only a stub 0x148-byte hash segment (no signature). This is a **locked
  secure-boot** device (`verifiedbootstate` green, `oem_unlock_allowed=0`), so it accepts the ELF
  header then rejects the unsigned image → hangs at "32-Bit mode detected". (`_ddr` is also a
  two-stage DDR loader, wrong regardless.)
- **Signed candidates:** `_alc1`, `_alc2`, `_alc3` are the only genuinely signed 8909 loaders in
  the collection — they carry a 10th program header with a large hash segment (`_alc3` 0x1a68
  bytes = hashes + signature + cert chain) vs the 9-phdr unsigned ones. Staged in `loaders/`.
  The parallel-named `Alc_8909_1/_2/_3` are ~16-byte-larger duplicates of the same three.
- Whether any of `_alc1/2/3` **matches this device's PK_HASH** is unknown until tried. If the key
  is wrong we'll see a signature-verify failure (firehose issue #532 style), not a hang. `printgpt`
  is read-only, so trying them is safe.

**Each failed/aborted attempt poisons the Sahara session** (next run stalls at "Mode detected:
sahara"), so **power-cycle the phone (hold power ~15-20s) before every attempt**, and
`adb kill-server && adb start-server` after it re-enumerates.

**Result (2026-09-24): all three signed candidates REJECTED.** `_alc1`, `_alc2`, `_alc3` each
uploaded over Sahara, printed "32-Bit mode detected", then hung silently with no firehose and no
partition table (identical to the unsigned loaders). On this locked PBL a signed-but-wrong-key
loader does not emit a clean NAK; it just stalls. So **none of the OneLabsTools 8909 loaders are
signed with a key chaining to this device's PK_HASH.** The generic-collection route is exhausted.

Only remaining realistic route: obtain the **OEM-signed firehose from 4051S stock firmware / the
QFIL flash package** for this exact model (`gflip2_vzw`), which is signed to this PK_HASH by
construction. That is a firmware-hunt task (no phone needed to start). A different edl version or
QFIL is NOT the issue — the blocker is having a key-matched signed loader, which we don't.

Note: each rejected attempt leaves the phone in EDL (9008). Power-cycle (~15-20s power hold) to
boot back to Android; nothing was written, all attempts were read-only.

### FOUND the key-matched loader — then hit the VIP wall (2026-09-24)

The device-specific firehose is **`GFlip2VZW.bin`** from
`github.com/programmer-collection/alcatel/tree/master/Gflip2_VZW` (folder literally = "Alcatel Go
Flip 2 Verizon"). Valid signed ELF (286424 bytes, real 0x1a48 hash+sig+cert segment). Staged in
`loaders/GFlip2VZW.bin`. On a fresh EDL it produced, for the first time:

```
sahara - Loader successfully uploaded.
main   - Trying to connect to firehose loader ...
firehose - Secure boot detected. VIP not enabled:fail
```

So it IS the correctly key-signed loader — the device ran it and the firehose came up. **But the
firehose then rejects every command with `Secure boot detected. VIP not enabled:fail`** and never
ACKs the Configure, so `printgpt`/read/write all fail.

**This is the hard wall.** Secure boot is fused on this unit, so the firehose enforces **VIP
(Validated Image Programming)** — each read/write operation must be signed with the OEM (TCL)
private key. bkerler edl does **not** implement VIP signing (confirmed: edl README, issue #492,
Qualcomm flash-images doc). The two known workarounds are both closed to us:
- Patch the loader to `VIP_DISABLED` → breaks its signature → device rejects it at upload.
- Provide signed VIP tables/binaries → needs TCL's private key, which we don't have.

**Conclusion:** EDL partition access on this device is blocked by secure boot + VIP, not by tooling
or by finding the right loader (we found it). Rooting via EDL is not achievable without the OEM
signing key. Remaining theoretical avenues (all long shots, none pursued): a hardware/PBL exploit
for MSM8909 secure boot, a VIP-disabled variant of this signed loader from a TCL service tool, or
an as-yet-unknown edl VIP contribution. Everything done stayed read-only; nothing was written.

Sanity check DONE (2026-09-24): reran `GFlip2VZW.bin` with explicit `--memory=eMMC --lun=0` on a
fresh EDL. Identical `Secure boot detected. VIP not enabled:fail` response. Confirmed the failure
is the secure-boot/VIP wall, not a storage-config miss. EDL rooting is conclusively blocked on
this device.

Loaders staged in `loaders/`: `_ddr` (2-stage, wrong), generic + `_alc` (unsigned, hang),
`_alcF` (corrupt non-ELF — do NOT use), `_alc1`/`_alc2`/`_alc3` (signed, rejected).
