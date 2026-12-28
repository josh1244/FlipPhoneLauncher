<div align="center">

# FlipPhone Launcher

A **home screen for flip phones** and other keypad phones without a touchscreen.<br>
The number keys, D-pad, OK and the two soft keys do everything.

[Get started](#get-started) · [Keys](#keys) · [Good to know](#good-to-know) · [Permissions](#permissions) · [Building](#building)

<table>
<tr>
<td align="center"><b>No internet permission</b><br>It can't go online</td>
<td align="center"><b>Nine folders</b><br>One for each number key</td>
<td align="center"><b>Android 8 and up</b><br>Made for the Alcatel 4051S</td>
</tr>
</table>

</div>

<table>
<tr>
<td width="55%"><img src="screenshots/hero.png" alt="App Menu as a list, Home, and App Menu as a grid"></td>
<td>

### Everything a key press away

- Time, date and carrier on Home
- Dial straight from Home
- An app on each D-pad direction
- Apps in numbered folders, as a list or a grid
- Quick toggles for Bluetooth, brightness and more
- Move, hide and add apps on the phone
- Dated backups on the SD card
- Opens Flip Music when you open the phone mid-song

</td>
</tr>
</table>

<table>
<tr>
<td width="50%" align="center" valign="top">

### Folders

<img src="screenshots/folders.png" alt="The App Menu grid and an open folder">

Press a folder's number, then the app's. The left soft key switches between list and grid.

</td>
<td width="50%" align="center" valign="top">

### Shortcuts

<img src="screenshots/shortcuts.png" alt="Home and the Shortcuts menu">

Mobile data, Bluetooth, airplane mode, Do Not Disturb, location and brightness, one press from Home.

</td>
</tr>
<tr>
<td width="50%" align="center" valign="top">

### Arrange and hide apps

<img src="screenshots/arrange.png" alt="Arrange apps and the choices for one app">

In Launcher settings, move an app up, down or to another folder, or hide it. Hidden apps can still
be opened from there.

</td>
<td width="50%" align="center" valign="top">

### Add any screen

<img src="screenshots/add-screen.png" alt="Launcher settings and the screens found inside Settings">

Look inside your apps for screens they don't list, such as pages of Android's Settings, and put
them in the App Menu.

</td>
</tr>
</table>

## Get started

1. Install the APK from [Releases](https://github.com/josh1244/FlipPhoneLauncher/releases).
2. Press Home, pick FlipPhoneLauncher and choose **Always**.
3. Press **OK** for the App Menu.
4. Open **Launcher settings**, in folder 9, to arrange your apps. Folder 1 opens your recent apps, and
   apps the launcher doesn't know start in folder 8. The built-in Music app starts hidden if Flip Music is installed.
5. To save your layout, choose **Back up to SD card**. The first time, press **Right**, then **OK**,
   to allow access to the card.

## Keys

| Key | Home | App Menu and folders |
|---|---|---|
| OK | App Menu | Open |
| D-pad | Open the app set for that direction | Move |
| Hold OK, then a direction | Choose the app for that direction | |
| Left soft key | Notifications | List or grid (App Menu only) |
| Right soft key | Shortcuts | Android's App info for that app |
| 0-9, `*` | Dial | Folder number, then app number |
| `#` | Dial; hold to toggle vibrate | |
| Call | Recent calls | |
| Back | | Up one level |

In Shortcuts, hold OK on a tile to open its settings page. In Launcher settings, 1-9 choose a line,
Left goes back and Right opens lines with an arrow.

## Good to know

- **Folders.** There are always nine. To rename one, open it in Arrange apps and choose Rename
  folder. A folder with a single app opens it directly and shows the app's name instead.
- **Launcher settings** can be moved but not hidden, since hidden apps are only listed inside it.
- **Resetting.** Launcher app info, in Launcher settings, opens Android's page for force stopping the
  launcher or clearing its data. Clearing it brings back the starting layout.
- **Added screens** can be tried before you add them. Some need information from their own app and
  close straight away. Only screens that other apps are allowed to open are listed. Remove one from
  Arrange apps.
- **Backups** hold the layout, hidden and added apps, list or grid, and the direction keys. Each is a
  new dated folder in `Backups/Launcher`, and none is ever overwritten. Apps and Android permissions
  aren't included. Restore replaces the layout and skips apps that aren't installed.
- **Mobile data and airplane mode** open Android's own settings page, because Android doesn't let
  apps switch them.
- **Opening the phone** while [Flip Music](../music/) is playing goes straight to Now playing.
- **Where the layout lives.** `launcher_config.json` in the app's external files folder.
  `app/src/main/assets/starter_config.json` decides where known apps go the first time they're seen.
- **Messaging key.** An optional accessibility service sends the messaging key to Basic Messaging
  instead of the stock app. It's off unless you turn it on.

## Permissions

Some toggles need special access that Android grants outside the normal permission prompt:

- **Modify system settings** (`WRITE_SETTINGS`) for the brightness control.
- **Do Not Disturb access** for the DnD toggle.

The app requests these the first time you use the relevant control and sends you to the right
settings screen if access is missing.

### Location toggle: `WRITE_SECURE_SETTINGS`

The Location tile toggles GPS on/off directly, which needs `WRITE_SECURE_SETTINGS`. This is a
system permission that can't be granted by the normal prompt or by signing the app with your
own key. Grant it once over adb:

```sh
adb shell pm grant com.ham.flipphonelauncher android.permission.WRITE_SECURE_SETTINGS
```

Without it, the Location tile safely falls back to opening the Location settings screen.

Notes:

- The grant **survives app updates** (`adb install -r`) but is **lost on uninstall**. Reinstalling
  a build signed with a different key forces an uninstall first, which wipes it — re-run the
  command above afterward.
- To keep the grant across builds, always sign with the **same key** so every install is an
  in-place update, never an uninstall.
- Signing alone cannot grant this permission. The only ways to hold it without adb are to
  platform-sign the app (custom ROM) or install it as a privileged system app under
  `/system/priv-app` with a `privapp-permissions` allowlist entry (requires root).
- Airplane Mode and Mobile Data can't be toggled even with this permission (the airplane radio
  switch needs a system-protected broadcast; mobile data needs a signature-level permission), so
  those tiles open their settings screens.

## Building

```sh
./gradlew testDebugUnitTest assembleDebug
```

Releases are signed on GitHub when a `v*` tag is pushed. A debug build can't install over a release,
so to try a change on a phone that uses the launcher, build **Launcher Test**. It installs beside the
real one, keeps its own layout and can't become the home screen:

```sh
./gradlew assembleTrial
adb install -r app/build/outputs/apk/trial/app-trial.apk
```

The README pictures are made by [docs/phone-frames](../../docs/phone-frames/).
