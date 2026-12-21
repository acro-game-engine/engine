<p align="center"><img src="docs/images/banner.png" alt="Acro: 2D and 3D game engine and editor, written in Swift" width="100%"></p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MPL--2.0-blue" alt="License: MPL 2.0"></a>
  <img src="https://img.shields.io/badge/Swift-6-orange" alt="Swift 6">
  <img src="https://img.shields.io/badge/platforms-macOS%20%7C%20Linux%20%7C%20Windows-lightgrey" alt="Platforms: macOS, Linux, Windows">
  <a href="https://acro-game-engine.github.io/engine/documentation/engine/"><img src="https://img.shields.io/badge/docs-API%20reference-informational" alt="Documentation"></a>
</p>

Acro is a cross-platform 2D and 3D game engine written in Swift. It renders with Metal on macOS and Vulkan on Linux and Windows. You write games in plain Swift as a package that depends on this one, and run them standalone, in the editor, or as dedicated servers.

This repository is the engine: the `Engine` library, `EngineMCP`, the `GameRunner` host, networking and server tools, and their tests. Its sibling repositories are:

- [acro-game-engine/editor](https://github.com/acro-game-engine/editor): the Acro editor, its builder tools and MCP tools, and the editor's release archives.
- [acro-game-engine/samples](https://github.com/acro-game-engine/samples): the Demo (feature and rendering scenes), SampleGame and its project, Orbfall, and the web, iOS and Android players.

Both depend on this package, by path (`../engine`, in a checkout beside them) or by URL.

**Documentation:** the [Acro documentation](https://acro-game-engine.github.io/engine/documentation/engine/) has the getting-started guide, articles, and the full Engine API reference.

![The Acro editor with the sample project open](docs/images/editor.png)

## Contents

- [Features](#features)
- [Quick start](#quick-start)
- [Make a game](#make-a-game)
- [Building](#building)
- [Project layout](#project-layout)
- [Documentation](#documentation)
- [AI usage](#ai-usage)
- [License](#license)

## Features

- **Rendering:** a backend-neutral graphics API with Metal and Vulkan backends, physically based materials, directional and local lights, shadows, environment lighting, decals, reflections, HDR post-processing, and spatial and temporal upscaling.
- **Scene and gameplay:** an entity-component system, transform hierarchies, staged systems, undoable scene changes, animation, GPU particles, 3D and 2D physics, input actions, gamepads, and audio.
- **Assets:** glTF 2.0 / GLB and OBJ import, textures, materials, procedural textures, mesh arrays, prefabs and variants, asset tracking, file watching, and a Library cache.
- **Editor support:** the asset formats, importers and editor tools the [editor](https://github.com/acro-game-engine/editor) and its builders are built on.
- **AI control:** an MCP server any game can host (`EngineConfig.mcp`), and headless playtesting for agents.
- **Runtime and tools:** dynamically loaded Swift game modules, a standalone game runner, settings and save games, networking, CPU profiling, debug overlays, and project cooking and export.

## Quick start

Prebuilt editor builds are on the [editor's Releases](https://github.com/acro-game-engine/editor/releases) page. To work on the engine itself, clone this repository and build it with Swift Package Manager. Use release builds (`-c release`) unless you are debugging; debug builds are much slower per frame.

**macOS** (Metal):

```sh
swift build -c release
swift test
```

**Linux** (Vulkan), on Debian or Ubuntu:

```sh
sudo apt install libvulkan-dev libglfw3-dev zlib1g-dev pkg-config glslc
swift build -c release
```

**Windows** (Vulkan): see [Building on Windows](#windows).

To see the engine run, clone [samples](https://github.com/acro-game-engine/samples) beside this repository and run its Demo (`swift run -c release Demo --list`); for the editor, clone [editor](https://github.com/acro-game-engine/editor) the same way.

## Make a game

A game is a type that conforms to `Game`. The engine calls `setup` once, `update` every frame, and `render` to record the screen pass. Use `renderOffscreen` for work such as shadow maps.

```swift
import Engine

@MainActor
final class MyGame: Game {
    func setup(engine: Engine) throws {
        // Create game resources.
    }

    func update(engine: Engine, dt: Float) {
        // Advance the game by dt seconds.
    }

    func render(engine: Engine, pass: RenderPass) {
        // Record rendering for this frame.
    }
}

@main
enum Main {
    static func main() {
        Engine(config: EngineConfig(title: "My Game")).run(MyGame())
    }
}
```

Games live in packages of their own that depend on this one:

```swift
// Package.swift
dependencies: [
    .package(url: "https://github.com/acro-game-engine/engine", branch: "main"),
    // or, with a clone beside your package: .package(path: "../engine"),
],
targets: [
    .target(name: "MyGame", dependencies: [.product(name: "Engine", package: "engine")]),
]
```

For a larger example with custom components and systems, see SampleGame in [acro-game-engine/samples](https://github.com/acro-game-engine/samples). The quickest way to add behavior is a `Script`: a component with an `update(_ context:)` that runs every frame. Scripts need no registration: before each build the editor and `GameRunner` scan the game target for `Script` types and regenerate `ScriptRegistry.generated.swift`, a second entry point that registers them (skipping any the hand-written entry point registers with `game.script`). The hand-written `@_cdecl("acro_module_v1")` entry point is only needed for plain components, systems, a `Game` and reload hooks, so a game can be just script files; new projects start with one (see [docs/Scripting.md](docs/Scripting.md#scripts-without-registration)). The editor's **New Script** writes one, and when a build fails the Script Editor lists each error with its file and line and can jump to it. While you type, the Script Editor also type-checks the game target with your unsaved text (a fraction of a second after you stop typing, without building or reloading) and marks errors and warnings on their lines; this needs one build of the game first, and isn't available on Windows yet. Run it in the editor or on its own:

```sh
# in the game's package
swift run GameRunner MyGame [scene.json]
```

The editor and `GameRunner` build and load game modules dynamically. While you edit, the editor can watch the source and reload game code without closing the open scene. Game code is compiled with direct `swiftc` calls against the host's own compiled engine modules, so a new project's first build doesn't compile the engine again: a development build uses the modules beside its executable, and the release archives carry a copy in an `EngineModules` folder (`Acro Editor.app/Contents/Resources/EngineModules` on macOS, beside `Editor` on Linux and Windows), so an installed editor needs only a Swift toolchain, no engine checkout and no `ACRO_ENGINE`. Binary modules only load with the compiler and SDK that built them, so the archives also carry the source of those modules (`EngineSource`) and `modules.json` records the SDK and each module's exact compile settings, captured from the release build: when the local `swiftc` or SDK differs, the editor rebuilds the modules once in the background at launch (`-emit-module` only, a few minutes) into `~/Library/Caches/Acro/engine-modules/<key>` (Linux: `~/.cache/acro/engine-modules`), see `GameModuleRebuild.swift`. This covers a game target and library targets in the game's own package, with their Swift and linker settings; a game that uses other packages' products, resources or C targets is built with `swift build`, which needs the engine's source (`ACRO_ENGINE`, or the engine's release fetched by URL). See the notes at the top of `Sources/Engine/GameModule/GameModuleFastBuild.swift`, `GameModuleHost.swift` and `GameModuleRebuild.swift`. Cooking and exporting a project for distribution is in the editor (`Editor --build-game`); the packaging code it runs is in this repository (`Sources/Engine/Packaging`). Exports compile the engine once per engine version, toolchain and target into a cache every project shares, then only the game ([docs/EngineCache.md](docs/EngineCache.md)). On Linux, when the engine is a URL dependency SwiftPM drops its unsafe flags, so run `GameRunner` with `-Xlinker --export-dynamic` for game modules to load.

## Builder tools

The editor's builders (Mesh, VFX, Terrain, Character, UI, Visual Script and more) make game content as JSON assets under a project's `Assets/`. Their file formats, importers and runtime components are in this repository; the builder tabs and their documentation are in [acro-game-engine/editor](https://github.com/acro-game-engine/editor).

## Building

Build every target with:

```sh
swift build -c release
```

### macOS

Metal works out of the box. The Vulkan backend is also built when the Vulkan headers are installed:

```sh
brew install vulkan-loader vulkan-headers molten-vk glfw shaderc pkgconf
swift build -c release
```

Set `ENGINE_DISABLE_VULKAN=1` to build without Vulkan.

### Linux

Install the Vulkan, GLFW, zlib, and pkg-config development packages. On Debian or Ubuntu:

```sh
sudo apt install libvulkan-dev libglfw3-dev zlib1g-dev pkg-config glslc
```

### Windows

A Mac can also cross-compile Windows games (an `.exe` with its DLLs): see [docs/WindowsCross.md](docs/WindowsCross.md).

Windows builds need Swift for Windows, the LunarG Vulkan SDK, GLFW, and zlib. Set `VULKAN_SDK`, `GLFW_DIR`, and `ZLIB_DIR` to their install locations before building; the package uses the headers and libraries under those folders.

```bat
set GLFW_DIR=C:\glfw-3.4.bin.WIN64
set ZLIB_DIR=C:\vcpkg\installed\x64-windows
swift build -c release
```

The engine links `zlib.lib`. vcpkg's zlib installs it as `z.lib` (1.3.2 to 1.3.x) or `libz.lib` (1.4 and later), so copy that file to `%ZLIB_DIR%\lib\zlib.lib` if it's missing.

On Windows each engine module is a DLL of its own (`EngineCore.dll`, `EngineScene.dll`, ...), because one Windows image can export at most 65,535 symbols and the engine has more. The executables load them from their own folder, and game modules link against their import libraries (`EngineCore.lib`, ...) next to the host's (`GameRunner.lib`). That is why `Sources/Engine*/Package.swift`, `Sources/Package.swift`, and `Windows/Package.swift` exist: on Windows each module is a package of its own. Other platforms ignore those files. See "Engine DLLs on Windows" in `Package.swift`. SwiftPM doesn't allow local path dependencies inside a package fetched by URL, so on Windows this package works as the root package or as a path dependency (`.package(path: "../engine")`), not yet as a versioned one.

### Using the engine as a package dependency

The package exports the `Engine` and `EngineMCP` libraries and the `GameRunner` executable (and on macOS and Linux `EngineDB`, `AcroAuth`, `AcroLoginServer` and `AcroBots`). Add `https://github.com/acro-game-engine/engine` (or `../engine` by path) with SwiftPM, then `import Engine` in a target that depends on `.product(name: "Engine", package: "engine")`. As a URL dependency the package leaves out its unsafe flags (debug-build optimization of the texture encoders, Linux `--export-dynamic` for `GameRunner`); on Windows it needs unsafe compiler and linker flags and local packages, which limits it to path dependencies there.

### Graphics backends and shaders

Game rendering goes through the `RenderDevice`, `RenderPass`, and `ComputePass` APIs, so the same game code runs on Metal and Vulkan without calling either native API. Choose a backend with `EngineConfig.backend`, the `--backend` flag, or the `ENGINE_BACKEND` environment variable. The default is Metal on macOS and Vulkan elsewhere.

Engine shaders are written in GLSL. The generated SPIR-V and Metal files are committed, so normal builds don't need shader tools. After editing GLSL, run `Scripts/compile-shaders.sh` to regenerate them; it needs `glslc` and SPIRV-Cross.

### Testing

There's no CI yet. Run the tests locally: `swift test` on a Mac, and `Scripts/linux-docker-ci.sh` (Docker; debug and release builds, and `swift test` with GPU tests on lavapipe) for Linux.
| Release | Publishes the GitHub Release of a version tag (source only) |

Rendering changes are checked with the demo scenes in [samples](https://github.com/acro-game-engine/samples) (`Scripts/render-scenes.sh` there), which renders every scene on each available backend and checks that they match.

## Project layout

| Path | Contents |
|---|---|
| `Sources/Engine/` | The `Engine` module games import: the `Engine` class, game modules, packaging, and editor tools; it re-exports the modules below |
| `Sources/EngineCore/` | Math, input, logging, and the engine's shaders and fonts |
| `Sources/EngineScene/` | Scene/ECS, jobs, and persistence |
| `Sources/EngineGameplay/` | Gameplay systems: abilities, attributes, targeting, items, loot, quests, social, instances, NPCs, weather |
| `Sources/EngineGraphics/`, `Sources/EngineBackends/` | The graphics device API, and the Metal and Vulkan backends and windows |
| `Sources/EngineAssets/` | Asset database, importers, and the component data prefabs hold |
| `Sources/EngineMeshBuild/` | The Mesh Builder's algorithms (shapes, sculpting, looks, foliage, LOD) and the importers that run them (mesh builds, terrain, grid maps, paths, characters, procedural textures) |
| `Sources/EngineRendering/` | Scene renderer, animation, particles, and sprites |
| `Sources/EngineViewport/` | The viewport tools' shared projection, ray and pointer math |
| `Sources/EngineKit/` | Editor viewport tools (picking, gizmos, outlines), gameplay systems, visual script nodes, LiveOps and server helpers, debug overlays |
| `Sources/EngineGameUI/` | The game HUD, settings screens, UI Builder views, dialogue widgets, and the asset cooker |
| `Sources/EnginePhysics/`, `Sources/EngineAudio/`, `Sources/EngineNet/`, `Sources/EngineUI/`, `Sources/EngineText/` | Physics (3D and 2D), audio, networking, UI widgets, and text |
| `Sources/GameRunner/` | Runs a game module standalone, as a client or as a dedicated server |
| `Sources/EngineDB/`, `Sources/AcroAuth/`, `Sources/AcroLoginServer/`, `Sources/AcroBotKit/`, `Sources/AcroBots/` | Server side: PostgreSQL persistence, the account service, bots and load testing |
| `Sources/NetZone/`, `Sources/NetZoneKit/` | Network transport check |
| `Sources/EngineMCP/` | MCP protocol implementation |
| `Sources/C*`, `Windows/` | Vendored C libraries and system module maps |
| `Web/`, `Checks/` | The browser player page, and the browser and device smoke checks |
| `Scripts/` | Shader, CI, server and release tools |
| `docs/` | Networking, server, gameplay, playtesting and scripting documentation |
| `Sources/Engine/Engine.docc/` | DocC catalog: the API reference's landing page and articles |
| `Tests/` | Engine, MCP, database, account and bot test suites, and a minimal game module (`Tests/GameModuleCheck`) |

## Documentation

The main documentation is the **[Acro documentation site](https://acro-game-engine.github.io/engine/documentation/engine/)**: a getting-started guide, articles on entities and systems, and the full Engine API reference. It's built with DocC from `Sources/Engine/Engine.docc/` and published from `main`; build it locally with `Scripts/build-docs.sh`.

Other guides in this repository:

- [Updating the editor](docs/Updating.md)
- [Playtesting with an agent](docs/Playtesting.md)
- [Networking design and implementation](docs/Networking.md)
- [Accounts, login and character select](docs/Accounts.md)
- [Gameplay systems: stats, modifiers, resource pools, abilities and auras](docs/Gameplay.md)
- [Scripting options and measurements](docs/Scripting.md)
- [Engine roadmap](Roadmap.md)
- [Builder roadmap](Tools.md)
- Builder tools and the editor's MCP tools: in [acro-game-engine/editor](https://github.com/acro-game-engine/editor) (`docs/Builders.md`, `docs/MCPTools.md`)
- [Contributing](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)
- [Security policy](SECURITY.md)

Useful commands:

```sh
swift run GameRunner --help
swift test
Scripts/linux-docker-ci.sh
```

## AI usage

AI tools were used to help with parts of Acro's development: see [ai-usage.md](ai-usage.md).

## License

Acro is licensed under the [Mozilla Public License 2.0](LICENSE). You can use it in games and other projects under any license, including closed-source and commercial ones. If you distribute changes to Acro's own source files, those files must stay under the MPL and their source must be made available.

Bundled third-party code, fonts, icons, models and sounds keep their own licenses, listed next to them (for example `Sources/CTextureCodec/LICENSES.md` and `Sources/EngineCore/Fonts/Inter-LICENSE.txt`).

The Acro name, logo and app icon are trademarks of the Acro Team and are not covered by the MPL. Using them to refer to Acro, including "Made with Acro" credits, is welcome; see the [trademark policy](https://github.com/acro-game-engine/branding/blob/main/TRADEMARKS.md). The official logo files are in [acro-game-engine/branding](https://github.com/acro-game-engine/branding).
