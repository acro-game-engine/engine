# Android

The `Engine` product cross-compiles for Android (arm64, API 28 and later), and games run there
with Vulkan, multi-touch, device motion, gamepads, keyboards and audio. This page covers how the
runtime works, the toolchain, what Android builds leave out, and the smoke script
(`Scripts/android-emulator-smoke.sh`), which builds, packages and runs an APK on the emulator.
Packaging for release (Gradle project, AAB, signing, the editor's Export dialog) builds on it.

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
- adds the `AndroidSmoke` spike, a `.dynamic` library product (`libAndroidSmoke.so`).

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
  give them one. That text doesn't arrive. Proper IME support needs a small Java/Kotlin view (task
  E's Gradle project can add one).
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

## The smoke script

`Scripts/android-emulator-smoke.sh` builds the `AndroidSmoke` spike (Spikes/AndroidSmoke: a lit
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
# A real game: SampleGame's player (samples/Spikes/AndroidPlayer) with an ASTC pack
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

For a release export (task E): build with `-c release`; use uncompressed, 16 KB-aligned libraries
(`extractNativeLibs="false"`, `zipalign -P 16`) instead of extraction; sign with a release key;
and produce an AAB with bundletool or a Gradle project, which can also add an IME-capable view and
an app icon.
