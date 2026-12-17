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

<!-- Owned by the runtime lane: touch input in the browser, phone defaults, full screen and
     orientation, safe areas. -->

## Hosting

The export folder is static: any web server can host it.
- Serve `.wasm` files as `application/wasm`.
- WebGPU needs a secure context: HTTPS, or `localhost`. Over plain HTTP from another address the
  page falls back to WebGL 2.
- `README.txt` in the export has the details.
