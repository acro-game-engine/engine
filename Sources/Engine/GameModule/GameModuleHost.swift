import Foundation
import EngineCore

// The engine modules a game target is compiled against without SwiftPM (see the notes at the top
// of GameModuleFastBuild.swift), and the copy of them an installed editor ships.
//
// A host run from a SwiftPM build (the editor's or GameRunner's `.build/<config>`) has them in
// its build products: `Engine.swiftmodule` and the modules it imports beside the executable, the
// C targets' module maps SwiftPM generated (absolute paths into the engine's sources), and the
// engine package's own system-library module maps and headers.
//
// An installed editor has no build folder and no engine checkout, so the release archives carry
// a copy (`GameModuleBundle`, made by `Editor --export-engine-modules <folder>` from the build
// being packaged): an `EngineModules` folder, `Acro Editor.app/Contents/Resources/EngineModules` on
// macOS and `EngineModules` beside the executable on Linux and Windows:
//
//   EngineModules/
//     modules.json                    GameModuleBundle: what is here, the compiler and SDK that made
//                                     it, and how each Swift module was compiled (`recipes`)
//     Engine.swiftmodule/ ...         every Swift module `import Engine` loads (as built: binary
//                                     modules, no .swiftinterface; the same compiler and SDK must
//                                     read them)
//     C/<Module>/module.modulemap     every C module they import, its paths made relative
//     C/<Module>/include/ ...         and the headers those paths name (the folders' headers)
//   EngineSource/                     the Swift sources of those modules (engine/, packages/<name>/,
//                                     derived/<Module>/), to rebuild them for another compiler or SDK
//                                     (GameModuleRebuild.swift; `resolve()` picks the copy to use)
//
// What goes in is what the compiler itself loads for `import Engine` (`swiftc -scan-dependencies`
// against the build's modules), so modules the engine stops or starts importing need no list
// here. Module maps name their headers by absolute path (SwiftPM's generated ones) or relative
// to the map (system-library targets): each referenced folder's headers (or a referenced
// header's folder's) are copied beside the new map and the map points at them relatively, so the
// folder can be moved anywhere (`relocate(moduleMap:at:isFolder:)`).

/// The running host's compiled engine modules: what a game target can be compiled against
/// directly, without building its own copy of the engine first (see the notes at the top of
/// the file).
public struct GameModuleHost: Codable, Sendable, Equatable {
    /// The folder holding `Engine.swiftmodule` (and the modules it re-exports).
    public var modules: String
    /// The engine's package, when found (its C targets' module maps and headers); nil for a
    /// bundled copy (`GameModuleBundle`), which has its own.
    public var enginePackage: String?
    /// `-I`, `-Xcc -fmodule-map-file=` and `-Xcc -I` arguments for the modules and the C
    /// modules the engine imports (clang needs their module maps and headers to load Engine).
    public var compilerArguments: [String]

    public init(modules: String, enginePackage: String?, compilerArguments: [String]) {
        self.modules = modules
        self.enginePackage = enginePackage
        self.compilerArguments = compilerArguments
    }

    /// The host this process is: `ACRO_HOST_MODULES` (a build products folder or a bundled
    /// copy), else the copy an installed editor ships (`bundleCandidates`) or its rebuild for
    /// this machine's toolchain, else the folder of the running executable when it has the
    /// engine's modules (an editor or GameRunner run from a `.build`). Nil without any of those.
    /// A copy the local toolchain can't read counts only once rebuilt for it (`resolve()`,
    /// `GameModuleRebuild`): nil until then.
    public static var current: GameModuleHost? {
        resolve().host
    }

    /// Where the modules this process compiles game code against come from (see `resolve`).
    public enum Resolution: Sendable, Equatable {
        /// Usable modules: where they are and why these.
        case ready(GameModuleHost, Source)
        /// The shipped modules were built with another compiler or SDK and the cache has no
        /// copy for this one yet: `GameModuleRebuild.build` with these makes it.
        case needsRebuild(RebuildPlan)
        /// The shipped modules can't be used here and can't be rebuilt (why, what to do).
        case unusable(String)
        /// No modules at all (an editor built without them).
        case none

        public var host: GameModuleHost? {
            if case .ready(let host, _) = self { return host }
            return nil
        }
    }

    public enum Source: String, Codable, Sendable {
        /// `ACRO_HOST_MODULES`.
        case environment
        /// The modules the installed editor ships, built with this toolchain.
        case bundle
        /// The shipped modules rebuilt for this toolchain (`GameModuleRebuild`).
        case cache
        /// A development build's own products.
        case buildProducts
    }

    /// What a rebuild needs (see `GameModuleRebuild.build`).
    public struct RebuildPlan: Sendable, Equatable {
        public var bundle: GameModuleBundle
        public var bundleFolder: URL
        public var sourceFolder: URL
        public var toolchain: GameModuleToolchain
        public var key: String
        public var cacheFolder: URL
        /// Why the shipped modules can't be used ("built with SDK macosx27.0, this Mac has macosx27.3").
        public var reason: String
    }

    /// Where this process's engine modules come from: `ACRO_HOST_MODULES`; else the copy an
    /// installed editor ships when the local toolchain (`toolchain`, detected once per process)
    /// can read it, else its rebuilt copy in the cache (`GameModuleRebuild`), else what a
    /// rebuild needs (or why there can't be one); else the executable's folder (a development
    /// build). Reads a few small files; the toolchain is detected (processes) only for a bundle.
    public static func resolve(executableFolder: URL? = Bundle.main.executableURL?.resolvingSymlinksInPath().deletingLastPathComponent(),
                               environment: [String: String] = ProcessInfo.processInfo.environment,
                               toolchain: () -> GameModuleToolchain? = { GameModuleToolchain.local },
                               cacheRoot: URL = GameModuleRebuild.cacheRoot) -> Resolution {
        if let path = environment["ACRO_HOST_MODULES"], !path.isEmpty {
            guard let host = at(URL(fileURLWithPath: path, isDirectory: true)) else {
                return .unusable("ACRO_HOST_MODULES (\(path)) has no engine modules")
            }
            return .ready(host, .environment)
        }
        guard let folder = executableFolder else { return .none }
        for candidate in bundleCandidates(executableFolder: folder) {
            guard let host = bundled(at: candidate), let bundle = GameModuleBundle.read(at: candidate) else { continue }
            return resolve(bundle: bundle, host: host, folder: candidate, toolchain: toolchain(), cacheRoot: cacheRoot)
        }
        if let host = at(folder) { return .ready(host, .buildProducts) }
        return .none
    }

    /// The resolution for the shipped `bundle` (in `folder`, `host` made from it) with `toolchain`.
    public static func resolve(bundle: GameModuleBundle, host: GameModuleHost, folder: URL, toolchain: GameModuleToolchain?,
                               cacheRoot: URL = GameModuleRebuild.cacheRoot) -> Resolution {
        guard let toolchain else {
            return .unusable("no Swift toolchain found (swiftc isn't on PATH): game code is compiled with it. "
                + Self.installHint(bundle: bundle))
        }
        if bundle.isReadable(by: toolchain) { return .ready(host, .bundle) }
        let key = GameModuleRebuild.key(bundle: bundle, toolchain: toolchain, fingerprint: GameModuleBundle.fingerprint(at: folder))
        if let ready = GameModuleRebuild.ready(forKey: key, root: cacheRoot), let cached = bundled(at: ready) {
            return .ready(cached, .cache)
        }
        let reason = bundle.mismatch(with: toolchain)
        guard GameModuleRebuild.isSupported else { return .unusable("the editor's engine modules were \(reason)") }
        guard bundle.recipes?.isEmpty == false else {
            return .unusable("the editor's engine modules were \(reason), and this release can't rebuild them (no recipe in modules.json). "
                + Self.installHint(bundle: bundle))
        }
        let source = bundle.sourceURL(bundleFolder: folder)
        guard FileManager.default.fileExists(atPath: source.path) else {
            return .unusable("the editor's engine modules were \(reason), and the engine's source to rebuild them (\(source.path)) is missing. "
                + Self.installHint(bundle: bundle))
        }
        return .needsRebuild(RebuildPlan(bundle: bundle, bundleFolder: folder, sourceFolder: source, toolchain: toolchain, key: key,
                                         cacheFolder: GameModuleRebuild.folder(forKey: key, root: cacheRoot), reason: reason))
    }

    /// `current`, else the copy an installed editor ships even when the local toolchain can't
    /// read it: for what only needs the modules' names (a new project's target name).
    public static var currentIgnoringToolchain: GameModuleHost? {
        if let host = current { return host }
        guard let folder = Bundle.main.executableURL?.resolvingSymlinksInPath().deletingLastPathComponent() else { return nil }
        return bundleCandidates(executableFolder: folder).lazy.compactMap(bundled(at:)).first
    }

    /// Why there are no usable modules now, for messages; nil when there are (or none at all).
    public static var problem: String? {
        switch resolve() {
        case .ready, .none: return nil
        case .unusable(let reason): return reason
        case .needsRebuild(let plan):
            return "the editor's engine modules were \(plan.reason); they are rebuilt for this toolchain when the editor starts (the status bar says when), or run `Editor --prepare-engine-modules`"
        }
    }

    /// What to do when the modules can't be used.
    static func installHint(bundle: GameModuleBundle) -> String {
        #if os(macOS)
        let toolchain = "Install Xcode (or the Command Line Tools: xcode-select --install)"
        #else
        let toolchain = "Install the Swift toolchain (swift.org)"
        #endif
        return "\(toolchain), or set ACRO_ENGINE to a checkout of the engine \(bundle.engineVersion) so game code is built with SwiftPM."
    }

    /// Where an installed editor's copy of the modules is, for an executable in
    /// `executableFolder`: `EngineModules` beside it (Linux, Windows), else in the app's
    /// `Contents/Resources` (macOS, the executable being in `Contents/MacOS`).
    public static func bundleCandidates(executableFolder: URL) -> [URL] {
        [executableFolder.appendingPathComponent(GameModuleBundle.folderName, isDirectory: true),
         executableFolder.deletingLastPathComponent().appendingPathComponent("Resources", isDirectory: true)
            .appendingPathComponent(GameModuleBundle.folderName, isDirectory: true)]
    }

    /// The host whose modules are in `folder`: a bundled copy (`bundled(at:)`), or build products
    /// (`.build/debug` or its target folder, symlinks resolved); nil when it has no
    /// `Engine.swiftmodule`.
    public static func at(_ folder: URL) -> GameModuleHost? {
        if let host = bundled(at: folder) { return host }
        let fm = FileManager.default
        let products = folder.resolvingSymlinksInPath().standardizedFileURL
        // swift-build: modules beside the products; SwiftPM's native backend: in Modules/.
        guard let modules = [products, products.appendingPathComponent("Modules", isDirectory: true)].first(where: {
            fm.fileExists(atPath: $0.appendingPathComponent("Engine.swiftmodule").path)
        }) else { return nil }
        let swiftModules = Set(((try? fm.contentsOfDirectory(atPath: modules.path)) ?? [])
            .filter { $0.hasSuffix(".swiftmodule") }.map { String($0.dropLast(".swiftmodule".count)) })
        var maps: [String] = []
        // C targets' module maps SwiftPM generated: swift-build keeps them in
        // `out/Intermediates.noindex/GeneratedModuleMaps` (products are `out/Products/<Config>`;
        // that folder also has the Swift modules' own, which must stay out); the native backend
        // in `<Target>.build/module.modulemap`. Off macOS the folder carries the products'
        // platform suffix (`Products/Debug-linux-aarch64` -> `GeneratedModuleMaps-linux-aarch64`).
        let configuration = products.lastPathComponent
        let platformSuffix = configuration.firstIndex(of: "-").map { String(configuration[$0...]) } ?? ""
        let generated = products.deletingLastPathComponent().deletingLastPathComponent()
            .appendingPathComponent("Intermediates.noindex/GeneratedModuleMaps\(platformSuffix)", isDirectory: true)
        for name in ((try? fm.contentsOfDirectory(atPath: generated.path)) ?? []).sorted() where name.hasSuffix(".modulemap") {
            guard !swiftModules.contains(String(name.dropLast(".modulemap".count))) else { continue }
            maps.append(generated.appendingPathComponent(name).path)
        }
        for name in ((try? fm.contentsOfDirectory(atPath: products.path)) ?? []).sorted() where name.hasSuffix(".build") {
            let map = products.appendingPathComponent(name).appendingPathComponent("module.modulemap")
            if fm.fileExists(atPath: map.path) { maps.append(map.path) }
        }
        var includes: [String] = []
        // The engine's package: the host's own (GameRunner from the engine's `.build`), else the
        // dependency of the host's package (an editor built in its own package).
        let engine = GameModuleBuilder.findPackage(from: products).flatMap { GameExporter.isEnginePackage($0) ? $0 : nil }
            ?? GameExporter.enginePackage(forBuildIn: products)
        if let engine {
            // System library targets' module maps (CZlib, CGLFW…) and C targets' public headers.
            let sources = engine.appendingPathComponent("Sources", isDirectory: true)
            for name in ((try? fm.contentsOfDirectory(atPath: sources.path)) ?? []).sorted() {
                let folder = sources.appendingPathComponent(name, isDirectory: true)
                let map = folder.appendingPathComponent("module.modulemap")
                if fm.fileExists(atPath: map.path) { maps.append(map.path) }
                let include = folder.appendingPathComponent("include", isDirectory: true)
                if fm.fileExists(atPath: include.path) { includes.append(include.path) }
            }
        }
        let arguments = ["-I", modules.path] + maps.flatMap { ["-Xcc", "-fmodule-map-file=\($0)"] }
            + (includes + systemIncludes).flatMap { ["-Xcc", "-I\($0)"] }
        return GameModuleHost(modules: modules.path, enginePackage: engine?.path, compilerArguments: arguments)
    }

    /// The bundled copy of the modules in `folder` (with `GameModuleBundle.manifestName`), or nil.
    public static func bundled(at folder: URL) -> GameModuleHost? {
        let root = folder.resolvingSymlinksInPath().standardizedFileURL
        guard let data = try? Data(contentsOf: root.appendingPathComponent(GameModuleBundle.manifestName)),
              let bundle = try? JSONDecoder().decode(GameModuleBundle.self, from: data),
              FileManager.default.fileExists(atPath: root.appendingPathComponent("Engine.swiftmodule").path) else { return nil }
        return GameModuleHost(modules: root.path, enginePackage: nil, compilerArguments: bundle.compilerArguments(in: root))
    }

    /// Headers of the system libraries the engine's module maps wrap (Vulkan, GLFW): where the
    /// engine's Package.swift looks for them (pkg-config adds the same prefixes). macOS only.
    static var systemIncludes: [String] {
        #if os(macOS)
        let environment = ProcessInfo.processInfo.environment
        return (["/opt/homebrew", "/usr/local"] + (environment["VULKAN_SDK"].map { [$0] } ?? [])).compactMap { prefix in
            let include = URL(fileURLWithPath: prefix).appendingPathComponent("include", isDirectory: true)
            return FileManager.default.fileExists(atPath: include.path) ? include.path : nil
        }
        #else
        return []
        #endif
    }

    /// The `-Xcc -fmodule-map-file=` paths in `compilerArguments`.
    var moduleMaps: [String] {
        compilerArguments.compactMap { $0.hasPrefix("-fmodule-map-file=") ? String($0.dropFirst("-fmodule-map-file=".count)) : nil }
    }
}

/// An installed editor's copy of the engine's compiled modules (see the notes at the top of the
/// file): the `modules.json` in the folder.
public struct GameModuleBundle: Codable, Sendable, Equatable {
    /// The folder's name in the release archives.
    public static let folderName = "EngineModules"
    /// The manifest's file name in the folder.
    public static let manifestName = "modules.json"

    public var format: Int
    /// The engine version the modules are (`EngineVersion.current`).
    public var engineVersion: String
    /// The first line of `swiftc --version` for the compiler that built them: binary modules can
    /// only be read by that compiler.
    public var compiler: String
    /// The SDK they were built against: its canonical name ("macosx27.0"), which the compiler
    /// checks, and version. Empty off Apple platforms; nil in bundles from before 1.33.2.
    public var sdk: String?
    public var sdkVersion: String?
    /// "debug" or "release".
    public var configuration: String
    /// The Swift modules (names; `<name>.swiftmodule` in the folder).
    public var swiftModules: [String]
    /// The C modules' maps, relative to the folder (`C/<Module>/module.modulemap`).
    public var moduleMaps: [String]
    /// Header folders to search, relative to the folder.
    public var includes: [String]
    /// How each Swift module was compiled, dependencies first (GameModuleRebuild.swift): what
    /// rebuilds them for another compiler or SDK. Nil when it couldn't be recorded.
    public var recipes: [GameModuleRecipe]?
    /// The engine's source the recipes compile, relative to the folder (`../EngineSource`).
    public var sourceFolder: String?

    public init(format: Int = 2, engineVersion: String, compiler: String, sdk: String? = nil, sdkVersion: String? = nil,
                configuration: String, swiftModules: [String], moduleMaps: [String], includes: [String],
                recipes: [GameModuleRecipe]? = nil, sourceFolder: String? = nil) {
        self.format = format
        self.engineVersion = engineVersion
        self.compiler = compiler
        self.sdk = sdk
        self.sdkVersion = sdkVersion
        self.configuration = configuration
        self.swiftModules = swiftModules
        self.moduleMaps = moduleMaps
        self.includes = includes
        self.recipes = recipes
        self.sourceFolder = sourceFolder
    }

    /// The folder name of the engine's source in the release archives, beside `folderName`.
    public static let sourceFolderName = "EngineSource"

    /// The manifest in `folder`, or nil.
    public static func read(at folder: URL) -> GameModuleBundle? {
        guard let data = try? Data(contentsOf: folder.resolvingSymlinksInPath().appendingPathComponent(manifestName)) else { return nil }
        return try? JSONDecoder().decode(GameModuleBundle.self, from: data)
    }

    /// What tells two builds of the shipped modules apart: a hash of the manifest (flags, file
    /// lists) and of the Swift modules' sizes (their contents change with the source).
    public static func fingerprint(at folder: URL) -> String {
        let fm = FileManager.default
        let root = folder.resolvingSymlinksInPath()
        var bytes = [UInt8]((try? Data(contentsOf: root.appendingPathComponent(manifestName))) ?? Data())
        for name in ((try? fm.contentsOfDirectory(atPath: root.path)) ?? []).sorted() where name.hasSuffix(".swiftmodule") {
            let item = root.appendingPathComponent(name)
            var isFolder: ObjCBool = false
            fm.fileExists(atPath: item.path, isDirectory: &isFolder)
            let files = isFolder.boolValue ? ((try? fm.contentsOfDirectory(atPath: item.path)) ?? []).sorted().map { item.appendingPathComponent($0) } : [item]
            for file in files {
                let size = (try? fm.attributesOfItem(atPath: file.path)[.size] as? NSNumber)?.int64Value ?? 0
                bytes += Array("\(file.lastPathComponent)=\(size);".utf8)
            }
        }
        return GameModuleRebuild.hash(bytes)
    }

    /// Whether `toolchain` can read these modules: the same compiler, and the same SDK (a
    /// bundle that didn't record its SDK is assumed to match).
    public func isReadable(by toolchain: GameModuleToolchain) -> Bool {
        compiler == toolchain.compiler && (sdk == nil || sdk == toolchain.sdk)
    }

    /// Why `toolchain` can't read them, for messages: "built with SDK macosx27.0; this machine has
    /// macosx27.3".
    public func mismatch(with toolchain: GameModuleToolchain) -> String {
        var parts: [String] = []
        if compiler != toolchain.compiler { parts.append("built with \(compiler); this machine's swiftc is \(toolchain.compiler)") }
        if let sdk, sdk != toolchain.sdk {
            parts.append("built with SDK \(sdk); this machine's is \(toolchain.sdk.isEmpty ? "unknown" : toolchain.sdk)")
        }
        return parts.isEmpty ? "built with the same toolchain" : parts.joined(separator: "; ")
    }

    /// The engine's source for this bundle in `bundleFolder`.
    public func sourceURL(bundleFolder: URL) -> URL {
        let relative = sourceFolder ?? "../\(Self.sourceFolderName)"
        return bundleFolder.resolvingSymlinksInPath().appendingPathComponent(relative, isDirectory: true).standardizedFileURL
    }

    /// The compiler arguments for the copy in `root`.
    public func compilerArguments(in root: URL) -> [String] {
        let maps = moduleMaps.map { root.appendingPathComponent($0).path }
        let includes = self.includes.map { root.appendingPathComponent($0, isDirectory: true).path } + GameModuleHost.systemIncludes
        return ["-I", root.path] + maps.flatMap { ["-Xcc", "-fmodule-map-file=\($0)"] } + includes.flatMap { ["-Xcc", "-I\($0)"] }
    }

    // MARK: Making one

    /// What `import Engine` loads, from `swiftc -scan-dependencies` JSON: prebuilt Swift
    /// modules (name, compiled module path) and C modules (name, module map path, the files
    /// clang read for it). The SDK's and the toolchain's are in it too; the caller keeps
    /// the host's.
    static func scannedDependencies(json: Data) throws -> (swift: [(name: String, path: String)], clang: [(name: String, map: String, files: [String])]) {
        guard let root = try JSONSerialization.jsonObject(with: json) as? [String: Any], let modules = root["modules"] as? [Any] else {
            throw GameModuleError.buildFailed("unexpected dependency scan output")
        }
        var swift: [(name: String, path: String)] = [], clang: [(name: String, map: String, files: [String])] = []
        var index = 0
        while index + 1 < modules.count {
            defer { index += 2 }
            guard let id = modules[index] as? [String: String], let name = id.values.first, let info = modules[index + 1] as? [String: Any],
                  let details = info["details"] as? [String: Any] else { continue }
            if let prebuilt = details["swiftPrebuiltExternal"] as? [String: Any], let path = prebuilt["compiledModulePath"] as? String {
                swift.append((name, path))
            } else if let module = details["clang"] as? [String: Any], let map = module["moduleMapPath"] as? String {
                clang.append((name, map, info["sourceFiles"] as? [String] ?? []))
            }
        }
        return (swift, clang)
    }

    /// A module map moved into a folder of its own: its text with header paths made relative,
    /// what to copy beside it, and its header folders to search (relative to the new map).
    struct Relocation: Equatable {
        var text: String
        var copies: [Copy]
        var includes: [String]
        struct Copy: Equatable {
            /// Absolute.
            var source: String
            /// Relative to the new map.
            var destination: String
            /// A folder: its headers are copied (an umbrella folder); else one file.
            var isFolder: Bool
        }
    }

    /// Rewrites `text`, a module map in `folder`, to work from any folder: every `header "…"`
    /// and `umbrella "…"` path becomes relative to the folder that holds all of them and of
    /// `files` (the headers the module reads, from the dependency scan: `../vendor/x.h`
    /// included from an umbrella header must come along, at the same place relative to it).
    /// `isFolder` says whether a path names a folder.
    static func relocate(moduleMap text: String, at folder: String, files: [String] = [],
                         isFolder: (String) -> Bool) -> Relocation {
        func isAbsolute(_ path: String) -> Bool {
            path.hasPrefix("/") || path.hasPrefix("\\") || (path.count > 2 && Array(path)[1] == ":")
        }
        func components(_ path: String) -> [String] { URL(fileURLWithPath: path).standardizedFileURL.pathComponents }
        let pattern = try! NSRegularExpression(pattern: #"\b(header|umbrella)(\s+)"([^"]+)""#)
        let ns = text as NSString
        let matches = pattern.matches(in: text, range: NSRange(location: 0, length: ns.length))
        // Every path the map names, absolute.
        let named = matches.map { match -> (path: String, isFolder: Bool) in
            let path = ns.substring(with: match.range(at: 3))
            let absolute = isAbsolute(path) ? URL(fileURLWithPath: path).standardizedFileURL.path
                : URL(fileURLWithPath: folder, isDirectory: true).appendingPathComponent(path).standardizedFileURL.path
            return (absolute, isFolder(absolute))
        }
        let others = files.map { URL(fileURLWithPath: $0).standardizedFileURL.path }.filter { !$0.hasSuffix(".modulemap") }
        // The folder all of them are in.
        let folders = named.map { $0.isFolder ? components($0.path) : Array(components($0.path).dropLast()) }
            + others.map { Array(components($0).dropLast()) }
        var base = folders.first ?? components(folder)
        for other in folders.dropFirst() {
            var common = 0
            while common < min(base.count, other.count), base[common] == other[common] { common += 1 }
            base = Array(base.prefix(common))
        }
        func relative(_ path: String) -> String {
            let parts = components(path)
            let rest = parts.count > base.count ? parts[base.count...].joined(separator: "/") : "."
            return rest.isEmpty ? "." : rest
        }
        var result = ""
        var last = 0
        for (match, item) in zip(matches, named) {
            result += ns.substring(with: NSRange(location: last, length: match.range(at: 3).location - last)) + relative(item.path)
            last = match.range(at: 3).location + match.range(at: 3).length
        }
        result += ns.substring(from: last)
        var copies: [Relocation.Copy] = []
        for (path, folder) in named.map({ ($0.path, $0.isFolder) }) + others.map({ ($0, false) })
            where !copies.contains(where: { $0.source == path }) {
            copies.append(.init(source: path, destination: relative(path), isFolder: folder))
        }
        var includes: [String] = []
        for item in named {
            let include = item.isFolder ? relative(item.path) : relative(URL(fileURLWithPath: item.path).deletingLastPathComponent().path)
            if !includes.contains(include) { includes.append(include) }
        }
        return Relocation(text: result, copies: copies, includes: includes)
    }

    /// The header-like files of `folder`, recursively (relative paths): what a module map's
    /// folder contributes to the copy.
    static func headers(in folder: URL) -> [String] {
        let extensions: Set<String> = ["h", "hh", "hpp", "hxx", "inc", "inl", "def"]
        guard let enumerator = FileManager.default.enumerator(at: folder, includingPropertiesForKeys: [.isRegularFileKey]) else { return [] }
        let base = folder.standardizedFileURL.resolvingSymlinksInPath().path
        var found: [String] = []
        for case let url as URL in enumerator where extensions.contains(url.pathExtension.lowercased()) {
            guard (try? url.resourceValues(forKeys: [.isRegularFileKey]))?.isRegularFile == true else { continue }
            let path = url.standardizedFileURL.resolvingSymlinksInPath().path
            guard path.hasPrefix(base + "/") else { continue }
            found.append(String(path.dropFirst(base.count + 1)))
        }
        return found.sorted()
    }

    /// The Swift modules' dependencies among themselves (`swiftc -scan-dependencies` JSON):
    /// module -> the prebuilt Swift modules it imports.
    static func scannedSwiftDependencies(json: Data) -> [String: [String]] {
        guard let root = try? JSONSerialization.jsonObject(with: json) as? [String: Any], let modules = root["modules"] as? [Any] else {
            return [:]
        }
        var result: [String: [String]] = [:]
        var index = 0
        while index + 1 < modules.count {
            defer { index += 2 }
            guard let id = modules[index] as? [String: String], id.keys.first == "swiftPrebuiltExternal", let name = id.values.first,
                  let info = modules[index + 1] as? [String: Any] else { continue }
            let dependencies = (info["directDependencies"] as? [[String: String]]) ?? []
            result[name] = dependencies.compactMap { $0["swiftPrebuiltExternal"] }
        }
        return result
    }

    /// `modules` ordered dependencies first (`dependencies`: module -> what it imports), ties
    /// by name. Modules in a cycle (none in practice) keep their order at the end.
    static func dependencyOrder(_ modules: [String], dependencies: [String: [String]]) -> [String] {
        let wanted = Set(modules)
        var ordered: [String] = []
        var placed = Set<String>()
        var visiting = Set<String>()
        func visit(_ name: String) {
            guard !placed.contains(name), !visiting.contains(name) else { return }
            visiting.insert(name)
            for dependency in (dependencies[name] ?? []).sorted() where wanted.contains(dependency) { visit(dependency) }
            visiting.remove(name)
            placed.insert(name)
            ordered.append(name)
        }
        for name in modules.sorted() { visit(name) }
        return ordered
    }

    /// The `.build` folder `products` (a configuration's build products) is in.
    static func buildRoot(ofProducts products: URL) -> URL {
        var folder = products.standardizedFileURL.resolvingSymlinksInPath()
        while folder.pathComponents.count > 1 {
            if folder.lastPathComponent == ".build"
                || FileManager.default.fileExists(atPath: folder.appendingPathComponent("workspace-state.json").path) { return folder }
            folder.deleteLastPathComponent()
        }
        return products.deletingLastPathComponent().deletingLastPathComponent()
    }

    /// Records how `swiftModules` were compiled (`GameModuleRecipe`, from swift-build's build
    /// description for `products`), dependencies first, and copies their sources into
    /// `sourceDestination` (replaced). Nil, with the reason in `warning`, when the command lines
    /// can't be found (another build system) or made portable.
    static func captureRecipes(swiftModules: [String], dependencies: [String: [String]], products: URL, enginePackage: String?,
                               sourceDestination: URL, warning: inout String?, sdk: inout String?) -> [GameModuleRecipe]? {
        let commandLines = GameModuleRecipe.swiftBuildCommandLines(products: products, modules: Set(swiftModules))
        // The SDK the build really used (swift-build picks it itself; SDKROOT doesn't change it).
        if let words = commandLines["Engine"] ?? commandLines.values.first, let index = words.firstIndex(of: "-sdk"), index + 1 < words.count {
            sdk = words[index + 1]
        }
        let missing = swiftModules.filter { commandLines[$0] == nil }
        guard missing.isEmpty else {
            warning = "no swift-build command lines for \(missing.joined(separator: ", ")) in \(products.path) (the engine modules can't be rebuilt for another SDK)"
            return nil
        }
        let buildRoot = buildRoot(ofProducts: products)
        let roots = enginePackage.map { [GameModuleRecipe.Root(path: $0, label: "engine")] } ?? []
        var recipes: [GameModuleRecipe] = []
        var files: [String: String] = [:]
        do {
            for module in dependencyOrder(swiftModules, dependencies: dependencies) {
                var captured = try GameModuleRecipe.capture(words: commandLines[module]!, module: module, products: products.path,
                                                            buildRoot: buildRoot.path, roots: roots)
                captured.recipe.dependencies = (dependencies[module] ?? []).filter { swiftModules.contains($0) }.sorted()
                recipes.append(captured.recipe)
                files.merge(captured.files) { old, _ in old }
            }
            let fm = FileManager.default
            if fm.fileExists(atPath: sourceDestination.path) { try fm.removeItem(at: sourceDestination) }
            try fm.createDirectory(at: sourceDestination, withIntermediateDirectories: true)
            for (source, relative) in files.sorted(by: { $0.value < $1.value }) {
                let target = sourceDestination.appendingPathComponent(relative)
                try fm.createDirectory(at: target.deletingLastPathComponent(), withIntermediateDirectories: true)
                try fm.copyItem(at: URL(fileURLWithPath: source), to: target)
            }
            // The licenses of the packages the files come from.
            let packages = Set(files.values.compactMap { relative -> String? in
                let parts = relative.split(separator: "/")
                guard let first = parts.first else { return nil }
                return first == "packages" && parts.count > 1 ? "packages/\(parts[1])" : first == "engine" ? "engine" : nil
            })
            for package in packages {
                guard let absolute = files.first(where: { $0.value.hasPrefix(package + "/") }).map({ $0.key.dropLast($0.value.count - package.count) })
                else { continue }
                for name in ["LICENSE", "LICENSE.txt", "LICENSE.md", "NOTICE.txt", "Package.swift"] {
                    let file = URL(fileURLWithPath: String(absolute)).appendingPathComponent(name)
                    let target = sourceDestination.appendingPathComponent(package).appendingPathComponent(name)
                    if fm.fileExists(atPath: file.path), !fm.fileExists(atPath: target.path) { try? fm.copyItem(at: file, to: target) }
                }
            }
        } catch {
            warning = "the engine modules' compile settings couldn't be recorded: \(error)"
            try? FileManager.default.removeItem(at: sourceDestination)
            return nil
        }
        return recipes
    }

    /// Copies what `import Engine` needs from `host` (build products) into `destination`
    /// (replaced) and writes the manifest (see the notes at the top of the file), with the SDK
    /// and, from swift-build's build description, how each Swift module was compiled
    /// (`recipes`); their sources go to `sourceDestination` (default `EngineSource` beside
    /// `destination`; replaced). `warning` says why recipes are missing. Blocks for a few
    /// seconds (a dependency scan).
    @discardableResult
    public static func write(from host: GameModuleHost, to destination: URL,
                             configuration: String = GameModuleBuilder.currentConfiguration,
                             sourceDestination: URL? = nil, products: URL? = nil) throws -> GameModuleBundle {
        var warning: String?
        return try write(from: host, to: destination, configuration: configuration, sourceDestination: sourceDestination,
                         products: products, warning: &warning)
    }

    @discardableResult
    public static func write(from host: GameModuleHost, to destination: URL, configuration: String = GameModuleBuilder.currentConfiguration,
                             sourceDestination: URL? = nil, products: URL? = nil, warning: inout String?) throws -> GameModuleBundle {
        let fm = FileManager.default
        let scratch = fm.temporaryDirectory.appendingPathComponent("acro-module-scan-\(UUID().uuidString)", isDirectory: true)
        try fm.createDirectory(at: scratch, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: scratch) }
        try "import Engine\n".write(to: scratch.appendingPathComponent("Scan.swift"), atomically: true, encoding: .utf8)
        let scan = GameModuleBuilder.run(["swiftc", "-scan-dependencies", "-module-name", "AcroModuleScan"]
            + GameModuleBuildPlan.platformTargetArguments(macOSVersion: nil) + host.compilerArguments
            + ["Scan.swift", "-o", "deps.json"], in: scratch)
        guard scan.succeeded, let json = try? Data(contentsOf: scratch.appendingPathComponent("deps.json")) else {
            throw GameModuleError.buildFailed("swiftc -scan-dependencies failed:\n\(scan.output)")
        }
        let found = try scannedDependencies(json: json)
        let modulesFolder = URL(fileURLWithPath: host.modules, isDirectory: true).standardizedFileURL.resolvingSymlinksInPath().path
        let hostMaps = Set(host.moduleMaps.map { URL(fileURLWithPath: $0).standardizedFileURL.resolvingSymlinksInPath().path })
        let enginePrefix = host.enginePackage.map { URL(fileURLWithPath: $0).standardizedFileURL.resolvingSymlinksInPath().path + "/" }

        if fm.fileExists(atPath: destination.path) { try fm.removeItem(at: destination) }
        try fm.createDirectory(at: destination, withIntermediateDirectories: true)
        var swiftModules: [String] = []
        for (name, path) in found.swift {
            let compiled = URL(fileURLWithPath: path).standardizedFileURL.resolvingSymlinksInPath()
            guard compiled.path.hasPrefix(modulesFolder + "/") else { continue }  // the SDK's, the toolchain's
            let target = destination.appendingPathComponent("\(name).swiftmodule")
            let container = compiled.deletingLastPathComponent()
            if container.pathExtension == "swiftmodule" {
                // `<Name>.swiftmodule/<triple>.swiftmodule` (+ .swiftdoc): without the source info
                // in Project/ and the ABI descriptors, which compiling against it doesn't read.
                try fm.createDirectory(at: target, withIntermediateDirectories: true)
                for file in try fm.contentsOfDirectory(atPath: container.path).sorted()
                    where file.hasSuffix(".swiftmodule") || file.hasSuffix(".swiftdoc") {
                    try fm.copyItem(at: container.appendingPathComponent(file), to: target.appendingPathComponent(file))
                }
            } else {
                try fm.copyItem(at: compiled, to: target)
                let doc = compiled.deletingPathExtension().appendingPathExtension("swiftdoc")
                if fm.fileExists(atPath: doc.path) { try fm.copyItem(at: doc, to: destination.appendingPathComponent("\(name).swiftdoc")) }
            }
            swiftModules.append(name)
        }
        guard swiftModules.contains("Engine") else {
            throw GameModuleError.buildFailed("the dependency scan didn't load Engine from \(host.modules)")
        }
        var maps: [String] = [], includes: [String] = []
        for module in found.clang {
            let mapURL = URL(fileURLWithPath: module.map).standardizedFileURL.resolvingSymlinksInPath()
            guard hostMaps.contains(mapURL.path) || enginePrefix.map({ mapURL.path.hasPrefix($0) }) == true else { continue }
            let folder = destination.appendingPathComponent("C/\(module.name)", isDirectory: true)
            try fm.createDirectory(at: folder, withIntermediateDirectories: true)
            // The headers it reads from its own target's folder in the engine's package: not the
            // SDK's or the toolchain's, nor other targets' (the host's `-I` for every target's
            // include folder lets `<zlib.h>` in CZlib's shim find CZlibWasm's copy, which the
            // engine's own build doesn't). A system library target's map is in its folder; a
            // generated one is named after its target.
            let targetName = enginePrefix.flatMap { prefix -> String? in
                guard mapURL.path.hasPrefix(prefix + "Sources/") else { return nil }
                return mapURL.path.dropFirst(prefix.count + "Sources/".count).split(separator: "/").first.map(String.init)
            } ?? module.name
            let targetFolder = enginePrefix.map { $0 + "Sources/\(targetName)/" }
            let files = module.files.map { URL(fileURLWithPath: $0).standardizedFileURL.resolvingSymlinksInPath().path }
                .filter { path in targetFolder.map { path.hasPrefix($0) } ?? false }
            let relocation = relocate(moduleMap: try String(contentsOf: mapURL, encoding: .utf8), at: mapURL.deletingLastPathComponent().path,
                                      files: files, isFolder: { var isFolder: ObjCBool = false
                                                                return fm.fileExists(atPath: $0, isDirectory: &isFolder) && isFolder.boolValue })
            for copy in relocation.copies {
                let source = URL(fileURLWithPath: copy.source, isDirectory: copy.isFolder)
                let target = folder.appendingPathComponent(copy.destination, isDirectory: copy.isFolder)
                let items = copy.isFolder ? headers(in: source).map { (source.appendingPathComponent($0), target.appendingPathComponent($0)) }
                    : [(source, target)]
                for (from, to) in items where !fm.fileExists(atPath: to.path) {
                    try fm.createDirectory(at: to.deletingLastPathComponent(), withIntermediateDirectories: true)
                    try fm.copyItem(at: from, to: to)
                }
            }
            for include in relocation.includes {
                let path = include == "." ? "C/\(module.name)" : "C/\(module.name)/\(include)"
                if !includes.contains(path) { includes.append(path) }
            }
            try relocation.text.write(to: folder.appendingPathComponent("module.modulemap"), atomically: true, encoding: .utf8)
            maps.append("C/\(module.name)/module.modulemap")
        }
        var toolchain = GameModuleToolchain.detect(in: scratch)
        var builtSDK: String?
        let sourceDestination = sourceDestination
            ?? destination.deletingLastPathComponent().appendingPathComponent(sourceFolderName, isDirectory: true)
        let recipes = captureRecipes(swiftModules: swiftModules, dependencies: scannedSwiftDependencies(json: json),
                                     products: products ?? URL(fileURLWithPath: host.modules, isDirectory: true),
                                     enginePackage: host.enginePackage, sourceDestination: sourceDestination, warning: &warning,
                                     sdk: &builtSDK)
        if let builtSDK, let info = GameModuleToolchain.sdkInfo(at: URL(fileURLWithPath: builtSDK, isDirectory: true)) {
            toolchain?.sdk = info.name
            toolchain?.sdkVersion = info.version
            toolchain?.sdkPath = builtSDK
        }
        let relativeSource = recipes == nil ? nil
            : relativePath(from: destination.standardizedFileURL, to: sourceDestination.standardizedFileURL)
        let bundle = GameModuleBundle(engineVersion: EngineVersion.current, compiler: toolchain?.compiler ?? "",
                                      sdk: toolchain?.sdk ?? "", sdkVersion: toolchain?.sdkVersion ?? "", configuration: configuration,
                                      swiftModules: swiftModules.sorted(), moduleMaps: maps.sorted(), includes: includes.sorted(),
                                      recipes: recipes, sourceFolder: relativeSource)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try encoder.encode(bundle).write(to: destination.appendingPathComponent(manifestName))
        return bundle
    }

    /// `target` relative to the folder `base` ("../EngineSource").
    static func relativePath(from base: URL, to target: URL) -> String {
        let from = base.pathComponents, to = target.pathComponents
        var common = 0
        while common < min(from.count, to.count), from[common] == to[common] { common += 1 }
        let parts = Array(repeating: "..", count: from.count - common) + to[common...]
        return parts.isEmpty ? "." : parts.joined(separator: "/")
    }
}
