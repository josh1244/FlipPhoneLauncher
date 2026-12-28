# Flip Backup

Backs up contacts, call history, the calendar, notes, the launcher's layout and Flip Music to the SD
card, for the Alcatel 4051S. It needs no touchscreen and has no internet permission.

## What it saves

Each backup is a new dated folder. Nothing is ever overwritten.

```
Backups/2026-12-28 14-31-30/
  contacts.vcf            opens on almost any phone, and in Google or Proton Contacts
  calls.xml               the format the SMS Backup & Restore app uses
  calendar.ics            opens in most calendar apps
  Notes/*.txt             opens anywhere
  Playlists/*.m3u8        copy into the Music folder to open in most players
  Queues/*.m3u8
  play-counts.csv         opens in any spreadsheet; there once a song has been played
  Flip apps/              for our own apps only
    launcher.json
    flip-music.json
```

The files aren't encrypted, so anyone holding the card can read them. Songs aren't included.

## How it works

- **Automatic:** daily, weekly or off, in Settings. It skips a backup that would match the last one,
  and shows a notification if something couldn't be saved.
- **Restore:** pick a date, answer for each item, then confirm. Down scrolls long text
  before it moves to the next choice. It saves what you have now first.
  Only contacts missing from the phone are added, through the phone's own Contacts app. A contact or
  event edited since the backup counts as missing, so its old version is added beside the new one.
- **Call history and calendar** start off. Choose them under What to back up, and Android asks for
  access. Restoring adds only what's missing, straight into the phone. Voicemails, guests and
  calendars that can't be edited aren't included, and Android itself keeps only the latest 500 calls.
- **Notes** are the ones the phone's Note app shows, in `Note` on the phone itself. A restored note
  never replaces another; if the name is taken, it gets a number.
- **Older backups** made inside the launcher and Flip Music are listed too.
- **SD card access:** Android asks once. Press Right, then OK.

## Sharing data between our apps

The launcher and Flip Music each have a `BackupSharing` provider that exports, describes and restores
their own data. It answers only an app named `com.ham.flipbackup` signed with the side-load key
(`apps/basic-messaging/bmkey.jks`). A build signed with another key is refused.

## Building

```bash
sh ./gradlew testDebugUnitTest assembleDebug
```

Add `-PlauncherPackage=com.ham.flipphonelauncher.trial` to work with Launcher Test instead of the
real launcher.
