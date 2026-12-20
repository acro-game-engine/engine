# Windows exports on a Mac

A Mac can build a game for Windows: the same folder a Windows machine exports, `<Name>.exe` with
its DLLs, without Windows. It's cross-compiled with swiftly's Swift toolchain and a Swift SDK for
Windows that a script assembles once.

```
<out>/<Name>/<Name>.exe                  the player: Engine and the game linked in (x86_64)
             <Name>.pack                 the cooked assets (BC textures)
             EngineCore.dll … EngineSteam.dll   the engine modules (one DLL each, see Package.swift "Engine DLLs on Windows")
             EngineCore_EngineCore.resources/   shaders and fonts
             swiftCore.dll, Foundation*.dll …   the Swift runtime
             vcruntime140.dll, msvcp140.dll …   the MSVC runtime (so no Visual C++ Redistributable is needed)
```

It needs Windows 10 or later (the Universal CRT ships with it) and a GPU driver with Vulkan (the
driver installs `vulkan-1.dll`). GLFW and zlib are linked statically into the engine DLLs.

## Setting up (once)

```sh
Scripts/windows-cross-setup.sh
```

It needs Homebrew and swiftly with the release the SDK is made from (`swiftly install 6.4.2`;
`SWIFT_VERSION=…` picks another). It installs `xwin`, `msitools` and `p7zip` with Homebrew, then
fills `~/.acro-wintools` (about 2 GB, plus the 2 GB installer it downloads; `ACRO_WINTOOLS` moves it):

| Folder | What | From |
|---|---|---|
| `Windows.platform/` | The Swift SDK for Windows: swiftmodules and import libraries | The official Windows installer of the same Swift release (download.swift.org), unpacked: the WiX bundle's shared container carved out, `windows.msi` and `rtl.amd64.msi` extracted with `msiextract` |
| `runtime/` | The Swift runtime DLLs and the MSVC runtime DLLs | `rtl.amd64.msi` |
| `msvc/` | Microsoft's MSVC CRT and Windows SDK, headers and libraries | `xwin` (Microsoft's packages; **running the script accepts Microsoft's license** for them) |
| `deps/vulkan` | Vulkan-Headers and an import library for `vulkan-1.dll` made from them (`llvm-dlltool`) | github.com/KhronosGroup/Vulkan-Headers |
| `deps/glfw` | GLFW's official static library for MSVC (`lib-vc2022/glfw3.lib`, /MD) | github.com/glfw/glfw releases |
| `deps/zlib` | zlib, compiled here as a static library | github.com/madler/zlib releases |
| `bundle/` | A Swift SDK artifact bundle tying them together, installed with `swift sdk install` as `acro-windows-x86_64` | |

Running it again is cheap: each part is skipped when it's there (delete a folder to redo it).

What the bundle has to fix, so you know why it looks the way it does:
- **The UCRT.** xwin takes Microsoft's newest Universal CRT (10.0.26624), which declares the math
  functions in `math.h` itself; Swift's prebuilt `CRT` module expects them in `corecrt_math.h`
  (module `corecrt.math`) and otherwise fails with "reference to declaration 'logf' broken by a
  context change". The script moves them back into `corecrt_math.h`, drops two headers it no
  longer has (`stdalign.h`, `stdnoreturn.h`) from the module map, and defines two macros MSVC's
  `threads.h` expects (`_UCRT_DISABLE_CLANG_WARNINGS`, `_UCRT_RESTORE_CLANG_WARNINGS`).
- **Header order.** The CRT and Windows SDK headers are added with `-idirafter`, after clang's own,
  as clang does on Windows: otherwise MSVC's `emmintrin.h` replaces clang's and vector code
  (BoringSSL in swift-crypto) doesn't compile.
- **The C runtime.** C and C++ are compiled with `-fms-runtime-lib=dll` (/MD), as the Swift runtime
  is; clang's default is the static one, which `lld-link` refuses to mix ("mismatch detected for
  'RuntimeLibrary'").
- **The module maps** for the CRT and the Windows headers (`ucrt`, `WinSDK`, `vcruntime`), which a
  Windows installer copies into Visual Studio's folders, are copied into `msvc/`.

## Exporting

In the editor: **Export**, platform **Windows (cross-compiled: .exe and DLLs)**; the architecture is
x86_64. From the command line:

```sh
Editor --build-game <project> --platform windows [--config release|debug]
```

which writes `<project>/Build/windows-x86_64/<Name>/` (zip that folder to ship it). The first build
compiles the whole engine for Windows (release: minutes, about 4.5 on an M-series MacBook Air with
`ACRO_BUILD_JOBS=4`) into the shared engine build cache (`~/Library/Caches/Acro/engine/windows-x86_64-release-<hash>/`,
[EngineCache.md](EngineCache.md)); every later export, of any project, compiles only the game and
links it against the cached engine DLLs (3 s for a second SampleGame-sized project). The cache key includes the swiftly toolchain's version,
the Swift release in `~/.acro-wintools/swift-version` and the `ENGINE_WINDOWS`, `VULKAN_SDK`,
`GLFW_DIR` and `ZLIB_DIR` settings, so re-running the setup script for another release starts a
new entry. The engine's own executables build the same way:

```sh
ENGINE_WINDOWS=1 VULKAN_SDK=~/.acro-wintools/deps/vulkan GLFW_DIR=~/.acro-wintools/deps/glfw \
ZLIB_DIR=~/.acro-wintools/deps/zlib \
~/.swiftly/bin/swift build --swift-sdk x86_64-unknown-windows-msvc --build-system native \
    -c release --scratch-path .build-windows --product GameRunner
```

- `ENGINE_WINDOWS=1` makes `Package.swift` (and the per-module packages) take the Windows layout:
  the manifest runs on the Mac, where `#if os(Windows)` is false, like `ENGINE_ANDROID` and
  `ENGINE_WASM`.
- `--build-system native`: SwiftPM's default build system (swift-build) looks for an installed
  Windows platform and stops with "unable to find platform for 'windows'".
- `GameExporter` does all of this itself (`WindowsCrossToolchain`, GameExporterWindows.swift), and
  says what's missing when the setup isn't done.

## Limits

- **x86_64 only.** Windows on arm64 runs x86_64 games emulated.
- **Not run here.** The build is checked on the Mac (it links, and every DLL it imports is either
  shipped beside it or part of Windows), not run: test the folder on a Windows machine or VM before
  shipping.
- **Game modules and hot reload** are editor features on Windows itself; an export links the game
  statically, so they don't apply.
- **Steam depots** for Windows can be uploaded from the exported folder as from a Windows build.
