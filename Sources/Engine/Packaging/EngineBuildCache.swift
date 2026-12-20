#if !os(WASI)
import Foundation
import EngineCore
import EngineNet
#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Musl)
import Musl
#endif

// The shared engine build cache: exports compile the engine once per engine, toolchain and target,
// not once per project.
//
// Every export builds the same kind of root package (GameExporter.writePlayerPackage: the game's
// sources as a target, a generated main.swift, the engine by path), so every project's export of
// one target builds the same engine modules with the same flags. Instead of a `.build` per
// project, the generated package is built with `swift build --scratch-path <entry>/scratch
// --build-system native`, an entry shared by every project with the same key. SwiftPM keeps each
// root package's own targets apart (they're named after the game target) and finds the engine's
// products up to date, so the second project's export compiles only its game module and main.swift
// (measured 2026-12-19 on an M-series MacBook Air, macOS arm64 release, `-j 4`: the first project's
// build 238 s, the second's 6 s, switching back 2 s; docs/EngineCache.md has the other targets). SwiftPM's native build system, because the
// default one (swift-build) recompiled every Swift module of the engine whenever the root package
// changed (another project: 5 minutes each time). SwiftPM's own up-to-date checks still run inside an
// entry, so an entry is never linked stale even if its key missed something.
//
// Platforms: macOS, Linux, Windows (also cross-compiled on a Mac, which used the native build system
// already) and the web. iOS and Android keep the player package's own `.build` and their build
// system for now (`GameExporter.usesEngineCache`); Docker builds keep their volume.
//
// ```
// <cache>/<platform>-<arch>-<configuration>[-<variant>]-<slot>/
//     key.json           the key the scratch folder was last built for (EngineBuildCache.Key)
//     scratch/           SwiftPM's scratch folder (--scratch-path): the engine's modules, every
//                        project's game module and player, the dependencies' checkouts
//     Package.resolved   the pins every project's player package builds with (copied in before a
//                        build, out after it), so the projects don't check out different versions
//     ready              written once a build succeeded: the entry has the engine (its date: last used)
//     lock               held (flock) from the build until the products are copied out
// ```
//
// - **Where.** `ACRO_ENGINE_CACHE` (a folder; `off`, `0`, `none` or `false` turns the cache off), else
//   `~/Library/Caches/Acro/engine` (macOS), `$XDG_CACHE_HOME/acro/engine` or `~/.cache/acro/engine`
//   (Linux), `%LOCALAPPDATA%\Acro\engine` (Windows). `GameExportOptions.engineCache = false`
//   (`Editor --build-game --no-engine-cache`, game.build's `engineCache: false`) turns it off for
//   one export: the generated package's own `.build`, as before.
// - **The key** (`Key`): the engine's folder, version and a hash of its sources (`Sources/`,
//   `Package.swift`, `Package.resolved`), the Swift toolchain (`swift --version` of the `swift` the
//   build runs, and the macOS SDK's version), the platform, architecture, configuration and variant
//   (server, iOS Simulator or device), the build flags and the manifest switches (`ENGINE_WASM`,
//   `ENGINE_WINDOWS`, `VULKAN_SDK`, ... as the build sees them). An export uses the entry only as
//   "cached" when key.json is its key exactly.
// - **Engine changes.** The folder is named after the key without the engine's sources and version
//   (`Key.slot`: the engine's folder, toolchain and target), so when the engine at a folder changes (a
//   checkout that was edited or pulled, an engine updated in place) the export builds in the same
//   folder, "updating" it: SwiftPM rebuilds what changed and nothing else, as it did in a project's
//   `.build`. (A scratch folder can't be moved or copied to a new path: its build records name it, and
//   SwiftPM rebuilds everything there.) Another engine folder or toolchain is another entry. Entries
//   unused for 30 days are deleted when another is made.
// - **Concurrency.** An entry's `lock` is held from the build until the export has copied its products
//   out (another export of the same key waits, and says so); SwiftPM also locks its scratch folder.
//   Different keys build in parallel.

/// The shared engine build cache (see the notes above).
public enum EngineBuildCache {
    /// The environment variable that moves the cache or turns it off.
    public static let environmentKey = "ACRO_ENGINE_CACHE"
    /// Entries unused for this long are deleted when a new one is made.
    public static let maximumAge: TimeInterval = 30 * 24 * 3600

    /// The manifest switches the engine's Package.swift files read (with `GameExporter.buildEnvironment`'s
    /// values over the inherited ones, they're part of the key).
    public static let layoutVariables = ["ENGINE_WASM", "ENGINE_WINDOWS", "ENGINE_ANDROID", "ENGINE_HEADLESS", "ENGINE_DISABLE_VULKAN",
                                         "ENGINE_IOS_SMOKE", "ENGINE_WASM_CHECK", "ACRO_ENGINE_DLLS", "VULKAN_SDK", "GLFW_DIR", "ZLIB_DIR"]

    static var keyEncoder: JSONEncoder {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        return encoder
    }

    /// The cache's folder, or nil when `ACRO_ENGINE_CACHE` turns it off.
    public static func root(environment: [String: String] = ProcessInfo.processInfo.environment,
                            home: String = NSHomeDirectory(), host: CookPlatform = .current) -> URL? {
        if let value = environment[environmentKey]?.trimmingCharacters(in: .whitespaces), !value.isEmpty {
            if ["off", "0", "none", "false", "no"].contains(value.lowercased()) { return nil }
            return URL(fileURLWithPath: NSString(string: value).expandingTildeInPath, isDirectory: true).standardizedFileURL
        }
        switch host {
        case .macos, .ios:
            return URL(fileURLWithPath: home, isDirectory: true).appendingPathComponent("Library/Caches/Acro/engine", isDirectory: true)
        case .windows:
            let local = environment.first { $0.key.uppercased() == "LOCALAPPDATA" }?.value
            let base = local.flatMap { $0.isEmpty ? nil : URL(fileURLWithPath: $0, isDirectory: true) }
                ?? URL(fileURLWithPath: home, isDirectory: true).appendingPathComponent("AppData/Local", isDirectory: true)
            return base.appendingPathComponent("Acro", isDirectory: true).appendingPathComponent("engine", isDirectory: true)
        case .linux, .android, .web:
            let xdg = environment["XDG_CACHE_HOME"].flatMap { $0.isEmpty || !$0.hasPrefix("/") ? nil : URL(fileURLWithPath: $0, isDirectory: true) }
                ?? URL(fileURLWithPath: home, isDirectory: true).appendingPathComponent(".cache", isDirectory: true)
            return xdg.appendingPathComponent("acro/engine", isDirectory: true)
        }
    }

    /// What an entry is built from. Any difference is another entry.
    public struct Key: Codable, Equatable, Sendable {
        public var platform: String
        /// "arm64", "x86_64"; "wasm32" for the web.
        public var architecture: String
        public var configuration: String
        /// "", "server", "simulator", "device", "server-..." : what else changes the engine's build.
        public var variant: String
        /// The engine package's folder (SwiftPM's products name its sources by path).
        public var enginePath: String
        public var engineVersion: String
        /// SHA-256 of the engine's sources (`sourceHash(of:)`).
        public var engineSources: String
        /// `swift --version` of the build's `swift` (without its "Target:" line, which names the OS version).
        public var toolchain: String
        /// The SDK the build uses besides the Swift SDK in `flags` (macOS, iOS: Xcode's SDK version; Windows on a Mac: the
        /// Swift release the SDK was made from).
        public var sdk: String
        /// The build's flags (without `-j` and `--scratch-path`).
        public var flags: [String]
        /// `NAME=value` for each `layoutVariables` the build sees, sorted.
        public var layout: [String]

        public init(platform: String, architecture: String, configuration: String, variant: String, enginePath: String,
                    engineVersion: String, engineSources: String, toolchain: String, sdk: String, flags: [String], layout: [String]) {
            self.platform = platform
            self.architecture = architecture
            self.configuration = configuration
            self.variant = variant
            self.enginePath = enginePath
            self.engineVersion = engineVersion
            self.engineSources = engineSources
            self.toolchain = toolchain
            self.sdk = sdk
            self.flags = flags
            self.layout = layout
        }

        /// A hash of all of it.
        public var hash: String { EngineBuildCache.digest(Data(canonical.utf8)) }

        /// A hash of everything but the engine's sources and version: the entry's folder (the same
        /// engine folder and target at different times build in the same one).
        public var slot: String {
            var key = self
            key.engineSources = ""
            key.engineVersion = ""
            return EngineBuildCache.digest(Data(key.canonical.utf8))
        }

        /// The entry's folder name: readable, then the slot ("macos-arm64-release-3f2a…").
        public var folderName: String {
            let parts = [platform, architecture, configuration] + (variant.isEmpty ? [] : [variant])
            let safe = parts.joined(separator: "-").map { $0.isLetter || $0.isNumber || $0 == "-" || $0 == "_" ? $0 : "_" }
            return String(safe) + "-" + slot.prefix(16)
        }

        /// What "first time for …" says: "macOS arm64 release".
        public var title: String {
            let name = CookPlatform(rawValue: platform)?.title ?? platform
            let arch = platform == CookPlatform.web.rawValue ? "" : " \(architecture)"
            return "\(name)\(arch) \(configuration)" + (variant.isEmpty ? "" : " (\(variant))")
        }

        var canonical: String {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys]
            return (try? encoder.encode(self)).map { String(decoding: $0, as: UTF8.self) } ?? ""
        }
    }

    /// SHA-256 in hex (FNV-1a when swift-crypto isn't there).
    static func digest(_ data: Data) -> String {
        if let hex = NetDigest.sha256Hex(data) { return hex }
        var hash: UInt64 = 0xcbf2_9ce4_8422_2325
        for byte in data { hash = (hash ^ UInt64(byte)) &* 0x100_0000_01b3 }
        return String(format: "%016llx", hash)
    }

    /// A hash of what the engine is built from: every file in `Sources/` (path and contents), `Package.swift` and
    /// `Package.resolved`. About 0.3 s for the engine's 50 MB.
    public static func sourceHash(of engine: URL) -> String {
        let fm = FileManager.default
        let root = engine.standardizedFileURL.resolvingSymlinksInPath()
        var files: [String] = ["Package.swift", "Package.resolved"]
        if let walker = fm.enumerator(at: root.appendingPathComponent("Sources", isDirectory: true),
                                      includingPropertiesForKeys: [.isRegularFileKey], options: [.skipsHiddenFiles]) {
            let prefix = root.path.hasSuffix("/") ? root.path : root.path + "/"
            for case let file as URL in walker where (try? file.resourceValues(forKeys: [.isRegularFileKey]).isRegularFile) == true {
                let path = file.resolvingSymlinksInPath().path
                files.append(path.hasPrefix(prefix) ? String(path.dropFirst(prefix.count)) : file.path)
            }
        }
        var digests = Data()
        for relative in files.sorted() {
            guard let contents = fm.contents(atPath: root.appendingPathComponent(relative).path) else { continue }
            var item = Data(relative.utf8)
            item.append(0)
            item.append(contents)
            digests.append(Data(digest(item).utf8))
        }
        return digest(digests)
    }

    /// The engine's version as its sources say (`EngineVersion.current` in EngineCore), which may not be
    /// the running editor's.
    public static func engineVersion(of engine: URL) -> String {
        let file = engine.appendingPathComponent("Sources/EngineCore/Core/EngineVersion.swift")
        guard let text = try? String(contentsOf: file, encoding: .utf8),
              let line = text.split(separator: "\n").first(where: { $0.contains("static let current = \"") }),
              let start = line.firstIndex(of: "\"") else { return "unknown" }
        let rest = line[line.index(after: start)...]
        return String(rest.prefix { $0 != "\"" })
    }

    /// What happened to the entry an export uses.
    public enum State: String, Codable, Sendable {
        /// The entry has the engine: only the game and the player are compiled.
        case cached
        /// A new entry: the engine is built (the first export for this engine and target).
        case building
        /// The entry was built for an earlier state of the same engine folder: SwiftPM rebuilds what changed.
        case updating
    }

    /// An entry in use by one export (holds its lock until `release`).
    public final class Lease: @unchecked Sendable {
        public let entry: URL
        public let key: Key
        public let state: State
        /// SwiftPM's scratch folder (`--scratch-path`).
        public var scratch: URL { entry.appendingPathComponent("scratch", isDirectory: true) }
        var resolved: URL { entry.appendingPathComponent("Package.resolved") }
        var ready: URL { entry.appendingPathComponent("ready") }
        private var lock: FileLock?

        init(entry: URL, key: Key, state: State, lock: FileLock) {
            self.entry = entry
            self.key = key
            self.state = state
            self.lock = lock
        }

        deinit { release() }

        /// Before the build: the pins the entry was built with into the player package (so every project
        /// builds the same dependency versions), else (a new or changed engine) the engine's.
        public func preparePackage(_ package: URL, engine: URL) {
            let fm = FileManager.default
            let source = state == .cached && fm.fileExists(atPath: resolved.path) ? resolved : engine.appendingPathComponent("Package.resolved")
            guard let data = fm.contents(atPath: source.path) else { return }
            let target = package.appendingPathComponent("Package.resolved")
            if fm.contents(atPath: target.path) != data { try? data.write(to: target, options: .atomic) }
        }

        /// After a successful build: the entry has the engine; keeps the package's pins and the key.
        public func markBuilt(package: URL) {
            let fm = FileManager.default
            if let pins = fm.contents(atPath: package.appendingPathComponent("Package.resolved").path) {
                try? pins.write(to: resolved, options: .atomic)
            }
            if let json = try? EngineBuildCache.keyEncoder.encode(key) { try? json.write(to: entry.appendingPathComponent("key.json"), options: .atomic) }
            try? Data(ISO8601DateFormatter().string(from: Date()).utf8).write(to: ready, options: .atomic)
        }

        /// Lets other exports use the entry (also when the lease goes away).
        public func release() {
            lock?.unlock()
            lock = nil
        }
    }

    /// The entry for `key` under `root`, locked (waits while another export holds it, saying so through
    /// `progress`): cached when it was built for `key`, else to be built (`updating` when it was built for
    /// other sources of the same engine folder). A new entry deletes entries unused for `maximumAge`.
    public static func acquire(key: Key, root: URL, progress: ((String) -> Void)? = nil) throws -> Lease {
        let fm = FileManager.default
        let entry = root.appendingPathComponent(key.folderName, isDirectory: true)
        let isNew = !fm.fileExists(atPath: entry.path)
        try fm.createDirectory(at: entry, withIntermediateDirectories: true)
        let lock = try FileLock(url: entry.appendingPathComponent("lock"))
        if !lock.tryLock() {
            progress?("Engine cache: waiting for another export that uses \(entry.path)")
            try lock.lock()
        }
        let ready = entry.appendingPathComponent("ready")
        let built = fm.contents(atPath: entry.appendingPathComponent("key.json").path).flatMap { try? JSONDecoder().decode(Key.self, from: $0) }
        let state: State
        if fm.fileExists(atPath: ready.path), let built {
            if built == key {
                try? fm.setAttributes([.modificationDate: Date()], ofItemAtPath: ready.path)
                return Lease(entry: entry, key: key, state: .cached, lock: lock)
            }
            // Built for other sources: not ready again until this build succeeds.
            try? fm.removeItem(at: ready)
            state = .updating
        } else {
            // New, or a build that failed or was interrupted (SwiftPM picks up where it stopped): updating
            // when it had been built before.
            state = built != nil ? .updating : .building
        }
        if isNew { prune(root: root, keeping: entry) }
        return Lease(entry: entry, key: key, state: state, lock: lock)
    }

    /// Deletes entries (other than `keeping`) unused for `maximumAge` that no export holds.
    static func prune(root: URL, keeping: URL, now: Date = Date()) {
        let fm = FileManager.default
        for folder in (try? fm.contentsOfDirectory(at: root, includingPropertiesForKeys: nil)) ?? []
        where folder.lastPathComponent != keeping.lastPathComponent {
            guard let used = lastUsed(folder), now.timeIntervalSince(used) > maximumAge,
                  let lock = try? FileLock(url: folder.appendingPathComponent("lock")), lock.tryLock() else { continue }
            try? fm.removeItem(at: folder.appendingPathComponent("ready"))
            try? fm.removeItem(at: folder.appendingPathComponent("scratch"))
            lock.unlock()
            try? fm.removeItem(at: folder)
        }
    }

    /// When an entry was last used: its `ready` marker's date, else its key.json's, else (never built) its lock's.
    /// Nil: not an entry.
    static func lastUsed(_ folder: URL) -> Date? {
        let fm = FileManager.default
        for name in ["ready", "key.json", "lock"] {
            if let date = (try? fm.attributesOfItem(atPath: folder.appendingPathComponent(name).path))?[.modificationDate] as? Date { return date }
        }
        return nil
    }

    /// The modules a build compiled: the object files under `scratch` written since `since`, by module
    /// (`<Module>.build/…/x.o`, `<Target>-p.build/…`, or `<Module>.o` in a products folder). Shows that a
    /// cached export compiled only the game.
    public static func compiledModules(in scratch: URL, since: Date) -> [String] {
        let fm = FileManager.default
        guard let walker = fm.enumerator(at: scratch, includingPropertiesForKeys: [.contentModificationDateKey],
                                         options: [.skipsHiddenFiles]) else { return [] }
        var modules = Set<String>()
        for case let file as URL in walker where file.pathExtension == "o" {
            guard let date = try? file.resourceValues(forKeys: [.contentModificationDateKey]).contentModificationDate,
                  date >= since else { continue }
            modules.insert(moduleName(ofObject: file, in: scratch))
        }
        return modules.sorted()
    }

    /// See `compiledModules`.
    /// swift-build: `<package>.build/<Config>/<Target>-t.build/Objects-normal/<arch>/x.o` (`-p` for products) and `Products/<Config>/<Module>.o`;
    /// the native build system: `<config>/<Module>.build/x.swift.o`.
    static func moduleName(ofObject file: URL, in scratch: URL) -> String {
        let folders = file.deletingLastPathComponent().standardizedFileURL.pathComponents
            .dropFirst(scratch.standardizedFileURL.pathComponents.count)
        for component in folders.reversed() where component.hasSuffix(".build") && component.count > ".build".count {
            let name = String(component.dropLast(".build".count))
            // swift-build's suffixes: `-t` a target, `-p` a product, `-b` a resource bundle.
            return ["-t", "-p", "-b"].contains { name.hasSuffix($0) } ? String(name.dropLast(2)) : name
        }
        return file.deletingPathExtension().lastPathComponent
    }
}

/// An exclusive lock on a file, between processes (flock; released when the process ends). Windows: a
/// lock folder made next to the file (an export that crashed leaves it: delete `<file>.lock`).
final class FileLock {
    let url: URL
    #if os(Windows)
    private var held = false
    #else
    private var descriptor: Int32 = -1
    #endif

    init(url: URL) throws {
        self.url = url
        #if !os(Windows)
        descriptor = open(url.path, O_RDWR | O_CREAT | O_CLOEXEC, 0o644)
        if descriptor < 0 { throw CocoaError(.fileWriteNoPermission, userInfo: [NSFilePathErrorKey: url.path]) }
        #endif
    }

    deinit {
        unlock()
        #if !os(Windows)
        if descriptor >= 0 { close(descriptor) }
        #endif
    }

    /// Takes the lock if no one holds it.
    func tryLock() -> Bool {
        #if os(Windows)
        if held { return true }
        held = (try? FileManager.default.createDirectory(at: url.appendingPathExtension("lock"), withIntermediateDirectories: false)) != nil
        return held
        #else
        return flock(descriptor, LOCK_EX | LOCK_NB) == 0
        #endif
    }

    /// Waits for the lock.
    func lock() throws {
        #if os(Windows)
        while !tryLock() { Thread.sleep(forTimeInterval: 1) }
        #else
        while flock(descriptor, LOCK_EX) != 0 {
            if errno != EINTR { throw CocoaError(.fileLocking, userInfo: [NSFilePathErrorKey: url.path]) }
        }
        #endif
    }

    func unlock() {
        #if os(Windows)
        if held { try? FileManager.default.removeItem(at: url.appendingPathExtension("lock")) }
        held = false
        #else
        if descriptor >= 0 { flock(descriptor, LOCK_UN) }
        #endif
    }
}
#endif
