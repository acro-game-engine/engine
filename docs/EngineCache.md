# The engine build cache

Exporting a game (`Editor --build-game`, the Export dialog, `game.build`, Play in Browser) links
the engine and the game into one executable (`GameExporter`, "Static linking"). Compiling the
engine in release takes minutes (four on an M-series MacBook Air for macOS, many more for Windows
or the web), so the exporter compiles it **once per engine and target on a machine**, into a cache
every project shares, and later exports compile only the game.

## How it works

Every export builds the same kind of generated package: the game's sources as a target, a
`main.swift` calling its entry point, the engine by path. The exporter builds it with
`swift build --scratch-path <entry>/scratch --build-system native` (web: `swift package
--scratch-path … --build-system native js`), where the entry is chosen by the key below. The
engine's modules in that scratch folder were built from the same sources with the same flags, so
SwiftPM finds them up to date and compiles only the game module and `main.swift`; each project's
targets have names of their own, so projects don't overwrite each other's. SwiftPM's own
up-to-date checks still run, so an entry is never linked stale.

**Why SwiftPM's native build system.** With the default one (swift-build, Swift 6.4) the
second project's build recompiled every Swift module of the engine (the C ones not), and so did
switching back: sharing a scratch folder saved nothing. The native build system keeps them; it's
what Windows exports on a Mac already use. Measured on an M-series MacBook Air (`-j 4`, macOS
arm64 release, the generated packages of two projects): swift-build 295 s, then 364 s for the
second project and again for each switch; native 235 s, then 8 s for the second project and 2 s
switching back.

Exports of two projects made from the samples' SampleGame (M-series MacBook Air, `ACRO_BUILD_JOBS=4`,
2026-12-19), the build step:

| Target | First project (builds the engine) | Second project | Before: every project's first export |
|---|---|---|---|
| macOS arm64 release | 238 s | 5.7 s (8 s in all) | 238 s |
| Windows x86_64 release (cross-compiled) | 260 s | 3.2 s (15 s in all) | 260 s |
| Web debug (Play in Browser) | 74 s | 2.2 s (3.4 s in all) | 64 s (without `-j 4`) |

After an edit to one file of the `Engine` module, the next export rebuilt `Engine` and the game
(30 s on macOS) and said "Engine: its sources changed since the cached build".

**Platforms.** macOS, Linux, Windows (also cross-compiled on a Mac) and the web (Play in Browser).
iOS and Android keep the player package's own `.build` and their default build system for now
(their exports say "Engine cache off for iOS (not cached yet)"); Docker builds keep their volume.

## Where

| Platform | Folder |
|---|---|
| macOS | `~/Library/Caches/Acro/engine/` |
| Linux | `$XDG_CACHE_HOME/acro/engine/` (default `~/.cache/acro/engine/`) |
| Windows | `%LOCALAPPDATA%\Acro\engine\` |

`ACRO_ENGINE_CACHE=<folder>` moves it; `ACRO_ENGINE_CACHE=off` turns it off. One export can skip
it with `Editor --build-game --no-engine-cache` or `game.build {engineCache: false}`
(`GameExportOptions.engineCache = false`): it then builds in the generated package's own `.build`
(`<game package>/.build/game-export<suffix>/<Target>/.build`), as before. Docker builds always use
their own volume. Deleting the folder is safe when no export is running.

```
<cache>/<platform>-<arch>-<configuration>[-<variant>]-<slot>/    e.g. macos-arm64-release-3f2a9c41d07be5aa
    key.json           the key it was last built for
    scratch/           SwiftPM's scratch folder: the engine's modules, each project's game and player
    Package.resolved   the dependency pins every project's export builds with
    ready              written when a build succeeded (its date: last used)
    lock               held while an export builds and copies its products out
```

## The key

An entry is for one combination of:

- the engine package's folder, its version (`EngineVersion.current` in its sources) and a SHA-256
  of its sources (`Sources/`, `Package.swift`, `Package.resolved`);
- the Swift toolchain (`swift --version` of the `swift` the build runs: Xcode's, or swiftly's for
  the web, Windows and Android) and the SDK (Xcode's macOS or iOS SDK version; the Swift SDK for
  WebAssembly, Windows or Android, named in the build flags; for Windows also the release in
  `~/.acro-wintools/swift-version`);
- the platform, architecture, configuration and variant (dedicated server, iOS Simulator or device);
- the build flags and the manifest switches as the build sees them (`ENGINE_WASM`, `ENGINE_WINDOWS`,
  `ENGINE_ANDROID`, `ENGINE_HEADLESS`, `ENGINE_DISABLE_VULKAN`, `ACRO_ENGINE_DLLS`, `VULKAN_SDK`,
  `GLFW_DIR`, `ZLIB_DIR`, ...).

An export uses an entry as **cached** only when its `key.json` is the export's key exactly.

The entry's folder is named after the key *without* the engine's sources and version (the
"slot": the engine's folder, the toolchain and the target). When the engine at a folder changes
(a checkout that was edited or pulled, an engine updated in place), the next export builds in the
same folder, **updating** it: SwiftPM rebuilds what changed and nothing else, as it did in a
project's `.build`. It can't be a fresh folder seeded from the old one: SwiftPM's build records
name the scratch folder's path, and a moved or copied one is rebuilt from scratch (tried: moving
an entry rebuilt every engine module). Another engine folder, toolchain or target is another
entry. Entries unused for 30 days are deleted when a new one is made.

## What the export says

The progress (the Export dialog's log, the console, `Editor --build-game`'s output) says which it
is, and what the build compiled:

```
Engine: cached (macOS arm64 release, Acro 1.32.0): compiling only GameTwo and the player (…/macos-arm64-release-…)
Compiled GameTwo, GameTwoPlayer (the engine was up to date)
```

```
Building engine (first time for Windows x86_64 release, Acro 1.32.0: minutes; later exports of any project reuse it from …)
```

`GameExportReport.engineCache` / `game.build`'s `engineCache` is `cached`, `building`, `updating`
or `off`; `GameExportReport.compiledModules` lists the modules compiled.

## Concurrency

An export holds its entry's `lock` from the build until it has copied the executable, bundles and
DLLs (web: the packaged module) out of it; another export of the same key waits ("Engine cache:
waiting for another export…"). SwiftPM also locks its scratch folder. Exports of different keys
build in parallel. A build that fails or is interrupted leaves the entry without `ready`; the next
export continues it.

## Next: prebuilt entries

A release could publish entries for common targets (macOS arm64 release, web release) that the
exporter downloads when the key matches. The scratch folder holds absolute paths (the engine's
folder, the toolchain's), so this needs the engine at a fixed place (the installed editor's copy)
and the exact toolchain the release was built with; the simpler next step is a prebuilt
library-and-modules layout (a SwiftPM binary target or `.artifactbundle` with the engine's
`.swiftmodule`s and a static library per platform) that the generated package depends on instead of
the engine's sources.
