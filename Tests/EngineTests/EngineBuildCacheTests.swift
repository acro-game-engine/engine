import Foundation
import Testing
@testable import Engine
@testable import EngineAssets
@testable import EngineCore

// The shared engine build cache (EngineBuildCache.swift): where it is, what its key is made of,
// entries' states and locks, taking over an entry of the same slot, pruning, and the exporter's
// flags. Nothing here builds the engine: `Editor --build-game` on two projects does (the second
// one compiles only its game).

private func cacheTestFolder() throws -> URL {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("EngineBuildCacheTests-\(UUID().uuidString)", isDirectory: true)
    try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
    return url
}

private func write(_ text: String, to url: URL) throws {
    try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    try Data(text.utf8).write(to: url)
}

private func sampleKey(sources: String = "aaaa", version: String = "1.0.0", platform: String = "macos",
                       layout: [String] = ["ENGINE_DISABLE_VULKAN=1"]) -> EngineBuildCache.Key {
    EngineBuildCache.Key(platform: platform, architecture: "arm64", configuration: "release", variant: "", enginePath: "/engine",
                         engineVersion: version, engineSources: sources, toolchain: "Apple Swift version 6.4", sdk: "macosx 27.0",
                         flags: ["-c", "release", "--arch", "arm64"], layout: layout)
}

@Suite struct EngineBuildCacheTests {
    @Test func rootFollowsThePlatformAndTheEnvironment() {
        #expect(EngineBuildCache.root(environment: [:], home: "/Users/a", host: .macos)?.path == "/Users/a/Library/Caches/Acro/engine")
        #expect(EngineBuildCache.root(environment: [:], home: "/home/a", host: .linux)?.path == "/home/a/.cache/acro/engine")
        #expect(EngineBuildCache.root(environment: ["XDG_CACHE_HOME": "/x/cache"], home: "/home/a", host: .linux)?.path == "/x/cache/acro/engine")
        #expect(EngineBuildCache.root(environment: ["LOCALAPPDATA": "/c/Users/a/AppData/Local"], home: "/c/Users/a", host: .windows)?.path
                == "/c/Users/a/AppData/Local/Acro/engine")
        #expect(EngineBuildCache.root(environment: ["ACRO_ENGINE_CACHE": "/tmp/acro-cache"], home: "/Users/a", host: .macos)?.path == "/tmp/acro-cache")
        for off in ["off", "0", "none", "false", "OFF"] {
            #expect(EngineBuildCache.root(environment: ["ACRO_ENGINE_CACHE": off], home: "/Users/a", host: .macos) == nil)
        }
    }

    @Test func everyPartOfTheKeyChangesTheEntryButTheSlotIgnoresTheSources() {
        let key = sampleKey()
        #expect(key.folderName.hasPrefix("macos-arm64-release-") && key.folderName.count == "macos-arm64-release-".count + 16)
        // The folder is the slot's: other sources of the same engine folder build in it.
        #expect(sampleKey(sources: "bbbb", version: "1.0.1").folderName == key.folderName)
        #expect(key.title == "macOS arm64 release")
        var variants: [EngineBuildCache.Key] = [sampleKey(sources: "bbbb"), sampleKey(version: "1.0.1"), sampleKey(platform: "linux"),
                                                sampleKey(layout: ["ENGINE_DISABLE_VULKAN=1", "ENGINE_HEADLESS=1"])]
        var other = key
        other.toolchain = "Apple Swift version 6.5"
        variants.append(other)
        other = key
        other.flags.append("--static-swift-stdlib")
        variants.append(other)
        other = key
        other.configuration = "debug"
        variants.append(other)
        other = key
        other.enginePath = "/other/engine"
        variants.append(other)
        for variant in variants { #expect(variant.hash != key.hash && variant != key) }
        for variant in variants.dropFirst(2) { #expect(variant.folderName != key.folderName) }
        // Same engine folder and target, other sources: the same slot.
        #expect(sampleKey(sources: "bbbb", version: "1.0.1").slot == key.slot)
        #expect(sampleKey(platform: "linux").slot != key.slot)
        #expect(other.slot != key.slot)
    }

    @Test func sourceHashFollowsTheEngineSources() throws {
        let engine = try cacheTestFolder()
        defer { try? FileManager.default.removeItem(at: engine) }
        try write("// manifest", to: engine.appendingPathComponent("Package.swift"))
        try write("public let a = 1", to: engine.appendingPathComponent("Sources/EngineCore/A.swift"))
        try write("    public static let current = \"2.3.4\"\n", to: engine.appendingPathComponent("Sources/EngineCore/Core/EngineVersion.swift"))
        let first = EngineBuildCache.sourceHash(of: engine)
        #expect(EngineBuildCache.sourceHash(of: engine) == first)
        #expect(EngineBuildCache.engineVersion(of: engine) == "2.3.4")
        try write("public let a = 2", to: engine.appendingPathComponent("Sources/EngineCore/A.swift"))
        let edited = EngineBuildCache.sourceHash(of: engine)
        #expect(edited != first)
        try write("public let b = 1", to: engine.appendingPathComponent("Sources/EngineCore/B.swift"))
        #expect(EngineBuildCache.sourceHash(of: engine) != edited)
        let added = EngineBuildCache.sourceHash(of: engine)
        try write("// manifest 2", to: engine.appendingPathComponent("Package.swift"))
        #expect(EngineBuildCache.sourceHash(of: engine) != added)
        // Not sources: the build folder.
        let manifest = EngineBuildCache.sourceHash(of: engine)
        try write("x", to: engine.appendingPathComponent(".build/debug/x.o"))
        #expect(EngineBuildCache.sourceHash(of: engine) == manifest)
    }

    @Test func entriesAreBuiltOnceThenCachedAndLocked() throws {
        let root = try cacheTestFolder()
        defer { try? FileManager.default.removeItem(at: root) }
        let package = root.appendingPathComponent("player")
        try write("{\"pins\": [1]}", to: package.appendingPathComponent("Package.resolved"))
        let key = sampleKey()
        let first = try EngineBuildCache.acquire(key: key, root: root)
        #expect(first.state == .building)
        #expect(first.entry.lastPathComponent == key.folderName && first.scratch.lastPathComponent == "scratch")
        // Another export of the same key waits for it.
        let other = try FileLock(url: first.entry.appendingPathComponent("lock"))
        #expect(!other.tryLock())
        // A failed build leaves the entry unconfirmed.
        first.release()
        #expect(try EngineBuildCache.acquire(key: key, root: root).state == .building)
        let second = try EngineBuildCache.acquire(key: key, root: root)
        second.markBuilt(package: package)
        second.release()
        #expect(other.tryLock())
        other.unlock()
        let third = try EngineBuildCache.acquire(key: key, root: root)
        #expect(third.state == .cached)
        // Its pins go into the next project's package.
        let next = root.appendingPathComponent("next")
        try FileManager.default.createDirectory(at: next, withIntermediateDirectories: true)
        third.preparePackage(next, engine: root.appendingPathComponent("no-engine"))
        #expect(FileManager.default.contents(atPath: next.appendingPathComponent("Package.resolved").path) == Data("{\"pins\": [1]}".utf8))
        let stored = try JSONDecoder().decode(EngineBuildCache.Key.self, from: Data(contentsOf: third.entry.appendingPathComponent("key.json")))
        #expect(stored == key)
        third.release()
        // Another key: another entry.
        #expect(try EngineBuildCache.acquire(key: sampleKey(platform: "linux"), root: root).state == .building)
    }

    @Test func aChangedEngineUpdatesItsEntry() throws {
        let root = try cacheTestFolder()
        defer { try? FileManager.default.removeItem(at: root) }
        let old = try EngineBuildCache.acquire(key: sampleKey(sources: "old"), root: root)
        try write("engine objects", to: old.scratch.appendingPathComponent("release/EngineCore.build/A.swift.o"))
        old.markBuilt(package: root)
        old.release()
        // The same folder (SwiftPM's build records name it), rebuilt for the new sources.
        let new = try EngineBuildCache.acquire(key: sampleKey(sources: "new", version: "1.0.1"), root: root)
        #expect(new.state == .updating && new.entry == old.entry)
        #expect(FileManager.default.fileExists(atPath: new.scratch.appendingPathComponent("release/EngineCore.build/A.swift.o").path))
        #expect(!FileManager.default.fileExists(atPath: new.entry.appendingPathComponent("ready").path))
        // A failed build: still not built for either.
        new.release()
        #expect(try EngineBuildCache.acquire(key: sampleKey(sources: "old"), root: root).state == .updating)
        let again = try EngineBuildCache.acquire(key: sampleKey(sources: "new", version: "1.0.1"), root: root)
        #expect(again.state == .updating)
        again.markBuilt(package: root)
        again.release()
        #expect(try EngineBuildCache.acquire(key: sampleKey(sources: "new", version: "1.0.1"), root: root).state == .cached)
        // Another target: another entry.
        let linux = try EngineBuildCache.acquire(key: sampleKey(platform: "linux"), root: root)
        #expect(linux.state == .building && linux.entry != old.entry)
    }

    @Test func unusedEntriesArePruned() throws {
        let root = try cacheTestFolder()
        defer { try? FileManager.default.removeItem(at: root) }
        let stale = try EngineBuildCache.acquire(key: sampleKey(platform: "linux"), root: root)
        stale.markBuilt(package: root)
        stale.release()
        let recent = try EngineBuildCache.acquire(key: sampleKey(platform: "windows"), root: root)
        recent.markBuilt(package: root)
        recent.release()
        let old = Date().addingTimeInterval(-EngineBuildCache.maximumAge - 3600)
        try FileManager.default.setAttributes([.modificationDate: old], ofItemAtPath: stale.entry.appendingPathComponent("ready").path)
        _ = try EngineBuildCache.acquire(key: sampleKey(), root: root)
        #expect(!FileManager.default.fileExists(atPath: stale.entry.path))
        #expect(FileManager.default.fileExists(atPath: recent.entry.path))
    }

    @Test func compiledModulesNameTheModulesOfNewObjects() throws {
        let scratch = try cacheTestFolder()
        defer { try? FileManager.default.removeItem(at: scratch) }
        let objects = ["out/Intermediates.noindex/Acro.build/Release/EngineCore-t.build/Objects-normal/arm64/Mesh.o",
                       "out/Intermediates.noindex/GameExport.build/Release/GamePlayer-p.build/Objects-normal/arm64/main.o",
                       "out/Products/Release/Game.o", "release/EngineKit.build/Kit.swift.o"]
        for object in objects { try write("o", to: scratch.appendingPathComponent(object)) }
        let old = scratch.appendingPathComponent("release/EngineScene.build/Scene.swift.o")
        try write("o", to: old)
        try FileManager.default.setAttributes([.modificationDate: Date().addingTimeInterval(-600)], ofItemAtPath: old.path)
        #expect(EngineBuildCache.compiledModules(in: scratch, since: Date().addingTimeInterval(-60))
                == ["EngineCore", "EngineKit", "Game", "GamePlayer"])
    }

    @Test func aBuildSystemIsPickedOnce() {
        #expect(GameExporter.cacheBuildSystemFlags(adding: ["-c", "release"]) == ["--build-system", "native"])
        #expect(GameExporter.cacheBuildSystemFlags(adding: WindowsCrossToolchain.buildFlags).isEmpty)
    }

    @MainActor @Test func theExporterBuildsInTheEntry() throws {
        let game = try cacheTestFolder()
        defer { try? FileManager.default.removeItem(at: game) }
        let engine = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        var options = GameExportOptions(name: "G", gameTarget: "CacheGame", gamePackage: game, enginePackage: engine,
                                        output: game.appendingPathComponent("Out"), cook: CookOptions(scenes: [], target: CookTarget(platform: .macos)),
                                        architecture: .arm64)
        let scene = game.appendingPathComponent("Main.scene")
        try write("{}", to: scene)
        var exporter = GameExporter(options: options, cookPlan: try AssetCooker.plan(
            database: AssetDatabase(project: try Project.create(at: game.appendingPathComponent("Project"))), options: CookOptions(scenes: [scene.path])))
        #expect(!exporter.buildFlags.contains("--scratch-path"))
        #expect(exporter.scratchFolder == exporter.playerPackage.appendingPathComponent(".build", isDirectory: true))
        #expect(exporter.engineCacheState == "off")
        exporter.engineLease = try EngineBuildCache.acquire(key: sampleKey(), root: game.appendingPathComponent("cache"))
        let flags = exporter.buildFlags
        // SwiftPM's native build system: swift-build recompiles the engine when the root package changes.
        #expect(Array(flags.suffix(4)) == ["--scratch-path", exporter.engineLease!.scratch.path, "--build-system", "native"])
        #expect(exporter.scratchFolder == exporter.engineLease!.scratch)
        #expect(exporter.engineCacheState == "building")
        exporter.engineLease?.release()
        #expect(GameExporter(options: options, cookPlan: exporter.cookPlan).usesEngineCache
                == (EngineBuildCache.root() != nil))
        options.engineCache = false
        #expect(!GameExporter(options: options, cookPlan: exporter.cookPlan).usesEngineCache)
        // iOS and Android keep their own .build for now.
        var mobile = options
        mobile.engineCache = nil
        mobile.cook.target = CookTarget(platform: .ios)
        #expect(!GameExporter(options: mobile, cookPlan: exporter.cookPlan).usesEngineCache)
        mobile.cook.target = CookTarget(platform: .android)
        #expect(!GameExporter(options: mobile, cookPlan: exporter.cookPlan).usesEngineCache)
        options.engineCache = nil
        options.useDocker = true
        #expect(!GameExporter(options: options, cookPlan: exporter.cookPlan).usesEngineCache)
        #expect(GameExporter(options: options, cookPlan: exporter.cookPlan).engineCacheState == nil)
    }
}
