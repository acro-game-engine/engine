// swift-tools-version: 6.0
// Windows only: the vendored C libraries of the engine modules, for the per-module packages in
// Sources/Engine*/Package.swift (see the root Package.swift, "Engine DLLs on Windows"). Each
// library is linked into the one engine DLL that uses it. Elsewhere the root package declares
// these targets itself and never reads this file; keep their settings in step with it.
import PackageDescription

// The block-compression encoders are optimized in debug builds too (see Package.swift).
let optimizeInDebug: [CSetting] = [.unsafeFlags(["-O2"], .when(configuration: .debug))]

let package = Package(
    name: "AcroCLibraries",
    platforms: [.macOS(.v14)],
    products: ["CStbImage", "CStbTrueType", "CAudio", "CTextureCodec", "CQuic"].map { .library(name: $0, targets: [$0]) },
    targets: [
        .target(name: "CStbTrueType", path: "CStbTrueType"),
        .target(name: "CStbImage", path: "CStbImage"),
        .target(name: "CAudio", path: "CAudio", exclude: ["LICENSES.md"]),
        .target(
            name: "CTextureCodec",
            path: "CTextureCodec",
            exclude: ["LICENSES.md", "vendor/bc7enc/LICENSE", "vendor/astcenc/LICENSE.txt", "vendor/cvtt/LICENSE.txt"],
            cSettings: optimizeInDebug,
            cxxSettings: [.define("ASTCENC_BLOCK_MAX_TEXELS", to: "16"), .unsafeFlags(["-O2"], .when(configuration: .debug)),
                          // Newer MSVC STLs refuse the clang in Swift's toolchain (see Package.swift).
                          .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH")]
        ),
        .target(name: "CQuic", path: "CQuic", exclude: ["vendor/ngtcp2/COPYING"], cSettings: [.headerSearchPath("vendor")]),
    ]
)
