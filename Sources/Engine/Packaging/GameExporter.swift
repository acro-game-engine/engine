import Foundation
import EngineAssets
import EngineAudio
import EngineBackends
import EngineCore
import EngineGraphics
import EngineNet
import EnginePhysics
import EngineRendering
import EngineScene
import EngineGameplay
import EngineText
import EngineUI
import EngineViewport
import EngineKit
import EngineGameUI

// Exporting a game: the project's game module and Engine linked statically into one executable
// (release or debug, for the chosen architecture), its assets cooked into a pack (AssetCooker), laid out as something that runs on
// its own.
//
// ```
// macOS   <out>/<Name>.app/Contents/Info.plist
//                                  /MacOS/<Name>                       Engine + game module, one executable
//                                  /Resources/<Name>.pack              the cooked assets
//                                  /Resources/Acro_EngineCore.bundle   shaders, fonts
// Linux   <out>/<Name>/<Name>, <Name>.pack, Acro_EngineCore.bundle/ (or .resources/), lib/libglfw.so.3, run.sh
// Windows <out>/<Name>/<Name>.exe, <Name>.pack, EngineCore_EngineCore.resources/, Engine.dll and the engine module DLLs
//         (EngineCore.dll ...), the Swift runtime and zlib DLLs
// Web     <out>/<Name>/index.html, loader.js, app/, vendor/, engine/, game.pack, player.json, README.txt
//         (a static site: GameExporterWeb.swift)
// iOS     <out>/<Name>.app/<Name>, Info.plist, <Name>.pack, Acro_EngineCore.bundle, Assets.car (the icon),
//         embedded.mobileprovision (devices); <out>/<Name>.ipa for devices (GameExporterIOS.swift)
// Android <out>/<Name>.apk and/or <Name>.aab: lib/arm64-v8a/lib<Target>Player.so (Engine + game module), the Swift
//         runtime libraries, assets/acro/ (pack, shaders, fonts), signed (GameExporterAndroid.swift)
// ```
//
// **Static linking.** In the editor a game is a module loaded at run time (GameModule.swift):
// the host owns Engine and the module only its own objects. A shipped game needs neither the
// loader nor `-undefined dynamic_lookup`, so the exporter writes a small package next to the
// build products (`<game package>/.build/game-export/<Target>/`): it depends on the engine's
// package by path, compiles the game target's sources (a symlink to `Sources/<Target>`) as a
// target of its own, and has one executable whose `main.swift` calls the module's entry
// point directly (GamePlayer.swift). `swift build -c release` there links Engine, the game
// and the C libraries into one executable; nothing is loaded at run time, the linker can
// dead-strip, and there is no Engine/module mismatch to check. The build's scratch folder is
// shared by every project (EngineBuildCache.swift: one per engine, toolchain, platform,
// architecture and configuration, in the user's cache folder), so the engine is compiled once
// and every later export, of any project, compiles only the game module and main.swift.
// (`ACRO_ENGINE_CACHE=off` or `engineCache: false`: the package's own `.build`, as before.)
// Limits: the game target may depend only on Engine (and must live in `Sources/<Target>`);
// it can't have resources of its own yet.

/// How the exported executable is compiled.
public enum BuildConfiguration: String, Codable, Sendable, CaseIterable {
    /// Optimized (`swift build -c release`): what to ship.
    case release
    /// Unoptimized with assertions and full debug info (`-c debug`): for debugging the shipped layout.
    case debug

    public var title: String { self == .release ? "Release" : "Debug" }
}

/// The CPU architecture the exported executable is built for.
public enum BuildArchitecture: String, Codable, Sendable, CaseIterable {
    case x86_64
    case arm64

    /// The architecture this program runs on.
    public static var current: BuildArchitecture {
        #if arch(x86_64)
        .x86_64
        #else
        .arm64
        #endif
    }

    /// What the menus show ("arm64 (Apple silicon)" on macOS, "aarch64" elsewhere).
    public func title(on platform: CookPlatform) -> String {
        switch (self, platform) {
        case (.x86_64, .macos): "x86_64 (Intel)"
        case (.x86_64, _): "x86_64"
        case (.arm64, .macos): "arm64 (Apple silicon)"
        case (.arm64, .ios): "arm64"
        case (.arm64, .android): "arm64-v8a"
        case (.arm64, _): "aarch64 (arm64)"
        }
    }

    /// Whether this machine can build `platform` executables for this architecture: any on macOS
    /// (`swift build --arch`), only the machine's own architecture elsewhere (the C libraries the
    /// engine links are the system's, for one architecture).
    /// iOS: arm64 (devices, and the Simulator on Apple silicon), on a Mac. Android: arm64-v8a, on
    /// macOS or Linux (the Swift SDK for Android cross-compiles from either). Windows on a Mac:
    /// x86_64, cross-compiled (GameExporterWindows.swift).
    public func canBuild(for platform: CookPlatform) -> Bool {
        if platform == .ios { return self == .arm64 && CookPlatform.current == .macos }
        if platform == .windows && CookPlatform.current == .macos { return self == .x86_64 }
        if platform == .android { return self == .arm64 && (CookPlatform.current == .macos || CookPlatform.current == .linux) }
        guard platform == .current else { return false }
        return platform == .macos || self == .current
    }
}

/// What `GameExporter` needs.
public struct GameExportOptions: Equatable, Sendable, Codable {
    /// The app's name (executable, bundle and pack).
    public var name: String
    /// The game's SwiftPM target.
    public var gameTarget: String
    /// The package holding it.
    public var gamePackage: URL
    /// The engine's package (with the `Engine` library product).
    public var enginePackage: URL
    /// `enginePackage` isn't known yet: `GameExporter.run` finds it first, among the game package's
    /// dependencies. That runs `swift package`, which waits while another build of the package
    /// runs, so `options(for:)`, on the main thread, leaves it to the export.
    var findsEnginePackage = false
    /// The folder the app (macOS) or the game folder (Linux) goes in.
    public var output: URL
    public var cook: CookOptions
    /// No game code: `gameTarget` is a generated module with just the entry point (the scenes
    /// play with the engine's built-in systems), written into `gamePackage` (the project's
    /// `Library/GameExport`) instead of linked from a package.
    public var sceneOnly: Bool
    public var configuration: BuildConfiguration
    public var architecture: BuildArchitecture
    /// Build a Linux game in a Docker container (GameExporterDocker.swift): from any host, for
    /// either architecture (the other one emulated, slowly).
    public var useDocker: Bool
    /// Web: the renderer the page starts with (`renderer` in player.json). nil is `.auto`: WebGPU
    /// where the browser has it, else WebGL 2. Players can still switch (Web/loader.js).
    public var webRenderer: WebRenderer?
    /// Web: the texture families to ship, a pack for each (`game.<family>.pack`; the page
    /// downloads the one the browser's GPU samples, Web/loader.js). nil is every family
    /// (`CookPlatform.defaultTextureFamilies`); one family gives a single `game.pack` of it, as
    /// before. Other platforms ship `cook.target.textureFamily` only.
    public var webTextureFamilies: [TextureFamily]?
    /// Web: which way the game is held on phones (`orientation` in player.json, from
    /// `build.mobile.orientation` when set; the page reads it). nil: not written.
    public var webOrientation: MobileOrientation?
    /// A dedicated server instead of the game (`Editor --build-server`, `game.buildServer`;
    /// docs/Server.md): the executable runs `GameServer.main` (no window, GPU or audio; the
    /// engine built with `ENGINE_HEADLESS=1`, so it links no Vulkan, GLFW or X11), and a Linux
    /// export also gets a Dockerfile. Always a folder, also on macOS.
    public var server = false
    /// Mobile platforms: the app's identifier, name, version, orientation and icon (`build.mobile`).
    public var mobileApp: MobileAppMetadata?
    /// iOS: Simulator or device, signing, .ipa (`build.ios`; GameExporterIOS.swift).
    public var ios: IOSExportOptions?
    /// Android: APK or AAB, SDK levels, signing (`build.android`; GameExporterAndroid.swift).
    public var android: AndroidExportOptions?
    /// Build in the shared engine build cache (EngineBuildCache.swift). nil or true: yes, unless
    /// `ACRO_ENGINE_CACHE=off`; false: in the generated package's own `.build` (the engine is
    /// compiled for this project). Docker builds never use it.
    public var engineCache: Bool?

    /// The cook target's platform: what the export builds.
    public var platform: CookPlatform { cook.target.platform }

    /// The texture families the export ships a pack of: `webTextureFamilies` (default: all) for
    /// the web, else the cook target's.
    public var textureFamilies: [TextureFamily] {
        guard platform == .web else { return [cook.target.textureFamily] }
        let families = TextureFamily.allCases.filter((webTextureFamilies ?? platform.defaultTextureFamilies).contains)
        return families.isEmpty ? [cook.target.textureFamily] : families
    }

    public init(name: String, gameTarget: String, gamePackage: URL, enginePackage: URL, output: URL, cook: CookOptions,
                sceneOnly: Bool = false, configuration: BuildConfiguration = .release, architecture: BuildArchitecture = .current,
                useDocker: Bool = false) {
        self.sceneOnly = sceneOnly
        self.useDocker = useDocker
        self.configuration = configuration
        self.architecture = architecture
        self.name = name
        self.gameTarget = gameTarget
        self.gamePackage = gamePackage
        self.enginePackage = enginePackage
        self.output = output
        self.cook = cook
    }
}

/// What an export produced.
public struct GameExportReport: Codable, Equatable, Sendable {
    /// The app bundle (macOS) or game folder (Linux): what to ship.
    public var outputPath: String
    public var executablePath: String
    public var packPath: String
    public var cook: CookReport
    public var buildSeconds: Double
    public var totalSeconds: Double
    public var executableBytes: Int
    public var totalBytes: Int
    /// How the game code is linked ("static": one executable).
    public var linking: String
    /// The shared engine build cache: "cached" (only the game was compiled), "building" (the
    /// engine's first build for this target), "updating" (the engine changed: what changed was
    /// rebuilt), "off" (built in the player package's `.build`); nil for Docker builds.
    public var engineCache: String?
    /// The modules the build compiled (the engine's are missing when they were cached).
    public var compiledModules: [String]?
    /// Web: the `.wasm` compressed with gzip -9 and brotli (what a server sends with compression on), when those tools exist.
    public var wasmGzipBytes: Int?
    public var wasmBrotliBytes: Int?
    /// Web with several texture families: each family's pack (`cook` is the first's). A browser
    /// downloads one of them.
    public var familyPacks: [FamilyPack]?
    /// Mobile: the app's bundle identifier / application id.
    public var bundleIdentifier: String?
    /// iOS: how the app is signed ("ad hoc (Simulator)", the identity and profile, "unsigned").
    public var signing: String?
    /// iOS device builds: the .ipa.
    public var ipaPath: String?
    /// iOS: what it was built for.
    public var iosTarget: IOSExportTarget?
    /// Android: the APK (also `outputPath` when one was written).
    public var apkPath: String?
    /// Android: the App Bundle, when one was written.
    public var aabPath: String?

    /// One texture family's pack of a multi-family Web export.
    public struct FamilyPack: Codable, Equatable, Sendable {
        public var family: TextureFamily
        public var cook: CookReport
    }

    public var summary: String {
        let mb = { (bytes: Int) in String(format: "%.1f MB", Double(bytes) / 1_048_576) }
        var compressed = ""
        if wasmGzipBytes != nil || wasmBrotliBytes != nil {
            compressed = " (" + [wasmGzipBytes.map { "\(mb($0)) gzip" }, wasmBrotliBytes.map { "\(mb($0)) brotli" }]
                .compactMap { $0 }.joined(separator: ", ") + ")"
        }
        let packs = familyPacks.map { packs in "packs " + packs.map { "\($0.family.rawValue) \(mb($0.cook.packBytes))" }.joined(separator: ", ")
            + " (a browser downloads one)" } ?? "pack \(mb(cook.packBytes))"
        let signed = signing.map { $0 == "unsigned" ? ", unsigned" : ", signed \($0)" } ?? ""
        return "Exported \(outputPath) (\(mb(totalBytes)): executable \(mb(executableBytes))\(compressed), \(packs)\(signed)); "
            + String(format: "cook %.2f s, build %.1f s, total %.1f s", cook.seconds, buildSeconds, totalSeconds)
    }
}

public enum GameExportError: Error, Equatable, CustomStringConvertible {
    case noGame
    case noEnginePackage(String)
    case wrongPlatform(CookPlatform)
    case wrongArchitecture(BuildArchitecture)
    case docker(String)
    case missingSources(String)
    case buildFailed(String)
    case missingProduct(String)
    /// Web: the Wasm toolchain or SDK isn't installed, or a tool the web export needs is missing.
    case webToolchain(String)
    /// Web: serving or opening an export failed (WebExportServer, WebRun).
    case webServer(String)
    /// iOS: Xcode or the iOS SDK is missing, or a Simulator or device step failed.
    case iosToolchain(String)
    /// iOS: signing for a device failed (no identity or profile, codesign failed).
    case iosSigning(String)
    /// Mobile: `build.mobile` is invalid (identifier, version, icon).
    case mobile(String)
    /// Android: the SDK, NDK, Swift SDK or a tool is missing, or a device step failed.
    case androidToolchain(String)
    /// Android: signing failed (no keystore password, apksigner or jarsigner failed).
    case androidSigning(String)
    /// Cross-compiling for Windows on a Mac isn't set up (WindowsCrossToolchain.problem).
    case windowsToolchain(String)

    public var description: String {
        switch self {
        case .noGame: "The project has no game code to export: set \"game\": {\"target\": …} in Project.json (or load one with --game)"
        case .noEnginePackage(let from): "Couldn't find the engine's package from \(from): set \"build\": {\"enginePackage\": …} in Project.json (Settings › Project)"
        case .wrongPlatform(let platform): "This machine can't build a \(platform.rawValue) executable (cross-compiling isn't supported); cook the pack alone with --cook"
        case .wrongArchitecture(let arch): "This machine can't build a \(CookPlatform.current.rawValue) \(arch.rawValue) executable (only \(BuildArchitecture.current.rawValue): the engine's C libraries are the system's)"
        case .docker(let reason): reason
        case .missingSources(let path): "The game target's sources aren't at \(path) (exporting needs Sources/<Target>)"
        case .buildFailed(let output): "Building the player failed:\n\(output)"
        case .missingProduct(let path): "The build finished but \(path) is missing"
        case .webToolchain(let reason): reason
        case .webServer(let reason): reason
        case .iosToolchain(let reason): reason
        case .iosSigning(let reason): reason
        case .mobile(let reason): reason
        case .androidToolchain(let reason): reason
        case .androidSigning(let reason): reason
        case .windowsToolchain(let reason): reason
        }
    }
}

/// Exports a game (see the notes above). `prepare` on the main actor, `run` on any thread.
public struct GameExporter: Sendable {
    public private(set) var options: GameExportOptions
    let cookPlan: CookPlan
    /// Web with more than one texture family: a plan per family (`options.textureFamilies`, in
    /// that order; `cookPlan` is the first's). Empty: `cookPlan` alone.
    var familyCookPlans: [CookPlan] = []
    /// The engine build cache's entry this export builds in, while `run` holds it (EngineBuildCache).
    var engineLease: EngineBuildCache.Lease?

    /// Prepares an export from a scanned database (the cook plan is taken now).
    @MainActor
    public static func prepare(database: AssetDatabase, options: GameExportOptions) throws -> GameExporter {
        let platform = options.cook.target.platform
        if options.useDocker {
            if let reason = unbuildableReason(platform: platform, architecture: options.architecture, useDocker: true) {
                throw GameExportError.docker(reason)
            }
        } else if platform == .web {
            if let reason = WebToolchain.find().problem { throw GameExportError.webToolchain(reason) }
        } else if platform == .ios {
            if let reason = unbuildableReason(platform: .ios, architecture: options.architecture, useDocker: false) {
                throw GameExportError.iosToolchain(reason)
            }
        } else if platform == .android {
            if let reason = unbuildableReason(platform: .android, architecture: options.architecture, useDocker: false) {
                throw GameExportError.androidToolchain(reason)
            }
            if (options.android?.format ?? .apk).writesAAB, let reason = AndroidToolchain.find().bundleProblem {
                throw GameExportError.androidToolchain(reason)
            }
        } else if platform == .windows && CookPlatform.current == .macos {
            if let reason = unbuildableReason(platform: .windows, architecture: options.architecture, useDocker: false) {
                throw GameExportError.windowsToolchain(reason)
            }
        } else {
            guard platform == .current else { throw GameExportError.wrongPlatform(platform) }
            guard options.architecture.canBuild(for: .current) else { throw GameExportError.wrongArchitecture(options.architecture) }
        }
        let families = options.textureFamilies
        guard platform == .web, families.count > 1 else {
            var cook = options.cook
            if platform == .web { cook.target.textureFamily = families[0] }
            return GameExporter(options: options, cookPlan: try AssetCooker.plan(database: database, options: cook))
        }
        let plans = try families.map { family in
            var cook = options.cook
            cook.target.textureFamily = family
            cook.packName = "\(cook.packName ?? options.name).\(family.rawValue)"
            return try AssetCooker.plan(database: database, options: cook)
        }
        return GameExporter(options: options, cookPlan: plans[0], familyCookPlans: plans)
    }

    /// Why this machine can't build a game for `platform` / `architecture` (in Docker with
    /// `useDocker`), or nil when it can.
    public static func unbuildableReason(platform: CookPlatform, architecture: BuildArchitecture, useDocker: Bool) -> String? {
        if useDocker {
            guard platform == .linux else { return "Docker builds Linux games only" }
            guard dockerExecutable != nil else {
                return "Docker isn't installed (no docker in PATH, ~/.docker/bin, /usr/local/bin or /opt/homebrew/bin)"
            }
            return nil
        }
        if platform == .web {
            // WebAssembly: one target for every machine (the architecture doesn't apply).
            return WebToolchain.find().problem
        }
        if platform == .ios {
            if CookPlatform.current != .macos { return "iOS apps are built on a Mac with Xcode; this is \(CookPlatform.current.title)" }
            if architecture != .arm64 { return "iOS apps are arm64 (devices, and the Simulator on Apple silicon Macs)" }
            return IOSToolchain.find().problem
        }
        if platform == .android {
            if CookPlatform.current != .macos && CookPlatform.current != .linux {
                return "Android apps are built on macOS or Linux (the Swift SDK for Android); this is \(CookPlatform.current.title)"
            }
            if architecture != .arm64 { return "Android exports are arm64-v8a (phones, tablets and the arm64 emulator)" }
            return AndroidToolchain.find().problem
        }
        if platform == .windows && CookPlatform.current == .macos {
            if architecture != .x86_64 { return "Windows games cross-compiled on a Mac are x86_64 (arm64 Windows runs them emulated)" }
            return WindowsCrossToolchain.find().problem
        }
        if platform != .current {
            let docker = platform == .linux ? " (or build in Docker)" : ""
            return "\(platform.title) games are built on \(platform.title)\(docker); this is \(CookPlatform.current.title)"
        }
        if !architecture.canBuild(for: platform) {
            let docker = platform == .linux ? " (or build in Docker)" : ""
            return "This \(platform.title) machine builds \(BuildArchitecture.current.rawValue) only\(docker): the engine links the system's C libraries"
        }
        return nil
    }

    /// Export options for `project` from its settings (`"game"`, `"build"`), with overrides.
    /// `game` replaces the project's game setting (the editor's `--game`), its package relative
    /// to `gameBase` (default: the project folder).
    @MainActor
    public static func options(for project: Project, game: GameModuleSettings? = nil, gameBase: URL? = nil, scenes: [String]? = nil,
                               output: URL? = nil, target: CookTarget? = nil, configuration: BuildConfiguration = .release,
                               architecture: BuildArchitecture = .current, iosTarget: IOSExportTarget = .simulator) throws -> GameExportOptions {
        let build = project.settings.build ?? GameBuildSettings()
        guard let settings = game ?? project.settings.game, let gameTarget = settings.target else {
            var options = try sceneOnlyOptions(for: project, build: build, scenes: scenes, output: output, target: target,
                                               configuration: configuration, architecture: architecture, iosTarget: iosTarget)
            try applyMobileSettings(to: &options, project: project, build: build, iosTarget: iosTarget)
            applyWebSettings(to: &options, build: build)
            return options
        }
        let base = game != nil ? (gameBase ?? project.root) : project.root
        let gamePackage: URL
        if let package = settings.package {
            gamePackage = URL(fileURLWithPath: package, relativeTo: base).standardizedFileURL
        } else {
            guard let found = GameModuleBuilder.findPackage(from: base) else { throw GameExportError.noEnginePackage(base.path) }
            gamePackage = found
        }
        // Else the game package itself when it holds the engine, or `run` looks it up.
        let engine = build.enginePackage.map { project.resolve($0) }
        let out = output ?? defaultOutput(for: project, build: build, platform: target?.platform ?? .current,
                                          configuration: configuration, architecture: architecture, iosTarget: iosTarget)
        var cook = CookOptions(scenes: scenes ?? build.scenes ?? [], include: build.include ?? [],
                               target: target ?? CookTarget(platform: .current, textureFamily: build.textureFamily),
                               textures: build.textures ?? .compress, writesManifest: false)
        let name = build.name ?? project.name
        cook.packName = name
        cook.runtime = project.settings.runtime
        var options = GameExportOptions(name: name, gameTarget: gameTarget, gamePackage: gamePackage, enginePackage: engine ?? gamePackage, output: out, cook: cook,
                                        configuration: configuration, architecture: architecture)
        options.findsEnginePackage = engine == nil && !isEngine(gamePackage)
        try applyMobileSettings(to: &options, project: project, build: build, iosTarget: iosTarget)
        applyWebSettings(to: &options, build: build)
        return options
    }

    /// Web exports: `build.web`'s renderer and texture families as the defaults (callers set
    /// `webRenderer` / `webTextureFamilies` after this to override them), and
    /// `build.mobile.orientation` for player.json.
    static func applyWebSettings(to options: inout GameExportOptions, build: GameBuildSettings) {
        guard options.platform == .web else { return }
        if let renderer = build.web?.renderer { options.webRenderer = renderer }
        if let families = build.web?.textureFamilies, !families.isEmpty { options.webTextureFamilies = families }
        if let orientation = build.mobile?.orientation { options.webOrientation = orientation }
    }

    /// Mobile exports: the app's identity from `build.mobile` (`MobileAppMetadata`) and, for iOS,
    /// `build.ios` with the provisioning profile's path made absolute; for Android, `build.android`
    /// with the keystore's path made absolute (and the package name checked: `AndroidManifest`).
    @MainActor
    static func applyMobileSettings(to options: inout GameExportOptions, project: Project, build: GameBuildSettings,
                                    iosTarget: IOSExportTarget) throws {
        guard options.platform.isMobile else { return }
        options.mobileApp = try MobileAppMetadata.resolve(build.mobile, name: options.name, projectRoot: project.root)
        if options.platform == .ios {
            var signing = build.ios ?? IOSBuildSettings()
            if let path = signing.provisioningProfile, !path.isEmpty {
                let expanded = NSString(string: path).expandingTildeInPath
                signing.provisioningProfile = project.resolve(expanded).path
            }
            options.ios = IOSExportOptions(target: iosTarget, signing: signing)
        }
        if options.platform == .android {
            if let identifier = options.mobileApp?.identifier, let problem = AndroidManifest.packageNameProblem(identifier) {
                throw GameExportError.mobile(problem)
            }
            var settings = build.android ?? AndroidBuildSettings()
            if let path = settings.keystore, !path.isEmpty {
                let expanded = NSString(string: path).expandingTildeInPath
                settings.keystore = (expanded.hasPrefix("/") ? URL(fileURLWithPath: expanded)
                                     : project.root.appendingPathComponent(expanded)).standardizedFileURL.path
            }
            options.android = AndroidExportOptions(settings: settings)
        }
    }

    /// Export options for a project without game code: a generated module plays its scenes.
    /// The engine's package is `build.enginePackage`, else found from `engineSearchStarts`
    /// (default: the working directory and the running executable's folder): at or above one
    /// (the engine's own checkout, e.g. GameRunner from its `.build`), or among the dependencies
    /// of the package whose build a start is in, or whose `.build` a start holds (an editor built
    /// from source, which depends on the engine by path or URL).
    @MainActor
    static func sceneOnlyOptions(for project: Project, build: GameBuildSettings, scenes: [String]?, output: URL?, target: CookTarget?,
                                 configuration: BuildConfiguration = .release, architecture: BuildArchitecture = .current,
                                 iosTarget: IOSExportTarget = .simulator, engineSearchStarts: [URL]? = nil) throws -> GameExportOptions {
        let engine: URL
        if let path = build.enginePackage {
            engine = project.resolve(path)
        } else {
            let starts = engineSearchStarts ?? [URL(fileURLWithPath: FileManager.default.currentDirectoryPath),
                                                 URL(fileURLWithPath: CommandLine.arguments.first ?? "").deletingLastPathComponent()]
            guard let found = starts.lazy.compactMap({
                Self.enginePackage(above: $0) ?? Self.enginePackage(forBuildIn: $0)
                    ?? Self.enginePackage(forBuildIn: $0.appendingPathComponent(".build", isDirectory: true))
            }).first else {
                throw GameExportError.noEnginePackage(starts.map(\.path).joined(separator: " or "))
            }
            engine = found
        }
        let out = output ?? defaultOutput(for: project, build: build, platform: target?.platform ?? .current,
                                          configuration: configuration, architecture: architecture, iosTarget: iosTarget)
        let name = build.name ?? project.name
        var cook = CookOptions(scenes: scenes ?? build.scenes ?? [], include: build.include ?? [],
                               target: target ?? CookTarget(platform: .current, textureFamily: build.textureFamily),
                               textures: build.textures ?? .compress, writesManifest: false)
        cook.packName = name
        cook.runtime = project.settings.runtime
        return GameExportOptions(name: name, gameTarget: moduleName(for: name),
                                 gamePackage: project.libraryURL.appendingPathComponent("GameExport", isDirectory: true),
                                 enginePackage: engine, output: out, cook: cook, sceneOnly: true,
                                 configuration: configuration, architecture: architecture)
    }

    /// `<build.output or Build>/<platform>-<arch>[-debug]` (`outputFolderName`): where an export goes by default.
    @MainActor
    public static func defaultOutput(for project: Project, build: GameBuildSettings? = nil, platform: CookPlatform = .current,
                                     configuration: BuildConfiguration = .release, architecture: BuildArchitecture = .current,
                                     iosTarget: IOSExportTarget = .simulator) -> URL {
        let build = build ?? project.settings.build ?? GameBuildSettings()
        return project.resolve(build.output ?? "Build")
            .appendingPathComponent(outputFolderName(platform: platform, architecture: architecture, configuration: configuration,
                                                     iosTarget: iosTarget), isDirectory: true)
    }

    /// The output folder's name for an export: "macos-arm64", "linux-x86_64-debug", "web" (no
    /// architecture), "ios-simulator", "ios-device-debug" (arm64 only), "android", "android-debug".
    public static func outputFolderName(platform: CookPlatform, architecture: BuildArchitecture, configuration: BuildConfiguration,
                                        iosTarget: IOSExportTarget = .simulator) -> String {
        let base: String
        switch platform {
        case .web: base = "web"
        case .ios: base = "ios-\(iosTarget.rawValue)"
        case .android: base = "android"
        case .macos, .linux, .windows: base = "\(platform.rawValue)-\(architecture.rawValue)"
        }
        return base + (configuration == .debug ? "-debug" : "")
    }

    /// The engine's package at or above `start` (8 levels at most).
    public static func enginePackage(above start: URL) -> URL? {
        var folder = start.standardizedFileURL
        for _ in 0..<8 {
            if isEngine(folder) { return folder }
            guard folder.pathComponents.count > 1 else { return nil }
            folder.deleteLastPathComponent()
        }
        return nil
    }

    static func isEngine(_ url: URL) -> Bool { isEnginePackage(url) }

    /// Whether `url` is the engine's package folder (github.com/acro-game-engine/engine, or a
    /// checkout of it under any folder name): it has the Engine module's game module sources.
    public static func isEnginePackage(_ url: URL) -> Bool {
        FileManager.default.fileExists(atPath: url.appendingPathComponent("Sources/Engine/GameModule/GameModule.swift").path)
    }

    /// The engine's package used by the build that `start` is in (a build products folder such
    /// as `.build/debug`, or anything inside a scratch folder): read from the nearest SwiftPM
    /// `workspace-state.json` at or above `start`, so a host built in another package (the
    /// editor) finds the engine it depends on, by path or as a checkout
    /// (`<scratch>/checkouts/<name>`), without running `swift package`. Nil when none of the
    /// build's dependencies is the engine.
    public static func enginePackage(forBuildIn start: URL) -> URL? {
        let fm = FileManager.default
        var folder = start.standardizedFileURL
        for _ in 0..<8 {
            let state = folder.appendingPathComponent("workspace-state.json")
            if fm.fileExists(atPath: state.path) { return enginePackage(inWorkspaceState: state) }
            guard folder.pathComponents.count > 1 else { return nil }
            folder.deleteLastPathComponent()
        }
        return nil
    }

    /// The engine among the dependencies a SwiftPM `workspace-state.json` lists (see
    /// `enginePackage(forBuildIn:)`).
    static func enginePackage(inWorkspaceState state: URL) -> URL? {
        guard let data = try? Data(contentsOf: state),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let object = json["object"] as? [String: Any],
              let dependencies = object["dependencies"] as? [[String: Any]] else { return nil }
        let scratch = state.deletingLastPathComponent()
        for dependency in dependencies {
            var candidates: [URL] = []
            let dependencyState = dependency["state"] as? [String: Any]
            if let path = dependencyState?["path"] as? String { candidates.append(URL(fileURLWithPath: path, isDirectory: true)) }
            if let reference = dependency["packageRef"] as? [String: Any], reference["kind"] as? String == "fileSystem",
               let location = reference["location"] as? String {
                candidates.append(URL(fileURLWithPath: location, isDirectory: true))
            }
            if let subpath = dependency["subpath"] as? String {
                candidates.append(scratch.appendingPathComponent("checkouts", isDirectory: true).appendingPathComponent(subpath, isDirectory: true))
                // `swift package edit`: the editable copy is in Packages/ beside the scratch folder.
                candidates.append(scratch.deletingLastPathComponent().appendingPathComponent("Packages", isDirectory: true)
                    .appendingPathComponent(subpath, isDirectory: true))
            }
            if let engine = candidates.first(where: isEngine) { return engine.standardizedFileURL }
        }
        return nil
    }

    /// A Swift module name from an app name ("Cyber Funk!" → "CyberFunkScenes").
    static func moduleName(for name: String) -> String {
        var word = String(name.unicodeScalars.filter { CharacterSet.alphanumerics.contains($0) && $0.isASCII }.map(Character.init))
        if word.isEmpty || word.first!.isNumber { word = "Game" + word }
        return word + "Scenes"
    }

    /// The engine's package: `gamePackage` itself when it holds Engine, else one of its
    /// resolved dependencies (`swift package show-dependencies`).
    public static func findEnginePackage(from gamePackage: URL) -> URL? {
        if isEngine(gamePackage) { return gamePackage }
        let result = GameModuleBuilder.run(["swift", "package", "show-dependencies", "--format", "json"], in: gamePackage)
        guard result.succeeded, let start = result.output.firstIndex(of: "{"),
              let json = try? JSONSerialization.jsonObject(with: Data(result.output[start...].utf8)) else { return nil }
        var stack: [Any] = [json]
        while let node = stack.popLast() {
            guard let object = node as? [String: Any] else { continue }
            if let path = object["path"] as? String, isEngine(URL(fileURLWithPath: path)) { return URL(fileURLWithPath: path) }
            stack += (object["dependencies"] as? [Any]) ?? []
        }
        return nil
    }

    /// Where the generated player package lives.
    /// (A Docker or Web build gets its own, so its products never mix with the host's.)
    public var playerPackage: URL {
        let suffix = (options.server ? "-server" : "")
            + (options.useDocker ? "-docker" : options.platform == .web ? "-web" : options.platform == .ios ? iosPackageSuffix
                : options.platform == .android ? "-android" : "")
        return options.sceneOnly
            ? options.gamePackage.appendingPathComponent(options.gameTarget + suffix, isDirectory: true)
            : options.gamePackage.appendingPathComponent(".build/game-export\(suffix)/\(options.gameTarget)", isDirectory: true)
    }

    /// The executable target of the generated package.
    var playerTarget: String { "\(options.gameTarget)\(options.server ? "Server" : "Player")" }

    /// Whether the export is laid out as a macOS app bundle (a server is a plain folder).
    var makesAppBundle: Bool { options.cook.target.platform == .macos && !options.server }

    /// The app bundle (macOS, iOS), APK or AAB (Android) or folder (elsewhere) the export produces.
    public var outputURL: URL {
        if options.platform == .android {
            let format = options.android?.format ?? .apk
            return options.output.appendingPathComponent("\(options.name).\(format.writesAPK ? "apk" : "aab")")
        }
        return makesAppBundle || options.platform == .ios ? options.output.appendingPathComponent("\(options.name).app", isDirectory: true)
            : options.output.appendingPathComponent(options.name, isDirectory: true)
    }

    /// Writes the generated player package (only files whose contents changed, so builds stay incremental).
    /// Whether game sources import full Foundation outside a `#if os(WASI)` / `#else` block:
    /// such code needs Foundation linked on the web (see `writePlayerPackage`).
    package static func importsFullFoundation(sourcesIn directory: URL) -> Bool {
        guard let files = FileManager.default.enumerator(at: directory, includingPropertiesForKeys: nil) else { return false }
        for case let file as URL in files where file.pathExtension == "swift" {
            guard let text = try? String(contentsOf: file, encoding: .utf8) else { continue }
            var previous = ""
            for line in text.split(separator: "\n", omittingEmptySubsequences: false) {
                let code = line.trimmingCharacters(in: .whitespaces)
                if code.isEmpty || code.hasPrefix("//") { continue }
                // `import Foundation`, `@preconcurrency import Foundation`, `import struct Foundation.Date`, ...
                let words = code.split(separator: " ").filter { !$0.hasPrefix("@") }
                if words.first == "import", let module = words.last?.split(separator: ".").first, module == "Foundation",
                   previous != "#else" {
                    return true
                }
                previous = code
            }
        }
        return false
    }

    public func writePlayerPackage() throws {
        let fm = FileManager.default
        let root = playerPackage
        try fm.createDirectory(at: root.appendingPathComponent("Sources/Player"), withIntermediateDirectories: true)
        let link = root.appendingPathComponent("Sources/\(options.gameTarget)")
        if options.sceneOnly {
            // No game code: a module with just the entry point, so the scenes play with the built-in systems.
            if (try? fm.destinationOfSymbolicLink(atPath: link.path)) != nil { try? fm.removeItem(at: link) }
            try fm.createDirectory(at: link, withIntermediateDirectories: true)
            let stub = """
                // Generated by GameExporter for a project without game code; rewritten on every export.
                import Engine

                @_cdecl("\(GameModuleABI.entryPoint)")
                public func registerSceneOnlyGame(_ module: UnsafeMutableRawPointer) -> Int32 {
                    GameModule.register(module) { game in
                        game.name = \(Self.literal(options.name))
                    }
                }

                """
            try Self.writeIfChanged(stub, to: link.appendingPathComponent("Game.swift"))
        } else {
            let sources = options.gamePackage.appendingPathComponent("Sources/\(options.gameTarget)", isDirectory: true)
            guard fm.fileExists(atPath: sources.path) else { throw GameExportError.missingSources(sources.path) }
            // The game's Script types, registered by the generated scripts entry point (ScriptRegistry.swift).
            try ScriptRegistry.update(folder: sources, target: options.gameTarget)
            if (try? fm.destinationOfSymbolicLink(atPath: link.path)) != sources.path {
                try? fm.removeItem(at: link)
                try fm.createSymbolicLink(at: link, withDestinationURL: sources)
            }
        }
        // Game code from before the rename may still export the legacy entry point's name; a game
        // of only scripts has just the generated scripts entry point.
        var entryPoint = GameModuleABI.entryPoint
        var hasMain = options.sceneOnly, hasScripts = false
        if !options.sceneOnly, let files = fm.enumerator(at: link.resolvingSymlinksInPath(), includingPropertiesForKeys: nil) {
            let current = "@_cdecl(\"\(GameModuleABI.entryPoint)\")"
            let legacy = "@_cdecl(\"\(GameModuleABI.legacyEntryPoint)\")"
            let scripts = "@_cdecl(\"\(GameModuleABI.scriptsEntryPoint)\")"
            for case let file as URL in files where file.pathExtension == "swift" {
                guard let text = try? String(contentsOf: file, encoding: .utf8) else { continue }
                if text.contains(current) { hasMain = true }
                if text.contains(legacy) { hasMain = true; entryPoint = GameModuleABI.legacyEntryPoint }
                if text.contains(scripts) { hasScripts = true }
            }
        }
        if !hasScripts { hasMain = true }  // neither found: the build reports the missing entry point
        var entryDeclarations = ""
        if hasMain { entryDeclarations += "@_extern(c, \"\(entryPoint)\")\nfunc gameModuleEntry(_ module: UnsafeMutableRawPointer) -> Int32\n" }
        if hasScripts {
            entryDeclarations += "@_extern(c, \"\(GameModuleABI.scriptsEntryPoint)\")\nfunc gameScriptsEntry(_ module: UnsafeMutableRawPointer) -> Int32\n"
        }
        let callMain = hasMain ? "{ gameModuleEntry($0) }" : "nil"
        let callScripts = hasScripts ? "{ gameScriptsEntry($0) }" : "nil"
        let gameUsesFoundation = !options.sceneOnly && Self.importsFullFoundation(sourcesIn: link.resolvingSymlinksInPath())
        let engine = options.enginePackage.standardizedFileURL
        let identity = engine.lastPathComponent.lowercased()
        let web = options.platform == .web
        // Web: JavaScriptKit's `js` plugin packages the player (a command plugin has to come from
        // a direct dependency); the engine's package depends on it too with ENGINE_WASM=1.
        let webPackage = web ? ",\n        .package(url: \"https://github.com/swiftwasm/JavaScriptKit.git\", from: \"\(WebToolchain.javaScriptKitVersion)\")" : ""
        let linkerSettings = web
            // wasm-ld drops DWARF in release (a third of the module; names stay for stack traces).
            ? #"[.unsafeFlags(["-Xlinker", "--strip-debug"], .when(configuration: .release))]"#
            // Linux: shared libraries the export bundles (GLFW) are looked up in lib/ next to the executable.
            : #"[.unsafeFlags(["-Xlinker", "-rpath", "-Xlinker", "$ORIGIN/lib"], .when(platforms: [.linux]))]"#
        // Web: no Foundation autolinking and member import visibility, as the engine's own wasm
        // targets (Package.swift's `wasmFoundationSettings`): one stray `import Foundation` would
        // otherwise link ICU (about 35 MB) into the module. Game code imports WASIFoundation on WASI.
        let wasmSettings = web
            ? #".enableUpcomingFeature("MemberImportVisibility"), .unsafeFlags(["Foundation", "FoundationInternationalization", "_FoundationICU", "CoreFoundation"].flatMap { ["-Xfrontend", "-disable-autolink-library", "-Xfrontend", $0] })"#
            : ""
        // A game whose code imports Foundation (JSONSerialization, String(format:), ...) links all
        // of it, ICU included: its target keeps autolinking. `run` says what that costs.
        // Both targets get WebAssembly SIMD like the engine (Package.swift's `wasmFoundationSettings`):
        // it changes how `SIMD3<Float>` / `SIMD4<Float>` (Vec3, Quat) are passed, so game code built
        // without it traps ("signature_mismatch") the first time it calls the engine with one.
        let wasmSIMD = #".unsafeFlags(["-Xcc", "-msimd128"])"#
        let gameWasmSettings = (gameUsesFoundation ? #".enableUpcomingFeature("MemberImportVisibility")"# : wasmSettings) + ", \(wasmSIMD)"
        let gameSettings = web ? ",\n                            swiftSettings: [\(gameWasmSettings)]" : ""
        let playerSettings = web ? ", \(wasmSettings), \(wasmSIMD)" : ""
        // A server also links EngineDB (PostgreSQL for `--database`, docs/Server.md "Database").
        let databaseProduct = options.server ? ", .product(name: \"EngineDB\", package: \(Self.literal(identity)))" : ""
        // Windows: each engine module but Engine is a DLL from a package of its own (Package.swift,
        // "Engine DLLs on Windows"), and an executable links only the import libraries of the
        // products it names, so the player names them all.
        let modulePackages = options.platform == .windows ? GameModuleBuilder.engineDLLModules : []
        let modulePackageDependencies = modulePackages.map {
            ",\n        .package(path: \(Self.literal(engine.appendingPathComponent("Sources/\($0)").path)))"
        }.joined()
        let moduleProducts = modulePackages.map { ", .product(name: \(Self.literal($0)), package: \(Self.literal($0.lowercased())))" }.joined()
        if options.platform == .android {
            // Android: a shared library NativeActivity loads (GameExporterAndroid.swift), not an executable.
            try Self.writeIfChanged(androidPlayerManifest(engine: engine, identity: identity), to: root.appendingPathComponent("Package.swift"))
            try? fm.removeItem(at: root.appendingPathComponent("Sources/Player/main.swift"))
            try Self.writeIfChanged(androidPlayerSource(entryDeclarations: entryDeclarations, callMain: callMain, callScripts: callScripts),
                                    to: root.appendingPathComponent("Sources/Player/AndroidMain.swift"))
            return
        }
        let manifest = """
            // swift-tools-version: 6.0
            // Generated by GameExporter (Sources/Engine/Packaging/GameExporter.swift); rewritten on every export.
            // Links \(options.gameTarget) and Engine statically into one executable.
            import PackageDescription

            let package = Package(
                name: "\(options.gameTarget)Export",
                platforms: [.macOS(.v14)\(options.platform == .ios ? ", .iOS(.v17)" : "")],
                dependencies: [.package(path: \(Self.literal(engine.path)))\(webPackage)\(modulePackageDependencies)],
                targets: [
                    .target(name: \(Self.literal(options.gameTarget)), dependencies: [.product(name: "Engine", package: \(Self.literal(identity)))],
                            path: \(Self.literal("Sources/\(options.gameTarget)"))\(gameSettings)),
                    .executableTarget(name: \(Self.literal(playerTarget)),
                                      dependencies: [\(Self.literal(options.gameTarget)), .product(name: "Engine", package: \(Self.literal(identity)))\(databaseProduct)\(moduleProducts)],
                                      path: "Sources/Player",
                                      // `@_extern(c)` in main.swift.
                                      swiftSettings: [.enableExperimentalFeature("Extern")\(playerSettings)],
                                      linkerSettings: \(linkerSettings)),
                ]
            )

            """
        let main = """
            // Generated by GameExporter. The game module's entry points (the hand-written one and the generated
            // scripts one, either may be missing), linked in statically (see GamePlayer.swift).
            // Declared as the C functions they are (`@_cdecl`): a Swift-convention declaration (`@_silgen_name`)
            // happens to work natively, but WebAssembly traps on the signature mismatch.
            import Engine\(options.server ? "\nimport EngineDB" : "")

            \(entryDeclarations)
            MainActor.assumeIsolated {
                \(options.server ? "EngineDB.install()\n    GameServer" : "GamePlayer").main(module: { GameModuleABI.callEntryPoints($0, main: \(callMain), scripts: \(callScripts)) })
            }

            """
        try Self.writeIfChanged(manifest, to: root.appendingPathComponent("Package.swift"))
        try Self.writeIfChanged(main, to: root.appendingPathComponent("Sources/Player/main.swift"))
    }

    /// The build command for the player. Web: the Wasm toolchain's `swift package js` (JavaScriptKit's
    /// PackageToJS) builds and packages it; wasm-opt runs afterwards (`webOptimize`).
    public var buildCommand: [String] {
        if options.platform == .web {
            return [WebToolchain.find().swift.path, "package"] + buildFlags
                + ["js", "--product", playerTarget, "-c", options.configuration.rawValue, "--no-optimize"]
        }
        if options.platform == .android {
            return [AndroidToolchain.find().swift?.path ?? "swift", "build"] + buildFlags + ["--product", playerTarget]
        }
        if crossCompilesWindows {
            return [WindowsCrossToolchain.find().swift?.path ?? "swift", "build"] + buildFlags + ["--product", playerTarget]
        }
        return ["swift", "build"] + buildFlags + ["--product", playerTarget]
    }

    /// A Windows export built on a Mac (GameExporterWindows.swift).
    var crossCompilesWindows: Bool { options.platform == .windows && CookPlatform.current == .macos && !options.useDocker }

    /// `NAME=value` settings for the build (`/usr/bin/env` takes them before the command): a
    /// macOS export builds without the Vulkan backend (Metal only, what macOS uses anyway). With
    /// the Vulkan SDK installed it would otherwise link Homebrew's Vulkan loader and GLFW
    /// (`/opt/homebrew/...dylib`), which players' Macs don't have, and which exist for this
    /// machine's architecture only.
    var buildEnvironment: [String] {
        // A server: no Vulkan, GLFW or window system anywhere (the null graphics backend).
        let headless = options.server ? ["ENGINE_HEADLESS=1"] : []
        switch options.platform {
        case .macos: return ["ENGINE_DISABLE_VULKAN=1"] + headless
        // The engine's manifest leaves out what WASI lacks (docs/WebInternals.md).
        case .web: return ["ENGINE_WASM=1"]
        case .windows where crossCompilesWindows: return WindowsCrossToolchain.find().buildEnvironment + headless
        case .linux, .windows: return headless
        // The Package.swift conditions leave Vulkan and GLFW out for iOS already.
        case .ios: return []
        // The engine's manifest can't see the target triple: it needs to be told (docs/Android.md).
        case .android: return ["ENGINE_ANDROID=1"]
        }
    }

    /// The flags that pick the build's products folder (shared by `buildCommand` and `--show-bin-path`).
    var buildFlags: [String] {
        // `ACRO_BUILD_JOBS=4`: fewer parallel compile jobs (machines with little memory).
        let jobs = ProcessInfo.processInfo.environment["ACRO_BUILD_JOBS"].flatMap(Int.init).flatMap { $0 > 0 ? ["-j", String($0)] : nil } ?? []
        if options.platform == .web {
            // `swift package <flags> js`: the configuration goes after `js` (buildCommand).
            let flags = ["--swift-sdk", WebToolchain.find().sdk] + jobs
            return flags + (engineLease.map { ["--scratch-path", $0.scratch.path] + Self.cacheBuildSystemFlags(adding: flags) } ?? [])
        }
        var flags = ["-c", options.configuration.rawValue] + jobs
        switch options.cook.target.platform {
        case .macos:
            // Always explicit, so an x86_64 export doesn't reuse (or overwrite) the native products.
            flags += ["--arch", options.architecture.rawValue]
        case .linux:
            flags.append("--static-swift-stdlib")
        case .ios:
            // Xcode's Swift cross-compiles with the iOS SDK (GameExporterIOS.swift).
            let target = options.ios?.target ?? .simulator
            flags += ["--triple", target.triple]
            if let sdk = IOSToolchain.find().sdk(for: target) { flags += ["--sdk", sdk.path] }
        case .android:
            // The Swift SDK for Android (GameExporterAndroid.swift); arm64-v8a only.
            flags += ["--swift-sdk", AndroidToolchain.swiftSDKTarget]
        case .windows where crossCompilesWindows:
            flags += WindowsCrossToolchain.buildFlags
        case .windows, .web:
            break
        }
        if let lease = engineLease { flags += ["--scratch-path", lease.scratch.path] + Self.cacheBuildSystemFlags(adding: flags) }
        return flags
    }

    /// The build system for builds in the shared engine cache: SwiftPM's native one. The default one
    /// (swift-build, Swift 6.4) recompiles every Swift module of the engine when the scratch folder's
    /// root package changes (another project's player), so the cache would save nothing; the native
    /// one keeps them (measured: 8 s for the second project, 2 s switching back). Nothing when `flags`
    /// already pick one (Windows on a Mac).
    static func cacheBuildSystemFlags(adding flags: [String]) -> [String] {
        flags.contains("--build-system") ? [] : ["--build-system", "native"]
    }

    /// SwiftPM's scratch folder for the build: the engine cache entry's, else the player package's `.build`.
    var scratchFolder: URL { engineLease?.scratch ?? playerPackage.appendingPathComponent(".build", isDirectory: true) }

    /// Whether this export builds in the shared engine build cache: macOS, Linux, Windows (also
    /// cross-compiled on a Mac) and the web; not iOS and Android (their builds keep the default build
    /// system, which can't share a scratch folder between projects: see `cacheBuildSystemFlags`), not
    /// in Docker, not with `options.engineCache == false` or `ACRO_ENGINE_CACHE=off`.
    var usesEngineCache: Bool {
        options.engineCache != false && !options.useDocker && !options.platform.isMobile && EngineBuildCache.root() != nil
    }

    /// The engine build cache's key for this export (runs `swift --version`; EngineBuildCache.Key).
    func engineCacheKey(environment: [String: String] = ProcessInfo.processInfo.environment) -> EngineBuildCache.Key {
        var exporter = self
        exporter.engineLease = nil
        var flags: [String] = []
        var rest = exporter.buildFlags[...]
        while let flag = rest.popFirst() {
            if flag == "-j" || flag == "--scratch-path" { _ = rest.popFirst(); continue }
            flags.append(flag)
        }
        flags += Self.cacheBuildSystemFlags(adding: flags)
        // What the manifests see: the build's settings over the inherited ones.
        var layout: [String: String] = [:]
        for name in EngineBuildCache.layoutVariables { if let value = environment[name] { layout[name] = value } }
        for setting in buildEnvironment {
            guard let equals = setting.firstIndex(of: "=") else { continue }
            layout[String(setting[..<equals])] = String(setting[setting.index(after: equals)...])
        }
        let swift = buildCommand[0]
        let version = GameModuleBuilder.run(buildEnvironment + [swift, "--version"], in: options.enginePackage)
        let toolchain = version.output.split(whereSeparator: \.isNewline)
            .filter { !$0.hasPrefix("Target:") && !$0.contains("warning") }.joined(separator: "\n")
        var sdk = ""
        switch options.platform {
        case .macos where CookPlatform.current == .macos:
            sdk = "macosx " + GameModuleBuilder.run(["xcrun", "--sdk", "macosx", "--show-sdk-version"], in: options.enginePackage).output
        case .ios:
            let name = (options.ios?.target ?? .simulator) == .simulator ? "iphonesimulator" : "iphoneos"
            sdk = name + " " + GameModuleBuilder.run(["xcrun", "--sdk", name, "--show-sdk-version"], in: options.enginePackage).output
        case .windows where crossCompilesWindows:
            let root = WindowsCrossToolchain.find().root
            sdk = "windows " + ((try? String(contentsOf: root.appendingPathComponent("swift-version"), encoding: .utf8)) ?? "") + " " + root.path
        default:
            break
        }
        let variant = [options.server ? "server" : nil, options.platform == .ios ? (options.ios?.target ?? .simulator).rawValue : nil]
            .compactMap { $0 }.joined(separator: "-")
        let engine = options.enginePackage.standardizedFileURL
        return EngineBuildCache.Key(platform: options.platform.rawValue,
                                    architecture: options.platform == .web ? "wasm32" : options.architecture.rawValue,
                                    configuration: options.configuration.rawValue, variant: variant, enginePath: engine.path,
                                    engineVersion: EngineBuildCache.engineVersion(of: engine),
                                    engineSources: EngineBuildCache.sourceHash(of: engine),
                                    toolchain: toolchain.trimmingCharacters(in: .whitespacesAndNewlines),
                                    sdk: sdk.trimmingCharacters(in: .whitespacesAndNewlines), flags: flags,
                                    layout: layout.map { "\($0.key)=\($0.value)" }.sorted())
    }

    /// Takes this export's engine cache entry (nil: the cache isn't used) and says what the build will do.
    func acquireEngineCache(progress: (@Sendable (String) -> Void)?) throws -> EngineBuildCache.Lease? {
        guard !options.useDocker else { return nil }
        guard usesEngineCache, let root = EngineBuildCache.root() else {
            let why = options.platform.isMobile ? "for \(options.platform.title) (not cached yet)"
                : options.engineCache == false ? "for this export" : "(\(EngineBuildCache.environmentKey)=off)"
            progress?("Engine cache off \(why): the engine builds in \(playerPackage.path)/.build")
            return nil
        }
        let key = engineCacheKey()
        let lease = try EngineBuildCache.acquire(key: key, root: root, progress: progress.map { report in { report($0) } })
        lease.preparePackage(playerPackage, engine: options.enginePackage)
        switch lease.state {
        case .cached:
            progress?("Engine: cached (\(key.title), Acro \(key.engineVersion)): compiling only \(options.gameTarget) and the player "
                      + "(\(lease.entry.path))")
        case .building:
            BuildOutput.report(.kind("engine"))
            progress?("Building engine (first time for \(key.title), Acro \(key.engineVersion): minutes; later exports of any "
                      + "project reuse it from \(lease.entry.path))")
        case .updating:
            progress?("Engine: its sources changed since the cached build for \(key.title): rebuilding what changed (\(lease.entry.path))")
        }
        return lease
    }

    /// After a successful build: marks the cache entry built, and says which modules were compiled.
    func finishEngineBuild(since start: Date, progress: (@Sendable (String) -> Void)?) -> [String] {
        engineLease?.markBuilt(package: playerPackage)
        let modules = EngineBuildCache.compiledModules(in: scratchFolder, since: start.addingTimeInterval(-1))
        let own: Set<String> = [options.gameTarget, playerTarget]
        let others = modules.filter { !own.contains($0) }
        if modules.isEmpty {
            progress?("Compiled nothing (up to date)")
        } else if others.isEmpty {
            progress?("Compiled \(modules.joined(separator: ", ")) (the engine was up to date)")
        } else {
            let names = others.prefix(12).joined(separator: ", ") + (others.count > 12 ? ", …" : "")
            progress?("Compiled \(modules.count) modules (\(names)\(own.intersection(modules).isEmpty ? "" : " and the game's"))")
        }
        return modules
    }

    /// `engineLease`'s state for the report ("off" without the cache, nil in Docker).
    var engineCacheState: String? {
        options.useDocker ? nil : engineLease?.state.rawValue ?? "off"
    }

    /// Cooks, builds and lays out the game. Blocks for seconds (minutes the first time the engine
    /// is built for the target, on this machine: EngineBuildCache); run it off the main thread.
    public func run(progress: (@Sendable (String) -> Void)? = nil) throws -> GameExportReport {
        let start = Date()
        if options.findsEnginePackage {
            progress?("Finding the engine's package")
            guard let engine = Self.findEnginePackage(from: options.gamePackage) else { throw GameExportError.noEnginePackage(options.gamePackage.path) }
            var found = self
            found.options.enginePackage = engine
            found.options.findsEnginePackage = false
            return try found.run(progress: progress, start: start)
        }
        return try run(progress: progress, start: start)
    }

    private func run(progress: (@Sendable (String) -> Void)?, start: Date) throws -> GameExportReport {
        let fm = FileManager.default
        let staging = options.output.appendingPathComponent(".\(options.name)-export", isDirectory: true)
        try? fm.removeItem(at: staging)
        try fm.createDirectory(at: staging, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: staging) }

        // 1. Cook (fast, and fails early on asset problems): a pack per texture family for a
        // multi-family Web export, else one.
        var cooks: [CookReport] = []
        let blobs = AssetPackFormat.PreparedBlobs()  // meshes and other shared blobs compress once for every family
        for plan in familyCookPlans.isEmpty ? [cookPlan] : familyCookPlans {
            let target = plan.options.target
            progress?("Cooking \(options.cook.scenes.joined(separator: ", ")) for \(target.platform.rawValue) (\(target.textureFamily.rawValue) textures)")
            let cook = try plan.run(to: staging, blobs: blobs)
            progress?("Cooked: \(cook.summary)")
            // The families' packs share everything but textures: their warnings are the same.
            if cooks.isEmpty { for warning in cook.warnings { progress?("Warning: \(warning)") } }
            cooks.append(cook)
        }

        // 2. Build the player, in the shared engine build cache's entry (EngineBuildCache.swift): held
        // until the products are copied out.
        try writePlayerPackage()
        var exporter = self
        exporter.engineLease = try acquireEngineCache(progress: progress)
        defer { exporter.engineLease?.release() }
        return try exporter.buildAndLayOut(cooks: cooks, staging: staging, start: start, progress: progress)
    }

    /// `run` from the build on, with `engineLease` taken.
    func buildAndLayOut(cooks: [CookReport], staging: URL, start: Date, progress: (@Sendable (String) -> Void)?) throws -> GameExportReport {
        let fm = FileManager.default
        let app = outputURL
        let cook = cooks[0]
        if options.platform == .web {
            let sources = options.gamePackage.appendingPathComponent("Sources/\(options.gameTarget)", isDirectory: true)
            if !options.sceneOnly, Self.importsFullFoundation(sourcesIn: sources) {
                progress?("Note: \(options.gameTarget) imports Foundation, so the web build links all of it (ICU included: "
                          + "about 35 MB more, 10 MB compressed). To leave it out, import it as "
                          + "`#if os(WASI) import WASIFoundation #else import Foundation #endif` (see docs/WebInternals.md)")
            }
            return try runWeb(cooks: cooks, start: start, progress: progress)
        }
        if options.platform == .ios { return try runIOS(cook: cook, start: start, progress: progress) }
        if options.platform == .android { return try runAndroid(cook: cook, start: start, progress: progress) }
        let built = options.useDocker ? try buildInDocker(staging: staging, progress: progress) : try buildNatively(progress: progress)

        // 3. Lay it out.
        progress?("Writing \(app.path)")
        try? fm.removeItem(at: app)
        let resources: URL
        let executableURL: URL
        if makesAppBundle {
            let contents = app.appendingPathComponent("Contents", isDirectory: true)
            resources = contents.appendingPathComponent("Resources", isDirectory: true)
            executableURL = contents.appendingPathComponent("MacOS/\(options.name)")
            try fm.createDirectory(at: executableURL.deletingLastPathComponent(), withIntermediateDirectories: true)
            try fm.createDirectory(at: resources, withIntermediateDirectories: true)
            try Data(infoPlist.utf8).write(to: contents.appendingPathComponent("Info.plist"))
        } else {
            resources = app
            executableURL = app.appendingPathComponent(options.name + executableSuffix)
            try fm.createDirectory(at: app, withIntermediateDirectories: true)
        }
        try fm.copyItem(at: built.executable, to: executableURL)
        for bundle in built.bundles { try fm.copyItem(at: bundle, to: resources.appendingPathComponent(bundle.lastPathComponent)) }
        let pack = resources.appendingPathComponent("\(options.name).pack")
        try fm.moveItem(at: URL(fileURLWithPath: cook.packPath), to: pack)
        // Streamed worlds' region packs go next to it (the base pack names them).
        for region in cook.regionPacks ?? [] {
            try fm.moveItem(at: URL(fileURLWithPath: region.file), to: resources.appendingPathComponent(region.file.pathLastComponent))
        }
        // Steam (Roadmap 7C): steam_appid.txt for development runs outside Steam (depots leave it out); before signing.
        if !options.server, let file = try Self.writeSteamAppID(runtime: options.cook.runtime, executable: executableURL) {
            progress?("Wrote \(file.lastPathComponent) (development runs; depots leave it out)")
        }
        if makesAppBundle {
            // Ad-hoc signature over the whole bundle (the linker signed only the executable).
            _ = GameModuleBuilder.run(["codesign", "--force", "--sign", "-", app.path], in: options.output)
        } else if options.cook.target.platform == .windows {
            // No run.sh, strip or ldd: the .exe finds its pack next to it, and the DLLs it loads go beside it.
            // Cross-compiled on a Mac: the Swift runtime's DLLs come from the Swift SDK's setup, not `Path`.
            let sources = Self.windowsLibraries(builtIn: built.executable.deletingLastPathComponent(),
                                                environment: ProcessInfo.processInfo.environment,
                                                runtime: crossCompilesWindows ? WindowsCrossToolchain.find().runtimeDLLs : nil)
            for source in sources {
                let destination = app.appendingPathComponent(source.lastPathComponent)
                guard !fm.fileExists(atPath: destination.path) else { continue }
                try fm.copyItem(at: source, to: destination)
            }
            progress?("Bundled \(sources.count) DLLs (Engine, the Swift runtime, zlib)")
        } else {
            if let libraries = built.libraries {
                // Built in Docker: stripped and its libraries collected in the container.
                for library in ((try? fm.contentsOfDirectory(atPath: libraries.path)) ?? []).sorted() {
                    let lib = app.appendingPathComponent("lib", isDirectory: true)
                    try fm.createDirectory(at: lib, withIntermediateDirectories: true)
                    try fm.copyItem(at: libraries.appendingPathComponent(library), to: lib.appendingPathComponent(library))
                    progress?("Bundled \(library)")
                }
            } else {
                // Debug info only: the symbols stay, so crash reports still have function names (about a quarter smaller).
                // A debug export keeps it, for the debugger.
                if options.configuration == .release, GameModuleBuilder.run(["strip", "-g", executableURL.path], in: options.output).succeeded {
                    progress?("Stripped debug info from \(options.name)")
                }
                for library in try bundleSharedLibraries(of: executableURL, into: app.appendingPathComponent("lib", isDirectory: true)) {
                    progress?("Bundled \(library)")
                }
            }
            let script = app.appendingPathComponent("run.sh")
            try Data(launcher.utf8).write(to: script)
            try fm.setAttributes([.posixPermissions: 0o755], ofItemAtPath: script.path)
        }
        if options.server {
            // How to run it, and (Linux) the image to run it in.
            try Data(serverReadme.utf8).write(to: app.appendingPathComponent("README.txt"))
            if options.cook.target.platform == .linux {
                try Data(serverDockerfile.utf8).write(to: app.appendingPathComponent("Dockerfile"))
            }
        }

        var report = GameExportReport(outputPath: app.path, executablePath: executableURL.path, packPath: pack.path, cook: cook,
                                      buildSeconds: built.seconds, totalSeconds: 0, executableBytes: Self.size(of: executableURL),
                                      totalBytes: Self.size(of: app), linking: "static")
        report.engineCache = engineCacheState
        report.compiledModules = built.compiledModules
        report.cook.packPath = pack.path
        report.totalSeconds = Date().timeIntervalSince(start)
        progress?(report.summary)
        return report
    }

    /// A built player: the executable, its resource bundles and (Docker) the libraries to bundle.
    struct BuiltPlayer {
        var executable: URL
        var bundles: [URL]
        /// A folder with the shared libraries for `lib/`, already collected (nil: collect them with `ldd`).
        var libraries: URL?
        var seconds: Double
        /// The modules the build compiled (nil: not known, Docker).
        var compiledModules: [String]? = nil
    }

    /// The executable file extension for the export's platform (".exe" on Windows).
    var executableSuffix: String { options.cook.target.platform == .windows ? ".exe" : "" }

    /// The last line of `output` that is an absolute path: `/...` or, on Windows, `C:\...` or `\\server\...`
    /// (`swift build --show-bin-path` can print warnings before it).
    static func lastAbsolutePath(in output: String) -> String? {
        output.split(whereSeparator: \.isNewline).map { $0.trimmingCharacters(in: .whitespaces) }.last { line in
            if line.hasPrefix("/") || line.hasPrefix("\\\\") { return true }
            let chars = Array(line.prefix(3))
            return chars.count == 3 && chars[0].isLetter && chars[1] == ":" && (chars[2] == "\\" || chars[2] == "/")
        }
    }

    /// Builds the player with this machine's toolchain.
    func buildNatively(progress: (@Sendable (String) -> Void)?) throws -> BuiltPlayer {
        progress?("Building \(options.gameTarget) with Engine (\(options.configuration.rawValue), \(options.architecture.rawValue)) "
                  + "(in \(playerPackage.path): \(buildCommand.joined(separator: " ")))")
        let started = Date()
        let build = GameModuleBuilder.run(buildEnvironment + buildCommand, in: playerPackage)
        guard build.succeeded else { throw GameExportError.buildFailed(build.output) }
        progress?(String(format: "Built in %.1f s", build.seconds))
        let binPath = GameModuleBuilder.run(buildEnvironment + [buildCommand[0], "build"] + buildFlags + ["--show-bin-path"], in: playerPackage)
        let shown = Self.lastAbsolutePath(in: binPath.output)
        let shownBin = binPath.succeeded ? shown.map { URL(fileURLWithPath: $0, isDirectory: true) } : nil
        let bin = (shownBin ?? scratchFolder.appendingPathComponent(options.configuration.rawValue, isDirectory: true))
            .resolvingSymlinksInPath()
        let executable = bin.appendingPathComponent(playerTarget + executableSuffix)
        guard FileManager.default.fileExists(atPath: executable.path) else { throw GameExportError.missingProduct(executable.path) }
        let modules = finishEngineBuild(since: started, progress: progress)
        let bundles = ((try? FileManager.default.contentsOfDirectory(atPath: bin.path)) ?? [])
            .filter { $0.hasSuffix(".bundle") || $0.hasSuffix(".resources") }.sorted().map { bin.appendingPathComponent($0) }
        return BuiltPlayer(executable: executable, bundles: bundles, libraries: nil, seconds: build.seconds, compiledModules: modules)
    }

    /// The DLLs a Windows export carries next to its .exe, as `Scripts/package-release.ps1` does
    /// for the editor: every DLL in the build's products folder (`Engine.dll` and the engine module DLLs: on Windows each engine module
    /// is a DLL, see Package.swift "Engine DLLs on Windows"), every DLL in the Swift runtime's folder (the one
    /// on `Path` holding `swiftCore.dll`: the standard library, Foundation, ICU…), and zlib's
    /// (`$ZLIB_DIR\bin\z*.dll` and `libz*.dll`, else `zlib1.dll`, `z.dll` or `libz.dll` on `Path`; vcpkg's
    /// zlib 1.4 builds `libz.dll`). The Vulkan loader comes
    /// with the GPU driver and GLFW is linked statically; the MSVC runtime is the player's
    /// Visual C++ Redistributable. One file per name, first found wins.
    /// `runtime`: the Swift runtime's folder, instead of the one on `Path` (cross-compiled exports;
    /// it also holds the MSVC runtime DLLs, so those ship too and no Redistributable is needed).
    static func windowsLibraries(builtIn bin: URL, environment: [String: String], runtime: URL? = nil) -> [URL] {
        let fm = FileManager.default
        func dlls(in folder: URL, matching keep: (String) -> Bool = { _ in true }) -> [URL] {
            ((try? fm.contentsOfDirectory(atPath: folder.path)) ?? []).sorted()
                .filter { $0.lowercased().hasSuffix(".dll") && keep($0.lowercased()) }
                .map { folder.appendingPathComponent($0) }
        }
        // Windows environment names are case-insensitive ("Path" or "PATH").
        let pathValue = environment.first { $0.key.uppercased() == "PATH" }?.value ?? ""
        let pathFolders = pathValue.split(separator: ";").map { URL(fileURLWithPath: String($0), isDirectory: true) }
        func onPath(_ name: String) -> URL? {
            pathFolders.lazy.map { $0.appendingPathComponent(name) }.first { fm.fileExists(atPath: $0.path) }
        }

        var found = dlls(in: bin)
        if let runtime {
            found += dlls(in: runtime)
        } else if let swiftCore = onPath("swiftCore.dll") {
            found += dlls(in: swiftCore.deletingLastPathComponent())
        }
        let zlibBin = environment.first { $0.key.uppercased() == "ZLIB_DIR" }.map {
            URL(fileURLWithPath: $0.value, isDirectory: true).appendingPathComponent("bin", isDirectory: true)
        }
        let zlib = zlibBin.map { dlls(in: $0) { $0.hasPrefix("z") || $0.hasPrefix("libz") } } ?? []
        found += zlib.isEmpty ? ["zlib1.dll", "z.dll", "libz.dll"].compactMap(onPath) : zlib

        var names = Set<String>()
        return found.filter { names.insert($0.lastPathComponent.lowercased()).inserted }
    }

    /// Shared libraries a Linux export carries in `lib/` (found through the executable's rpath,
    /// `$ORIGIN/lib`) because desktop distributions don't install them by default. The Vulkan
    /// loader, libX11 and zlib are left to the system: they come with any desktop that has GPU
    /// drivers, and the Vulkan loader has to match the installed drivers.
    static let bundledLibraryPrefixes = ["libglfw.so"]

    /// Copies the `bundledLibraryPrefixes` libraries `executable` links (per `ldd`) into `folder`;
    /// returns their names. Nothing when `ldd` isn't available.
    func bundleSharedLibraries(of executable: URL, into folder: URL) throws -> [String] {
        let ldd = GameModuleBuilder.run(["ldd", executable.path], in: options.output)
        guard ldd.succeeded else { return [] }
        var copied: [String] = []
        for (name, path) in Self.sharedLibraries(inLDDOutput: ldd.output)
        where Self.bundledLibraryPrefixes.contains(where: { name.hasPrefix($0) }) {
            let fm = FileManager.default
            try fm.createDirectory(at: folder, withIntermediateDirectories: true)
            // Under the soname the executable asks for, with the real file's contents (not a symlink).
            try fm.copyItem(at: URL(fileURLWithPath: path).resolvingSymlinksInPath(), to: folder.appendingPathComponent(name))
            copied.append(name)
        }
        return copied
    }

    /// `soname => /path` pairs from `ldd`'s output (libraries it found).
    static func sharedLibraries(inLDDOutput output: String) -> [(name: String, path: String)] {
        output.split(separator: "\n").compactMap { line in
            let parts = line.split(whereSeparator: { $0 == " " || $0 == "\t" })
            guard parts.count >= 3, parts[1] == "=>", parts[2].hasPrefix("/") else { return nil }
            return (String(parts[0]), String(parts[2]))
        }
    }

    var infoPlist: String {
        let identifier = "local.acro." + options.name.filter { $0.isLetter || $0.isNumber }.lowercased()
        return """
            <?xml version="1.0" encoding="UTF-8"?>
            <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
            <plist version="1.0">
            <dict>
            \t<key>CFBundleDevelopmentRegion</key>
            \t<string>en</string>
            \t<key>CFBundleExecutable</key>
            \t<string>\(Self.xml(options.name))</string>
            \t<key>CFBundleIdentifier</key>
            \t<string>\(identifier)</string>
            \t<key>CFBundleInfoDictionaryVersion</key>
            \t<string>6.0</string>
            \t<key>CFBundleName</key>
            \t<string>\(Self.xml(options.name))</string>
            \t<key>CFBundlePackageType</key>
            \t<string>APPL</string>
            \t<key>CFBundleShortVersionString</key>
            \t<string>1.0</string>
            \t<key>CFBundleVersion</key>
            \t<string>1</string>
            \t<key>LSMinimumSystemVersion</key>
            \t<string>14.0</string>
            \t<key>NSHighResolutionCapable</key>
            \t<true/>
            </dict>
            </plist>

            """
    }

    var launcher: String {
        let ports = options.server ? """
            # Ports: UDP 7777 (native clients), TCP 7778 (WebSocket: browsers and ws:// / wss:// clients;
            # --ws-port <n>, --cert chain.pem --key key.pem for wss://, --no-ws to turn it off), TCP 8080 (GET /healthz).

            """ : ""
        return """
        #!/bin/sh
        # Runs \(options.name) with its pack (generated by GameExporter).
        \(ports)here="$(cd "$(dirname "$0")" && pwd)"
        exec "$here/\(options.name)" --pack "$here/\(options.name).pack" "$@"

        """
    }

    /// A Docker image tag for the server export ("samplegame-server").
    var serverImageName: String {
        String(GameServerExport.imageTag(name: options.name, architecture: options.architecture).split(separator: ":")[0])
    }

    /// The Dockerfile next to a Linux server export: a plain Ubuntu image (no GPU, X11 or Vulkan
    /// libraries) running the server as an unprivileged user, saves in the /data volume, the
    /// health check through `--check-health`.
    var serverDockerfile: String {
        let exe = "/srv/game/\(options.name)"
        return """
            # Generated by GameExporter: the dedicated server for \(options.name) (docs/Server.md). Rewritten on every export.
            #   docker build -t \(serverImageName) .
            #   docker run -d --name \(serverImageName) --restart unless-stopped -p 7777:7777/udp -p 7778:7778 -p 8080:8080 \\
            #       -v \(serverImageName)-data:/data \(serverImageName)
            # Extra server flags go after the image name (--tick-rate 30 --max-clients 32 --save-slot world ...).
            FROM ubuntu:24.04
            # The executable links the Swift runtime statically; it needs only libc, libstdc++, zlib and libcurl (Foundation's
            # networking calls it) (no GPU, X11 or Vulkan libraries).
            RUN apt-get update && apt-get install -y --no-install-recommends libstdc++6 zlib1g libcurl4t64 && rm -rf /var/lib/apt/lists/* \\
             && useradd --system --home-dir /srv/game --shell /usr/sbin/nologin game && mkdir -p /data && chown game /data
            COPY . /srv/game
            USER game
            WORKDIR /srv/game
            ENV ENGINE_USER_DATA_DIR=/data
            VOLUME /data
            # Game traffic: UDP for native clients, WebSocket (TCP) for browsers (--ws-port; wss:// with --cert / --key,
            # e.g. a mounted Let's Encrypt chain and key), and the health endpoint (GET /healthz).
            EXPOSE 7777/udp 7778/tcp 8080/tcp
            HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 CMD ["\(exe)", "--check-health"]
            # SIGTERM (docker stop) shuts down gracefully: no new clients, saves, everyone disconnected.
            STOPSIGNAL SIGTERM
            ENTRYPOINT ["\(exe)", "--pack", "\(exe).pack"]
            CMD []

            """
    }

    /// README.txt of a server export.
    var serverReadme: String {
        let linux = options.cook.target.platform == .linux
        return """
            \(options.name): the dedicated server of \(options.gameTarget) (\(options.platform.rawValue) \(options.architecture.rawValue)),
            built by Acro \(EngineVersion.current). No window, GPU or audio: the game module's systems over the cooked start
            scene, at a fixed tick (20 Hz by default), served to clients over UDP and WebSocket (browsers) in the same world.
            See docs/Server.md in the engine.

              ./run.sh                                   serve on UDP 7777 and WebSocket 7778 (ws://), health on http://0.0.0.0:8080/healthz
              ./run.sh --ws-port 7778 --cert fullchain.pem --key privkey.pem    wss:// for web builds served over https
              ./run.sh --no-ws                           UDP only
              ./run.sh --port 7777 --tick-rate 20 --max-clients 16 --health-port 8080 --log json|text
              ./run.sh --avatars                         give each client a character it moves with NetCharacterInput
              ./run.sh --save-slot world --autosave 300  restore, autosave and save on shutdown (ENGINE_USER_DATA_DIR)
              ./\(options.name) --check-health               exit 0 when the local server's /healthz answers 200

            Logs: one JSON object per line on standard output (server.started, client.connected, client.disconnected,
            server.stats every minute, server.stopping, server.stopped). SIGTERM or Ctrl-C stops it gracefully.
            \(linux ? """

            Docker (this folder is the build context):
              docker build -t \(serverImageName) .
              docker run -d --name \(serverImageName) --restart unless-stopped -p 7777:7777/udp -p 7778:7778 -p 8080:8080 -v \(serverImageName)-data:/data \(serverImageName)
              (wss://: add -v /etc/letsencrypt:/certs:ro and, after the image name, --cert /certs/live/<host>/fullchain.pem --key /certs/live/<host>/privkey.pem)
            Web builds connect with ?server=ws://<host>:7778 (or wss://) on the page, or the project's Server URL setting.
              docker logs -f \(serverImageName)        curl http://<host>:8080/healthz        docker stop \(serverImageName)

            """ : "")
            """
    }

    static func literal(_ string: String) -> String {
        "\"" + string.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\"") + "\""
    }

    static func xml(_ string: String) -> String {
        string.replacingOccurrences(of: "&", with: "&amp;").replacingOccurrences(of: "<", with: "&lt;").replacingOccurrences(of: ">", with: "&gt;")
    }

    static func writeIfChanged(_ text: String, to url: URL) throws {
        let data = Data(text.utf8)
        if FileManager.default.contents(atPath: url.path) == data { return }
        try data.write(to: url, options: .engineAtomic)
    }

    /// Bytes of a file, or of everything in a folder.
    static func size(of url: URL) -> Int {
        let fm = FileManager.default
        var isFolder: ObjCBool = false
        guard fm.fileExists(atPath: url.path, isDirectory: &isFolder) else { return 0 }
        guard isFolder.boolValue else { return (try? fm.attributesOfItem(atPath: url.path)[.size] as? Int) ?? 0 }
        guard let files = fm.enumerator(at: url, includingPropertiesForKeys: [.fileSizeKey, .isRegularFileKey]) else { return 0 }
        var total = 0
        for case let file as URL in files {
            if (try? file.resourceValues(forKeys: [.isRegularFileKey]).isRegularFile) == true {
                total += (try? file.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
            }
        }
        return total
    }
}

