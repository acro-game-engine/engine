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
minutes (more than ten for Debug on a laptop). Later exports rebuild only what changed.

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

<!-- Owned by the runtime lane: touch input in the browser, phone defaults, full screen and
     orientation, safe areas. -->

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
