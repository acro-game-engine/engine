// swift-tools-version: 6.0
// Windows only (or ENGINE_WINDOWS=1 on macOS): this folder's engine module as a package of its own, so that it builds into a
// DLL of its own (EngineCore.dll and so on). A PE image exports at most 65,535 symbols and the
// engine has more, so on Windows the root Package.swift uses these packages instead of declaring
// the modules itself (see its "Engine DLLs on Windows"). macOS, Linux and WebAssembly builds
// never read this file: there the root package builds the folder as a target, without this file.
//
// Every Sources/Engine*/Package.swift (all engine modules but Engine) is this same file; the module
// is the folder's name. Change one, then copy it over the others: Scripts/sync-windows-packages.sh.
import PackageDescription
import Foundation

let folder = URL(fileURLWithPath: Context.packageDirectory)
let module = folder.lastPathComponent
let env = ProcessInfo.processInfo.environment
// As in Package.swift: ENGINE_HEADLESS=1 leaves out Vulkan and GLFW.
let headless = env["ENGINE_HEADLESS"].map { $0 != "0" && !$0.isEmpty } ?? false

// The engine modules each one depends on, as in Package.swift. A module's package depends on all
// the modules below it, not only these: a DLL links only the import libraries of the packages its
// target names, and code calls into the modules further down directly.
let engineDependencies: [String: [String]] = [
    "EngineCore": [],
    "EngineScene": ["EngineCore"],
    "EngineGameplay": ["EngineScene"],
    "EngineGraphics": ["EngineCore"],
    "EngineBackends": ["EngineGraphics"],
    "EngineText": ["EngineScene", "EngineGraphics"],
    "EnginePhysics": ["EngineScene", "EngineGraphics"],
    "EngineAudio": ["EngineScene"],
    "EngineAssets": ["EnginePhysics", "EngineAudio", "EngineGameplay"],
    "EngineMeshBuild": ["EngineAssets", "EngineText"],
    "EngineNet": ["EnginePhysics", "EngineGameplay"],
    "EngineUI": ["EngineText", "EngineBackends", "EnginePhysics", "EngineGameplay"],
    "EngineRendering": ["EngineAssets", "EngineText"],
    "EngineViewport": ["EngineRendering", "EngineUI"],
    "EngineKit": ["EngineViewport", "EngineRendering", "EngineMeshBuild", "EngineUI", "EngineNet", "EngineAudio", "EngineBackends"],
    "EngineGameUI": ["EngineViewport", "EngineRendering", "EngineUI", "EngineNet", "EngineAudio", "EngineBackends"],
    "EngineSteam": ["EngineNet", "EngineAssets", "EngineGameplay", "EngineScene", "EngineCore"],
]
// The C libraries as (package, product): the vendored ones are in Sources/Package.swift, the
// system ones' module maps in Windows/Package.swift. Each is linked into the one DLL that uses it.
let cDependencies: [String: [(package: String, product: String)]] = [
    "EngineCore": [("Windows", "CZlib"), ("Sources", "CStbImage")],
    "EngineGraphics": [("Sources", "CTextureCodec")],
    "EngineBackends": headless ? [] : [("Windows", "CVulkan"), ("Windows", "CGLFW")],
    "EngineText": [("Sources", "CStbTrueType")],
    "EngineAudio": [("Sources", "CAudio")],
    "EngineNet": [("Windows", "CZlib"), ("Sources", "CQuic"), ("swift-crypto", "Crypto")],
]
let resources: [String: [Resource]] = ["EngineCore": [.copy("Shaders"), .copy("Fonts")]]
let excluded: [String: [String]] = ["EngineText": ["UI/Icons/LICENSES.md"]]

guard engineDependencies[module] != nil else { fatalError("\(folder.path) is not an engine module's folder") }
func below(_ name: String) -> Set<String> {
    engineDependencies[name, default: []].reduce(into: Set<String>()) { $0.insert($1); $0.formUnion(below($1)) }
}
let lower = below(module).sorted()
let cLibraries = cDependencies[module, default: []]
let cPackages: [Package.Dependency] = Set(cLibraries.map(\.package)).sorted().map { name in
    switch name {
    case "Sources": .package(path: "..")
    case "Windows": .package(path: "../../Windows")
    default: .package(url: "https://github.com/apple/swift-crypto.git", "3.0.0"..<"6.0.0")
    }
}

// `package` declarations are used across the engine's modules and by the root package's targets
// (Engine, GameRunner), so these modules are compiled with the root package's name. SwiftPM's
// -package-name is a package's identity: its folder's name, lowercased, made a C identifier.
// packageAccess: false keeps SwiftPM from passing this package's own.
let rootFolder = folder.deletingLastPathComponent().deletingLastPathComponent().lastPathComponent.lowercased()
let rootPackageName = String(rootFolder.unicodeScalars.enumerated().map { index, scalar -> Character in
    let letter = ("a"..."z").contains(scalar) || scalar == "_"
    let digit = ("0"..."9").contains(scalar)
    return letter || (digit && index > 0) ? Character(scalar) : "_"
})

// Header and library folders of Vulkan, GLFW and zlib, as in Package.swift (also when
// cross-compiling on macOS with ENGINE_WINDOWS=1, docs/WindowsCross.md).
#if os(Windows)
let sep = "\\"
#else
let sep = "/"
#endif
var cFlags: [String] = [], libFlags: [String] = []
var dirs = env["ZLIB_DIR"].map { [$0] } ?? []
if !headless, let sdk = env["VULKAN_SDK"] {
    cFlags += ["-Xcc", "-I\(sdk)\(sep)Include"]
    libFlags += ["-L\(sdk)\(sep)Lib"]
}
if !headless, let glfw = env["GLFW_DIR"] { dirs.append(glfw) }
for dir in dirs {
    cFlags += ["-Xcc", "-I\(dir)\(sep)include"]
    libFlags += ["-L\(dir)\(sep)lib"]
}

let package = Package(
    name: module,
    platforms: [.macOS(.v14)],  // as in Package.swift, for ACRO_ENGINE_DLLS=1 builds on macOS
    products: [.library(name: module, type: .dynamic, targets: [module])],
    dependencies: lower.map { .package(path: "../\($0)") } + cPackages,
    targets: [
        .target(
            name: module,
            dependencies: lower.map { .product(name: $0, package: $0) } + cLibraries.map { .product(name: $0.product, package: $0.package) },
            path: ".",
            exclude: ["Package.swift"] + excluded[module, default: []],
            resources: resources[module],
            packageAccess: false,
            // ENGINE_DLLS: code that differs when each module is a library of its own (AssetImporter.swift).
            swiftSettings: [.unsafeFlags(["-package-name", rootPackageName] + cFlags), .define("ENGINE_DLLS")] + (headless ? [] : [.define("ENGINE_VULKAN")]),
            linkerSettings: libFlags.isEmpty ? [] : [.unsafeFlags(libFlags)]
        ),
    ]
)
