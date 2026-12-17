# Android

The `Engine` product cross-compiles for Android (arm64, API 28 and later), and games run there
with Vulkan, multi-touch, device motion, gamepads, keyboards and audio. This page covers how the
runtime works, the toolchain, what Android builds leave out, exporting a project as an APK or App
Bundle (the editor's Export Game dialog, `game.build`, `Editor --build-game --platform android`), and
the smoke script (`Scripts/android-emulator-smoke.sh`), which builds, packages and runs an APK on
the emulator.

## Toolchain

- **Swift** with the **Swift SDK for Android** of the same version. With swiftly:
  `swiftly install 6.4.2`, then `swift sdk install <url of swift-6.4.2-RELEASE_android.artifactbundle.tar.gz> --checksum <sha256>`.
  The URL and checksum are in swift.org's release index, `https://www.swift.org/api/v1/install/releases.json`
  (the release's Android SDK entry). Use swiftly's `swift` (`~/.swiftly/bin/swift`), not Xcode's:
  the SDK has to match the compiler exactly.
- **Android NDK r27 or later** (r27d tested), e.g. `sdkmanager "ndk;27.3.13750724"`. The Swift SDK
  doesn't ship the NDK's sysroot; link it in once with the SDK's own script:

  ```sh
  ANDROID_NDK_HOME=~/Library/Android/sdk/ndk/27.3.13750724 \
      ~/Library/org.swift.swiftpm/swift-sdks/swift-6.4.2-RELEASE_android.artifactbundle/swift-android/scripts/setup-android-sdk.sh
  ```

  (It symlinks the NDK's headers, libraries and clang resources into the bundle's `ndk-sysroot`;
  rerun it after moving or updating the NDK.)
- **Android SDK**: a platform (`platforms;android-36`), `build-tools` (aapt2, zipalign, apksigner),
  `platform-tools` (adb) and, for the emulator, `emulator` and an arm64 system image
  (`system-images;android-35;google_apis;arm64-v8a`) with an AVD (`avdmanager create avd -n acro_phone
  -k "system-images;android-35;google_apis;arm64-v8a" -d pixel_8`). A JDK for apksigner/keytool.
  build-tools 35 or later: `zipalign -P` (16 KB page alignment) is new there.
- **bundletool**, for App Bundles only: `bundletool-all-<version>.jar` from
  github.com/google/bundletool/releases (check it against the SHA-256 the release lists) into
  `$ANDROID_HOME/bundletool/`, or `brew install bundletool`, or `BUNDLETOOL=<jar>`.

## Building

```sh
ENGINE_ANDROID=1 ~/.swiftly/bin/swift build -j 4 --swift-sdk aarch64-unknown-linux-android28 \
    --scratch-path .build-android --product Engine
```

`ENGINE_ANDROID=1` is required: the manifest runs on the host (macOS or Linux), so it can't see
the target triple, just as with `ENGINE_WASM=1`. With it, `Package.swift`:

- builds the Vulkan backend against the NDK's `libvulkan.so` (`CVulkan` without pkg-config; its
  shim defines `VK_USE_PLATFORM_ANDROID_KHR`) and defines `ENGINE_VULKAN`, but has no `CGLFW`;
- adds `CAndroid` (Sources/CAndroid): the NativeActivity entry point and JNI helpers, linking
  `libandroid`, `liblog` and `libdispatch`;
- takes zlib from the NDK without pkg-config (which would find the host's);
- leaves out PostgreSQL (`EngineDB`, `AcroAuth`, the login server) and the bots;
- compiles every engine module with `-Xfrontend -import-module Android`. Foundation on Android
  doesn't re-export the C library the way it re-exports Glibc on Linux, so `sinf`, `signal`, `read`
  ... would otherwise need an import in each file. EngineCore re-exports `Android`
  (Sources/EngineCore/Core/AndroidExports.swift), so games that import Engine get it too. This is
  an `unsafeFlags` setting: Android builds use the engine as the root package or a path dependency
  (as the editor and samples do), not as a versioned dependency;
- adds the `AndroidSmoke` smoke check, a `.dynamic` library product (`libAndroidSmoke.so`).

Keep a separate scratch path (`.build-android`) so the macOS build isn't rebuilt. Products land in
`.build-android/out/Products/Debug-android-aarch64/` (`Release-...` with `-c release`), with the
EngineCore resources in `Acro_EngineCore.bundle` next to them.

A game's library is a `.dynamic` library product, not an executable: Android loads it into the
app's process (see below). Its dependencies are the Swift runtime libraries (`libswiftCore.so`,
`libFoundation*.so`, `lib_FoundationICU.so`, `libdispatch.so` ...; the smoke script copies the
ones the library needs, transitively, from the SDK's `swift-resources/usr/lib/swift-aarch64/android`)
and the NDK's `libc++_shared.so`.

## How it runs

There's no Java or Kotlin: the APK's only activity is the platform's `android.app.NativeActivity`,
and its manifest names the game's library (`<meta-data android:name="android.app.lib_name"
android:value="AndroidSmoke"/>` loads `libAndroidSmoke.so`). NativeActivity calls
`ANativeActivity_onCreate` (Sources/CAndroid/glue.c) on the app's main thread. That sends standard
output and error to logcat, then calls the game's entry point:

```swift
import Engine

@_cdecl("acro_android_main")
public func androidMain() {
    Engine.runApp {
        (try Engine(config: EngineConfig(title: "My Game")), MyGame())
    }
}
```

An exported game calls `GamePlayer.androidMain(module: { gameModuleEntry($0) })` there instead
(the Android counterpart of `GamePlayer.main(module:)`). It registers the module and runs the game
with the APK's pack (`ENGINE_PACK`, see "Files"). Launch arguments don't reach a NativeActivity, so
`androidMain` takes an `arguments` array for the options `GamePlayer.Options` parses.

`Engine.runApp` installs the activity's callbacks (`AndroidApp`) and returns. When the activity's
native window exists, it calls the closure, starts the game, and runs one `Engine.tick()` per
display refresh from `AChoreographer` (`AndroidFrameDriver`), like the iOS build's `CADisplayLink`
and the browser's `requestAnimationFrame`. If the game fails to start, the error is logged (fault)
and the activity finishes. When the game quits, the activity finishes, and when the activity is
destroyed the engine shuts down and the process exits. The manifest's `configChanges` (all of
them) keeps rotation, keyboards and density changes from destroying the activity; they arrive as
window and configuration changes instead.

### Threads and the main actor

Everything runs on the app's main thread: the activity callbacks, the input queue and sensors
(attached to that thread's `ALooper`), and the frames. That thread is Swift's main actor:

- The Swift runtime treats the process's first thread as the main thread, and on Android that's
  the activity's UI thread, which runs `ANativeActivity_onCreate`. So `MainActor.assumeIsolated`
  holds in the callbacks, and the `@MainActor` engine needs no executor of its own.
- `DispatchQueue.main` (and with it `Task { @MainActor in ... }`, which the main actor's executor
  enqueues there) would never run: no one calls `dispatchMain()` on Android, and the UI thread is
  in Android's looper. `AndroidApp` watches libdispatch's main-queue eventfd
  (`_dispatch_get_main_queue_handle_4CF`) on the main looper and drains it
  (`_dispatch_main_queue_callback_4CF`), as CoreFoundation's run loop does on Linux. The smoke test
  checks both.
- The NDK's `android_native_app_glue` runs the game on a second thread instead. There,
  `MainActor.assumeIsolated` traps, and the engine would need a custom main executor. That's why
  the engine has its own glue.
- A frame that blocks the main thread blocks input too. Android reports "not responding" after
  about 5 seconds without handling input, as it would for any app. Long loads should be spread
  over frames.

### The window (`AndroidWindow`)

- Full screen in the activity's `ANativeWindow`. Immersive mode hides the status and navigation
  bars; a swipe from the edge shows them for a moment. The window draws under the display cutout,
  and the screen stays on. The size comes from `ANativeWindow_getWidth/Height` each frame, so
  rotation just resizes the swapchain. The swapchain is presented with the identity transform, and
  the compositor rotates, so the engine never renders sideways (pre-rotating would save the
  compositor a pass on some GPUs).
- **Content scale** = density / 160 (`AConfiguration_getDensity`): 2.625 on a Pixel 8. `Input.screenSize`
  and touch positions are in points = pixels / scale.
- **Safe area**: `Engine.safeAreaInsets` is the display cutout plus any system bars still
  showing, in points, from the decor view's `WindowInsets` (JNI). It's updated on window, content
  rect and configuration changes.
- **Touch**: every pointer of touchscreen `AMotionEvent`s goes through `Input.reportTouch`
  (window points, top-left origin, Android's pointer ids, which are small and stable while the
  finger is down; pressure clamped to 0...1). Touches don't emulate the mouse: `UIContext` treats
  the first touch no control took as its pointer. A real mouse (`AINPUT_SOURCE_MOUSE`, also
  ChromeOS) moves the mouse, presses its buttons and scrolls.
- **Keys**: hardware keyboards report keys (`AKEYCODE_*` → `Key`). The system **Back** button or
  gesture is `Key.escape`, and the engine consumes it: the game decides whether Back pauses, goes
  up a menu or quits (call `engine.quit()`). Volume and other system keys go on to Android.
- **Text input**: `Input.startTextInput` shows the soft keyboard (InputMethodManager through JNI)
  and `stopTextInput` hides it. Characters come from key events (`KeyEvent.getUnicodeChar`, JNI)
  and work with hardware keyboards and with soft keyboards that send key events (the emulator's,
  many others for Latin letters). Soft keyboards that commit whole words or compose (most CJK
  IMEs, swipe typing) send text through an `InputConnection`, and a NativeActivity has no view to
  give them one. That text doesn't arrive. Proper IME support needs a small Java/Kotlin view: a
  `NativeActivity` subclass with an `InputConnection`, which means `javac`/`d8` (or Gradle) in the
  export and `hasCode="true"`. Not done yet (see "Exporting", What's left).
- **Gamepads**: from input events (`AndroidGamepads`): `AKEYCODE_BUTTON_*` and d-pad keys from
  gamepad sources, sticks, triggers and the hat from joystick motion events, one pad per input
  device id. Gamepad motion sensors aren't read.
- **Device motion**: `ASensorManager` on the main looper, at 60 Hz while the activity is resumed:
  gravity, linear acceleration, gyroscope and game rotation vector (accelerometer as a fallback).
  Android's axes are the device's natural frame (portrait on phones: +x right, +y up, +z out of
  the screen), as `DeviceMotion` wants. Gravity and user acceleration are negated and divided by g
  to match CoreMotion, so the phone held upright reads gravity (0, -1, 0). Attitude comes from the
  game rotation vector (no magnetometer: no jumps near metal, slow drift in yaw).
- **Life cycle**: rendering runs while the activity is resumed and has a window. On pause, frames
  stop and touches are cancelled; keys are released when focus goes. When the window is destroyed
  (the app went to the background), the Vulkan swapchain and surface are released
  (`VulkanRenderDevice.surfaceLost`) before the callback returns. A new window gets a new surface
  (`replaceSurface`), and frames resume. The first frame's `dt` after a pause is clamped as after
  any stall.

### Graphics

Vulkan 1.1 is the minimum (the backend's), with the same optional features as on the desktop:
block-compressed or ASTC textures, independent blend and storage image formats are used when the
device has them. The emulator's SwiftShader (`-gpu swiftshader_indirect`) is Vulkan 1.3 on the
CPU. It renders correctly but slowly (a few frames a second at 1080x2400 in a debug build). Phones
have ASTC rather than BC, so cook packs with `--gpu astc`.

The app asks for the display's highest refresh rate (the window's `preferredDisplayModeId`, at
the current resolution). Without that, Android keeps apps at 60 Hz even on 90 and 120 Hz screens.
The rate is `Engine.displayRefreshRate`, and the log says `Android: display refresh 120 Hz`.

Frame rate on phones: see "Phone defaults and dynamic resolution" in docs/iOS.md (the same on
both).

### Audio

miniaudio's Android backends (AAudio, else OpenSL ES), loaded at run time, as on Linux. Nothing
changed for Android. The smoke test logs the device it opened ("Default Playback Device (miniaudio)").

### Files

- **Writable**: `HOME` and the user data folder (settings, saves, the login session, crash
  reports) are the app's internal storage (`ANativeActivity.internalDataPath`): `UserData` uses
  `<internal>/<app>/`, and `TMPDIR` is `<internal>/tmp`.
- **Read-only assets**: the engine reads its shaders and fonts, and the game's pack, through file
  paths. The APK carries them under `assets/acro/`:

  ```
  assets/acro/manifest.txt          first line a version stamp, then one path per line
  assets/acro/engine/Shaders/...    the SPIR-V shaders (*.spv) from Acro_EngineCore.bundle
  assets/acro/engine/Fonts/...
  assets/acro/<Game>.pack           optional; found as ENGINE_PACK
  ```

  Android can't list an APK's asset folders recursively, which is why there's a manifest. On first
  launch, and whenever the manifest changes (a new APK), `AndroidAssets` copies the listed files
  to `<internal>/acro/` and sets `ENGINE_RESOURCES` (which `Bundle.engineResources` reads on Android,
  where SwiftPM generates no resource bundle accessor) and `ENGINE_PACK` (the top-level `.pack`),
  unless already set. This copies the pack once (a large pack costs its size again in storage and
  some seconds on first launch); reading it in place from the APK (`AAsset_openFileDescriptor` on
  an uncompressed asset) is a later optimization.

### Logging

`EngineLog` goes to logcat at its level (`ANDROID_LOG_VERBOSE` ... `FATAL`), tag `Acro`; standard
output and error (`print`, `FileHandle.standardError`) go there too, as info lines:
`adb logcat -s Acro`.

Apps get no environment variables, so `ENGINE_LOG` can't be set for them. The system property
`debug.acro.log` stands in for it: `adb shell setprop debug.acro.log input=debug` before launching
(read once at launch; `setprop debug.acro.log ""` clears it). With `input=debug` the window logs each
touch's start and end ("touch #0 began at 400, 205 pt"), which shows that taps reach the game.
`Editor --build-game --platform android --run --log <spec>` sets it for the run.

Other engine variables come from `debug.acro.env`: comma-separated `NAME=value` pairs, `ENGINE_`
optional (a property holds 91 characters), read once at launch. The app's working directory is its
internal storage, so relative paths land there:

```sh
adb shell setprop debug.acro.env quality=low,resolution=1.5x       # try settings without rebuilding
adb shell setprop debug.acro.env screenshot=s.png,screenshot_frame=300  # 300 frames, then logcat
                                                                         # prints frame time and GPU passes
adb shell run-as dev.acro.samplegame cat files/s.png > s.png    # debug builds only
adb shell setprop debug.acro.env ""
```

Longer settings go in a file, `acro.env` in the app's external files folder, one `NAME=value` a
line. Files the app writes there can be pulled, unlike a release build's internal storage:

```sh
adb shell mkdir -p /sdcard/Android/data/dev.acro.samplegame/files
printf 'profile_trace=/sdcard/Android/data/dev.acro.samplegame/files/t.json\nscreenshot=s.png\n' > acro.env
adb push acro.env /sdcard/Android/data/dev.acro.samplegame/files/
adb pull /sdcard/Android/data/dev.acro.samplegame/files/t.json     # after the run
adb shell rm /sdcard/Android/data/dev.acro.samplegame/files/acro.env
```

## Left out on Android

| What | Why | How |
| --- | --- | --- |
| GLFW windows, GLFW gamepads and clipboard | no GLFW (or X11/Wayland) | `#if ENGINE_VULKAN && !os(Android)` in GLFWWindow.swift, GamepadSource.swift and Clipboard.swift; Android has its own window and gamepads |
| System clipboard | needs ClipboardManager through JNI | `Clipboard.string` is in-process on Android |
| The terminal renderer | no terminal | `TerminalWindow` throws for Vulkan on Android |
| Metal, WebGPU, WebGL 2 | not on Android | Vulkan is the backend; `GraphicsBackend.platformDefault` is `.vulkan` |
| Secondary windows (`Engine.openWindow`) | one window per activity | `makeSecondaryWindow` returns nil |
| Cursors, app menu, run-time icon | no pointer cursor or menu bar; the icon comes from the APK | no-ops |
| Dedicated server, world service, GM endpoint, health endpoint, server log | server-side, start processes | their files stay `canImport(Darwin) \|\| canImport(Glibc)`, which is false on Android |
| Building, loading or exporting game modules, Docker and server exports | need `Process`, a toolchain, and `dlopen` of loose code | already behind `os(macOS) \|\| os(Linux) \|\| os(Windows)` checks; Android games link their module statically into their library |
| PostgreSQL stores, the login server, bots | server-side | not in the package with `ENGINE_ANDROID=1` |
| IME text (whole words, composition) | NativeActivity has no `InputConnection` | key-event characters only (see "Text input") |
| Steam | no Steamworks on Android | the library isn't found at run time, so the game runs without it |
| 32-bit ABIs (armeabi-v7a, x86) | `glue.c` relies on 64-bit `long` for the Choreographer callback before API 29 | arm64-v8a (and x86_64, untested) |

Networking works: UDP, WebSocket, TLS, WebTransport and the HTTP client use Bionic's sockets
(`canImport(Android)` beside `canImport(Glibc)`). Add `android.permission.INTERNET` to the
manifest, as the smoke script does.

## Exporting

A project exports to Android like to any other platform: **Android** in the editor's Export Game
dialog, `game.build {platform: "android"}`, or `Editor --build-game <project> --platform android`. It
needs macOS or Linux with the toolchain above; without it the dialog's note and the error list what is
missing and how to install it (`AndroidToolchain`). The result is `<out>/<Name>.apk` and/or
`<Name>.aab` (default `Build/android`, `Build/android-debug` for debug builds), arm64-v8a, with
textures cooked as ASTC (`CookPlatform.android`), and the pack beside it for inspection.

```sh
# Debug APK, installed and run on the acro_phone emulator (started headless when nothing is connected):
# its log for 60 s, a screenshot, then the app stopped and the emulator shut down
Editor --build-game ../samples/Projects/SampleGame --platform android --config debug \
    --run --avd acro_phone --log input=debug --seconds 60 --screenshot /tmp/SampleGame.png --shutdown
# Release APK and App Bundle signed with your key (passwords from the environment or the keychain)
ACRO_ANDROID_KEYSTORE_PASSWORD=… Editor --build-game MyGame --platform android --format both \
    --keystore ../keys/release.jks --key-alias upload
# On a phone: its adb serial
Editor --build-game MyGame --platform android --run --device R5CT1234ABC
```

What `GameExporterAndroid.swift` does:

1. Cooks the pack and writes the generated player package (`.build/game-export-android/<Target>`):
   a `.dynamic` library product, `lib<Target>Player.so`, whose only source exports
   `acro_android_main` and calls `GamePlayer.androidMain` with the game module's entry points (no
   `main.swift`). It links with `-z max-page-size=16384` (Google Play requires 16 KB page
   alignment; the Swift SDK's runtime libraries and the NDK's libc++ are aligned so already). It's
   built with `ENGINE_ANDROID=1 swift build --swift-sdk aarch64-unknown-linux-android28` and
   swiftly's Swift (`SWIFT` overrides it), release by default. The first build compiles the engine
   for Android: minutes. `ACRO_BUILD_JOBS=4` limits the parallel compile jobs of any export.
2. Stages `lib/arm64-v8a/` (the library stripped of debug info with the NDK's `llvm-strip
   --strip-debug`, then the Swift runtime libraries it needs, found by following `DT_NEEDED` with
   `llvm-readelf -d` into the Swift SDK, and `libc++_shared.so`) and `assets/acro/` (the pack first,
   region packs, the SPIR-V shaders and fonts of `Acro_EngineCore.bundle`, `manifest.txt` with a
   stamp hashed from every file, so a new APK's files are extracted again).
3. Writes AndroidManifest.xml (below) and, with `build.mobile.icon`, the launcher icon as
   `res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png` (48 to 192 px), compiled with
   `aapt2 compile`.
4. APK: `aapt2 link` (manifest, assets with the pack stored, icon), the libraries added stored
   (`zip -0`), `zipalign -P 16 4` (16 KB-aligned libraries, which Android maps from the APK:
   `extractNativeLibs="false"`), then `apksigner sign` (v2/v3 signatures).
5. App Bundle (`format: aab` or `both`, `--format`): `aapt2 link --proto-format`, the module laid out
   as `manifest/`, `resources.pb`, `res/`, `assets/`, `lib/`, `bundletool build-bundle` (with a
   BundleConfig that keeps libraries stored and 16 KB-aligned and the pack stored in the APKs Play
   makes), then `jarsigner` with the same key. Running needs an APK: `run` with `aab` writes both.
6. With **Run after export** / `run: true` / `--run`: picks the device (`--device` / `build.android.device`,
   an adb serial; else the running emulator of `--avd`; else the only connected device; else it
   starts an emulator, `--avd` or the first installed, with `-gpu swiftshader_indirect`, in a window
   from the editor and headless from the CLI), wakes it, `adb install -r`, `am start` of
   `android.app.NativeActivity`, and follows `adb logcat --pid` for the app (the Acro tag and the
   system's warnings) into the editor's console (`Android: ...` lines) or the terminal. `--seconds`,
   `--screenshot` and `--shutdown` make the CLI run end on its own.

Verify an APK with `apksigner verify --verbose <apk>` and `zipalign -c -P 16 -v 4 <apk>`; an App Bundle
with `bundletool validate --bundle=<aab>` (and `bundletool build-apks --bundle=<aab> --output=x.apks
--connected-device` / `install-apks` to try it on a device).

### The manifest

From `build.mobile` (the same settings as iOS; docs/iOS.md "The app's settings"):

| Manifest | From |
| --- | --- |
| `package` | `identifier` (default `dev.acro.<name>`); Android also wants no hyphens, each part starting with a letter and no Java keywords (`AndroidManifest.packageNameProblem`) |
| `android:label` | `displayName` |
| `android:versionName` | `version` |
| `android:versionCode` | `build.android.versionCode`, else `buildNumber`: "7" is 7, a dotted one is major.minor.patch, up to 999 each ("1.2.3" is 1002003) |
| `android:screenOrientation` | `orientation`: `sensorLandscape`, `sensorPortrait` or `fullUser` (both) |
| `android:icon` | `icon` (`@mipmap/ic_launcher`) |

`showsStatusBar` doesn't apply: the game always runs in immersive mode. The rest is fixed:
`hasCode="false"` and NativeActivity with `android.app.lib_name` = `<Target>Player`, `configChanges`
for every change (the newest flags when the platform `aapt2` links against knows them),
`launchMode="singleTask"`, Vulkan 1.1 (`android.hardware.vulkan.version` 0x401000) required,
touchscreen and gamepad optional, `INTERNET`, `extractNativeLibs="false"`, `appCategory="game"`,
`debuggable="true"` in debug builds, `minSdkVersion` / `targetSdkVersion` from `build.android`
(defaults 28 and the newest installed platform).

### Signing and the other settings (`build.android`)

| Field | Default | |
| --- | --- | --- |
| `keystore` | none | the release keystore (`.jks`/PKCS12), relative to the project or absolute; release builds are signed with it |
| `keyAlias` | the keystore's first key | |
| `keystorePasswordVariable` | `ACRO_ANDROID_KEYSTORE_PASSWORD` | the environment variable with the keystore's password |
| `keyPasswordVariable` | `ACRO_ANDROID_KEY_PASSWORD` | the key's, if it differs from the keystore's |
| `minSdk`, `targetSdk` | 28, the newest installed platform | Play wants a recent `targetSdk` |
| `versionCode` | from `build.mobile.buildNumber` | |
| `format` | `apk` | `apk`, `aab` or `both` |
| `device` | the only connected device | an adb serial for Run |
| `avd` | the first emulator | the emulator Run starts when nothing is connected |

Passwords are never stored in Project.json. The export reads them from the environment variables
above, else (macOS) from the keychain: `security add-generic-password -s acro.android.keystore -a
<alias> -w` for the keystore's and `-s acro.android.key` for the key's (default: the keystore's).
They reach `apksigner`, `keytool` and `jarsigner` through the environment (`env:` / `:env`
options), not the command line. A release build without a keystore, and every debug build, is
signed with the SDK's debug keystore (`~/.android/debug.keystore`, made with `keytool` when
missing), which installs anywhere for testing but which Google Play rejects. A missing keystore or
password fails before anything is built. To make an upload key:

```sh
keytool -genkeypair -keystore release.jks -storetype PKCS12 -alias upload -keyalg RSA -keysize 4096 -validity 10000
```

Keep it (and its password) out of the project's repository. With Play App Signing, Google re-signs
the APKs it makes from the bundle; this key only proves uploads are yours.

The Export Game dialog edits these: **Format**, **Run on** (Automatic, a connected device or an
installed emulator), **Run after export**, **Bundle ID**, **Version** and build, **Orientation**,
**Keystore** and **Key alias**. They are saved to Project.json when the export starts.

### What's left

- **IME text**: NativeActivity takes characters from key events only (see "Text input"). Composing
  keyboards (CJK, swipe typing) need a Java `NativeActivity` subclass with an `InputConnection`,
  compiled with `javac`/`d8` into `classes.dex`.
- **Devices**: exports have run on the arm64 emulator (SwiftShader Vulkan) only, not on a phone.
  Real GPUs, 16 KB-page devices, thermals and the Play pre-launch report are untested.
- No `x86_64` ABI (the x86_64 emulator), no native debug symbols for Play (`.so` with DWARF zipped
  beside the bundle), no Play upload, no reading the pack in place from the APK (it is extracted once).

## The smoke script

`Scripts/android-emulator-smoke.sh` builds the `AndroidSmoke` smoke check (Checks/AndroidSmoke: a lit
scene, UI text, the safe area outlined, a ring per touch), packages an APK without Gradle,
starts the `acro_phone` emulator headless if none is running, installs and launches the app, and
checks:

- frames render (a screenshot, and a log line after 120 frames);
- a tap (`adb shell input tap`) arrives as a touch (logged per touch change, in points);
- going home and back releases and recreates the Vulkan surface, and rotating to landscape and
  back keeps the app running (another screenshot);
- Back arrives as `Key.escape`;
- `DispatchQueue.main` and a `@MainActor` task run.

```sh
Scripts/android-emulator-smoke.sh                    # → .build-android/apk/{screenshot*.png,logcat.txt}
KEEP_EMULATOR=1 Scripts/android-emulator-smoke.sh    # leave the emulator running
Scripts/android-emulator-smoke.sh --package-only     # just the APK
# A real game: SampleGame's player (samples/Players/AndroidPlayer) with an ASTC pack
../editor/.build/debug/Editor --cook ../samples/Projects/SampleGame --platform macos --gpu astc --out /tmp/sg
PACKAGE=../samples PRODUCT=AndroidPlayer APP_ID=dev.acro.samplegame PACK=/tmp/sg/SampleGame.pack \
    Scripts/android-emulator-smoke.sh
```

Variables: `CONFIG` (debug or release), `PRODUCT`, `PACKAGE`, `APP_ID`, `APP_LABEL`, `PACK`, `AVD`,
`EMULATOR_GPU` (default `swiftshader_indirect`, which has Vulkan), `SWIFT`, `SWIFT_SDK`,
`ANDROID_HOME`, `ANDROID_NDK_HOME`, `OUT`. Its steps are what an Android export does:

1. `ENGINE_ANDROID=1 swift build --swift-sdk aarch64-unknown-linux-android28 --product <library>`.
2. Stages `lib/arm64-v8a/`: the library (debug builds stripped of DWARF with the NDK's
   `llvm-strip --strip-debug`; a debug build is about 200 MB with it), the Swift runtime libraries it
   needs, found by following `DT_NEEDED` (`llvm-readelf -d`) into the SDK, and `libc++_shared.so`.
   Then it stages `assets/acro/`: the SPIR-V shaders and fonts from `Acro_EngineCore.bundle`, the
   pack, and `manifest.txt`.
3. Writes `AndroidManifest.xml`: `android:hasCode="false"`, `NativeActivity` with
   `android.app.lib_name`, `configChanges` for every change, the Vulkan 1.1 feature
   (`android.hardware.vulkan.version` 0x401000) and level 0, `extractNativeLibs="true"`, `INTERNET`,
   minSdk from the SDK triple (28) and targetSdk from the newest installed platform.
4. `aapt2 link` (manifest and `-A assets`), then `zip` adds `lib/`, `zipalign -p 4` aligns it, and
   `apksigner` signs it with the debug keystore (`~/.android/debug.keystore`, created if missing).
5. Installs with `adb install -r`, launches with `am start -n <id>/android.app.NativeActivity`,
   takes `adb exec-out screencap -p` screenshots, injects `input tap` and `keyevent`s, and reads
   `adb logcat -s Acro`. It sets `immersive_mode_confirmations` so the "Viewing full screen"
   hint doesn't cover the first frames.

The export ("Exporting") does the same with release builds, stored 16 KB-aligned libraries
(`extractNativeLibs="false"`, `zipalign -P 16`), release signing, App Bundles and the icon.
