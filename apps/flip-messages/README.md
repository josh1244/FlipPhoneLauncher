# Flip Messages (com.ham.flipmessages)

The phone's stock Messages app (`com.android.mms` 8.1.0, Qualcomm's build of AOSP Mms) with
per-conversation mute added. It installs next to the stock app, which can't be replaced because
the phone maker signed it.

## Source

`app/` is the apktool tree. The stock APK ships without code, so it was rebuilt from the phone:

1. `adb pull /system/priv-app/Mms/Mms.apk` and `/system/priv-app/Mms/oat/arm/Mms.vdex`
2. `vdexExtractor -i Mms.vdex -o dex` gives `Mms_classes.dex`; add it to the APK as `classes.dex`
3. `apktool d` against the phone's framework (`framework/framework-res.apk`, tag `gflip2`)

## Changes

Every smali edit is marked with a `# Flip Messages:` comment.

- **Package** `com.ham.flipmessages` (`renameManifestPackage` in `apktool.yml`). Manifest class
  names are absolute so they still point at `com.android.mms.*`.
- **Providers** renamed to `com.ham.flipmessages.SuggestionsProvider`, `.MessageTemplateProvider`
  and `.temp_file`, in the manifest, `res/xml/searchable.xml` and the smali that uses them.
- **Default SMS check**: `MmsConfig.isSmsEnabled` compares against `com.ham.flipmessages`.
- **Label** "Flip Messages", also the conversation list's header (`flip_list_title`, used in
  `conversation_list_screen.xml` and `ConversationList`) instead of "Inbox".
- **`mmsrecipientchip`**: compose wrote this Alcatel system setting, which only system apps may
  write. The writes are gone, and `RecipientEditTextView` reads it as 1.
- **Mute**: `FlipMute` keeps muted thread ids in the `flip_mute` preferences.
  - Compose's Options menu (the Alcatel `MenuBar` list) gets Mute conversation / Unmute
    conversation; `onOptionMenuClick` handles it.
  - `MessagingNotification.blockingUpdateNewMessageIndicator` treats a new message in a muted
    conversation as not new, and drops muted conversations from the notification. Their messages
    still arrive and count as unread.
  - Labels are `flip_mute_conversation` and `flip_unmute_conversation`, pinned in
    `res/values/public.xml`.
- **OK sends**: TT9 reports OK in the message box as an editor action, which compose ignores.
  `FlipOkSend` passes it to compose's OK-key send path, once per press.

### Rebuilding the helpers

`mute-helper/` holds the Java source of `FlipMute` and `FlipOkSend`, and stubs for the two app
classes they use.

```sh
javac --release 8 -cp $SDK/platforms/android-36/android.jar -d classes $(find mute-helper -name '*.java')
d8 --min-api 23 --lib $SDK/platforms/android-36/android.jar --output dex classes/com/android/mms/transaction/Flip*.class
```

Disassemble `dex/classes.dex` (apktool `d` on an APK holding it) and copy `FlipMute.smali` and
`FlipOkSend.smali` to `app/smali/com/android/mms/transaction/`.

## Build and install

```sh
./build.sh                                   # -> FlipMessages.apk
adb -s <serial> install -r FlipMessages.apk  # -g on a first install
adb shell settings put secure sms_default_application com.ham.flipmessages
adb shell appops set com.ham.flipmessages WRITE_SMS allow
```

It's signed with `../basic-messaging/bmkey.jks`. The launcher hides the stock Messages app and
shows Flip Messages in its place, and its redirect service sends the Messages key here.

## Known limits

- The app asks for four system-only permissions it never gets: privileged phone state, APN
  settings, Qualcomm phone service and OMA config. Sending and receiving pictures works without
  them; group texts are untested.
- The stock app still runs and may post its own notification for a text.
- Verizon shrinks incoming pictures to 360×480 for this phone by its registered model. The device
  profile the app reports makes no difference.
