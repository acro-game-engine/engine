# iOS

The `Engine` product builds for iOS 17 and later, on devices (`arm64-apple-ios`) and in the iOS
Simulator (`arm64-apple-ios-simulator`), and games run there with Metal, touch, device motion,
gamepads and audio. This page covers how the runtime works, what iOS builds leave out, and how to
build and run an app in the Simulator (`Scripts/ios-sim-smoke.sh`). Packaging and signing for
devices and the App Store (the editor's iOS export) build on it.

## Building

SwiftPM cross-compiles the package for iOS, C targets and resource bundles included:

```sh
# Simulator
swift build -j 4 --product Engine --scratch-path .build-ios-sim \
    --triple arm64-apple-ios17.0-simulator --sdk "$(xcrun --sdk iphonesimulator --show-sdk-path)"
# Device (unsigned; signing happens when the app is packaged)
swift build -j 4 --product Engine --scratch-path .build-ios-device \
    --triple arm64-apple-ios17.0 --sdk "$(xcrun --sdk iphoneos --show-sdk-path)"
```

Keep a scratch path per platform so the macOS build isn't rebuilt each time. The manifest is
evaluated on the Mac, so `#if os(macOS)` in `Package.swift` is true for iOS builds too: the
iOS-specific choices there are platform conditions (`.when(platforms:)`), not `#if`s. No
environment variable is needed.

SwiftPM links the executable with the deployment target as its SDK version (`LC_BUILD_VERSION`
`sdk 17.0`). iOS then runs the app in compatibility mode, scaled to an older phone's screen with
black bars. Set the real SDK version before signing:

```sh
xcrun vtool -set-build-version iossim 17.0 "$(xcrun --sdk iphonesimulator --show-sdk-version)" -replace -output App.app/App App.app/App
```

For a device build use `ios` instead of `iossim` and the `iphoneos` SDK version.

## How it runs

UIKit owns the main run loop: `UIApplicationMain` never returns, and the window scene the engine
draws into exists only after the app has launched. So instead of `Engine(config:).run(game)`:

```swift
Engine.runApp {
    (try Engine(config: EngineConfig(title: "My Game")), MyGame())
}
```

`Engine.runApp` starts the app (UIScene life cycle, which iOS 27 requires). When its window scene
connects, it calls the closure, starts the game, and runs one `Engine.tick()` per display refresh
from a `CADisplayLink` (`UIKitFrameDriver`). This works like the browser build, where
`requestAnimationFrame` drives the frames (`GamePlayerWeb.swift`). If the game fails to start, the
error is shown on screen and printed to standard error. When the game quits, the app exits.
An exported game's `main.swift` is the same on every platform, `GamePlayer.main(module:)`. On iOS
it registers the module, finds the `.pack` in the app bundle and runs the game through `runApp`.
Launch arguments (`--scene`, `--backend null` ...) still work: `xcrun simctl launch <device> <bundle id> --scene ...`.

Creating an `Engine` outside `runApp` throws, because there is no window scene yet.

### The window (`UIKitWindow`)

- A full-screen `UIWindow` in the app's scene. Its root view is backed by a `CAMetalLayer`, sized to
  the view's bounds at the screen's native scale every frame. The engine sees the new
  `framebufferSize` when the device rotates. Supported orientations come from the Info.plist.
- The status bar and home indicator are hidden. System edge gestures are deferred: a swipe from
  the bottom edge has to be repeated to go home.
- **Safe area**: `Engine.safeAreaInsets` (`SafeAreaInsets`, in window points) is the area clear
  of rounded corners, the notch or Dynamic Island, and the home indicator. Keep buttons and text
  inside it. It changes with rotation, so read it every frame. It is zero on desktops and in
  browsers.
- **Touch**: multi-touch, reported through `Input.reportTouch` in window points with a top-left
  origin (`Input.touches`, `Input.touchEvents`). Touch ids are small integers that stay stable
  while the finger is down. Touches don't emulate the mouse: `UIContext` already treats the first
  touch no on-screen control took as its pointer (taps press buttons), so emulation would press
  twice. Code that reads only the mouse can turn it on with `UIKitWindow.emulatesMouse`.
- **Device motion**: CoreMotion's device motion at 60 Hz, polled once per frame while the app is
  active (`Input.deviceMotion`; `isAvailable` is false in the Simulator).
- **Keyboards**: `Input.startTextInput` makes the view first responder (`UIKeyInput`), which brings
  up the software keyboard; `stopTextInput` hides it. Hardware keyboards report keys by HID
  usage (`isDown`, `wasPressed`, and text-editing keys while typing).
- **Gamepads**: GameController, the same `GameControllerSource` as on macOS.
- **Life cycle**: when the scene deactivates (Control Center, a call, the app switcher), touches
  are cancelled, keys released and the window reports no focus. In the background the display link
  pauses, because Metal can't render there. It resumes in the foreground; the first frame's `dt`
  is clamped to 0.25 s, as after any stall. When the scene disconnects, the main loop ends.

### Audio

`AVAudioEngineDevice` is the default device, as on macOS. On iOS it first sets up the app's
`AVAudioSession`. The category is `AVAudioEngineDevice.sessionCategory`: `.ambient` by default,
which mixes with other apps and follows the silent switch. Set it to `.playback` before the engine
starts if the game's sound should stop other apps' audio and ignore the switch. After an
interruption (a call, Siri, an alarm) ends, the device reactivates the session and restarts the
engine. miniaudio isn't built on iOS (`ENGINE_AUDIO=miniaudio` falls back to the offline device).

### Resources and files

- The engine's shaders and fonts are in `Acro_EngineCore.bundle`, which SwiftPM builds next to the
  executable. Copy it to the top level of the `.app`. `Bundle.engineResources` finds it through
  `Bundle.main.resourceURL`. Copy any other `*.bundle` from the bin folder as well
  (`swift-crypto_Crypto.bundle`).
- The game's `.pack` also goes at the top level of the `.app` (`GamePlayer.findPack`). Cook packs
  with ASTC textures (`Editor --cook <project> --gpu astc`): Apple GPUs sample ASTC natively. BC
  needs Apple silicon iPads or Macs.
- `UserData` (settings, saves, the login session, crash reports) uses
  `<app container>/Library/Application Support/<app>/`.

## Left out on iOS

| What | Why | How |
| --- | --- | --- |
| Vulkan backend, GLFW windows | no Vulkan or GLFW on iOS; Metal is the backend | `CVulkan`/`CGLFW` dependencies and `ENGINE_VULKAN` are conditioned to macOS, Linux and Windows in `Package.swift` |
| miniaudio device output | its Core Audio backend includes AVFoundation (Objective-C) | `Sources/CAudio/device.c` compiles a stub on non-macOS Apple platforms |
| MetalFX upscalers in the Simulator | the Simulator SDK has no MetalFX | `#if canImport(MetalFX)`; `supports(.metalFXSpatial/.metalFXTemporal)` is false, so the engine falls back (TAAU, FSR 1). Devices have MetalFX |
| `vsync` off | iOS always presents in step with the display | `MetalRenderDevice.vsync` is stored only |
| Secondary windows (`Engine.openWindow`) | one window per scene | `makeSecondaryWindow` returns nil; `makeWindowSurface` throws |
| `WorldService` (zone and instance-host supervision) | starts processes (`Process`) | not compiled on iOS |
| Building, loading or exporting game modules, Docker and server exports | need `Process`, a toolchain, and `dlopen` of unsigned code | already behind `#if os(macOS) \|\| os(Linux) \|\| os(Windows)` at the `Process` call sites. iOS games link their module statically, as exported desktop and web games do |
| The terminal renderer, app menu, app icon at run time, cursors | no terminal, menu bar or pointer cursor | no-ops, or the Metal branch throws |
| Steam | no Steamworks on iOS | the library isn't found at run time, so the game runs without it |
| Dedicated server, bots, database, login server | server-side | not part of the `Engine` product, or not meant for iOS |

## The smoke script

`Scripts/ios-sim-smoke.sh` builds an app, installs it in a Simulator device, launches it, waits,
takes a screenshot and checks the log. If the script booted the device, it shuts it down
afterwards.

```sh
# The IOSSmoke spike (Spikes/IOSSmoke): a lit scene, UI text, the safe area outlined, touches
Scripts/ios-sim-smoke.sh                       # → .build-ios-sim/smoke/IOSSmoke.png and .log
Scripts/ios-sim-smoke.sh --device "iPhone 17" --release --seconds 10

# A real game: SampleGame's player (samples/Spikes/IOSPlayer) with an ASTC pack
../editor/.build/debug/Editor --cook ../samples/Projects/SampleGame --platform macos --gpu astc --out /tmp/sg
Scripts/ios-sim-smoke.sh --package ../samples --product IOSPlayer --pack /tmp/sg/SampleGame.pack

# Device build check (compiles and links, unsigned)
Scripts/ios-sim-smoke.sh --device-build
```

Its steps are what an iOS export does:

1. Builds with `swift build --triple arm64-apple-ios17.0-simulator --sdk <iphonesimulator SDK>`.
2. Assembles `<Product>.app`: the executable (with the SDK version fixed, see above), the
   resource bundles, the pack, and an `Info.plist`. The plist has the bundle keys,
   `MinimumOSVersion` 17.0, `UIDeviceFamily` 1 and 2, `UILaunchScreen` (without one the app is
   letterboxed), `UIRequiresFullScreen`, `UIStatusBarHidden`, `CADisableMinimumFrameDurationOnPhone`
   (120 Hz on ProMotion), the supported orientations and a `UIApplicationSceneManifest` whose scene
   delegate is `AcroSceneDelegate`.
3. Signs ad hoc (`codesign --sign -`). The Simulator needs a signature but no identity. Devices
   need a development or distribution identity and a provisioning profile.
4. Runs `xcrun simctl boot`, `bootstatus -b`, `install`, and `launch --stdout --stderr` (into the
   log file), then `xcrun simctl io <device> screenshot`, then `terminate`.
