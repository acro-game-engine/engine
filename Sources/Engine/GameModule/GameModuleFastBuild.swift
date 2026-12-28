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

// Building a game module quickly, and games made of several targets.
//
// `swift build --target <game>` spends most of a reload planning: with nothing to compile it
// still takes ~0.5-1 s (load the manifest, resolve, plan the build graph, check every task),
// and a one-line change adds the compile. So `GameModuleBuilder.buildModule(to:)` builds once
// with `swift build -v`, keeps the `swiftc` command line SwiftPM used for the game target (a
// `GameModuleBuildPlan`, cached under `.build/game-modules/`), and from then on recompiles the
// game target and links the module in one `swiftc -emit-library` call (~0.4 s for SampleGame,
// against ~1.3-1.9 s for `swift build` + link). The game target is recompiled whole (as one
// module, no incremental state), so this pays off while it is small to medium; put stable code
// in library targets, which are linked from their SwiftPM-built objects.
//
// The plan is only used while it still describes the build; otherwise the reload falls back to
// `swift build` (which also captures a fresh plan) and says why:
// - Package.swift changed (targets, flags or dependencies may have);
// - a file of one of its library targets changed since the last full build, when SwiftPM
//   compiled them (only SwiftPM rebuilds those, and the target's own objects depend on their
//   modules; library targets compiled directly, below, are recompiled directly);
// - the direct compile failed for another reason than an error in the game's own sources.
// Files added to or removed from the game target don't need SwiftPM: the plan's command takes
// the file list, which is the target folder's Swift files now, minus the ones the package
// excludes (`swift package describe` lists the target's sources; files in the folder it left
// out stay out), plus generated sources the plan compiled from outside the folder.
//
// The first build of a new game package: SwiftPM would compile the whole engine into the
// game package's own `.build` (minutes in release) only for the module to bind to the running
// editor's copy of Engine anyway. So when there is no plan yet the plans are made up instead
// (`GameModuleBuildPlan.direct`), when the game allows it: the game target and the library
// targets it depends on in its own package, all Swift, depending on no other package's product
// than `Engine`, without resources, plugins or C/C++ settings. Their `swiftSettings` (defines,
// unsafe flags, features, language mode) and linker settings are passed on
// (`GameTargetSettings`). Each library target is compiled with one `swiftc` call, dependencies
// first, into `.build/game-modules/<config>-libraries/` (a module and one object), then the game
// target against them and the host's own compiled modules (`GameModuleHost`, GameModuleHost.swift:
// the folder of a development build's executable, or the copy an installed editor ships in its
// `EngineModules` folder), linking their objects into the module. Later reloads recompile a
// library target (and the ones after it) only when its files changed. Anything else (other
// packages' products, resources, C targets, C settings, missing host modules, or a failed
// compile for another reason than the game's own errors, such as a compiler that isn't the one
// the host was built with) goes through `swift build`, with the reason in the build report.
// `GAME_MODULE_FAST_BUILD=0` turns the fast path off.
//
// Library targets: `describeTargets()` runs `swift package describe` (cached while
// Package.swift is unchanged; like `dump-package`, it reads the manifest without fetching or
// building the engine, so it works for an installed editor with no engine checkout) and takes
// the game target's transitive target dependencies minus Engine and Engine's own dependencies
// (the host has those). Their objects (SwiftPM's, or the direct compiles') are linked into the
// module with the game's. Dependencies on other packages' products aren't followed (their code
// isn't linked; such games need a prebuilt `library` and their own build command).

/// A game's targets, from `swift package describe`.
public struct GamePackageTargets: Codable, Sendable, Equatable {
    /// The game target.
    public var target: String
    /// Library targets the game target depends on, directly or not, that the host doesn't
    /// contain (outside Engine and its dependencies); dependencies first.
    public var libraryTargets: [String]
    /// Every one of those targets' source folders (absolute paths), the game target's included.
    public var folders: [String: String]
    /// The game target's Swift sources SwiftPM compiles (absolute, sorted); nil when unknown
    /// (a cache from before these were kept).
    public var sources: [String]?
    /// Swift files in the game target's folder that SwiftPM leaves out (`exclude:`), from the
    /// folder's listing when the package was described; nil when unknown.
    public var excludedSources: [String]?
    /// Products of other packages the game target uses ("Engine").
    public var productDependencies: [String]?
    /// Why the game target can't be compiled directly against the host's modules before a
    /// first `swift build` (see the notes at the top of the file), as far as the description
    /// tells; nil when nothing in it prevents that.
    public var directBlocker: String?
    /// The library targets' Swift sources SwiftPM compiles (absolute, sorted), by target; nil
    /// when unknown (a cache from before these were kept).
    public var librarySources: [String: [String]]?
    /// Swift files in the library targets' folders that SwiftPM leaves out (`exclude:`).
    public var excludedLibrarySources: [String]?

    public init(target: String, libraryTargets: [String], folders: [String: String], sources: [String]? = nil,
                excludedSources: [String]? = nil, productDependencies: [String]? = nil, directBlocker: String? = nil,
                librarySources: [String: [String]]? = nil, excludedLibrarySources: [String]? = nil) {
        self.target = target
        self.libraryTargets = libraryTargets
        self.folders = folders
        self.sources = sources
        self.excludedSources = excludedSources
        self.productDependencies = productDependencies
        self.directBlocker = directBlocker
        self.librarySources = librarySources
        self.excludedLibrarySources = excludedLibrarySources
    }

    /// From `swift package describe --type json` output for the package at `packageURL`; the
    /// host provides `hostTargets` and their dependencies.
    public static func from(description json: Data, target: String, packageURL: URL,
                            hostTargets: Set<String> = ["Engine"]) throws -> GamePackageTargets {
        struct Description: Decodable {
            struct Target: Decodable {
                var name: String
                var path: String
                var target_dependencies: [String]?
                var product_dependencies: [String]?
                var module_type: String?
                var sources: [String]?
                var resources: [Resource]?
                struct Resource: Decodable {}
            }
            var targets: [Target]
        }
        let description = try JSONDecoder().decode(Description.self, from: json)
        let byName = Dictionary(description.targets.map { ($0.name, $0) }, uniquingKeysWith: { first, _ in first })
        guard byName[target] != nil else { throw GameModuleError.buildFailed("No target '\(target)' in \(packageURL.path)") }
        // Everything the host links: its targets and their closure.
        var host = Set<String>()
        func addHost(_ name: String) {
            guard host.insert(name).inserted else { return }
            for dependency in byName[name]?.target_dependencies ?? [] { addHost(dependency) }
        }
        hostTargets.forEach(addHost)
        // The game's closure outside it, dependencies before dependents.
        var ordered: [String] = []
        var seen = Set<String>()
        func visit(_ name: String) {
            guard !host.contains(name), seen.insert(name).inserted, let info = byName[name] else { return }
            for dependency in info.target_dependencies ?? [] { visit(dependency) }
            ordered.append(name)
        }
        visit(target)
        var folders: [String: String] = [:]
        for name in ordered {
            let path = byName[name]!.path
            folders[name] = (path.hasPrefix("/") ? URL(fileURLWithPath: path) : packageURL.appendingPathComponent(path)).standardizedFileURL.path
        }
        let game = byName[target]!
        let libraries = ordered.filter { $0 != target }
        let products = game.product_dependencies ?? []
        // Library targets are compiled directly too (in dependency order), when each of them
        // could be on its own: Swift, no resources, no other package's products.
        var blocker: String?
        for name in libraries + [target] where blocker == nil {
            let info = byName[name]!
            let what = name == target ? "it" : "its library target \(name)"
            if let other = (info.product_dependencies ?? []).first(where: { $0 != "Engine" }) {
                blocker = "\(what) uses another package's product (\(other))"
            } else if let type = info.module_type, type != "SwiftTarget" {
                blocker = "\(what) isn't a Swift target (\(type))"
            } else if !(info.resources ?? []).isEmpty {
                blocker = name == target ? "it has resources" : "\(what) has resources"
            }
        }
        func swiftSources(of name: String) -> [String]? {
            let folder = URL(fileURLWithPath: folders[name]!, isDirectory: true)
            return byName[name]!.sources.map { list in
                list.filter { $0.hasSuffix(".swift") }.map { folder.appendingPathComponent($0).standardizedFileURL.path }.sorted()
            }
        }
        var librarySources: [String: [String]] = [:]
        for name in libraries { librarySources[name] = swiftSources(of: name) }
        let known = librarySources.count == libraries.count
        if blocker == nil, !known { blocker = "the package description has no source lists" }
        return GamePackageTargets(target: target, libraryTargets: libraries, folders: folders, sources: swiftSources(of: target),
                                  productDependencies: products, directBlocker: blocker,
                                  librarySources: known ? librarySources : nil)
    }
}

/// What SwiftPM would pass the compiler (and the linker) for a target's settings in its
/// manifest, for a compile without SwiftPM (`GameModuleBuildPlan.direct`).
public struct GameTargetSettings: Codable, Sendable, Equatable {
    /// `-D` defines, `unsafeFlags`, upcoming and experimental features.
    public var swiftFlags: [String]
    /// `linkedLibrary` / `linkedFramework` and linker `unsafeFlags` (the module's link).
    public var linkFlags: [String]
    /// `swiftLanguageMode`, when set.
    public var languageMode: String?

    public init(swiftFlags: [String] = [], linkFlags: [String] = [], languageMode: String? = nil) {
        self.swiftFlags = swiftFlags
        self.linkFlags = linkFlags
        self.languageMode = languageMode
    }

    /// Why settings can't be applied without SwiftPM.
    struct Unsupported: Error, Equatable {
        var reason: String
    }

    /// The name SwiftPM's conditions use for this platform.
    static var platformName: String {
        #if os(macOS)
        "macos"
        #elseif os(Linux)
        "linux"
        #elseif os(Windows)
        "windows"
        #else
        "unknown"
        #endif
    }

    /// From a target's `settings` in `swift package dump-package` output, for `configuration`
    /// on `platform`; or why they can't be applied without SwiftPM (C/C++ settings, settings
    /// this doesn't know).
    static func from(dump settings: [[String: Any]], configuration: String,
                     platform: String = platformName) -> Result<GameTargetSettings, Unsupported> {
        var result = GameTargetSettings()
        for setting in settings {
            if let condition = setting["condition"] as? [String: Any] {
                if let names = condition["platformNames"] as? [String], !names.isEmpty, !names.contains(platform) { continue }
                if let config = condition["config"] as? String, config != configuration { continue }
                if let traits = condition["traits"], !(traits is NSNull), !((traits as? [Any])?.isEmpty ?? false) {
                    return .failure(Unsupported(reason: "a build setting depends on package traits"))
                }
            }
            let tool = setting["tool"] as? String ?? "?"
            guard let kind = setting["kind"] as? [String: Any], kind.count == 1, let (name, value) = kind.first else {
                return .failure(Unsupported(reason: "a \(tool) build setting it can't read"))
            }
            let argument = (value as? [String: Any])?["_0"]
            switch (tool, name, argument) {
            case ("swift", "define", let define as String): result.swiftFlags.append("-D\(define)")
            case ("swift", "unsafeFlags", let flags as [String]): result.swiftFlags += flags
            case ("swift", "enableUpcomingFeature", let feature as String): result.swiftFlags += ["-enable-upcoming-feature", feature]
            case ("swift", "enableExperimentalFeature", let feature as String): result.swiftFlags += ["-enable-experimental-feature", feature]
            case ("swift", "swiftLanguageMode", let mode as String), ("swift", "swiftLanguageVersion", let mode as String):
                result.languageMode = mode
            case ("linker", "linkedLibrary", let library as String): result.linkFlags.append("-l\(library)")
            case ("linker", "linkedFramework", let framework as String): result.linkFlags += ["-framework", framework]
            case ("linker", "unsafeFlags", let flags as [String]): result.linkFlags += flags
            case ("c", _, _), ("cxx", _, _): return .failure(Unsupported(reason: "it has C/C++ settings (\(name))"))
            default: return .failure(Unsupported(reason: "a \(tool) setting the direct compile doesn't apply (\(name))"))
            }
        }
        return .success(result)
    }
}

/// How SwiftPM compiled a game target, kept so it can be compiled again with one `swiftc` call
/// (see the notes at the top of the file).
public struct GameModuleBuildPlan: Codable, Sendable, Equatable {
    public var target: String
    /// `swiftc` (absolute) and the arguments SwiftPM gave it, minus sources, outputs and
    /// incremental-build bookkeeping.
    public var arguments: [String]
    /// The sources it compiled (absolute paths, sorted).
    public var sources: [String]

    public init(target: String, arguments: [String], sources: [String]) {
        self.target = target
        self.arguments = arguments
        self.sources = sources
    }

    /// The plan in `swift build -v` output, if the build compiled `target` (nil when it was up
    /// to date: nothing to learn from). Response files (`@file`) are read for the source list.
    public static func capture(fromBuildOutput output: String, target: String) -> GameModuleBuildPlan? {
        let lines = output.split(separator: "\n").map(String.init)
        // swift-build backend: "builtin-Swift-Compilation -- /…/swiftc …"; native: "/…/swiftc …".
        let candidates = lines.filter { $0.contains("swiftc") && $0.contains("-module-name") }
        let preferred = candidates.first { $0.contains("builtin-Swift-Compilation -- ") } ?? candidates.first
        for line in [preferred].compactMap({ $0 }) + candidates {
            let words = shellWords(line)
            guard let start = words.firstIndex(where: { $0 == "swiftc" || $0.hasSuffix("/swiftc") }),
                  let nameIndex = words.firstIndex(of: "-module-name"), nameIndex + 1 < words.count,
                  words[nameIndex + 1] == target else { continue }
            if let plan = make(target: target, words: Array(words[start...])) { return plan }
        }
        return nil
    }

    private static let droppedFlags: Set<String> = [
        "-c", "-enable-batch-mode", "-incremental", "-save-temps", "-emit-dependencies", "-emit-module",
        "-serialize-diagnostics", "-emit-objc-header", "-experimental-emit-module-separately", "-emit-const-values",
        "-color-diagnostics", "-parseable-output", "-validate-clang-modules-once", "-emit-module-interface",
        "-emit-library", "-whole-module-optimization", "-wmo", "-no-whole-module-optimization",
    ]
    private static let droppedWithValue: Set<String> = [
        "-o", "-output-file-map", "-emit-module-path", "-dependency-scan-serialize-diagnostics-path", "-emit-objc-header-path",
        "-index-store-path", "-const-gather-protocols-list", "-clang-build-session-file", "-emit-module-interface-path",
        "-emit-private-module-interface-path", "-emit-module-source-info-path", "-emit-module-doc-path",
        "-emit-abi-descriptor-path", "-index-file-path", "-index-unit-output-path", "-module-link-name",
    ]

    private static func make(target: String, words: [String]) -> GameModuleBuildPlan? {
        var arguments: [String] = []
        var sources: [String] = []
        var i = 0
        while i < words.count {
            let word = words[i]
            if droppedFlags.contains(word) { i += 1; continue }
            if droppedWithValue.contains(word) { i += 2; continue }
            // Frontend-only shortcuts for module emission (they skip function bodies).
            if word == "-Xfrontend", i + 1 < words.count, words[i + 1].hasPrefix("-experimental-skip") { i += 2; continue }
            if word.hasPrefix("@"), i > 0 {
                guard let list = try? String(contentsOfFile: String(word.dropFirst()), encoding: .utf8) else { return nil }
                sources += list.split(whereSeparator: \.isNewline).map { shellWords(String($0)).first ?? String($0) }
                i += 1
                continue
            }
            if i > 0, word.hasSuffix(".swift"), !word.hasPrefix("-") {
                sources.append(word)
                i += 1
                continue
            }
            arguments.append(word)
            i += 1
        }
        guard !sources.isEmpty else { return nil }
        return GameModuleBuildPlan(target: target, arguments: arguments, sources: sources.map(standardPath).sorted())
    }

    /// The command that compiles `sources` and links them, with `objects`, into `output`.
    public func command(sources: [String], objects: [URL], output: URL) -> [String] {
        arguments + sources + objects.map(\.path) + ["-emit-library", "-o", output.path] + GameModuleBuilder.undefinedSymbolFlags
    }

    /// What to compile now: the Swift files in the target's folder (`folderFiles`) minus the
    /// ones the package excludes, plus the plan's sources from outside the folder (generated
    /// by SwiftPM) that still exist. Files added to or removed from the folder since the plan
    /// was made come and go with it. Sorted.
    public func currentSources(folder: String, folderFiles: [String], excluded: Set<String>,
                               exists: (String) -> Bool = { FileManager.default.fileExists(atPath: $0) }) -> [String] {
        let inside = folder.hasSuffix("/") ? folder : folder + "/"
        let generated = sources.filter { !$0.hasPrefix(inside) && exists($0) }
        return (folderFiles.filter { !excluded.contains($0) } + generated).sorted()
    }

    /// A plan made without SwiftPM (see the notes at the top of the file): `target`'s sources
    /// compiled against the host's modules, the way SwiftPM would for a plain library target in
    /// `configuration`. `packageName` is the game package's identity (its folder's name).
    /// `settings` are the target's own (`swiftSettings` and, for the game target, the linker
    /// settings of it and its library targets); `searchPaths` are folders with the game's library
    /// targets' modules.
    public static func direct(target: String, sources: [String], host: GameModuleHost, configuration: String,
                              packageName: String, swiftVersion: Int, macOSVersion: String? = nil,
                              settings: GameTargetSettings = GameTargetSettings(), searchPaths: [String] = []) -> GameModuleBuildPlan {
        var arguments = ["swiftc", "-module-name", target]
        if !sources.contains(where: { URL(fileURLWithPath: $0).lastPathComponent == "main.swift" }) {
            arguments.append("-parse-as-library")
        }
        let package = String(packageName.unicodeScalars.map { CharacterSet.alphanumerics.contains($0) && $0.isASCII ? Character($0) : "_" })
        arguments += ["-package-name", package, "-swift-version", settings.languageMode ?? "\(swiftVersion)"]
        arguments += platformTargetArguments(macOSVersion: macOSVersion)
        // Debug info in both, as SwiftPM does (lldb breakpoints in game code).
        arguments += configuration == "release" ? ["-O", "-g"] : ["-Onone", "-g", "-DDEBUG"]
        arguments += ["-DSWIFT_PACKAGE", "-DSWIFT_MODULE_RESOURCE_BUNDLE_UNAVAILABLE"]
        arguments += host.compilerArguments + searchPaths.flatMap { ["-I", $0] }
        arguments += settings.swiftFlags + settings.linkFlags
        return GameModuleBuildPlan(target: target, arguments: arguments, sources: sources.sorted())
    }

    /// `-target` for the platform's minimum version, as SwiftPM passes it (macOS only: elsewhere
    /// the default is right).
    static func platformTargetArguments(macOSVersion: String?) -> [String] {
        #if os(macOS)
        #if arch(arm64)
        let architecture = "arm64"
        #else
        let architecture = "x86_64"
        #endif
        return ["-target", "\(architecture)-apple-macos\(macOSVersion ?? "14.0")"]
        #else
        return []
        #endif
    }

    /// The command that compiles a library target's `sources` (a plan from `direct`) into
    /// `<folder>/<target>.swiftmodule` and one object, `<folder>/<target>.o`, for the game
    /// target to import and the module to link.
    public func libraryCommand(sources: [String], folder: URL) -> [String] {
        arguments + sources + ["-whole-module-optimization", "-c", "-emit-module",
                               "-emit-module-path", folder.appendingPathComponent("\(target).swiftmodule").path,
                               "-o", folder.appendingPathComponent("\(target).o").path]
    }

    /// The command that only type-checks `sources` (no code generated, nothing written).
    public func typecheckCommand(sources: [String]) -> [String] {
        arguments + sources + ["-typecheck"]
    }

    /// Splits a shell-quoted command line: whitespace separates words; `'…'`, `"…"` and `\x`
    /// quote (swift-build escapes `=` as `\=`).
    static func shellWords(_ line: String) -> [String] {
        var words: [String] = []
        var current = ""
        var inWord = false
        var quote: Character?
        var escaped = false
        for c in line {
            if escaped {
                current.append(c)
                escaped = false
                inWord = true
            } else if c == "\\" && quote != "'" {
                escaped = true
            } else if let open = quote {
                if c == open { quote = nil } else { current.append(c) }
            } else if c == "'" || c == "\"" {
                quote = c
                inWord = true
            } else if c == " " || c == "\t" {
                if inWord { words.append(current) }
                current = ""
                inWord = false
            } else {
                current.append(c)
                inWord = true
            }
        }
        if inWord { words.append(current) }
        return words
    }

    static func standardPath(_ path: String) -> String {
        URL(fileURLWithPath: path).standardizedFileURL.resolvingSymlinksInPath().path
    }
}

/// What `GameModuleBuilder.buildModule(to:)` did.
public struct GameModuleBuildOutcome: Sendable {
    public enum Mode: String, Codable, Sendable {
        /// `swift build` (or the build command), then a link of the targets' objects.
        case swiftBuild
        /// One direct `swiftc` call compiled the game target and linked the module.
        case swiftc
    }

    public var mode: Mode
    /// The build step (`swift build`, or the `swiftc` call); its output.
    public var build: GameModuleBuilder.StepResult
    /// The link, after `swift build`.
    public var link: GameModuleBuilder.StepResult?
    /// Why the fast path wasn't used (nil when it was, or isn't available: a build command).
    public var fallbackReason: String?
    /// The failure, when the module wasn't produced (the build's output is in `build`).
    public var error: GameModuleError?
}

extension GameModuleBuilder {
    /// Where plans and target lists are cached: `.build/game-modules/` in the package.
    public var cacheFolder: URL {
        packageURL.appendingPathComponent(".build", isDirectory: true).appendingPathComponent("game-modules", isDirectory: true)
    }

    private struct Cache: Codable {
        var manifestDate: Date
        var targets: GamePackageTargets?
        var plan: GameModuleBuildPlan?
        /// When `swift build` last succeeded: library targets' files newer than this need another.
        var lastFullBuild: Date?
        /// What compiling without SwiftPM needs from the manifest (`swift package dump-package`).
        var manifest: ManifestFacts?
        /// The host modules folder `plan` was made against, when it was made without SwiftPM.
        var directHost: String?
        /// The game's library targets' plans, when `plan` was made without SwiftPM and the game
        /// has library targets: compiled into `directLibrariesFolder`, in this order.
        var directLibraries: [GameModuleBuildPlan]?
        /// When each of those was last compiled, and from which sources.
        var librariesBuilt: [String: Date]?
        var librariesBuiltSources: [String: [String]]?
        /// The cache's layout (`cacheFormat`); older caches' target lists and manifest facts are
        /// read again.
        var format: Int?
    }

    /// 2: library targets' sources and settings (direct library compiles).
    private static let cacheFormat = 2

    /// Where library targets compiled without SwiftPM go (`<Target>.swiftmodule`, `<Target>.o`).
    public var directLibrariesFolder: URL {
        cacheFolder.appendingPathComponent("\(configuration)-libraries", isDirectory: true)
    }

    /// The parts of the manifest a plan made without SwiftPM depends on.
    struct ManifestFacts: Codable, Equatable {
        var swiftVersion: Int
        var macOSVersion: String?
        /// Why the game target (or one of its library targets) needs SwiftPM (C settings,
        /// plugins…), or nil.
        var blocker: String?
        /// The game target's and its library targets' settings, by target (nil: none).
        var settings: [String: GameTargetSettings]?

        /// From `swift package dump-package` output, for the game `target` and its `libraries`
        /// built in `configuration`.
        static func from(dump json: Data, target: String, libraries: [String] = [],
                         configuration: String = "debug") throws -> ManifestFacts {
            guard let root = try JSONSerialization.jsonObject(with: json) as? [String: Any],
                  let targets = root["targets"] as? [[String: Any]],
                  targets.contains(where: { $0["name"] as? String == target }) else {
                throw GameModuleError.buildFailed("No target '\(target)' in the manifest")
            }
            let tools = ((root["toolsVersion"] as? [String: Any])?["_version"] as? String) ?? "5.9"
            let major = Int(tools.split(separator: ".").first ?? "5") ?? 5
            let macOS = (root["platforms"] as? [[String: Any]])?.first { $0["platformName"] as? String == "macos" }?["version"] as? String
            var blocker: String?
            var settings: [String: GameTargetSettings] = [:]
            if let languages = root["swiftLanguageVersions"], !(languages is NSNull) {
                blocker = "the package sets Swift language versions"
            }
            for name in libraries + [target] where blocker == nil {
                guard let info = targets.first(where: { $0["name"] as? String == name }) else {
                    blocker = "no target '\(name)' in the manifest"
                    break
                }
                let what = name == target ? "the target" : "library target \(name)"
                func nonEmpty(_ key: String) -> Bool {
                    guard let value = info[key], !(value is NSNull) else { return false }
                    return !((value as? [Any])?.isEmpty ?? false)
                }
                if nonEmpty("pluginUsages") {
                    blocker = "\(what) uses build plugins"
                } else if nonEmpty("resources") {
                    blocker = "\(what) has resources"
                } else if let type = info["type"] as? String, type != "regular" {
                    blocker = "\(what) is a \(type) target"
                } else if nonEmpty("settings") {
                    switch GameTargetSettings.from(dump: info["settings"] as? [[String: Any]] ?? [], configuration: configuration) {
                    case .success(let found): settings[name] = found
                    case .failure(let unsupported): blocker = "\(what) has build settings: \(unsupported.reason)"
                    }
                }
            }
            return ManifestFacts(swiftVersion: major >= 6 ? 6 : 5, macOSVersion: macOS, blocker: blocker,
                                 settings: settings.isEmpty ? nil : settings)
        }
    }

    private var cacheURL: URL { cacheFolder.appendingPathComponent("\(configuration)-\(target).json") }
    private var manifestDate: Date { Self.modificationDate(packageURL.appendingPathComponent("Package.swift")) ?? .distantPast }

    private func loadCache() -> Cache? {
        guard let data = try? Data(contentsOf: cacheURL), var cache = try? JSONDecoder().decode(Cache.self, from: data),
              cache.manifestDate == manifestDate else { return nil }
        if (cache.format ?? 1) < Self.cacheFormat {
            cache.targets = nil
            cache.manifest = nil
        }
        return cache
    }

    private func saveCache(_ cache: Cache) {
        var cache = cache
        cache.format = Self.cacheFormat
        try? FileManager.default.createDirectory(at: cacheFolder, withIntermediateDirectories: true)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try? encoder.encode(cache).write(to: cacheURL, options: .engineAtomic)
    }

    /// The game's targets (`swift package describe`, cached while Package.swift is unchanged).
    /// Blocks.
    public func describeTargets() throws -> GamePackageTargets {
        if let targets = loadCache()?.targets { return targets }
        // A scratch path of its own: the package's `.build` may be locked by a running
        // `swift build` / `swift test` (the editor's own build, or the one running the tests),
        // and describe would wait for it. A timeout keeps it from hanging the editor anyway;
        // then the shared path is tried once (packages whose dependencies would need resolving).
        let scratch = cacheFolder.appendingPathComponent("describe", isDirectory: true).path
        var result = Self.runCapturingOutput(["swift", "package", "--scratch-path", scratch, "describe", "--type", "json"],
                                             in: packageURL, timeout: 30)
        if !result.succeeded {
            result = Self.runCapturingOutput(["swift", "package", "describe", "--type", "json"], in: packageURL, timeout: 30)
        }
        guard result.succeeded, let start = result.output.firstIndex(of: "{") else {
            throw GameModuleError.buildFailed("swift package describe failed:\n\(result.output)")
        }
        var targets = try GamePackageTargets.from(description: Data(result.output[start...].utf8), target: target, packageURL: packageURL)
        // Swift files in the folder SwiftPM doesn't compile stay out of direct compiles.
        if let sources = targets.sources?.map(GameModuleBuildPlan.standardPath) {
            let compiled = Set(sources)
            targets.sources = sources.sorted()
            targets.excludedSources = folderSwiftFiles(targets.folders[target] ?? sourceFolder(of: target)).filter { !compiled.contains($0) }
        }
        if let libraries = targets.librarySources {
            var excluded: [String] = []
            for (name, sources) in libraries {
                let compiled = Set(sources.map(GameModuleBuildPlan.standardPath))
                targets.librarySources?[name] = compiled.sorted()
                excluded += folderSwiftFiles(targets.folders[name] ?? sourceFolder(of: name)).filter { !compiled.contains($0) }
            }
            targets.excludedLibrarySources = excluded.sorted()
        }
        var cache = loadCache() ?? Cache(manifestDate: manifestDate)
        cache.targets = targets
        saveCache(cache)
        return targets
    }

    /// The cached plan, if any (for tests and `game.info`).
    public var cachedPlan: GameModuleBuildPlan? { loadCache()?.plan }

    /// Builds the game and links the module at `output` (see the notes at the top of the file):
    /// with a usable plan, one `swiftc` call; otherwise `swift build -v` (capturing a plan) and
    /// a link of the game's targets' objects. Without a plan yet, a plan against `host`'s
    /// modules when the game allows it (`GameModuleBuildPlan.direct`). With `allowFull` false
    /// it never runs `swift build`: the outcome then has `fallbackReason` and an error instead.
    /// Blocks for seconds; run it off the main thread.
    public func buildModule(to output: URL, allowFast: Bool = true, allowFull: Bool = true,
                            host: GameModuleHost? = GameModuleHost.current) -> GameModuleBuildOutcome {
        var builder = self
        if let targets = try? describeTargets() { builder.libraryTargets = targets.libraryTargets }
        let fastAllowed = allowFast && buildCommand == nil && ProcessInfo.processInfo.environment["GAME_MODULE_FAST_BUILD"] != "0"
            && Self.fastBuildSupported
        var fallbackReason: String?
        if fastAllowed {
            switch builder.fastBuild(to: output, host: host) {
            case .built(let outcome): return outcome
            case .notUsable(let reason): fallbackReason = reason
            }
        }
        guard allowFull else {
            let reason = fallbackReason ?? "the direct swiftc path is off"
            return GameModuleBuildOutcome(mode: .swiftc, build: StepResult(succeeded: false, output: reason, seconds: 0), link: nil,
                                          fallbackReason: reason, error: .unsupported)
        }
        return builder.fullBuild(to: output, fallbackReason: fallbackReason)
    }

    /// Whether a build now would be one direct `swiftc` call (a plan is cached, or one can be
    /// made against `host`), without running anything slow (describe and dump-package results
    /// are cached; their first run takes about a second). Blocks.
    public func canBuildDirectly(host: GameModuleHost? = GameModuleHost.current) -> Bool {
        guard buildCommand == nil, Self.fastBuildSupported, ProcessInfo.processInfo.environment["GAME_MODULE_FAST_BUILD"] != "0" else {
            return false
        }
        if loadCache()?.plan != nil { return true }
        if case .success = directPlan(host: host) { return true }
        return false
    }

    /// Plans made without SwiftPM: the game target's and its library targets'.
    private struct DirectPlans {
        var game: GameModuleBuildPlan
        /// Dependencies first.
        var libraries: [GameModuleBuildPlan]
    }

    /// Plans against `host`'s modules (see the notes at the top of the file), or why not.
    private func directPlan(host: GameModuleHost?) -> Result<DirectPlans, GameModuleError> {
        guard let host else {
            if let problem = GameModuleHost.problem { return .failure(.buildFailed(problem)) }
            return .failure(.buildFailed("the editor's compiled engine modules weren't found (an installed editor has them in its \(GameModuleBundle.folderName) folder; a development build beside its executable; ACRO_HOST_MODULES names another folder)"))
        }
        let targets: GamePackageTargets
        do { targets = try describeTargets() } catch { return .failure(.buildFailed("\(error)")) }
        if let blocker = targets.directBlocker { return .failure(.buildFailed(blocker)) }
        guard let excluded = targets.excludedSources, targets.productDependencies != nil,
              targets.libraryTargets.isEmpty || targets.librarySources != nil else {
            return .failure(.buildFailed("the package description is from an older editor"))
        }
        let facts: ManifestFacts
        if let cached = loadCache()?.manifest {
            facts = cached
        } else {
            let scratch = cacheFolder.appendingPathComponent("describe", isDirectory: true).path
            let result = Self.runCapturingOutput(["swift", "package", "--scratch-path", scratch, "dump-package"], in: packageURL, timeout: 30)
            guard result.succeeded, let start = result.output.firstIndex(of: "{") else {
                return .failure(.buildFailed("swift package dump-package failed:\n\(result.output)"))
            }
            do {
                facts = try ManifestFacts.from(dump: Data(result.output[start...].utf8), target: target,
                                               libraries: targets.libraryTargets, configuration: configuration)
            } catch {
                return .failure(.buildFailed("\(error)"))
            }
            var cache = loadCache() ?? Cache(manifestDate: manifestDate)
            cache.manifest = facts
            saveCache(cache)
        }
        if let blocker = facts.blocker { return .failure(.buildFailed(blocker)) }
        let packageName = packageURL.standardizedFileURL.lastPathComponent
        let librariesFolder = GameModuleBuildPlan.standardPath(directLibrariesFolder.path)
        var libraries: [GameModuleBuildPlan] = []
        var linkFlags: [String] = []
        for name in targets.libraryTargets {
            let sources = currentLibrarySources(name, targets: targets)
            guard !sources.isEmpty else { return .failure(.buildFailed("library target \(name) has no Swift files")) }
            let settings = facts.settings?[name] ?? GameTargetSettings()
            linkFlags += settings.linkFlags
            libraries.append(.direct(target: name, sources: sources, host: host, configuration: configuration, packageName: packageName,
                                     swiftVersion: facts.swiftVersion, macOSVersion: facts.macOSVersion,
                                     settings: GameTargetSettings(swiftFlags: settings.swiftFlags, languageMode: settings.languageMode),
                                     searchPaths: [librariesFolder]))
        }
        let folder = sourceFolder(of: target)
        let sources = folderSwiftFiles(folder).filter { !excluded.contains($0) }
        guard !sources.isEmpty else { return .failure(.buildFailed("\(target) has no Swift files")) }
        var settings = facts.settings?[target] ?? GameTargetSettings()
        settings.linkFlags += linkFlags
        let game = GameModuleBuildPlan.direct(target: target, sources: sources, host: host, configuration: configuration,
                                              packageName: packageName, swiftVersion: facts.swiftVersion, macOSVersion: facts.macOSVersion,
                                              settings: settings, searchPaths: libraries.isEmpty ? [] : [librariesFolder])
        return .success(DirectPlans(game: game, libraries: libraries))
    }

    /// A library target's Swift files now: its folder's, minus the ones the package excludes.
    private func currentLibrarySources(_ name: String, targets: GamePackageTargets?) -> [String] {
        let excluded = Set(targets?.excludedLibrarySources ?? [])
        return folderSwiftFiles(targets?.folders[name] ?? sourceFolder(of: name)).filter { !excluded.contains($0) }
    }

    /// The sources `plan` compiles now (see `GameModuleBuildPlan.currentSources`), or nil when
    /// that can't be told (a target list cached by an older editor) and the folder differs.
    private func currentSources(plan: GameModuleBuildPlan, cache: Cache?) -> [String]? {
        let folder = sourceFolder(of: target)
        let files = folderSwiftFiles(folder)
        guard let excluded = cache?.targets?.excludedSources else { return files == plan.sources ? files : nil }
        return plan.currentSources(folder: folder, folderFiles: files, excluded: Set(excluded))
    }

    /// What `typecheck(overrides:)` did.
    public enum TypecheckOutcome: Sendable {
        /// The compiler ran; its output names the original files, not the stand-ins for
        /// unsaved text.
        case checked(StepResult)
        /// No check was possible (why).
        case unavailable(String)
    }

    /// Type-checks the game target as it would compile now, with `overrides` (file path →
    /// unsaved text) in place of those files on disk: the editor's as-you-type check. Replays
    /// the cached build plan with `-typecheck`, so it needs one (a first build) and the same
    /// source files; it generates no code and links nothing (~0.2-0.5 s for a small target).
    /// Library targets are checked against their last built modules. Blocks.
    public func typecheck(overrides: [String: String]) -> TypecheckOutcome {
        guard buildCommand == nil, Self.fastBuildSupported else {
            return .unavailable("checking as you type needs a SwiftPM game target built with the direct swiftc path")
        }
        let cache = loadCache()
        guard let plan = cache?.plan else { return .unavailable("build the game once to enable checking as you type") }
        guard let sources = currentSources(plan: plan, cache: cache) else {
            return .unavailable("\(target)'s files were added, removed or renamed; reload the game to check again")
        }
        let wanted = Dictionary(overrides.map { (GameModuleBuildPlan.standardPath($0.key), $0.value) },
                                uniquingKeysWith: { _, last in last })
        guard wanted.keys.contains(where: sources.contains) || wanted.isEmpty else {
            return .unavailable("not a source file of \(target)")
        }
        // Unsaved text goes in stand-in files with the same names (one folder each, so two
        // files called the same can't collide); the output is mapped back to the real paths.
        let folder = URL(fileURLWithPath: GameModuleBuildPlan.standardPath(cacheFolder.path), isDirectory: true)
            .appendingPathComponent("check", isDirectory: true).appendingPathComponent(UUID().uuidString, isDirectory: true)
        defer { try? FileManager.default.removeItem(at: folder) }
        var standIns: [(standIn: String, original: String)] = []
        var checked: [String] = []
        for (index, source) in sources.enumerated() {
            guard let text = wanted[source] else { checked.append(source); continue }
            let directory = folder.appendingPathComponent("\(index)", isDirectory: true)
            let standIn = directory.appendingPathComponent(URL(fileURLWithPath: source).lastPathComponent)
            do {
                try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
                try text.write(to: standIn, atomically: false, encoding: .utf8)
            } catch {
                return .unavailable("couldn't write \(standIn.path): \(error)")
            }
            standIns.append((standIn.path, source))
            checked.append(standIn.path)
        }
        var result = Self.run(plan.typecheckCommand(sources: checked), in: packageURL)
        for (standIn, original) in standIns {
            result.output = result.output.replacingOccurrences(of: standIn, with: original)
        }
        // As in `fastBuild`: errors in the game's own code are the answer; anything else
        // (a module redefinition, a missing library module) means the plan is out of date.
        let ownFolder = sourceFolder(of: target)
        let ownErrors = result.output.split(separator: "\n").contains { $0.hasPrefix(ownFolder + "/") && $0.contains(": error: ") }
        if !result.succeeded && !ownErrors {
            let first = result.output.split(separator: "\n").first { $0.contains("error:") }.map(String.init) ?? "the compiler failed"
            return .unavailable("the build plan is out of date (\(first.trimmingCharacters(in: .whitespaces))); reload the game to refresh it")
        }
        return .checked(result)
    }

    /// Whether the direct `swiftc` path is available here. Not on Windows yet: the plan is
    /// captured from `swift build -v` lines parsed with POSIX quoting and absolute paths that
    /// start with "/", so every reload there uses `swift build` and a link.
    static var fastBuildSupported: Bool {
        #if os(Windows)
        false
        #else
        true
        #endif
    }

    private enum FastResult {
        case built(GameModuleBuildOutcome)
        case notUsable(String)
    }

    private func fastBuild(to output: URL, host: GameModuleHost?) -> FastResult {
        var cache = loadCache()
        // A plan made against another host's modules (another engine checkout): make it again.
        if let made = cache?.directHost, made != host?.modules {
            cache?.plan = nil
            cache?.directLibraries = nil
        }
        var direct = false
        if cache?.plan == nil {
            switch directPlan(host: host) {
            case .success(let plans):
                cache = loadCache() ?? Cache(manifestDate: manifestDate)
                cache?.plan = plans.game
                cache?.directHost = host?.modules
                cache?.directLibraries = plans.libraries.isEmpty ? nil : plans.libraries
                cache?.librariesBuilt = nil
                cache?.librariesBuiltSources = nil
                direct = true
            case .failure(let error):
                let reason = if case .buildFailed(let text) = error { text } else { error.description }
                return .notUsable("no build plan yet (first build of \(target)), and it can't be compiled against the editor's modules: \(reason)")
            }
        }
        guard var cache, let plan = cache.plan else { return .notUsable("no build plan yet (first build of \(target))") }
        if let reason = fastBuildBlocker(plan: plan, cache: cache) { return .notUsable(reason) }
        let objects: [URL]
        var libraryStep: StepResult?
        if let libraries = cache.directLibraries {
            // Library targets compiled without SwiftPM: the changed ones (and what depends on
            // them) again, then the game target against their modules.
            switch compileDirectLibraries(libraries, cache: &cache) {
            case .compiled(let objectFiles, let step):
                objects = objectFiles
                libraryStep = step
            case .ownErrors(let step):
                saveCache(cache)
                return .built(GameModuleBuildOutcome(mode: .swiftc, build: step, link: nil, error: .buildFailed(step.output)))
            case .failed(let reason):
                return .notUsable(reason)
            }
        } else {
            do { objects = try libraryTargets.flatMap { try objectFiles(of: $0) } } catch { return .notUsable("\(error)") }
        }
        guard let sources = currentSources(plan: plan, cache: cache) else {
            return .notUsable("\(target)'s source files were added, removed or renamed")
        }
        var result = Self.run(plan.command(sources: sources, objects: objects, output: output), in: packageURL)
        // A source saved again while it compiled (an editor writing twice, a watcher reload):
        // compile the new text rather than paying for a full build.
        if !result.succeeded, result.output.contains("was modified during the build") {
            result = Self.run(plan.command(sources: sources, objects: objects, output: output), in: packageURL)
        }
        // Errors in the game's own code are the answer; anything else may be a stale plan (or,
        // made against the host's modules, a compiler that can't read them).
        let folder = sourceFolder(of: target)
        let ownErrors = result.output.split(separator: "\n").contains { $0.hasPrefix(folder + "/") && $0.contains(": error: ") }
        if let libraryStep, !libraryStep.output.isEmpty || libraryStep.seconds > 0 {
            result.output = [libraryStep.output, result.output].filter { !$0.isEmpty }.joined(separator: "\n")
            result.seconds += libraryStep.seconds
        }
        if result.succeeded || ownErrors {
            if direct || libraryStep != nil { saveCache(cache) }  // the made-up plan works: keep it
            return .built(GameModuleBuildOutcome(mode: .swiftc, build: result, link: nil, error: ownErrors ? .buildFailed(result.output) : nil))
        }
        let what = direct ? "compiling against the editor's modules (\(host?.modules ?? "")) failed" : "the direct compile failed"
        return .notUsable("\(what):\n\(result.output.suffix(2000))")
    }

    private enum LibraryResult {
        /// The libraries' objects (dependencies first) and the compiles that ran (empty output,
        /// zero seconds when all were up to date).
        case compiled([URL], StepResult)
        /// Errors in a library target's own sources.
        case ownErrors(StepResult)
        case failed(String)
    }

    /// Compiles the library targets `plans` describe into `directLibrariesFolder`: from the
    /// first one whose sources changed since it was compiled (or whose outputs are missing) to
    /// the last, since later ones may import it. Records what was compiled in `cache`.
    private func compileDirectLibraries(_ plans: [GameModuleBuildPlan], cache: inout Cache) -> LibraryResult {
        let fm = FileManager.default
        let folder = directLibrariesFolder
        do { try fm.createDirectory(at: folder, withIntermediateDirectories: true) } catch { return .failed("\(error)") }
        let targets = cache.targets
        let current = plans.map { currentLibrarySources($0.target, targets: targets) }
        let firstStale = plans.indices.first { index in
            let name = plans[index].target
            guard let built = cache.librariesBuilt?[name], cache.librariesBuiltSources?[name] == current[index],
                  fm.fileExists(atPath: folder.appendingPathComponent("\(name).o").path),
                  fm.fileExists(atPath: folder.appendingPathComponent("\(name).swiftmodule").path) else { return true }
            return current[index].contains { (Self.modificationDate(URL(fileURLWithPath: $0)) ?? .distantFuture) > built }
        }
        var step = StepResult(succeeded: true, output: "", seconds: 0)
        if let firstStale {
            for index in firstStale..<plans.count {
                let plan = plans[index]
                guard !current[index].isEmpty else { return .failed("library target \(plan.target) has no Swift files") }
                let start = Date()
                let result = Self.run(plan.libraryCommand(sources: current[index], folder: folder), in: packageURL)
                step.output = [step.output, result.output].filter { !$0.isEmpty }.joined(separator: "\n")
                step.seconds += result.seconds
                guard result.succeeded else {
                    step.succeeded = false
                    let own = GameModuleBuildPlan.standardPath(targets?.folders[plan.target] ?? sourceFolder(of: plan.target))
                    if step.output.split(separator: "\n").contains(where: { $0.hasPrefix(own + "/") && $0.contains(": error: ") }) {
                        cache.librariesBuilt?[plan.target] = nil
                        return .ownErrors(step)
                    }
                    return .failed("compiling library target \(plan.target) against the editor's modules failed:\n\(result.output.suffix(2000))")
                }
                cache.librariesBuilt = (cache.librariesBuilt ?? [:]).merging([plan.target: start]) { _, new in new }
                cache.librariesBuiltSources = (cache.librariesBuiltSources ?? [:]).merging([plan.target: current[index]]) { _, new in new }
            }
        }
        return .compiled(plans.map { folder.appendingPathComponent("\($0.target).o") }, step)
    }

    /// Why `plan` can't be used now, or nil.
    private func fastBuildBlocker(plan: GameModuleBuildPlan, cache: Cache) -> String? {
        let since = cache.lastFullBuild ?? .distantPast
        // Library targets compiled without SwiftPM are recompiled by the fast path itself.
        for library in libraryTargets where cache.directLibraries == nil {
            if let changed = sourceFiles(of: library, extensions: nil).first(where: { (Self.modificationDate(URL(fileURLWithPath: $0)) ?? .distantFuture) > since }) {
                return "library target \(library) changed (\(URL(fileURLWithPath: changed).lastPathComponent))"
            }
        }
        if let swiftc = plan.arguments.first, swiftc.hasPrefix("/"), !FileManager.default.fileExists(atPath: swiftc) {
            return "\(swiftc) is gone"
        }
        return nil
    }

    private func fullBuild(to output: URL, fallbackReason: String?) -> GameModuleBuildOutcome {
        let start = Date()
        let verbose = buildCommand == nil
        BuildOutput.report(.kind("swiftBuild"))
        let build = Self.run(verbose ? command + ["-v"] : command, in: packageURL)
        guard build.succeeded else {
            return GameModuleBuildOutcome(mode: .swiftBuild, build: build, link: nil, fallbackReason: fallbackReason,
                                          error: .buildFailed(build.output))
        }
        if verbose {
            var cache = loadCache() ?? Cache(manifestDate: manifestDate)
            if let plan = GameModuleBuildPlan.capture(fromBuildOutput: build.output, target: target) {
                cache.plan = plan
                cache.directHost = nil
                cache.directLibraries = nil
            }
            cache.lastFullBuild = start
            saveCache(cache)
        }
        // The verbose log is long; keep what a failure report needs.
        var trimmed = build
        if verbose { trimmed.output = Self.withoutVerboseLines(build.output) }
        do {
            let link = try self.link(to: output)
            return GameModuleBuildOutcome(mode: .swiftBuild, build: trimmed, link: link, fallbackReason: fallbackReason)
        } catch let error as GameModuleError {
            return GameModuleBuildOutcome(mode: .swiftBuild, build: trimmed, link: nil, fallbackReason: fallbackReason, error: error)
        } catch {
            return GameModuleBuildOutcome(mode: .swiftBuild, build: trimmed, link: nil, fallbackReason: fallbackReason,
                                          error: .linkFailed("\(error)"))
        }
    }

    /// The folder of `target` (from `describeTargets`, else `Sources/<target>`).
    func sourceFolder(of target: String) -> String {
        if let folder = loadCache()?.targets?.folders[target] { return GameModuleBuildPlan.standardPath(folder) }
        return GameModuleBuildPlan.standardPath(packageURL.appendingPathComponent("Sources/\(target)").path)
    }

    /// `target`'s files with `extensions` (nil: all), absolute and sorted.
    func sourceFiles(of target: String, extensions: Set<String>? = ["swift"]) -> [String] {
        files(in: sourceFolder(of: target), extensions: extensions)
    }

    /// The Swift files under `folder`, absolute and sorted.
    func folderSwiftFiles(_ folder: String) -> [String] {
        files(in: folder, extensions: ["swift"])
    }

    private func files(in path: String, extensions: Set<String>?) -> [String] {
        let folder = URL(fileURLWithPath: path, isDirectory: true)
        guard let enumerator = FileManager.default.enumerator(at: folder, includingPropertiesForKeys: [.isRegularFileKey],
                                                              options: [.skipsHiddenFiles]) else { return [] }
        var files: [String] = []
        for case let url as URL in enumerator {
            guard (try? url.resourceValues(forKeys: [.isRegularFileKey]))?.isRegularFile == true else { continue }
            if let extensions, !extensions.contains(url.pathExtension) { continue }
            files.append(GameModuleBuildPlan.standardPath(url.path))
        }
        return files.sorted()
    }

    /// Build output without the command lines and target lists `-v` adds.
    static func withoutVerboseLines(_ output: String) -> String {
        output.split(separator: "\n", omittingEmptySubsequences: false).filter { line in
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            return !(trimmed.hasPrefix("builtin-") || trimmed.hasPrefix("info: ") || trimmed.hasPrefix("cd ")
                     || trimmed.hasPrefix("/") && trimmed.contains(" -") && !trimmed.contains(": error:") && !trimmed.contains(": warning:"))
        }.joined(separator: "\n")
    }

    /// Like `run`, but only standard output is collected (standard error is discarded), and the
    /// process is terminated after `timeout` seconds (a failure).
    static func runCapturingOutput(_ arguments: [String], in folder: URL, timeout: Double) -> StepResult {
        let start = Date()
        #if os(macOS) || os(Linux) || os(Windows)
        let process = Process()
        (process.executableURL, process.arguments) = launch(arguments)
        process.currentDirectoryURL = folder
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = FileHandle.nullDevice
        do { try process.run() } catch {
            return StepResult(succeeded: false, output: "\(error)", seconds: 0)
        }
        let timer = DispatchWorkItem { [process] in if process.isRunning { process.terminate() } }
        DispatchQueue.global().asyncAfter(deadline: .now() + timeout, execute: timer)
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        process.waitUntilExit()
        timer.cancel()
        return StepResult(succeeded: process.terminationStatus == 0 && process.terminationReason == .exit,
                          output: String(decoding: data, as: UTF8.self),
                          seconds: Date().timeIntervalSince(start))
        #else
        return StepResult(succeeded: false, output: "Can't run processes on this platform", seconds: 0)
        #endif
    }
}
