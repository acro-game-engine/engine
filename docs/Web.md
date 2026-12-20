# Web

A project exports as a static folder of HTML, JavaScript, a `.wasm` file and the game's packs. The
game runs in any browser with WebGPU, or with WebGL 2 where WebGPU is missing: Chrome, Edge,
Firefox and Safari, on desktops and phones. This page covers the toolchain, exporting from the
editor (`game.build`, `Editor --build-game --platform web`), running an export from the editor,
phones and touch, and hosting the folder. The engine's side of the port (backends, frame loop,
size, performance) is documented in [WebInternals.md](WebInternals.md).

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

In the editor, **Build Game** opens the Export Game dialog. Pick **Web** as the platform. Its rows:

- **Configuration**: Release (optimized, `wasm-opt` when installed) or Debug (builds faster, with
  assertions and debug info).
- **Renderer**: what the page starts with. Auto uses WebGPU where the browser has it, else WebGL 2.
  Players can still switch with `?renderer=` or the game's settings.
- **Texture packs**: BC and ASTC, BC only, or ASTC only. With both, the export has `game.bc.pack`
  and `game.astc.pack`, and each player downloads the one its GPU samples: BC on most desktops,
  ASTC on phones and Apple silicon. One family makes the export smaller; GPUs without it decode
  its textures when they load.
- **Run after export** and **Open in**: see [Running from the editor](#running-from-the-editor).
- **Output folder**: empty is `Build/web` (`Build/web-debug` for Debug) in the project. The game
  goes in `<output>/<Name>/`, which is replaced on each export.

Export saves the renderer, texture packs and Open in to Project.json's `build.web`. Every field is
optional:

```json
"build": {
  "web": {"renderer": "auto", "textureFamilies": ["bc", "astc"], "open": "browser", "device": "ZD222WGPHX",
          "port": 8080, "lan": false}
}
```

| Field | Default | What it does |
| --- | --- | --- |
| `renderer` | `auto` | `auto`, `webgpu` or `webgl2`: the renderer the page starts with (player.json's `renderer`). |
| `textureFamilies` | both | `["bc"]`, `["astc"]` or both: the packs the export ships. |
| `open` | `browser` | Where Run opens the game: `browser`, `android` or `network`. |
| `device` | the only one | With `open: android`: the device's `adb devices` serial. |
| `port` | 8080 | The local server's port. When it's taken, the next free one is used. |
| `lan` | `false` | Also listen on the local network. `open: network` turns it on. |

`build.mobile.orientation` (landscape, portrait or both), when set, is written into player.json as
`orientation` for the page to use on phones.

The same export without the dialog:

- **MCP:** `game.build {platform: "web"}`, with `configuration`, `renderer` and `textureFamily`
  (one family; omitted, `build.web.textureFamilies`). Arguments win over `build.web`. The result
  gives the output folder, the pack sizes and, for release builds, the .wasm's gzip and brotli
  sizes.
- **Command line:**

  ```sh
  Editor --build-game <project> --platform web [--config release|debug] [--renderer auto|webgpu|webgl2] \
         [--gpu bc|astc|all] [--out <dir>]
  ```

The first export of each configuration compiles the engine for WebAssembly, which takes many
minutes (more than ten for Debug on a laptop). It's cached for every project (see
[EngineCache.md](EngineCache.md)): later exports, of this project or any other, compile only the game.

## Running from the editor

The editor serves an export from a small web server of its own (`WebExportServer`) and opens it.
Only one runs at a time: the next run replaces it, and it stops when the editor quits. The Console
shows its address.

Ways to run:

- **Run after export**: tick it in the Export dialog's Web rows, then pick where it opens in
  **Open in**.
- **Play in Browser**: the globe button in the toolbar opens a menu.
  - **Play in Browser** builds a Debug web export of the open project and runs it with the
    saved `build.web` settings.
  - While a server runs, the menu also has **Open** (its address, in this computer's browser) and
    **Stop Web Server**.
- **MCP:** `game.build {platform: "web", run: true}`, with optional `open`, `device`, `port` and
  `lan`. The result's `urls` lists the addresses, and `runningOn` says where it opened.
  `game.playInBrowser {open?, device?, configuration?}` is Play in Browser.
  `game.stopWebServer` stops the server.
- **Command line:** this serves the export until Ctrl-C (or `--seconds`) and prints the addresses.

  ```sh
  Editor --build-game <project> --platform web --run [--open browser|android|network] [--device <serial>] \
         [--port <n>] [--lan] [--seconds <n>]
  ```

Where it opens (`open`):

- **browser**: this computer's default browser, at `http://localhost:8080/`.
- **android**: Chrome on an Android device connected over USB with USB debugging on.
  - The editor runs `adb reverse tcp:<port> tcp:<port>`, so the phone's `localhost:<port>` is this
    computer's server. Then it opens `http://localhost:<port>/` on the phone.
  - localhost is a secure context, so WebGPU works on the phone.
  - adb comes from the Android SDK (`ANDROID_HOME`, or where Android Studio installs it).
  - With several devices connected, pick one in Open in (`device`).
  - Stopping the server removes the port forwarding.
- **network**: nothing is opened. The server also listens on the local network, and the Console
  lists this computer's addresses, such as `http://192.168.1.5:8080/`. Open one on any device on
  the same network.
  - Plain HTTP from another address isn't a secure context, so those pages fall back to WebGL 2.
  - For WebGPU on a phone, open it over USB (`android`), or host the export on HTTPS.
  - `lan: true` does the same with the other targets.

The server:

- listens on `127.0.0.1` only, unless `lan` or `network` is set;
- uses the port, or the next free one if something else answers there (the Console says so);
- serves `.wasm` as `application/wasm`;
- sends `Cache-Control: no-cache`, so reloading the page picks up a new export;
- sends a precompressed `<file>.br` or `.gz` next to a file, when the browser accepts it;
- answers byte-range requests;
- refuses paths outside the export folder.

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

**On-screen keyboard.** Tapping a text field opens the phone's keyboard, and tapping elsewhere
closes it. Phone browsers open the keyboard only for a field focused while the tap is still being
handled, which is a frame before the engine's UI starts text input. So:
- During the tap, `CanvasWindow` asks `Input` whether a text field is under the finger. The UI
  answers synchronously: each `UIContext` registers a hit test for enabled widgets that take text.
- If one is, the window focuses its hidden text field right then, inside the tap.
- Tapping the field again after you close the keyboard reopens it.

What the keyboard types is committed as text, and word suggestions arrive as IME compositions.
On-screen keyboards send Backspace, Delete and Enter as `input` events only, not as key presses.
The engine turns those back into key presses:
- `deleteContentBackward` becomes Backspace.
- `deleteContentForward` becomes Delete.
- `insertLineBreak` and `insertParagraph` become Enter.

So text fields and `Input.keyPresses` see these keys as they would from a real keyboard.

**Testing.**
- `swift test --filter "WebTouchTrackerTests|PlatformTraitsTests|WebInputMappingTests|TextTargetTests"` runs the
  mapping's unit tests natively.
- `Checks/WebInputSmoke/touch.mjs` drives the input harness in Chromium's phone emulation
  (`hasTouch`, `isMobile`), with several fingers through CDP's `Input.dispatchTouchEvent`.
  With `?text=1` it also checks the keyboard: focus during the tap, typing, Backspace and Enter.
- `Checks/WebInputSmoke/smoke.mjs` is the desktop mouse and keyboard check.
- `Checks/WebPlayerCheck/phone.mjs` starts an export (or `Scripts/web-player.sh`'s folder) as a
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
- Compression (gzip or brotli) makes the download much smaller; precompressed `.br` / `.gz` files
  work with hosts that serve them.
- To try an export without a web server of your own, use Run (above) or
  `Editor --build-game <project> --platform web --run`.
- `README.txt` in the export has the details.
