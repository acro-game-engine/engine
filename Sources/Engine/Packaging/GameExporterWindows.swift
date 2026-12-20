#if !os(WASI)
import Foundation
import EngineAssets
import EngineCore

// Windows exports cross-compiled on a Mac (docs/WindowsCross.md). The export is the same folder a
// Windows machine builds (GameExporter.swift: `<Name>.exe`, the pack, Engine.dll and the engine
// module DLLs, the Swift runtime DLLs), built with:
//
//     ENGINE_WINDOWS=1 VULKAN_SDK=… GLFW_DIR=… ZLIB_DIR=… \
//         swift build --swift-sdk x86_64-unknown-windows-msvc --build-system native
//
// using swiftly's toolchain and a Swift SDK that `Scripts/windows-cross-setup.sh` assembles in
// ~/.acro-wintools: the Swift SDK and runtime out of the official Windows installer of the same
// release, Microsoft's CRT and Windows SDK (xwin), and Windows builds of Vulkan's import library,
// GLFW and zlib. `ENGINE_WINDOWS=1` makes the engine's manifest pick its Windows layout (one DLL per
// engine module), which it otherwise only does when run on Windows.

/// What a Windows export on macOS needs (`Scripts/windows-cross-setup.sh` sets all of it up).
public struct WindowsCrossToolchain: Sendable, Equatable {
    /// `swift build --swift-sdk`.
    public static let swiftSDKTarget = "x86_64-unknown-windows-msvc"
    /// The name `swift sdk install` gives the bundle.
    public static let swiftSDKName = "acro-windows-x86_64"
    public static let setupScript = "Scripts/windows-cross-setup.sh"

    /// ~/.acro-wintools, or `ACRO_WINTOOLS`.
    public var root: URL
    /// The `swift` the SDK matches (swiftly's by default; `SWIFT` overrides).
    public var swift: URL?
    /// Why Windows games can't be built here, or nil.
    public var problem: String?

    /// The Swift runtime DLLs and the MSVC runtime DLLs the Swift runtime needs.
    public var runtimeDLLs: URL { root.appendingPathComponent("runtime", isDirectory: true) }
    public var vulkanSDK: URL { root.appendingPathComponent("deps/vulkan", isDirectory: true) }
    public var glfw: URL { root.appendingPathComponent("deps/glfw", isDirectory: true) }
    public var zlib: URL { root.appendingPathComponent("deps/zlib", isDirectory: true) }

    /// `NAME=value` settings for the build: the manifest switch and the C libraries' folders.
    public var buildEnvironment: [String] {
        ["ENGINE_WINDOWS=1", "VULKAN_SDK=\(vulkanSDK.path)", "GLFW_DIR=\(glfw.path)", "ZLIB_DIR=\(zlib.path)"]
    }

    /// `swift build` flags. The native build system: the default one (swift-build) looks for an
    /// installed Windows platform and doesn't take a Swift SDK for Windows.
    public static let buildFlags = ["--swift-sdk", swiftSDKTarget, "--build-system", "native"]

    /// This machine's (looked up once per process: restart the editor after running the setup script).
    public static func find() -> WindowsCrossToolchain { cached }
    private static let cached = discover(environment: ProcessInfo.processInfo.environment, home: URL(fileURLWithPath: NSHomeDirectory()),
                                         host: .current, swiftVersion: AndroidToolchain.swiftVersion)

    /// Finds the tools from `environment` and `home` (see `find`); `swiftVersion` asks a `swift` for
    /// its version (nil: don't check it against the SDK's).
    public static func discover(environment: [String: String], home: URL, host: CookPlatform,
                                swiftVersion: (URL) -> String? = { _ in nil }) -> WindowsCrossToolchain {
        let fm = FileManager.default
        let root = environment["ACRO_WINTOOLS"].flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: NSString(string: $0).expandingTildeInPath, isDirectory: true) }
            ?? home.appendingPathComponent(".acro-wintools", isDirectory: true)
        var toolchain = WindowsCrossToolchain(root: root)
        toolchain.swift = environment["SWIFT"].flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: $0) }
            ?? [home.appendingPathComponent(".swiftly/bin/swift")].first { fm.isExecutableFile(atPath: $0.path) }
        guard host == .macos else {
            toolchain.problem = host == .windows ? nil : "Windows games are built on Windows, or cross-compiled on a Mac; this is \(host.title)"
            return toolchain
        }
        let setup = "run the engine's \(setupScript) (docs/WindowsCross.md)"
        var problems: [String] = []
        if toolchain.swift == nil { problems.append("No swiftly toolchain (install swiftly from swift.org/install, then swiftly install 6.4.2)") }
        let sdkRoot = root.appendingPathComponent("Windows.platform/Developer/SDKs/Windows.sdk", isDirectory: true)
        // The Swift release the SDK came from, as the setup script recorded it.
        let sdkVersion = (try? String(contentsOf: root.appendingPathComponent("swift-version"), encoding: .utf8))?
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let installed = home.appendingPathComponent("Library/org.swift.swiftpm/swift-sdks/\(swiftSDKName).artifactbundle")
        if !fm.fileExists(atPath: sdkRoot.appendingPathComponent("usr/lib/swift/windows/Swift.swiftmodule").path)
            || !fm.fileExists(atPath: installed.path) {
            problems.append("No Swift SDK for Windows: \(setup)")
        } else if let swift = toolchain.swift, let version = swiftVersion(swift),
                  let sdkVersion, !sdkVersion.isEmpty, !version.hasPrefix(sdkVersion) && !sdkVersion.hasPrefix(version) {
            problems.append("The Swift SDK for Windows (\(sdkVersion)) doesn't match \(swift.path) (Swift \(version)): "
                            + "they must be the same release; run \(setupScript) with SWIFT_VERSION=\(version)")
        }
        let needed = [toolchain.runtimeDLLs.appendingPathComponent("swiftCore.dll"), toolchain.vulkanSDK.appendingPathComponent("Lib/vulkan-1.lib"),
                      toolchain.glfw.appendingPathComponent("lib/glfw3.lib"), toolchain.zlib.appendingPathComponent("lib/zlib.lib")]
        if problems.isEmpty, let missing = needed.first(where: { !fm.fileExists(atPath: $0.path) }) {
            problems.append("\(missing.path) is missing: \(setup)")
        }
        toolchain.problem = problems.isEmpty ? nil : problems.joined(separator: "; ")
        return toolchain
    }
}
#endif
