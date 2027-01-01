<div align="center">

<img src="screenshots/icon.png" width="112" alt="Flip Music icon">

# Flip Music

An **offline music player for flip phones**, worked entirely from the keypad.<br>
It plays the songs on your phone and SD card, and its best ideas come from
[Musicolet](https://krosbits.in/musicolet/).

[Get started](#get-started) · [Keys](#keys) · [Good to know](#good-to-know) · [Building](#building)

<table>
<tr>
<td align="center"><b>No internet permission</b><br>It can't go online</td>
<td align="center"><b>About 1 MB</b><br>And about 20 MB of memory</td>
<td align="center"><b>No touchscreen needed</b><br>Every feature has a key</td>
</tr>
</table>

</div>

<table>
<tr>
<td width="55%"><img src="screenshots/hero.png" alt="Main menu, Now playing and a queue"></td>
<td>

### Made for a small screen and a keypad

- Up to 20 queues that each remember their place
- Browse by artist, album, song or folder
- Search by typing on the keypad
- Favorites and your own playlists
- Play counts, with a Most played list
- Backups through [Flip Backup](../backup/)
- The current song on the outer screen
- Headset button controls
- Now playing takes its colors from the cover

</td>
</tr>
</table>

<table>
<tr>
<td width="50%" align="center" valign="top">

### Multiple queues

<img src="screenshots/queues.png" alt="The list of queues and the songs in one">

Every album, artist, folder or playlist you play gets its own queue. Switch between them and
each picks up where you left off.

</td>
<td width="50%" align="center" valign="top">

### Search

<img src="screenshots/search.png" alt="Typing a search and its results">

Press `#` in any list and type. It finds songs, artists and albums, and ignores capitals and
accents.

</td>
</tr>
<tr>
<td width="50%" align="center" valign="top">

### Playlists and play counts

<img src="screenshots/playlists.png" alt="Song options and the Playlists menu">

Make your own playlists, or save a queue as one from the Queues list. Most played, Recently played and Not played
fill themselves in.

</td>
<td width="50%" align="center" valign="top">

### Folders and sorting

<img src="screenshots/folders.png" alt="Sort choices and the Folders menu">

Browse folders within folders. Press `*` to sort, and each kind of list remembers its own order.

</td>
</tr>
</table>

<table>
<tr>
<td width="50%"><img src="screenshots/backup.png" alt="Flip Backup and its list of backups"></td>
<td>

### Backups that never overwrite

[Flip Backup](../backup/) saves your queues, playlists, play counts and settings to the SD card,
along with contacts and the launcher's layout. Songs aren't included.

Playlists and queues are also saved as `.m3u8` files. Copy one into your `Music` folder to open it in
another player.

</td>
</tr>
<tr>
<td>

### On the outer screen

With the phone closed, see the time, cover, title and progress while music plays. Turn it on in
Settings.

With [FlipPhone Launcher](../launcher/) v1.27 or later, opening the phone goes straight to Now
playing.

</td>
<td width="50%" align="center"><img src="screenshots/outer-screen.png" width="220" alt="Mockup of the outer screen on the closed phone"><br><sub>Mockup: the phone can't capture this screen</sub></td>
</tr>
</table>

## Get started

1. [Build and install](#building) the app. It's made for the Alcatel 4051S (Go Flip V, Android 8.1).
2. Copy music to the phone or SD card over USB.
3. Open Flip Music and allow access to your files. Songs it finds appear on their own.
4. Pick a song and press **OK**. The left soft key returns to Now playing from any list.
5. To make a backup, install [Flip Backup](../backup/) and choose **Settings > Back up and restore**.

## Keys

| Key | In lists | Now playing |
|---|---|---|
| Up / Down | Scroll; hold to go faster | Volume |
| Left / Right | Back / open | Previous / next; hold to seek |
| OK | Select | Play or pause |
| Right soft key | Options for the selected item | Options for the song, shuffle and repeat |
| Hold OK | Select several songs; Options for anything else | Options |
| Left soft key | Now playing | Current queue |
| Clear | Back | Back |
| 1-9 | Open that item | Jump to 10-90% (0 restarts) |
| `*` | Sort the list | Add or remove favorite |
| `#` | Search | Repeat: off, all, one |

Headset button: one click plays or pauses, two skips forward, three goes back, and each click
from the fourth on jumps ahead 10 seconds.

## Good to know

- **Back** closes Now playing, search results or options, returning to the menu underneath, then
  goes up one menu at a time. A queue goes up to Queues. At the main menu, Back leaves the app.
- **Queues.** Past 20, the least recently used one is dropped. Playing the same list again reuses
  its queue. Once a queue is edited it is left alone, and the list gets a new one. Search results
  share one queue.
- **Add to playlist** is a checklist. Tick or untick playlists with OK, then press Save, the right soft
  key. Unticking one takes the song out of it. A dash means the playlist has only some of the songs.
  Cancel or Back changes nothing.
- **Hold OK on a song** to select several. OK ticks more, and the right soft key opens the options for
  all of them. In a queue, that includes removing them.
- **Alarm, ringtone and notification sounds** are left out, even copies kept outside their usual folders.
- **Playlists** also shows any `.m3u` playlists Android has picked up (read-only).
- **Plays.** A song counts once you've heard 30 seconds of it, or half if it's shorter; skipping
  ahead and pausing don't count. Not played means not in the last 30 days. Plays go by file path,
  so moving a song resets its count.
- **Restoring a backup** replaces everything, and finds songs by their file path.
- **Folders** list subfolders first. Playing a song queues that folder's own songs; hold OK on a
  folder and choose Play to include its subfolders.
- **Sorting.** Picking the current sort again reverses it. Folders start in track number order.
  Songs inside an album stay in track order.
- **Search** results contain every word you type. Press `#` in them to change the search.
- **Finding music.** Each time the app opens it looks for audio files Android hasn't indexed.
  Files synced over USB can be listed as plain files, which hides them from music apps.
- **Split albums.** Android can list one album twice when its songs were copied at different times.
  Songs in one folder with the same album and album artist show as one album.
- **Voice memos** in the recorder folders appear only under Folders, never in Songs or Shuffle.
- **Volume 0** pauses the song, and turning it up resumes it. You can turn this off in Settings.
- **Outer screen.** It hides when paused or in a call. The side volume keys do nothing while it's
  lit, because the phone drops them; once it goes dark, a press changes the volume by one.
- **Cover art** comes from the song file, or a `cover.jpg` or `folder.jpg` beside it.

Not included yet: lyrics, equalizer, sleep timer, tag editing, gapless playback.

## Building

Needs JDK 17 or 21. Gradle 8.13 won't run on the Java 25 bundled with newer Android Studio
versions, so set `JAVA_HOME` if the build fails with only a version number. Set it too if the build
says `JAVA_COMPILER` is missing, which means the system Java is only a runtime.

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
- `Backup.kt` is what a backup holds; `MusicBackupProvider.kt` hands it to Flip Backup and no other app.
- `SplitAlbums.kt` joins albums Android listed twice.
- `Folder.kt` builds the folder tree and `Sort.kt` holds the sort orders.
- `OuterScreen.kt` draws the outer screen, with `Blur.kt` for its background.
- `ScreenStack.kt` decides where Back goes. `Search.kt` matches what you type.
- `Menus.kt` defines every list. `MainActivity.kt` draws them and handles the keys.
