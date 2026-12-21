#if canImport(Glibc)
@preconcurrency import Glibc
#endif
import Foundation
import EngineCore

// Rebuilding an installed editor's engine modules for the Swift toolchain on this machine.
//
// The modules an installed editor ships (`GameModuleBundle`, GameModuleHost.swift) are binary
// `.swiftmodule`s: the compiler only reads them when it is the one that wrote them *and* the SDK
// is the one they were built against ("cannot load module 'Engine' built with SDK 'macosx27.0'
// when using SDK 'macosx27.3'"). A Mac whose Xcode differs from the release runner's by a point
// release can't compile game code against them, and there is no compiler flag to skip the check
// (textual interfaces would need library evolution). So the release archives also carry the
// engine's source (`EngineSource`, beside `EngineModules`: only the Swift files of the bundled
// modules, as compiled), and `modules.json` records the SDK and, per Swift module, the exact
// compile settings the editor binary was built with (`GameModuleRecipe`): taken from SwiftPM's
// own command lines when the archive is made, absolute paths replaced by placeholders. ABI must
// match the editor binary exactly (conditional compilation, optimization, `-enable-testing`,
// cross-module optimization...), so the recorded flags are replayed as they were rather than
// derived again.
//
// When the local toolchain (first line of `swiftc --version`, the SDK's canonical name and
// version) differs from the bundle's, the modules are emitted again (`-emit-module` only, no
// code: the editor binary already has it) with the recorded flags, the local SDK and the bundle's
// C module maps, dependencies first, into a cache folder named after the key
// (`GameModuleRebuild.key`): `~/Library/Caches/Acro/engine-modules/<hash>` on macOS,
// `$XDG_CACHE_HOME/acro/engine-modules/<hash>` (else `~/.cache/...`) on Linux. A lock file keeps
// two editors from building the same folder; the build goes to a temporary folder renamed into
// place, with a `ready` file holding the key, so a half-written folder is never used. Later
// launches with the same toolchain find it ready. `GameModuleHost.resolve()` picks the bundle,
// the cache or neither. Windows: the direct swiftc path is off there (game modules are built
// with `swift build`), so nothing is rebuilt.

/// The Swift toolchain on this machine, as far as binary modules care: the compiler and the SDK.
public struct GameModuleToolchain: Codable, Sendable, Equatable {
    /// The first line of `swiftc --version`.
    public var compiler: String
    /// The SDK's canonical name ("macosx27.3"); empty off Apple platforms.
    public var sdk: String
    /// The SDK's version ("27.3"); empty off Apple platforms.
    public var sdkVersion: String
    /// The SDK's folder; empty off Apple platforms.
    public var sdkPath: String

    public init(compiler: String, sdk: String = "", sdkVersion: String = "", sdkPath: String = "") {
        self.compiler = compiler
        self.sdk = sdk
        self.sdkVersion = sdkVersion
        self.sdkPath = sdkPath
    }

    /// "Apple Swift version 6.4.4 … with SDK macosx27.3": for messages.
    public var summary: String {
        let swift = compiler.range(of: "Swift version ").map { "Swift " + compiler[$0.upperBound...] } ?? compiler
        return sdk.isEmpty ? swift : "\(swift), SDK \(sdk)"
    }

    /// The toolchain `swiftc` (on PATH) is, with the SDK it uses: `SDKROOT` when set, else
    /// `xcrun --sdk macosx --show-sdk-path` (what the Swift driver does). Nil without `swiftc`.
    /// Runs processes (a second or so the first time xcrun runs); off the main thread.
    public static func detect(in folder: URL = FileManager.default.temporaryDirectory) -> GameModuleToolchain? {
        let version = GameModuleBuilder.run(["swiftc", "--version"], in: folder)
        guard version.succeeded, let line = firstLine(of: version.output) else { return nil }
        var toolchain = GameModuleToolchain(compiler: line)
        #if os(macOS)
        var path = ProcessInfo.processInfo.environment["SDKROOT"] ?? ""
        if path.isEmpty {
            let found = GameModuleBuilder.run(["xcrun", "--sdk", "macosx", "--show-sdk-path"], in: folder)
            if found.succeeded { path = found.output.trimmingCharacters(in: .whitespacesAndNewlines) }
        }
        if !path.isEmpty, let sdk = sdkInfo(at: URL(fileURLWithPath: path, isDirectory: true)) {
            toolchain.sdk = sdk.name
            toolchain.sdkVersion = sdk.version
            toolchain.sdkPath = path
        }
        #endif
        return toolchain
    }

    /// The process's toolchain, detected once (`detect()`); nil without `swiftc`.
    public static var local: GameModuleToolchain? {
        localLock.lock()
        defer { localLock.unlock() }
        if let cached = localCache { return cached }
        let found = detect()
        localCache = .some(found)
        return found
    }
    private nonisolated(unsafe) static var localCache: GameModuleToolchain??
    private static let localLock = NSLock()

    /// Forgets the detected toolchain (the next `local` runs `swiftc` again).
    public static func resetLocal() {
        localLock.lock()
        localCache = nil
        localLock.unlock()
    }

    /// The canonical name and version in an SDK's `SDKSettings.json` (else from its folder's
    /// name, `MacOSX27.3.sdk`).
    public static func sdkInfo(at folder: URL) -> (name: String, version: String)? {
        let resolved = folder.resolvingSymlinksInPath()
        if let data = try? Data(contentsOf: resolved.appendingPathComponent("SDKSettings.json")),
           let settings = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
           let name = settings["CanonicalName"] as? String {
            return (name, settings["Version"] as? String ?? "")
        }
        let base = resolved.deletingPathExtension().lastPathComponent  // MacOSX27.3
        guard base.lowercased().hasPrefix("macosx") else { return nil }
        let version = String(base.dropFirst("macosx".count))
        return version.isEmpty ? nil : ("macosx" + version, version)
    }

    static func firstLine(of output: String) -> String? {
        output.split(separator: "\n").map { $0.trimmingCharacters(in: .whitespaces) }.first { !$0.isEmpty }
    }
}

/// How one Swift module of a `GameModuleBundle` was compiled: the arguments SwiftPM gave
/// `swiftc` for it when the editor was built, without outputs, caches and incremental-build
/// bookkeeping, and with absolute paths replaced by placeholders (`sourcePlaceholder` for the
/// source folder, `modulesPlaceholder` for the folder the bundle's Swift modules are in).
public struct GameModuleRecipe: Codable, Sendable, Equatable {
    public static let sourcePlaceholder = "$(ACRO_SOURCE)"
    public static let modulesPlaceholder = "$(ACRO_MODULES)"

    public var module: String
    /// The arguments after `swiftc`, placeholders in them.
    public var arguments: [String]
    /// Its Swift files, relative to the source folder (`engine/Sources/EngineCore/…`,
    /// `packages/swift-crypto/Sources/Crypto/…`, `derived/EngineCore/…` for generated ones).
    public var sources: [String]
    /// The bundle's Swift modules it imports (compiled first); nil: every recipe before it.
    public var dependencies: [String]?

    public init(module: String, arguments: [String], sources: [String], dependencies: [String]? = nil) {
        self.module = module
        self.arguments = arguments
        self.sources = sources
        self.dependencies = dependencies
    }

    /// The `swiftc` command that emits this module (no object code) into `modules` from the
    /// sources in `source`, with `extra` (the bundle's C module arguments) added. Path-valued
    /// arguments naming folders that don't exist here (another machine's Xcode) are left out.
    public func emitModuleCommand(source: URL, modules: URL, extra: [String], moduleCache: URL? = nil,
                                  exists: (String) -> Bool = { FileManager.default.fileExists(atPath: $0) }) -> [String] {
        func resolve(_ text: String) -> String {
            text.replacingOccurrences(of: Self.sourcePlaceholder, with: source.path)
                .replacingOccurrences(of: Self.modulesPlaceholder, with: modules.path)
        }
        var resolved: [String] = []
        var index = 0
        while index < arguments.count {
            let word = resolve(arguments[index])
            if Self.pathValued.contains(word), index + 1 < arguments.count {
                let value = resolve(arguments[index + 1])
                let path = value.split(separator: "#", maxSplits: 1).first.map(String.init) ?? value
                if path.hasPrefix("/") && !exists(path) && path != modules.path { index += 2; continue }
                resolved += [word, value]
                index += 2
                continue
            }
            resolved.append(word)
            index += 1
        }
        var command = ["swiftc"] + resolved + sources.map { source.appendingPathComponent($0).path } + extra
        command += ["-emit-module", "-emit-module-path", modules.appendingPathComponent("\(module).swiftmodule").path]
        if let moduleCache { command += ["-module-cache-path", moduleCache.path] }
        return command
    }

    // MARK: Capturing

    /// Flags left out of a recorded command line: outputs, caches, incremental and
    /// explicit-module bookkeeping, diagnostics formats (`-c` too: only the module is emitted).
    static let droppedFlags: Set<String> = [
        "-c", "-enable-batch-mode", "-incremental", "-save-temps", "-emit-dependencies", "-emit-module", "-serialize-diagnostics",
        "-emit-objc-header", "-experimental-emit-module-separately", "-emit-const-values", "-color-diagnostics",
        "-no-color-diagnostics", "-parseable-output", "-validate-clang-modules-once", "-explicit-module-build", "-emit-module-interface",
        "-emit-library", "-emit-executable", "-emit-object", "-index-ignore-system-modules", "-disable-incremental-imports",
        "-enable-incremental-file-hashing", "-use-frontend-parseable-output", "-emit-package-module-interface",
    ]
    static let droppedWithValue: Set<String> = [
        "-o", "-output-file-map", "-emit-module-path", "-dependency-scan-serialize-diagnostics-path", "-emit-objc-header-path",
        "-index-store-path", "-const-gather-protocols-list", "-clang-build-session-file", "-module-cache-path",
        "-clang-scanner-module-cache-path", "-sdk-module-cache-path", "-sdk", "-working-directory", "-emit-module-interface-path",
        "-emit-private-module-interface-path", "-emit-package-module-interface-path", "-emit-module-source-info-path",
        "-emit-module-doc-path", "-emit-abi-descriptor-path", "-index-file-path", "-index-unit-output-path", "-emit-tbd-path",
        "-j", "-num-threads", "-emit-api-descriptor-path", "-emit-dependencies-path", "-serialize-diagnostics-path",
    ]
    /// Flags whose value is a path to look in.
    static let pathValued: Set<String> = [
        "-I", "-F", "-Fsystem", "-Isystem", "-L", "-plugin-path", "-external-plugin-path", "-load-plugin-executable",
        "-load-plugin-library",
    ]

    /// Where a recorded path goes: the folder the paths in the command lines start with, and
    /// what it becomes in the source folder (`engine`, `packages/<name>`).
    public struct Root: Sendable, Equatable {
        public var path: String
        public var label: String
        public init(path: String, label: String) {
            self.path = path
            self.label = label
        }
    }

    /// A captured command line made portable, or why not.
    public struct Captured: Sendable, Equatable {
        public var recipe: GameModuleRecipe
        /// Absolute source path -> path relative to the source folder (what to copy there).
        public var files: [String: String]
    }

    /// Makes `words` (`swiftc` and its arguments as SwiftPM ran it for `module`) portable:
    /// sources from `@file` lists and `.swift` arguments, recorded relative to the source folder
    /// (`roots`, else the nearest `Package.swift` above them, else generated: `derived/<module>`
    /// when inside `buildRoot`); `-I <products>` becomes `modulesPlaceholder`; C module maps and
    /// header folders of the build are left out (the bundle has its own); outputs, caches and
    /// bookkeeping too. Throws when a source can't be placed.
    public static func capture(words: [String], module: String, products: String, buildRoot: String, roots: [Root],
                               readFile: (String) -> String? = { try? String(contentsOfFile: $0, encoding: .utf8) },
                               packageRoot: (String) -> String? = Self.packageRoot(of:)) throws -> Captured {
        guard let start = words.firstIndex(where: isSwiftc) else {
            throw GameModuleError.buildFailed("no swiftc in the command line for \(module)")
        }
        let arguments = Array(words[(start + 1)...])
        let products = standard(products), buildRoot = standard(buildRoot)
        var roots = roots.map { Root(path: standard($0.path), label: $0.label) }
        var sources: [String] = []
        var kept: [String] = []
        func inside(_ path: String, _ folder: String) -> Bool { path == folder || path.hasPrefix(folder + "/") }
        func isBuildPath(_ path: String) -> Bool { path.hasPrefix("/") && inside(standard(path), buildRoot) }
        var index = 0
        while index < arguments.count {
            let word = arguments[index]
            let next = index + 1 < arguments.count ? arguments[index + 1] : nil
            if droppedFlags.contains(word) || word.range(of: #"^-j\d+$"#, options: .regularExpression) != nil { index += 1; continue }
            if droppedWithValue.contains(word) { index += 2; continue }
            if word == "-Xfrontend", let next, next.hasPrefix("-experimental-skip") { index += 2; continue }
            if word == "-Xcc", let next {
                if next == "-ivfsstatcache" { index += 4; continue }  // -Xcc -ivfsstatcache -Xcc <file>
                if next.hasPrefix("-fmodules-prune") || next.hasPrefix("-fmodule-map-file=") { index += 2; continue }
                if next.hasPrefix("-I"), isBuildPath(String(next.dropFirst(2))) || roots.contains(where: { inside(standard(String(next.dropFirst(2))), $0.path) }) {
                    index += 2
                    continue
                }
                kept += [word, next]
                index += 2
                continue
            }
            if word.hasPrefix("@") {
                guard let list = readFile(String(word.dropFirst())) else {
                    throw GameModuleError.buildFailed("can't read \(word.dropFirst()) (the source list of \(module))")
                }
                sources += list.split(whereSeparator: \.isNewline).map { GameModuleBuildPlan.shellWords(String($0)).first ?? String($0) }
                index += 1
                continue
            }
            if word.hasSuffix(".swift"), !word.hasPrefix("-") {
                sources.append(word)
                index += 1
                continue
            }
            if pathValued.contains(word), let next {
                let path = standard(next.split(separator: "#", maxSplits: 1).first.map(String.init) ?? next)
                if path == products { kept += [word, modulesPlaceholder] } else if !isBuildPath(next) { kept += [word, next] }
                index += 2
                continue
            }
            if word.hasPrefix("-I"), word.count > 2 {
                let path = standard(String(word.dropFirst(2)))
                if path == products { kept.append("-I" + modulesPlaceholder) } else if !isBuildPath(path) { kept.append(word) }
                index += 1
                continue
            }
            kept.append(word)
            index += 1
        }
        guard !sources.isEmpty else { throw GameModuleError.buildFailed("no sources in the command line for \(module)") }
        // Sources: relative to a root (the engine, another package), else generated.
        var files: [String: String] = [:]
        var relative: [String] = []
        for source in sources.map(standard) {
            var placed: String?
            if let root = roots.filter({ inside(source, $0.path) }).max(by: { $0.path.count < $1.path.count }) {
                placed = root.label + "/" + source.dropFirst(root.path.count + 1)
            } else if inside(source, buildRoot), !source.contains("/checkouts/") {
                placed = "derived/\(module)/" + URL(fileURLWithPath: source).lastPathComponent
            } else if let package = packageRoot(source) {
                let name = URL(fileURLWithPath: package).lastPathComponent
                var label = "packages/\(name)"
                if let existing = roots.first(where: { $0.path == standard(package) }) { label = existing.label }
                else { roots.append(Root(path: standard(package), label: label)) }
                placed = label + "/" + source.dropFirst(standard(package).count + 1)
            }
            guard let placed else {
                throw GameModuleError.buildFailed("\(module): \(source) is in no package and not generated by the build")
            }
            files[source] = placed
            relative.append(placed)
        }
        // Paths into the roots in what is left (a `-I` to a package's folder, a prefix map):
        // relative to the source folder; longest roots first.
        let ordered = roots.sorted { $0.path.count > $1.path.count }
        kept = kept.map { word in
            var word = word
            for root in ordered where word.contains(root.path) {
                word = word.replacingOccurrences(of: root.path, with: sourcePlaceholder + "/" + root.label)
            }
            return word
        }
        return Captured(recipe: GameModuleRecipe(module: module, arguments: kept, sources: relative), files: files)
    }

    static func isSwiftc(_ word: String) -> Bool {
        let name = word.split(whereSeparator: { $0 == "/" || $0 == "\\" }).last.map(String.init) ?? word
        return name == "swiftc" || name == "swiftc.exe"
    }

    static func standard(_ path: String) -> String {
        URL(fileURLWithPath: path).standardizedFileURL.resolvingSymlinksInPath().path
    }

    /// The nearest folder above `path` with a Package.swift.
    public static func packageRoot(of path: String) -> String? {
        var folder = URL(fileURLWithPath: path).deletingLastPathComponent()
        while folder.path != "/" && !folder.path.isEmpty {
            if FileManager.default.fileExists(atPath: folder.appendingPathComponent("Package.swift").path) { return folder.path }
            folder.deleteLastPathComponent()
        }
        return nil
    }

    /// The `swiftc` command lines in swift-build's build descriptions for `products` (a
    /// `.build/out/Products/<Config>` folder): the newest description that compiled each module
    /// in `modules` for that configuration. Keyed by module name.
    public static func swiftBuildCommandLines(products: URL, modules: Set<String>) -> [String: [String]] {
        let fm = FileManager.default
        let products = products.standardizedFileURL.resolvingSymlinksInPath()
        let configuration = products.lastPathComponent  // "Release", "Debug" (or "Debug-linux-x86_64")
        let out = products.deletingLastPathComponent().deletingLastPathComponent()
        let suffix = configuration.firstIndex(of: "-").map { String(configuration[$0...]) } ?? ""
        let baseConfiguration = suffix.isEmpty ? configuration : String(configuration.dropLast(suffix.count))
        let data = out.appendingPathComponent("Intermediates.noindex/XCBuildData", isDirectory: true)
        let descriptions = ((try? fm.contentsOfDirectory(at: data, includingPropertiesForKeys: [.contentModificationDateKey])) ?? [])
            .filter { $0.pathExtension == "xcbuilddata" }
            .sorted { (GameModuleBuilder.modificationDate($0) ?? .distantPast) > (GameModuleBuilder.modificationDate($1) ?? .distantPast) }
        var found: [String: [String]] = [:]
        for description in descriptions {
            guard let bytes = try? Data(contentsOf: description.appendingPathComponent("task-store.msgpack")) else { continue }
            for words in MessagePackStrings.stringArrays(in: bytes) {
                guard let nameIndex = words.firstIndex(of: "-module-name"), nameIndex + 1 < words.count else { continue }
                let name = words[nameIndex + 1]
                guard modules.contains(name), found[name] == nil, words.contains(where: isSwiftc),
                      let output = words.firstIndex(of: "-emit-module-path").flatMap({ $0 + 1 < words.count ? words[$0 + 1] : nil }),
                      output.contains("/\(baseConfiguration)\(suffix)/") || output.contains("/\(baseConfiguration)/") else { continue }
                found[name] = words
            }
            if found.count == modules.count { break }
        }
        return found
    }
}

/// The arrays of strings in MessagePack data (swift-build's `task-store.msgpack` keeps each
/// task's command line as one), depth first.
enum MessagePackStrings {
    static func stringArrays(in data: Data) -> [[String]] {
        let bytes = [UInt8](data)
        var reader = Reader(bytes: bytes)
        var result: [[String]] = []
        while reader.index < bytes.count {
            guard reader.value(collect: &result) != nil else { break }
        }
        return result
    }

    private struct Reader {
        let bytes: [UInt8]
        var index = 0

        enum Value { case string(String), other }

        mutating func integer(_ count: Int) -> Int? {
            guard index + count <= bytes.count else { return nil }
            var value = 0
            for i in 0..<count { value = value << 8 | Int(bytes[index + i]) }
            index += count
            return value
        }

        mutating func skip(_ count: Int) -> Bool {
            guard count >= 0, index + count <= bytes.count else { return false }
            index += count
            return true
        }

        mutating func string(_ count: Int) -> Value? {
            guard count >= 0, index + count <= bytes.count else { return nil }
            let text = String(decoding: bytes[index..<(index + count)], as: UTF8.self)
            index += count
            return .string(text)
        }

        mutating func array(_ count: Int, collect: inout [[String]]) -> Value? {
            var strings: [String] = []
            var allStrings = true
            for _ in 0..<count {
                guard let element = value(collect: &collect) else { return nil }
                if case .string(let text) = element { if allStrings { strings.append(text) } } else { allStrings = false }
            }
            if allStrings && count > 0 { collect.append(strings) }
            return .other
        }

        mutating func map(_ count: Int, collect: inout [[String]]) -> Value? {
            for _ in 0..<(count * 2) { guard value(collect: &collect) != nil else { return nil } }
            return .other
        }

        mutating func value(collect: inout [[String]]) -> Value? {
            guard index < bytes.count else { return nil }
            let byte = bytes[index]
            index += 1
            switch byte {
            case 0x00...0x7f, 0xe0...0xff, 0xc0, 0xc2, 0xc3: return .other
            case 0x80...0x8f: return map(Int(byte & 0x0f), collect: &collect)
            case 0x90...0x9f: return array(Int(byte & 0x0f), collect: &collect)
            case 0xa0...0xbf: return string(Int(byte & 0x1f))
            case 0xc4, 0xc5, 0xc6:
                guard let count = integer(byte == 0xc4 ? 1 : byte == 0xc5 ? 2 : 4), skip(count) else { return nil }
                return .other
            case 0xc7, 0xc8, 0xc9:
                guard let count = integer(byte == 0xc7 ? 1 : byte == 0xc8 ? 2 : 4), skip(count + 1) else { return nil }
                return .other
            case 0xca: return skip(4) ? .other : nil
            case 0xcb: return skip(8) ? .other : nil
            case 0xcc...0xcf: return skip(1 << Int(byte - 0xcc)) ? .other : nil
            case 0xd0...0xd3: return skip(1 << Int(byte - 0xd0)) ? .other : nil
            case 0xd4...0xd8: return skip(1 + (1 << Int(byte - 0xd4))) ? .other : nil
            case 0xd9, 0xda, 0xdb:
                guard let count = integer(byte == 0xd9 ? 1 : byte == 0xda ? 2 : 4) else { return nil }
                return string(count)
            case 0xdc, 0xdd:
                guard let count = integer(byte == 0xdc ? 2 : 4) else { return nil }
                return array(count, collect: &collect)
            case 0xde, 0xdf:
                guard let count = integer(byte == 0xde ? 2 : 4) else { return nil }
                return map(count, collect: &collect)
            default: return nil  // 0xc1: never used
            }
        }
    }
}

/// The cache of engine modules rebuilt for this machine's toolchain (see the notes at the top of
/// the file).
public enum GameModuleRebuild {
    /// The file in a finished cache folder holding its key.
    public static let readyName = "ready"

    /// Whether this platform rebuilds modules (not Windows: game modules are built with
    /// `swift build` there).
    public static var isSupported: Bool {
        #if os(Windows)
        false
        #else
        true
        #endif
    }

    /// What the modules for `bundle` built with `toolchain` are: engine version, compiler, SDK,
    /// configuration, architecture, and `fingerprint` (the shipped copy's, `GameModuleBundle.fingerprint`:
    /// two builds of one engine version aren't mixed up).
    public static func key(bundle: GameModuleBundle, toolchain: GameModuleToolchain, fingerprint: String = "") -> String {
        #if arch(arm64)
        let architecture = "arm64"
        #else
        let architecture = "x86_64"
        #endif
        return ["engine \(bundle.engineVersion)", toolchain.compiler,
                toolchain.sdk.isEmpty ? "no sdk" : "sdk \(toolchain.sdk) \(toolchain.sdkVersion)",
                bundle.configuration, architecture].joined(separator: " | ") + (fingerprint.isEmpty ? "" : " | bundle \(fingerprint)")
    }

    /// The cache folder's name for `key`: a hash (FNV-1a, 64 bits, hex).
    public static func folderName(forKey key: String) -> String {
        hash(Array(key.utf8))
    }

    /// FNV-1a, 64 bits, as 16 hex digits.
    static func hash<Bytes: Sequence>(_ bytes: Bytes, seed: UInt64 = 0xcbf29ce484222325) -> String where Bytes.Element == UInt8 {
        var hash = seed
        for byte in bytes {
            hash ^= UInt64(byte)
            hash = hash &* 0x100000001b3
        }
        let hex = String(hash, radix: 16)
        return String(repeating: "0", count: 16 - hex.count) + hex
    }

    /// Where rebuilt modules are kept: `ACRO_ENGINE_MODULES_CACHE`, else
    /// `~/Library/Caches/Acro/engine-modules` (macOS), `$XDG_CACHE_HOME/acro/engine-modules`
    /// or `~/.cache/acro/engine-modules` (Linux), `%LOCALAPPDATA%\Acro\engine-modules` (Windows).
    public static var cacheRoot: URL {
        let environment = ProcessInfo.processInfo.environment
        if let path = environment["ACRO_ENGINE_MODULES_CACHE"], !path.isEmpty { return URL(fileURLWithPath: path, isDirectory: true) }
        let home = FileManager.default.homeDirectoryForCurrentUser
        #if os(macOS)
        return home.appendingPathComponent("Library/Caches/Acro/engine-modules", isDirectory: true)
        #elseif os(Windows)
        let local = environment["LOCALAPPDATA"].map { URL(fileURLWithPath: $0, isDirectory: true) }
            ?? home.appendingPathComponent("AppData/Local", isDirectory: true)
        return local.appendingPathComponent("Acro", isDirectory: true).appendingPathComponent("engine-modules", isDirectory: true)
        #else
        let cache = environment["XDG_CACHE_HOME"].flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: $0, isDirectory: true) }
            ?? home.appendingPathComponent(".cache", isDirectory: true)
        return cache.appendingPathComponent("acro/engine-modules", isDirectory: true)
        #endif
    }

    /// The cache folder for `key` under `root`.
    public static func folder(forKey key: String, root: URL = cacheRoot) -> URL {
        root.appendingPathComponent(folderName(forKey: key), isDirectory: true)
    }

    /// The finished cache folder for `key`, or nil (missing, half-written, another key).
    public static func ready(forKey key: String, root: URL = cacheRoot) -> URL? {
        let folder = folder(forKey: key, root: root)
        guard let marker = try? String(contentsOf: folder.appendingPathComponent(readyName), encoding: .utf8),
              marker.trimmingCharacters(in: .whitespacesAndNewlines) == key,
              FileManager.default.fileExists(atPath: folder.appendingPathComponent(GameModuleBundle.manifestName).path) else { return nil }
        return folder
    }

    /// Progress of a rebuild: modules done, of how many, the one being compiled.
    public struct Progress: Sendable, Equatable {
        public var done: Int
        public var total: Int
        public var module: String
    }

    /// A finished rebuild.
    public struct Outcome: Sendable, Equatable {
        /// The cache folder (a complete bundle).
        public var folder: URL
        /// Seconds the compiles took (0 when another process had built it).
        public var seconds: Double
        /// Whether this call compiled the modules (false: it found them ready, perhaps after
        /// waiting for another editor building them).
        public var built: Bool
    }

    /// Builds the modules of `bundle` (in `bundleFolder`, its source in `sourceFolder`) for
    /// `toolchain` into the cache under `root`, unless they are there (see the notes at the top
    /// of the file). Holds a lock while building; waits for another process holding it. Blocks
    /// for minutes; run it off the main thread. `compile` runs one command in a folder (tests
    /// replace it).
    public static func build(bundle: GameModuleBundle, bundleFolder: URL, sourceFolder: URL, toolchain: GameModuleToolchain,
                             root: URL = cacheRoot, parallel: Int = defaultParallelism,
                             progress: @escaping @Sendable (Progress) -> Void = { _ in },
                             compile: @escaping @Sendable ([String], URL) -> GameModuleBuilder.StepResult = GameModuleBuilder.run) throws -> Outcome {
        let key = key(bundle: bundle, toolchain: toolchain, fingerprint: GameModuleBundle.fingerprint(at: bundleFolder))
        if let ready = ready(forKey: key, root: root) { return Outcome(folder: ready, seconds: 0, built: false) }
        guard isSupported else { throw GameModuleError.buildFailed("engine modules aren't rebuilt on this platform") }
        guard let recipes = bundle.recipes, !recipes.isEmpty else {
            throw GameModuleError.buildFailed("this editor's \(GameModuleBundle.folderName) has no rebuild recipe (modules.json from an older release)")
        }
        let fm = FileManager.default
        guard fm.fileExists(atPath: sourceFolder.path) else {
            throw GameModuleError.buildFailed("the engine's source (\(sourceFolder.path)) is missing")
        }
        try fm.createDirectory(at: root, withIntermediateDirectories: true)
        let lock = try FileLock(root.appendingPathComponent(folderName(forKey: key) + ".lock"))
        defer { lock.unlock() }
        // Another editor may have finished it while this one waited for the lock.
        if let ready = ready(forKey: key, root: root) { return Outcome(folder: ready, seconds: 0, built: false) }

        let start = Date()
        let final = folder(forKey: key, root: root)
        let temporary = root.appendingPathComponent("\(folderName(forKey: key)).partial-\(ProcessInfo.processInfo.processIdentifier)",
                                                    isDirectory: true)
        try? fm.removeItem(at: temporary)
        try fm.createDirectory(at: temporary, withIntermediateDirectories: true)
        var finished = false
        defer { if !finished { try? fm.removeItem(at: temporary) } }
        // The C modules' maps and headers, as shipped (they don't depend on the compiler).
        let cFolder = bundleFolder.appendingPathComponent("C", isDirectory: true)
        if fm.fileExists(atPath: cFolder.path) {
            try fm.copyItem(at: cFolder, to: temporary.appendingPathComponent("C", isDirectory: true))
        }
        var rebuilt = bundle
        rebuilt.compiler = toolchain.compiler
        rebuilt.sdk = toolchain.sdk
        rebuilt.sdkVersion = toolchain.sdkVersion
        let extra = rebuilt.compilerArguments(in: temporary)
        let moduleCache = temporary.appendingPathComponent("ModuleCache", isDirectory: true)
        // Dependencies first; modules whose dependencies are done compile side by side.
        let commands = recipes.map { $0.emitModuleCommand(source: sourceFolder, modules: temporary, extra: extra, moduleCache: moduleCache) }
        let failure = runScheduled(recipes, parallel: parallel, progress: progress) { index in compile(commands[index], temporary) }
        if let (module, result) = failure {
            let errors = result.output.split(separator: "\n").filter { $0.contains("error:") }.prefix(10)
            let shown = errors.isEmpty ? String(result.output.suffix(3000)) : errors.joined(separator: "\n")
            throw GameModuleError.buildFailed("compiling \(module) for \(toolchain.summary) failed:\n\(shown)")
        }
        progress(Progress(done: recipes.count, total: recipes.count, module: ""))
        try? fm.removeItem(at: moduleCache)
        // ABI descriptors the driver writes beside each module: compiling against it doesn't read them.
        for name in (try? fm.contentsOfDirectory(atPath: temporary.path)) ?? [] where name.hasSuffix(".abi.json") {
            try? fm.removeItem(at: temporary.appendingPathComponent(name))
        }
        // What the folder is: the bundle's manifest with this toolchain, and the key.
        rebuilt.recipes = nil
        rebuilt.sourceFolder = nil
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        try encoder.encode(rebuilt).write(to: temporary.appendingPathComponent(GameModuleBundle.manifestName))
        try (key + "\n").write(to: temporary.appendingPathComponent(readyName), atomically: true, encoding: .utf8)
        if fm.fileExists(atPath: final.path) { try fm.removeItem(at: final) }  // half-written by a crashed run
        try fm.moveItem(at: temporary, to: final)
        finished = true
        return Outcome(folder: final, seconds: Date().timeIntervalSince(start), built: true)
    }

    /// How many modules compile at once: half the cores (a module's compile is mostly one
    /// thread, and big ones take a gigabyte or two of memory), 1 to 4.
    public static var defaultParallelism: Int {
        min(4, max(1, ProcessInfo.processInfo.activeProcessorCount / 2))
    }

    /// Runs `compile` for each recipe once its dependencies (`dependencies`, else every recipe
    /// before it) succeeded, up to `parallel` at a time. Returns the first failure (module,
    /// result); nothing new starts after one.
    static func runScheduled(_ recipes: [GameModuleRecipe], parallel: Int, progress: @escaping @Sendable (Progress) -> Void,
                             compile: @escaping @Sendable (Int) -> GameModuleBuilder.StepResult) -> (String, GameModuleBuilder.StepResult)? {
        let names = Set(recipes.map(\.module))
        let requirements: [Set<String>] = recipes.enumerated().map { index, recipe in
            recipe.dependencies.map { Set($0).intersection(names) } ?? Set(recipes[..<index].map(\.module))
        }
        let lock = NSLock()
        let finishedOne = DispatchSemaphore(value: 0)
        nonisolated(unsafe) var done = Set<String>()
        nonisolated(unsafe) var failure: (String, GameModuleBuilder.StepResult)?
        var started = Set<Int>()
        var running = 0
        while true {
            lock.lock()
            let finished = done, failed = failure
            lock.unlock()
            if failed != nil && running == 0 { return failed }
            if finished.count == recipes.count { return nil }
            if failed == nil {
                for index in recipes.indices where running < max(1, parallel) && !started.contains(index)
                    && requirements[index].isSubset(of: finished) {
                    started.insert(index)
                    running += 1
                    let module = recipes[index].module
                    let runningNames = recipes.indices.filter { started.contains($0) && !finished.contains(recipes[$0].module) }
                        .map { recipes[$0].module }
                    progress(Progress(done: finished.count, total: recipes.count, module: runningNames.joined(separator: ", ")))
                    DispatchQueue.global(qos: .utility).async {
                        let result = compile(index)
                        lock.lock()
                        if result.succeeded { done.insert(module) } else if failure == nil { failure = (module, result) }
                        lock.unlock()
                        finishedOne.signal()
                    }
                }
            }
            guard running > 0 else {
                // Nothing runs and nothing can start: a dependency cycle or one on a failed module.
                lock.lock()
                defer { lock.unlock() }
                return failure ?? ("?", GameModuleBuilder.StepResult(succeeded: false, output: "error: the modules' dependencies form a cycle", seconds: 0))
            }
            finishedOne.wait()
            running -= 1
        }
    }

    /// An exclusive lock on a file (`flock`), held until `unlock()`; waits for another holder.
    final class FileLock {
        #if os(Windows)
        init(_ url: URL) throws {}
        func unlock() {}
        #else
        private var descriptor: Int32

        init(_ url: URL) throws {
            descriptor = open(url.path, O_CREAT | O_RDWR, 0o644)
            guard descriptor >= 0 else { throw GameModuleError.buildFailed("can't open the lock file \(url.path)") }
            while flock(descriptor, LOCK_EX) != 0 {
                guard errno == EINTR else {
                    close(descriptor)
                    throw GameModuleError.buildFailed("can't lock \(url.path)")
                }
            }
        }

        /// Whether another process holds the lock on `url` now.
        static func isHeld(_ url: URL) -> Bool {
            let descriptor = open(url.path, O_RDWR)
            guard descriptor >= 0 else { return false }
            defer { close(descriptor) }
            if flock(descriptor, LOCK_EX | LOCK_NB) == 0 {
                flock(descriptor, LOCK_UN)
                return false
            }
            return true
        }

        func unlock() {
            guard descriptor >= 0 else { return }
            flock(descriptor, LOCK_UN)
            close(descriptor)
            descriptor = -1
        }
        #endif
    }
}
