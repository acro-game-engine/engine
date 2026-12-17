# Web

A project exports as a static folder of HTML, JavaScript, a `.wasm` file and the game's packs. The
game runs in any browser with WebGPU, or with WebGL 2 where WebGPU is missing: Chrome, Edge,
Firefox and Safari, on desktops and phones. This page covers the toolchain, exporting from the
editor (`game.build`, `Editor --build-game --platform web`), running an export from the editor,
phones and touch, and hosting the folder. The engine's side of the port (backends, frame loop,
size, performance) is documented in [wasm-spike.md](wasm-spike.md).

## Toolchain

- **Swift 6.4.2, the open-source toolchain.** Xcode's toolchain can't build for WebAssembly.
  Install [swiftly](https://www.swift.org/install), then run `swiftly install 6.4.2`. The editor
  uses `~/.swiftly/bin/swift`; set `ACRO_WASM_SWIFT` to use another one.
- **The Swift SDK for WebAssembly** (`swift-6.4.2-RELEASE_wasm`). Install it with
  `~/.swiftly/bin/swift sdk install <url> --checksum <sha256>`. The URL and checksum are in
  swift.org's release index, `https://www.swift.org/api/v1/install/releases.json`. Set
  `ACRO_WASM_SDK` to use another SDK.
- **Optional:**
  - binaryen's `wasm-opt`, for smaller release builds (`brew install binaryen`). Set
    `ACRO_WASM_OPT` to `-Os`, `-O3` or `none` to change its level.
  - `npm`, to fetch the WASI shim once.
  - `brotli`, for the size report.

Without the toolchain, the Export dialog disables Web and says what to install.

## Exporting

<!-- Owned by the run/settings lane: the Export dialog's Web rows, build.web in Project.json,
     game.build arguments, the CLI. -->

## Running from the editor

<!-- Owned by the run/settings lane: the local web server, Run after export, Play in Browser,
     opening on an Android phone (adb reverse) and on the local network. -->

## Phones and touch

An export plays in a phone's browser as it does natively on iOS and Android: the same touches,
the same phone defaults, and safe areas reported the same way. Chrome on Android and Safari on
iOS 26 have WebGPU over HTTPS or `localhost`; elsewhere the page uses WebGL 2.

**Touch input.** The canvas reports touch-screen fingers and pens (Pointer Events with
`pointerType` `touch` or `pen`) as `Input.touches`, with the same rules as `UIKitWindow` and
`AndroidWindow`:
- Ids are small and stay the same while the finger is down. They count from 1 again once every
  finger has lifted.
- Positions are window points (CSS pixels) from the canvas's top-left corner, as for the mouse.
- Pressure is 0 to 1, or 1 where the screen doesn't measure it.
- Every finger is reported, so pinches and two-thumb controls work.
- Gestures, touch actions, virtual sticks and `TouchControls` build on these touches as they do
  natively.

A tap is never counted twice:
- Touches don't press the mouse. `UIContext` already treats the first touch no control took as
  its pointer, so buttons, sliders and lists work by touch. `CanvasWindow.emulatesMouse` turns
  on emulation of the left button for code that reads only the mouse, as on iOS.
- The canvas cancels each touch's `pointerdown`, so the browser sends no compatibility mouse
  events. Any that arrive anyway within 800 ms of a touch are dropped.
- A real mouse on the same device still works as a mouse.

The canvas captures each finger's pointer, so a finger that slides off the canvas still moves and
ends its touch. When the page loses focus or is hidden, every touch is cancelled.

For tests and the page, `acro.input` counts what the canvas reported:
`{ touchesBegan, touchesEnded, touchesCancelled, touchesDown, maxTouches, mouseDowns, lastTouch }`.

**Phone defaults.** The loader decides at start-up whether the browser is on a phone or tablet:
- `navigator.userAgentData.mobile` (Chromium browsers on phones);
- else a coarse primary pointer on a device with a touch screen (Safari on iPhone and iPad,
  Firefox, Android tablets).

A laptop with a touch screen has a fine primary pointer, so it stays a desktop. The result is on
`acro.isPhone` (and `acro.isTouch`: the device has a touch screen at all). The engine gets it as
`ENGINE_DEVICE=phone` or `desktop`, and `PlatformTraits.isPhone` follows it. That property is
public: games can use it to show touch controls or a phone layout. On iOS and Android it is
always true, and on native desktops always false.

On a phone browser the engine uses the phone defaults, as on iOS and Android:
- `EngineConfig.defaultQuality` is Low;
- native resolution with `DynamicResolution` holding the display's rate;
- `GameSettings.defaultQuality` is Low;
- Low's single-tap shadows, and GPU culling only for large scenes.

Desktop browsers keep the desktop defaults. The usual overrides still apply, in `?env=`:
- `ENGINE_QUALITY`, `ENGINE_RESOLUTION` and `ENGINE_DYNAMIC_RESOLUTION`;
- `ENGINE_DEVICE=desktop` or `ENGINE_DEVICE=phone`, which overrides the guess itself.

`acro.stats` shows the result (`quality`, `isPhone`, `dynamicResolution`, `renderScale`,
`renderWidth`, `renderHeight`).

**The page on a phone.** `index.html`'s viewport turns off pinch and double-tap zoom, and uses
`viewport-fit=cover` so the canvas fills the screen under a notch. The page doesn't scroll,
bounce or pull to refresh (`overscroll-behavior: none`, a fixed body). The canvas fills the
dynamic viewport (`100dvh`), so it follows the browser's toolbar as it shows and hides.

`Engine.safeAreaInsets` reports the page's CSS `env(safe-area-inset-*)` where they reach into the
canvas, in points, as iOS and Android report theirs. They are re-read when the viewport changes,
such as on rotation or entering full screen.

The first tap on a phone puts the page in full screen; `?fullscreen=0` turns this off. Safari on
iPhone has no full screen for pages, so it stays as it is. The tap then locks the orientation
named by player.json's optional `orientation` key, where the browser allows it (Chrome on
Android, in full screen):
- `"landscape"` or `"portrait"` locks it;
- `"both"` or no key leaves it free.

The export fills `orientation` from the project's `build.mobile.orientation`.

**Testing.**
- `swift test --filter "WebTouchTrackerTests|PlatformTraitsTests|WebInputMappingTests"` runs the
  mapping's unit tests natively.
- `Spikes/WebInputSmoke/touch.mjs` drives the input harness in Chromium's phone emulation
  (`hasTouch`, `isMobile`), with several fingers through CDP's `Input.dispatchTouchEvent`.
- `Spikes/WebInputSmoke/smoke.mjs` is the desktop mouse and keyboard check.
- `Spikes/WebPlayerCheck/phone.mjs` starts an export (or `Scripts/web-player.sh`'s folder) as a
  phone and as a desktop, and checks the defaults each gets.

On an Android phone over USB:

```sh
Scripts/web-player.sh --export Projects/SampleGame --release   # samples; serves on :8080
adb reverse tcp:8080 tcp:8080
adb shell am start -a android.intent.action.VIEW -d http://localhost:8080/
```

Chrome treats `localhost` as a secure context, so WebGPU works. To read the page's console and
`acro.stats`, run `adb forward tcp:9222 localabstract:chrome_devtools_remote` and open
`chrome://inspect` on the desktop.

## Hosting

The export folder is static: any web server can host it.
- Serve `.wasm` files as `application/wasm`.
- WebGPU needs a secure context: HTTPS, or `localhost`. Over plain HTTP from another address the
  page falls back to WebGL 2.
- `README.txt` in the export has the details.
