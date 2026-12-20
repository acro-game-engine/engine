// swift-tools-version: 6.0
import PackageDescription
import Foundation

// Metal is always used on Apple platforms. The Vulkan backend (Vulkan + GLFW) is
// always built on Linux/Windows, and on macOS it is built when the Vulkan SDK is
// installed (it then runs on top of MoltenVK — handy for testing the Vulkan path).
// Set ENGINE_DISABLE_VULKAN=1 to skip it on macOS.
// ENGINE_WASM=1: building for WebAssembly (swift build --swift-sdk <wasm sdk>). The manifest is
// evaluated on the host, so it can't see the target triple; this switch turns off what the WASI
// sysroot lacks (Vulkan/GLFW, system zlib). See docs/WebInternals.md.
let wasmBuild = ProcessInfo.processInfo.environment["ENGINE_WASM"] != nil

// ENGINE_HEADLESS=1: no Vulkan, GLFW or window system on any platform; the null graphics backend
// (Sources/EngineBackends/Backends/Null) is then the default. Dedicated server builds use it
// (docs/Server.md): the executable needs no libvulkan, libglfw or X11 on the machine that runs it.
let headlessBuild = ProcessInfo.processInfo.environment["ENGINE_HEADLESS"].map { $0 != "0" && !$0.isEmpty } ?? false

// ENGINE_ANDROID=1: building for Android (swift build --swift-sdk aarch64-unknown-linux-android28).
// Like ENGINE_WASM, the manifest runs on the host and can't see the target. Vulkan comes from the
// NDK (no pkg-config, no GLFW: AndroidWindow over NativeActivity instead), zlib from the NDK, and
// the server-only packages (PostgreSQL, bots) are left out. See docs/Android.md.
let androidBuild = ProcessInfo.processInfo.environment["ENGINE_ANDROID"].map { $0 != "0" && !$0.isEmpty } ?? false

// ENGINE_WINDOWS=1: cross-compiling for Windows on macOS (swift build --swift-sdk
// x86_64-unknown-windows-msvc, see docs/WindowsCross.md). The manifest runs on the host, so
// `#if os(Windows)` is false there; this switch picks the Windows layout instead (module maps
// under Windows/, engine DLLs). Building on Windows sets it implicitly.
#if os(Windows)
let windowsBuild = true
#else
let windowsBuild = ProcessInfo.processInfo.environment["ENGINE_WINDOWS"].map { $0 != "0" && !$0.isEmpty } ?? false
#endif
// The host's path separator, for the header and library folders below.
#if os(Windows)
let hostPathSeparator = "\\"
#else
let hostPathSeparator = "/"
#endif

#if os(macOS)
let vulkanEnabled: Bool = {
    if wasmBuild || headlessBuild { return false }
    if androidBuild || windowsBuild { return true }
    if ProcessInfo.processInfo.environment["ENGINE_DISABLE_VULKAN"] != nil { return false }
    let prefixes = ["/opt/homebrew", "/usr/local"]
    let sdk = ProcessInfo.processInfo.environment["VULKAN_SDK"].map { [$0] } ?? []
    return (prefixes + sdk).contains { FileManager.default.fileExists(atPath: "\($0)/include/vulkan/vulkan.h") }
}()
#else
let vulkanEnabled = !headlessBuild
#endif

// The engine is split into modules so release builds (whole-module optimization, which runs
// one module's optimizer on one core) can compile independent parts in parallel. `Engine` is
// the module everyone imports: it re-exports the rest (Sources/Engine/Exports.swift). Bottom
// up: EngineCore (math, input, logging, resources) → EngineScene (ECS, jobs, persistence) and
// EngineGraphics (the device API) → EngineBackends (Metal/Vulkan, windows), EngineText,
// EnginePhysics, EngineAudio, EngineGameplay (items, quests, social, NPCs...) → EngineAssets (database, importers, prefab component data),
// EngineNet, EngineUI → EngineRendering, and beside it EngineMeshBuild (the Mesh Builder's
// algorithms and the importers that run them) → EngineViewport → EngineKit (editor tools,
// gameplay systems, LiveOps) and EngineGameUI (HUD, settings, UI Builder views) → Engine (the
// Engine class, packaging, game modules, servers).
var backendDependencies: [Target.Dependency] = []
var engineSwiftSettings: [SwiftSetting] = []
var vulkanTargets: [Target] = []
// The platforms the Vulkan backend (and GLFW windows) exist on. iOS uses Metal and UIKitWindow
// (docs/iOS.md).
let vulkanPlatforms: [Platform] = [.macOS, .linux, .windows]

if vulkanEnabled && androidBuild {
    // The NDK's libvulkan.so and headers; CVulkan's shim defines VK_USE_PLATFORM_ANDROID_KHR.
    // CAndroid: the NativeActivity entry point and the NDK's android/log/sensor headers.
    vulkanTargets = [.systemLibrary(name: "CVulkan"),
                     .target(name: "CAndroid", linkerSettings: [.linkedLibrary("android"), .linkedLibrary("log"), .linkedLibrary("dispatch")])]
    backendDependencies += ["CVulkan", "CAndroid"]
    engineSwiftSettings.append(.define("ENGINE_VULKAN"))
    // Foundation on Android doesn't re-export the C library (Glibc does on Linux): every engine
    // file gets `import Android` (sinf, signal, ...) implicitly. EngineCore re-exports it to games.
    engineSwiftSettings.append(.unsafeFlags(["-Xfrontend", "-import-module", "-Xfrontend", "Android"]))
} else if vulkanEnabled && windowsBuild {
    // No pkg-config on Windows. Separate module maps (under Windows/) link vulkan-1 and
    // glfw3; header and library locations come from VULKAN_SDK / GLFW_DIR (see below).
    vulkanTargets = [
        .systemLibrary(name: "CVulkan", path: "Windows/CVulkan"),
        .systemLibrary(name: "CGLFW", path: "Windows/CGLFW"),
    ]
    backendDependencies += [.target(name: "CVulkan", condition: .when(platforms: vulkanPlatforms)),
                            .target(name: "CGLFW", condition: .when(platforms: vulkanPlatforms))]
    engineSwiftSettings.append(.define("ENGINE_VULKAN", .when(platforms: vulkanPlatforms)))
} else if vulkanEnabled {
    vulkanTargets = [
        .systemLibrary(
            name: "CVulkan",
            pkgConfig: "vulkan",
            providers: [.brew(["vulkan-loader", "vulkan-headers", "molten-vk"]), .apt(["libvulkan-dev"])]
        ),
        .systemLibrary(
            name: "CGLFW",
            pkgConfig: "glfw3",
            providers: [.brew(["glfw"]), .apt(["libglfw3-dev"])]
        ),
    ]
    // Not on iOS: the manifest is evaluated on the macOS host, so `#if os(macOS)` above is true
    // for an iOS build too; platform conditions keep Vulkan and GLFW to the desktop platforms.
    backendDependencies += [.target(name: "CVulkan", condition: .when(platforms: vulkanPlatforms)),
                            .target(name: "CGLFW", condition: .when(platforms: vulkanPlatforms))]
    engineSwiftSettings.append(.define("ENGINE_VULKAN", .when(platforms: vulkanPlatforms)))
}

// Windows: point the compiler and linker at the Vulkan SDK ($VULKAN_SDK\Include, \Lib), GLFW
// ($GLFW_DIR\include, \lib) and zlib ($ZLIB_DIR\include, \lib). These use unsafeFlags, so on
// Windows this package can only be built as a root package or used by path (`.package(path:)`,
// as the editor and samples do in local development), not as a versioned (URL) dependency.
// Without the env vars, set CPATH / LIB yourself or pass -Xcc -I... -Xlinker /LIBPATH:... on
// the command line.
var windowsLinkerSettings: [LinkerSetting] = []
if windowsBuild {
    let env = ProcessInfo.processInfo.environment
    var cFlags: [String] = []
    var libFlags: [String] = []
    var dirs: [String] = env["ZLIB_DIR"].map { [$0] } ?? []
    if vulkanEnabled, let sdk = env["VULKAN_SDK"] {
        cFlags += ["-Xcc", "-I\(sdk)\(hostPathSeparator)Include"]
        libFlags += ["-L\(sdk)\(hostPathSeparator)Lib"]
    }
    if vulkanEnabled, let glfw = env["GLFW_DIR"] { dirs.append(glfw) }
    for dir in dirs {
        cFlags += ["-Xcc", "-I\(dir)\(hostPathSeparator)include"]
        libFlags += ["-L\(dir)\(hostPathSeparator)lib"]
    }
    if !cFlags.isEmpty { engineSwiftSettings.append(.unsafeFlags(cFlags)) }
    if !libFlags.isEmpty { windowsLinkerSettings = [.unsafeFlags(libFlags)] }
}

// zlib for the PNG writer (Image.swift). Ships with macOS and virtually every Linux distro;
// on Windows it comes from vcpkg or similar (see ZLIB_DIR above).
let zlibTarget: Target = windowsBuild
    ? .systemLibrary(name: "CZlib", path: "Windows/CZlib")
    : .systemLibrary(name: "CZlib", pkgConfig: "zlib", providers: [.apt(["zlib1g-dev"]), .brew(["zlib"])])

// No zlib in the WASI sysroot: WebAssembly builds compile a vendored copy (Sources/CZlibWasm) as
// the same `CZlib` module.
// Android: the NDK's libz, without pkg-config (which would find the host's).
let zlibModule: Target = wasmBuild
    ? .target(name: "CZlib", path: "Sources/CZlibWasm", exclude: ["LICENSE", "README.md"])
    : androidBuild ? .systemLibrary(name: "CZlib") : zlibTarget
let zlibDependency: [Target.Dependency] = ["CZlib"]
// astc-encoder uses std::mutex and std::condition_variable, which single-threaded WASI's libc++
// lacks. WebAssembly builds force-include no-op stand-ins (wasi/wasi_threads_shim.h) instead of
// changing the vendored sources.
let textureCodecDependency: [Target.Dependency] = ["CTextureCodec"]
let textureCodecWasmFlags: [CXXSetting] = wasmBuild
    ? [.headerSearchPath("wasi"), .unsafeFlags(["-include", "wasi_threads_shim.h"])]
    : []

// WebAssembly: `import Foundation` links all of Foundation, FoundationInternationalization and ICU
// (~35 MB of data) even when nothing from them is used, so the runtime modules import
// WASIFoundation there instead (FoundationEssentials plus the few Foundation-only APIs the engine
// uses). See docs/WebInternals.md, "Size". EngineCore has no resources there, so SwiftPM generates
// no resource accessor (`Bundle.module`) that would import Foundation. So that a stray import costs nothing:
// - Foundation isn't autolinked by the modules on top of EngineCore (its swiftmodule records
//   Foundation as a library to link). Code that really used Foundation would fail to link.
// - MemberImportVisibility keeps Foundation's extension members (`String(format:)`,
//   `.whitespaces`), loaded as EngineCore's dependency, out of files that import WASIFoundation.
let wasiFoundationTargets: [Target] = wasmBuild ? [.target(name: "WASIFoundation")] : []
let wasiFoundationDependency: [Target.Dependency] = wasmBuild ? ["WASIFoundation"] : []
// A product too, for games' and samples' WebAssembly builds, whose modules import it the same way.
let wasiFoundationProducts: [Product] = wasmBuild ? [.library(name: "WASIFoundation", targets: ["WASIFoundation"])] : []
// They're also compiled with WebAssembly SIMD (`-msimd128`, which Swift's code generation takes
// from the Clang options): `SIMD3<Float>` / `SIMD4<Float>` math (Vec3, Quat, Mat4: physics,
// animation, culling) becomes f32x4 instructions instead of one lane at a time. Every browser
// with WebGPU has SIMD128 (Chrome 91, Firefox 89, Safari 16.4), and its float operations round
// like the scalar ones, so results don't change. See docs/WebInternals.md, "Performance".
let wasmFoundationSettings: [SwiftSetting] = wasmBuild
    ? [.enableUpcomingFeature("MemberImportVisibility"),
       .unsafeFlags(["Foundation", "FoundationInternationalization", "_FoundationICU", "CoreFoundation"]
        .flatMap { ["-Xfrontend", "-disable-autolink-library", "-Xfrontend", $0] } + ["-Xcc", "-msimd128"])]
    : []
engineSwiftSettings += wasmFoundationSettings

// The block-compression encoders (CTextureCodec) are optimized in debug builds too: unoptimized,
// astc-encoder's SIMD wrappers are many times slower (an uncached debug cook of the sample game:
// 17 s instead of 2.8 s), and debug editors and tests encode. That needs unsafeFlags, which SwiftPM
// refuses in packages used as versioned dependencies, so they are only added when this package
// is not such a checkout. SwiftPM (.build/checkouts, or <--scratch-path>/checkouts) and Xcode
// (SourcePackages/checkouts) put dependencies in a folder named "checkouts". See README "Building".
let isDependencyCheckout = URL(fileURLWithPath: Context.packageDirectory).deletingLastPathComponent().lastPathComponent == "checkouts"
let textureCodecCFlags: [CSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-O2"], .when(configuration: .debug))]
let argon2CFlags: [CSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-O2"], .when(configuration: .debug))]
let textureCodecCXXFlags: [CXXSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-O2"], .when(configuration: .debug))]
    // Newer MSVC STLs (14.52+) refuse any clang older than 22 with error STL1000; the clang in
    // Swift's Windows toolchain lags behind, and the STL headers astc-encoder uses work with it.
    + [.define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows]))]

// Game modules (Sources/Engine/GameModule) resolve Engine's symbols against the host process
// when loaded, so hosts export them: executables do on macOS; on Linux they need
// --export-dynamic. unsafeFlags, so only in a checkout of this package (see above). Hosts in
// other packages (the editor, github.com/acro-game-engine/editor) add the same flag themselves.
let exportsSymbols: [LinkerSetting] = isDependencyCheckout ? [] : [.unsafeFlags(["-Xlinker", "--export-dynamic"], .when(platforms: [.linux]))]

// Engine DLLs on Windows. A DLL can't leave symbols undefined, so a game module imports the
// engine's symbols by name from the images that have them: that needs the engine compiled with
// its public symbols exported (dllexport) and its importers using dllimport. SwiftPM compiles
// library targets with -static on Windows, which does neither, except targets in a .dynamic
// product. And a PE image exports at most 65,535 symbols, fewer than the engine has (89,000 in
// a debug build, where -enable-testing exports internal ones too), so no one image can export
// it all. On Windows (`engineDLLs`) the engine is therefore one DLL per module:
// - Every module but Engine is a package of its own, Sources/<Module>/Package.swift (the same
//   file for all, see Scripts/sync-windows-packages.sh), with a .dynamic product: EngineCore.dll
//   ... EngineRendering.dll, each exporting its module's symbols. Their C libraries are packages
//   too: Sources/Package.swift (vendored) and Windows/Package.swift (system module maps). This
//   takes separate packages: SwiftPM links a same-package executable's targets statically
//   whatever their products, and a .dynamic product copies in the targets of its own package
//   it depends on, so products of one package can't share a module.
// - Engine stays here, in a .dynamic product. GameRunner (same package, so it links Engine
//   statically) exports its symbols and gets GameRunner.lib beside it; game modules link against
//   that and the modules' import libraries (EngineCore.lib ...), see GameModuleBuilder. Packages
//   that depend on this one (exported games, the editor) link Engine.dll; swift build writes one
//   here too, which GameRunner doesn't use.
// The per-module packages are local path dependencies, which SwiftPM refuses inside a package
// fetched by URL: on Windows this package works as the root package or as a path dependency
// (`.package(path: "../engine")`), not yet as a versioned one.
// `applyEngineDLLs` (at the end) rewrites the package for that. ACRO_ENGINE_DLLS=1 builds this
// layout on macOS and Linux too (dylibs, .so), to check it there.
let engineDLLs = windowsBuild ? !wasmBuild : ProcessInfo.processInfo.environment["ACRO_ENGINE_DLLS"].map { $0 != "0" && !$0.isEmpty } ?? false
let engineProductType: Product.Library.LibraryType? = engineDLLs ? .dynamic : nil

// The engine's modules, bottom up; the Engine product has all of them (only Engine with `engineDLLs`).
let engineModules = ["EngineCore", "EngineScene", "EngineGameplay", "EngineGraphics", "EngineBackends", "EngineText", "EnginePhysics", "EngineAudio",
                     "EngineAssets", "EngineMeshBuild", "EngineNet", "EngineUI", "EngineRendering", "EngineViewport", "EngineKit",
                     "EngineGameUI", "EngineSteam", "Engine"]
// On Windows each of these has its own package (Sources/<Module>/Package.swift, excluded from the
// targets here).
let engineModulePackages = Array(engineModules.dropLast())

// WebAssembly: JavaScriptKit bridges Swift to the browser (WebGPU, canvas, input, Web Audio,
// fetch). Only a dependency of ENGINE_WASM=1 builds.
let webPackages: [Package.Dependency] = wasmBuild
    ? [.package(url: "https://github.com/swiftwasm/JavaScriptKit.git", from: "0.63.0")]
    : []
// swift-crypto (Apache-2.0): ChaCha20-Poly1305, HKDF and HMAC for EngineNet's connect tokens and
// packet encryption (docs/Networking.md, "Encrypted, authenticated connections"). On Apple
// platforms it is a thin layer over CryptoKit; elsewhere (Linux, Windows) it compiles its
// vendored BoringSSL. Not in WebAssembly builds: its resource bundles' accessors import Foundation,
// which links ICU's data back in (+43 MB, see docs/WebInternals.md "Size"); browser clients connect to
// secure servers over wss:// instead (TLS, and the connect token).
let cryptoPackages: [Package.Dependency] = wasmBuild ? [] : [.package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"6.0.0")]
let cryptoDependencies: [Target.Dependency] = wasmBuild ? [] : [.product(name: "Crypto", package: "swift-crypto")]
// EngineDB: PostgreSQL persistence for dedicated servers (docs/Server.md "Database"), over
// PostgresNIO (vapor/postgres-nio, MIT; swift-nio, swift-nio-ssl, swift-log...). Only server-side
// targets link it (GameRunner, the DBChaos harness; exported servers through the EngineDB
// product), never Engine itself: not in WebAssembly builds (browsers never talk to the database),
// and not on Windows, where DedicatedServer doesn't run yet.
let databaseEnabled = !wasmBuild && !androidBuild && !windowsBuild
let databasePackages: [Package.Dependency] = databaseEnabled ? [
    .package(url: "https://github.com/vapor/postgres-nio.git", from: "1.21.0"),
    // Already in the graph through postgres-nio; named here for the account service's HTTP server.
    .package(url: "https://github.com/apple/swift-nio.git", from: "2.65.0"),
    .package(url: "https://github.com/apple/swift-nio-ssl.git", from: "2.27.0"),
] : []
let databaseDependencies: [Target.Dependency] = databaseEnabled ? ["EngineDB"] : []
let databaseProducts: [Product] = databaseEnabled ? [.library(name: "EngineDB", targets: ["EngineDB"]), .library(name: "AcroAuth", targets: ["AcroAuth"]),
                                                      .executable(name: "AcroLoginServer", targets: ["AcroLoginServer"])] : []
let databaseTargets: [Target] = databaseEnabled ? [
    .target(name: "EngineDB", dependencies: ["Engine", .product(name: "PostgresNIO", package: "postgres-nio"),
                                             // The GM endpoint's TLS front (docs/LiveOps.md).
                                             .product(name: "NIOCore", package: "swift-nio"), .product(name: "NIOPosix", package: "swift-nio"),
                                             .product(name: "NIOSSL", package: "swift-nio-ssl")]),
    // The kill -9 chaos harness for the database stores (Scripts/db-chaos.sh).
    .executableTarget(name: "DBChaos", dependencies: ["EngineDB", "Engine"]),
    .testTarget(name: "EngineDBTests", dependencies: ["EngineDB", "Engine"]),
    // The account service (docs/Accounts.md, ACRO_NEEDS 15): accounts, sessions, characters, bans,
    // realms and connect tokens over an HTTPS JSON API. A separate server process
    // (AcroLoginServer); never linked into the engine, game clients or web builds.
    // Argon2id password hashing: the reference implementation (P-H-C/phc-winner-argon2 20190702,
    // CC0 / Apache-2.0), vendored, portable C (ref.c, no SIMD), optimized in debug builds too.
    .target(name: "CArgon2", exclude: ["LICENSE"], cSettings: [.headerSearchPath("src")] + argon2CFlags),
    .target(name: "AcroAuth", dependencies: [
        "EngineDB", "Engine", "CArgon2",
        .product(name: "PostgresNIO", package: "postgres-nio"),
        .product(name: "NIOCore", package: "swift-nio"), .product(name: "NIOPosix", package: "swift-nio"),
        .product(name: "NIOHTTP1", package: "swift-nio"), .product(name: "NIOSSL", package: "swift-nio-ssl"),
    ] + cryptoDependencies),
    .executableTarget(name: "AcroLoginServer", dependencies: ["AcroAuth"]),
    .testTarget(name: "AcroAuthTests", dependencies: ["AcroAuth", "EngineDB", "Engine", .product(name: "PostgresNIO", package: "postgres-nio")]),
] : []
// Bot clients and load testing (docs/Server.md "Load testing", ACRO_NEEDS 34): AcroBotKit (headless
// network bots, the swarm, the load-test runner and its report, the server-side load-test world)
// and the AcroBots executable. POSIX only (processes, sockets, the dedicated server), like EngineDB.
let botsEnabled = databaseEnabled
let botProducts: [Product] = botsEnabled ? [.executable(name: "AcroBots", targets: ["AcroBots"])] : []
let botDependencies: [Target.Dependency] = botsEnabled ? ["AcroBotKit"] : []
let botTargets: [Target] = botsEnabled ? [
    .target(name: "AcroBotKit", dependencies: ["Engine", "EngineMCP"]),
    .executableTarget(name: "AcroBots", dependencies: ["AcroBotKit", "Engine"]),
    .testTarget(name: "AcroBotTests", dependencies: ["AcroBotKit", "Engine", "EngineMCP"]),
] : []
// CQuic: QUIC for the WebTransport server and native client (docs/Networking.md "WebTransport"),
// a small C layer over ngtcp2 + ngtcp2_crypto_ossl loaded at run time (vendored headers only), so
// nothing links them. Not in WebAssembly builds (browsers have WebTransport built in).
let quicTargets: [Target] = wasmBuild ? [] : [
    .target(name: "CQuic", exclude: ["vendor/ngtcp2/COPYING"], cSettings: [.headerSearchPath("vendor")],
            linkerSettings: [.linkedLibrary("dl", .when(platforms: [.linux]))])
]
let quicDependencies: [Target.Dependency] = wasmBuild ? [] : ["CQuic"]
let webDependencies: [Target.Dependency] = wasmBuild
    ? [.product(name: "JavaScriptKit", package: "JavaScriptKit")]
    : []

// Browser checks, built only with ENGINE_WASM=1. (The player with a sample game linked in,
// WebPlayer, is in github.com/acro-game-engine/samples.)
let webCheckTargets: [Target] = wasmBuild
    ? [// Browser check of CanvasWindow, input, gamepads and WebAudioDevice (see Checks/WebInputSmoke/main.swift).
       .executableTarget(name: "WebInputSmoke", dependencies: ["EngineBackends", "EngineAudio"] + webDependencies,
                         path: "Checks/WebInputSmoke", exclude: ["index.html", "smoke.mjs", "touch.mjs"], swiftSettings: wasmFoundationSettings),
       // Browser client of the NetZone transport check (see Checks/WebNetClient/main.swift).
       .executableTarget(name: "WebNetClient", dependencies: ["NetZoneKit", "EngineNet"] + webDependencies,
                         path: "Checks/WebNetClient", exclude: ["index.html", "check.mjs", "game-check.mjs"], swiftSettings: wasmFoundationSettings),
       // WebGPU backend smoke test: renders frames in a browser (see Checks/WebGPUSmoke/main.swift).
       .executableTarget(name: "WebGPUSmoke", dependencies: ["EngineRendering", "EngineMeshBuild", "EngineUI", "EngineBackends"] + webDependencies,
                         path: "Checks/WebGPUSmoke", exclude: ["web"], swiftSettings: wasmFoundationSettings)]
    : []
// iOS smoke test: a scene with UI, touches and the safe area, started with Engine.runApp (see
// Checks/IOSSmoke/main.swift, Scripts/ios-sim-smoke.sh, docs/iOS.md). ENGINE_IOS_SMOKE=1 adds it.
let iosSmokeTargets: [Target] = ProcessInfo.processInfo.environment["ENGINE_IOS_SMOKE"] != nil
    ? [.executableTarget(name: "IOSSmoke", dependencies: ["Engine"], path: "Checks/IOSSmoke")]
    : []
// Android smoke test: a scene with UI, touches and device motion in a NativeActivity, built as
// libmain.so (see Checks/AndroidSmoke/AndroidSmoke.swift, Scripts/android-emulator-smoke.sh).
let androidProducts: [Product] = androidBuild ? [.library(name: "AndroidSmoke", type: .dynamic, targets: ["AndroidSmoke"])] : []
let androidSmokeTargets: [Target] = androidBuild
    ? [.target(name: "AndroidSmoke", dependencies: ["Engine"], path: "Checks/AndroidSmoke")]
    : []
// Codec, PNG/zlib and layout checks whose output must match between a native and a wasm32 build
// (see Checks/WasmPortabilityCheck/main.swift). ENGINE_WASM_CHECK=1 adds it to a native build.
// The NetZone tool (native only: sockets). Its zone logic is NetZoneKit, which the browser client shares.
let netZoneTargets: [Target] = wasmBuild ? [] : [.executableTarget(name: "NetZone", dependencies: ["NetZoneKit", "EngineNet", "EngineScene", "EngineCore"], linkerSettings: windowsLinkerSettings)]
let wasmCheckTargets: [Target] = wasmBuild || ProcessInfo.processInfo.environment["ENGINE_WASM_CHECK"] != nil
    ? [.executableTarget(name: "WasmPortabilityCheck", dependencies: ["Engine", "CZlib"], path: "Checks/WasmPortabilityCheck",
                         swiftSettings: wasmFoundationSettings)]
    : []

let package = Package(
    name: "Acro",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [
        .library(name: "Engine", type: engineProductType, targets: engineDLLs ? ["Engine"] : engineModules),
        .library(name: "EngineMCP", targets: ["EngineMCP"]),
        .executable(name: "GameRunner", targets: ["GameRunner"]),
    ] + databaseProducts + botProducts + wasiFoundationProducts + androidProducts,
    dependencies: webPackages + cryptoPackages + databasePackages,
    // `as [Target]`: without it Swift 6.0's type checker gives up on this expression.
    targets: vulkanTargets + databaseTargets + botTargets + webCheckTargets + iosSmokeTargets + androidSmokeTargets + wasmCheckTargets + netZoneTargets + wasiFoundationTargets + quicTargets + ([
        zlibModule,
        // Vendored stb_truetype (public domain): font parsing, kerning and SDF glyph rasterization.
        .target(name: "CStbTrueType"),
        // Vendored stb_image v2.30 (public domain): PNG/JPEG/TGA/HDR decoding from memory.
        .target(name: "CStbImage"),
        // Vendored audio: miniaudio (device output on Linux/Windows), stb_vorbis and dr_mp3
        // (decoders); public domain / MIT-0. See Sources/CAudio/LICENSES.md.
        .target(
            name: "CAudio",
            exclude: ["LICENSES.md"],
            linkerSettings: [.linkedLibrary("dl", .when(platforms: [.linux])), .linkedLibrary("pthread", .when(platforms: [.linux])),
                             .linkedLibrary("m", .when(platforms: [.linux]))]
        ),
        // Vendored texture block compression: bc7enc / bc7decomp (MIT or public domain), Convection
        // Texture Tools' BC6H kernels (MIT) and Arm's astc-encoder 5.7.0 library sources (Apache-2.0). See Sources/CTextureCodec/LICENSES.md.
        .target(
            name: "CTextureCodec",
            exclude: ["LICENSES.md", "vendor/bc7enc/LICENSE", "vendor/astcenc/LICENSE.txt", "vendor/cvtt/LICENSE.txt"],
            cSettings: textureCodecCFlags,
            // Only 4x4 blocks are used: smaller per-block working sets.
            cxxSettings: [.define("ASTCENC_BLOCK_MAX_TEXELS", to: "16")] + textureCodecCXXFlags + textureCodecWasmFlags
        ),
        // The C targets above have Windows copies in Sources/Package.swift and Windows/Package.swift,
        // and the engine modules below (but Engine) in Sources/<Module>/Package.swift, which is why
        // they exclude it (see "Engine DLLs on Windows"): keep those in step.
        // WebAssembly: no resource bundle (the web export copies Shaders/ and Fonts/ from here and the
        // page mounts them, `Bundle.engineResources`), so there is no generated `Bundle.module`
        // accessor either: it references Foundation's Bundle, which debug builds don't dead-strip.
        .target(name: "EngineCore", dependencies: zlibDependency + ["CStbImage"] + wasiFoundationDependency,
                exclude: wasmBuild ? ["Package.swift", "Shaders", "Fonts"] : ["Package.swift"],
                resources: wasmBuild ? [] : [.copy("Shaders"), .copy("Fonts")],
                swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        .target(name: "EngineScene", dependencies: ["EngineCore"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        // The gameplay systems (items, loot, quests, social, instances, NPCs, weather...). Only the
        // asset, network, UI and higher modules need them, so they compile alongside EnginePhysics,
        // EngineAudio and EngineText instead of making all of those wait.
        .target(name: "EngineGameplay", dependencies: ["EngineScene"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineGraphics", dependencies: ["EngineCore"] + textureCodecDependency, exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineBackends", dependencies: ["EngineGraphics"] + backendDependencies + webDependencies, exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // UI/Icons: Lucide icon paths (ISC), see its LICENSES.md.
        .target(name: "EngineText", dependencies: ["EngineScene", "EngineGraphics", "CStbTrueType"], exclude: ["Package.swift", "UI/Icons/LICENSES.md"],
                swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        .target(name: "EnginePhysics", dependencies: ["EngineScene", "EngineGraphics"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineAudio", dependencies: ["EngineScene", "CAudio"] + webDependencies, exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineAssets", dependencies: ["EnginePhysics", "EngineAudio", "EngineGameplay"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // The Mesh Builder's algorithms (sculpting, looks, AO, LOD, foliage...) and the importers
        // that run them. Nothing below Engine depends on it, so it compiles alongside EngineRendering.
        .target(name: "EngineMeshBuild", dependencies: ["EngineAssets", "EngineText"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // WebAssembly: the browser's WebSocket (JavaScriptKit) is the client transport.
        .target(name: "EngineNet", dependencies: ["EnginePhysics", "EngineGameplay"] + zlibDependency + webDependencies + cryptoDependencies + quicDependencies, exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineUI", dependencies: ["EngineText", "EngineBackends", "EnginePhysics", "EngineGameplay"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineRendering", dependencies: ["EngineAssets", "EngineText"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        // The parts of the game layer the `Engine` class doesn't need, split out of Engine so they
        // compile in parallel (EngineGameUI alongside EngineMeshBuild and EngineKit) instead of in
        // Engine's one long job: EngineViewport (the viewport tools' shared projection math, which
        // both use), EngineKit (editor viewport tools, gameplay systems, visual script nodes,
        // LiveOps, server helpers, debug overlays) and EngineGameUI (the game HUD, settings
        // screens, UI Builder views, dialogue widgets, the asset cooker).
        .target(name: "EngineViewport", dependencies: ["EngineRendering", "EngineUI"], exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings),
        .target(name: "EngineKit", dependencies: ["EngineViewport", "EngineRendering", "EngineMeshBuild", "EngineUI", "EngineNet", "EngineAudio", "EngineBackends"],
                exclude: ["Package.swift"], swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        .target(name: "EngineGameUI", dependencies: ["EngineViewport", "EngineRendering", "EngineUI", "EngineNet", "EngineAudio", "EngineBackends"],
                exclude: ["Package.swift"], swiftSettings: engineSwiftSettings, linkerSettings: windowsLinkerSettings),
        // Steam (Roadmap 7C): achievements and stats sync, cloud saves, rich presence, the overlay
        // and Steam Input over the Steamworks flat C API, loaded at run time (dlopen / LoadLibrary),
        // so nothing here links or needs the SDK. On Windows a DLL of its own like the other modules
        // (Sources/EngineSteam/Package.swift): Engine re-exports it, and the editor calls into it.
        .target(name: "EngineSteam", dependencies: ["EngineNet", "EngineAssets", "EngineGameplay", "EngineScene", "EngineCore"],
                exclude: ["Package.swift"], swiftSettings: engineSwiftSettings,
                linkerSettings: windowsLinkerSettings + [.linkedLibrary("dl", .when(platforms: [.linux]))]),
        // EngineMCP (Foundation only) lets any game host an MCP server (`EngineConfig.mcp`).
        .target(
            name: "Engine",
            dependencies: ["EngineRendering", "EngineMeshBuild", "EngineUI", "EngineNet", "EngineBackends", "EngineAudio", "EngineMCP",
                           "EngineViewport", "EngineKit", "EngineGameUI", "EngineSteam"] + backendDependencies + webDependencies,
            // WebAssembly: no processes, dynamic loading or Docker. Exporting and building or loading
            // game modules are editor-side; a web build links its game statically.
            exclude: wasmBuild ? ["Packaging/GameExporter.swift", "Packaging/GameExporterDocker.swift", "Packaging/GameServerExport.swift", "Packaging/GameExporterSteam.swift", "GameModule/GameModuleBuilder.swift",
                                  "GameModule/GameModuleFastBuild.swift", "GameModule/GameModuleLoader.swift"] : [],
            swiftSettings: engineSwiftSettings,
            linkerSettings: windowsLinkerSettings
        ),
        // A Model Context Protocol server (JSON-RPC, stdio and Streamable HTTP transports, JSON
        // Schemas from Codable types). Foundation only, so games can embed it too.
        // WebAssembly: no sockets, stdio relay or URLSession; only the protocol core is built.
        .target(name: "EngineMCP", dependencies: wasiFoundationDependency, exclude: wasmBuild ? ["MCPStdioRelay.swift", "Socket.swift", "MCPHTTPTransport.swift", "MCPStdioTransport.swift"] : []),
        // A shared zone for checking network transports end to end (UDP, WebSocket, IPv4 / IPv6):
        // `swift run NetZone check`, `NetZone server`, `NetZone client <url>`. See docs/Networking.md.
        .target(name: "NetZoneKit", dependencies: ["EngineNet"] + wasiFoundationDependency, swiftSettings: wasmFoundationSettings,
                linkerSettings: windowsLinkerSettings),
        // Runs a game module standalone: `swift run GameRunner <game target> [scene.json] --package <game package>`.
        .executableTarget(name: "GameRunner", dependencies: ["Engine"] + databaseDependencies + botDependencies, linkerSettings: windowsLinkerSettings + exportsSymbols),
        // The smallest game module, which CI loads into GameRunner (`GameRunner GameModuleCheck --check`).
        // A target, not a product, linked into a module by GameModuleBuilder like any game's.
        .target(name: "GameModuleCheck", dependencies: ["Engine"], path: "Tests/GameModuleCheck"),
        // ENGINE_VULKAN lets GPU tests (ComputeTests) run on the Vulkan backend too.
        .testTarget(name: "EngineTests", dependencies: ["Engine", "CZlib", "NetZoneKit"], resources: [.copy("Resources")],
                    swiftSettings: vulkanEnabled ? [.define("ENGINE_VULKAN")] : []),
        .testTarget(name: "EngineMCPTests", dependencies: ["EngineMCP"]),
    ] as [Target])
)

// Engine DLLs on Windows (see above): the engine modules but Engine, and their C libraries, come
// from packages of their own, so their targets go and dependencies on them become dependencies on
// those packages' products. A module's dependents get the products of everything below it too: a
// DLL or executable links only the import libraries of the products its targets name.
func applyEngineDLLs(to package: Package) {
    let cLibraryPackages = ["CZlib": "Windows", "CVulkan": "Windows", "CGLFW": "Windows", "CStbImage": "Sources",
                            "CStbTrueType": "Sources", "CAudio": "Sources", "CTextureCodec": "Sources", "CQuic": "Sources"]
    func named(_ dependency: Target.Dependency) -> (name: String, condition: TargetDependencyCondition?)? {
        switch dependency {
        case .targetItem(let name, let condition), .byNameItem(let name, let condition): return (name, condition)
        default: return nil
        }
    }
    var below: [String: Set<String>] = [:]
    for module in engineModulePackages {  // bottom up
        guard let target = package.targets.first(where: { $0.name == module }) else { fatalError("No \(module) target") }
        let direct = target.dependencies.compactMap { named($0)?.name }.filter { engineModulePackages.contains($0) }
        below[module] = direct.reduce(into: Set(direct)) { $0.formUnion(below[$1, default: []]) }
    }
    package.targets.removeAll { engineModulePackages.contains($0.name) || cLibraryPackages[$0.name] != nil }
    var usedPackages = Set<String>()
    for target in package.targets {
        var seen = Set<String>()
        target.dependencies = target.dependencies.flatMap { dependency -> [Target.Dependency] in
            guard let (name, condition) = named(dependency) else { return [dependency] }
            if engineModulePackages.contains(name) {
                let modules = ([name] + below[name, default: []].sorted()).filter { seen.insert($0).inserted }
                usedPackages.formUnion(modules)
                return modules.map { .product(name: $0, package: $0, condition: condition) }
            }
            if let owner = cLibraryPackages[name] {
                usedPackages.insert(owner)
                return seen.insert(name).inserted ? [.product(name: name, package: owner, condition: condition)] : []
            }
            return [dependency]
        }
    }
    package.dependencies += usedPackages.sorted().map { .package(path: $0 == "Windows" || $0 == "Sources" ? $0 : "Sources/\($0)") }
}
if engineDLLs { applyEngineDLLs(to: package) }
