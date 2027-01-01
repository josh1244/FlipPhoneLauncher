# FlipPhoneLauncher

Apps for the Alcatel Go Flip 2 (4051S): Android 8.1, API 27, keypad and D-pad, no touchscreen. The default branch is `modular`. This repo is public.

## Two kinds of app

- **Gradle/Kotlin:** `apps/launcher`, `apps/music`, `apps/backup`. In the app folder, run `./gradlew testDebugUnitTest assembleDebug`.
- **Patched APKs:** `apps/basic-*` and `apps/flip-messages`. The decompiled source is in `app/`; run `./build.sh`. `basic-messaging` takes `dark`, `light` or `both`.

## Toolchain

- Use JDK 17 or 21. Gradle 8.13 fails on Java 25.
- Gradle needs a full JDK. "does not provide the required capabilities: [JAVA_COMPILER]" means the system Java is only a runtime. With mise: `export JAVA_HOME="$(mise where java@temurin-21)"`.
- The `build.sh` scripts expect apktool and the Android SDK in `~/android-toolchain`. Override with `APKTOOL`, `BT` and `JAVA`.
- The `basic-*` scripts default to a JDK 17 folder in `~/android-toolchain`. If it is missing, set `JAVA=$(command -v java)`.

## Read first

- `PORTING-LOG.md`: device limits and the fixes that recur in every app. Add to it when you change an app.
- `PHONE-SETUP.md`: phone setup. `./setup-phone.sh --check SERIAL` only reports and changes nothing.
- `rooting/README.md`: root notes. Do not run anything there without asking.

## Rules

- The phone is in daily use. Pass `-s SERIAL` to adb, update with `install -r`, and never uninstall an app or clear its data.
- Every screen must work with the D-pad, soft keys and number keys.
- Ask before taking a screenshot that could show the home screen. The pictures here are public.
- Never commit `release.jks`. The `bmkey.jks` files are throwaway keys and are committed on purpose, so updates install over earlier builds.
- A `v*` tag publishes a signed launcher release. Do not push one without asking.
