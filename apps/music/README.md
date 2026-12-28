# Flip Music

An offline, iPod-style music player for the Alcatel 4051S (Android 8.1, 240x320, no
touchscreen). It borrows Musicolet's best ideas, mainly multiple queues that each remember
their place, and needs no touch and no internet permission.

## Keys

| Key | In lists | Now playing |
|---|---|---|
| Up / Down | Scroll; hold to go faster | Volume |
| Left / Right | Back / open | Previous / next; hold to seek |
| OK | Select | Play or pause |
| Right soft key, hold OK | Options for the selected item | Options for the song and queue |
| Left soft key | Now playing | Current queue |
| Clear | Back | Back |
| 1-9 | Open that item | Jump to 10-90% (0 restarts) |
| `*` | Sort the list | Add or remove favorite |
| `#` | Search | Repeat: off, all, one |

Headset button: one click plays or pauses, two skips forward, three goes back, and each click
from the fourth on jumps ahead 10 seconds.

## How it behaves

- **Back** closes Now playing, search results or options, returning to the menu underneath, then
  goes up one menu at a time. A queue goes up to Queues. At the main menu, Back leaves the app.
- **Queues.** Playing from an album, artist, folder or playlist opens it as its own queue, up
  to 20; after that the least recently used one is dropped. Playing the same list again
  reuses its queue. Once a queue is edited it is left alone, and the list gets a new one.
- **Playlists.** Favorites, your own, Recently added, the three play lists below, and any `.m3u` playlists Android has
  picked up (read-only). A queue can be saved as a playlist.
- **Plays.** A song counts once you've heard 30 seconds of it, or half if it's shorter; skipping
  ahead and pausing don't count. Most played, Recently played and Not played (in 30 days) use
  this, and Details shows it. Plays go by file path, so moving a song resets its count.
- **Backup** (in Settings) saves queues, playlists, play counts and settings to a new dated folder
  in `Backups` on the SD card, and never overwrites or deletes an old one. Playlists and
  queues are also saved there as `.m3u8` files. The songs aren't copied. Android asks once for
  access. Restore replaces everything, and finds songs by their file path.
- **Folders** open level by level, subfolders first. Playing a song queues that folder's own
  songs; hold OK on a folder and choose Play to include its subfolders.
- **Sorting.** Songs, Albums, Artists, Folders and your playlists each remember their own order.
  Press `*`, or hold OK and choose Sort by. Picking the current sort again reverses it.
  Folders start in track number order. Songs inside an album stay in track order.
- **Search** finds artists, albums and songs containing every word you type. Press `#` in the
  results to change the search. Playing a result reuses one search queue.
- **Finding music.** Each time the app opens it looks for audio files Android hasn't indexed.
  Files synced over USB can be listed as plain files, which hides them from music apps.
- **Voice memos** in the recorder folders appear only under Folders, never in Songs or Shuffle.
- **Settings** has pausing at volume 0 (on by default) and the Now playing background: cover
  colors or white. A song paused this way resumes when you turn the volume up.
- **Outer screen** (in Settings, off by default) shows the time, cover, title and progress while
  music plays. It hides when paused or in a call. The side volume keys do nothing while that screen
  is lit, because the phone drops them; once it goes dark, a press changes the volume by one.
- **Opening the phone** while music plays goes to Now playing instead of the home screen. FlipPhone
  Launcher (v1.27 or later) does this, by asking Flip Music whether a song is playing.
- **Cover art** comes from the song file, or a `cover.jpg` or `folder.jpg` beside it.

Not included yet: lyrics, equalizer, sleep timer, tag editing, gapless playback.

## Building

Needs JDK 17 or 21. Gradle 8.13 won't run on the Java 25 bundled with newer Android Studio
versions, so set `JAVA_HOME` if the build fails with only a version number.

```sh
./gradlew testDebugUnitTest assembleDebug
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

Builds are signed with `../basic-messaging/bmkey.jks`, so updates from any machine install in
place and keep your queues and playlists.

## Code

- `PlayQueue.kt`: queues, shuffle and the 20-queue limit. `Player.kt`: playback, audio focus,
  headset clicks. `PlayerService.kt`: keeps it alive, and the notification.
- `Library.kt` reads Android's index; `Finder.kt` adds what it missed. `Store.kt` saves state.
- `PlayCounts.kt` decides what counts as a play and builds the lists from it.
- `Backup.kt` is the backup file's contents; `BackupCard.kt` writes it to the SD card.
- `Folder.kt` builds the folder tree and `Sort.kt` holds the sort orders.
- `OuterScreen.kt` draws the outer screen, with `Blur.kt` for its background.
- `ScreenStack.kt` decides where Back goes. `Search.kt` matches what you type.
- `Menus.kt` defines every list. `MainActivity.kt` draws them and handles the keys.
