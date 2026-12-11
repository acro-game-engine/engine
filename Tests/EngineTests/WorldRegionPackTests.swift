@testable import Engine
import Foundation
import Testing

/// Streamed worlds in cooked games: a region pack per region, assets two regions share in the
/// base pack, and cells streaming out of region packs mounted and unmounted as they're needed.
@MainActor @Suite(.serialized) struct WorldRegionPackTests {
    /// A project with a generated 8 x 4 cell world (two regions of 4 x 4), a weather profile used
    /// by one cell of region 0 only, one used by a cell of each region, and a Main scene
    /// streaming the world.
    private func makeProject() throws -> (URL, AssetDatabase, region0Only: AssetID, shared: AssetID) {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("WorldRegionPackTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Regions")
        let db = AssetDatabase(project: project)
        let only = try db.createWeather(WeatherPreset.rain.profile, at: "Weather/WorldRegionPackTestsOnly.weather")
        let shared = try db.createWeather(WeatherPreset.snow.profile, at: "Weather/WorldRegionPackTestsShared.weather")
        let settings = WorldGeneratorSettings(seed: 5, cells: [8, 4], density: 0.5)
        let world = WorldGenerator.world(settings: settings, worldPath: "Worlds/Test.world")
        for entry in world.cells {
            for (level, paths) in entry.levels {
                var data = try WorldGenerator.preparedScene(entry.cell, level: level, layout: world.layout, settings: settings).fileData()
                if level == "main", entry.cell == WorldCell(1, 1) || entry.cell == WorldCell(5, 1) {
                    // A weather volume (by asset id) in one cell of each region, plus one only region 0 uses.
                    let scratch = World()
                    _ = try scratch.load(data)
                    _ = scratch.spawn(Transform(position: world.layout.center(of: entry.cell)),
                                      WeatherVolume(profile: AssetReference(shared).description))
                    if entry.cell == WorldCell(1, 1) {
                        _ = scratch.spawn(Transform(position: world.layout.center(of: entry.cell)),
                                          WeatherVolume(profile: AssetReference(only).description))
                    }
                    data = try scratch.save()
                }
                let file = project.url(forAssetPath: paths[0])
                try FileManager.default.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
                try data.write(to: file)
            }
        }
        try db.createWorld(world, at: "Worlds/Test.world")
        let main = World()
        _ = main.spawn(Name("World"), WorldStreaming(world: "Worlds/Test.world"))
        let sceneURL = project.url(forAssetPath: "Scenes/Main.scene")
        try FileManager.default.createDirectory(at: sceneURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try main.save().write(to: sceneURL)
        db.refresh()
        return (url, db, only, shared)
    }

    @Test func cooksAPackPerRegion() throws {
        GamePlayer.registerEngineComponents()
        let (url, db, only, shared) = try makeProject()
        defer { try? FileManager.default.removeItem(at: url) }
        let report = try AssetCooker.plan(database: db, options: CookOptions(scenes: ["Scenes/Main.scene"])).run(to: url.appendingPathComponent("out"))
        #expect(report.warnings.isEmpty, "\(report.warnings)")
        let regions = try #require(report.regionPacks)
        #expect(regions.map(\.name) == ["Worlds/Test.world@0_0", "Worlds/Test.world@1_0"])
        #expect(regions.allSatisfy { $0.scenes == 32 }, "16 cells x (main + detail) each")

        let base = try AssetPack(url: URL(fileURLWithPath: report.packPath))
        #expect(base.manifest.regions?.count == 2)
        #expect(base.manifest.scenes.map(\.path) == ["Scenes/Main.scene"], "cell scenes ship in region packs only")
        #expect(base.manifest.assets.contains { $0.path == "Worlds/Test.world" })
        #expect(base.manifest.assets.contains { $0.id == shared }, "an asset two regions use goes in the base pack")
        #expect(!base.manifest.assets.contains { $0.id == only })

        let first = try AssetPack(url: url.appendingPathComponent("out").appendingPathComponent(base.manifest.regions![0].file))
        #expect(first.manifest.region == "Worlds/Test.world@0_0")
        #expect(first.manifest.assets.map(\.id) == [only], "an asset one region uses goes in its pack")
        #expect(first.manifest.scenes.contains { $0.path == "Worlds/Test Cells/1_1.main.scene" })
        #expect(base.manifest.regions![0].hash == first.contentHash)
        #expect(base.manifest.regions![0].size == UInt64(first.byteCount))
        let second = try AssetPack(url: url.appendingPathComponent("out").appendingPathComponent(base.manifest.regions![1].file))
        #expect(second.manifest.assets.isEmpty)
    }

    @Test func cellsStreamFromRegionPacks() throws {
        GamePlayer.registerEngineComponents()
        let (url, db, only, _) = try makeProject()
        defer { try? FileManager.default.removeItem(at: url) }
        let report = try AssetCooker.plan(database: db, options: CookOptions(scenes: ["Scenes/Main.scene"])).run(to: url.appendingPathComponent("out"))
        let mounted = AssetDatabase(mounting: try AssetPack(url: URL(fileURLWithPath: report.packPath)))
        let (_, asset) = try #require(mounted.worldAsset("Worlds/Test.world"))
        #expect(mounted.record(only) == nil, "region assets resolve only once their pack is mounted")

        let cells = WorldCellFiles(world: asset, worldPath: "Worlds/Test.world", assets: mounted)
        cells.keepsIdleRegions = 0
        var settings = asset.streaming
        settings.levels = [WorldDetailLevel(name: "main", loadRadius: 200)]
        settings.proxyRadius = 0
        let streamer = WorldStreamer(layout: asset.layout, settings: settings, source: cells, threading: .mainActor)
        let world = World()
        // Near cell 1,1: region 0 only.
        _ = streamer.finish(world: world, sources: [asset.layout.center(of: WorldCell(1, 1))])
        #expect(mounted.mountedRegions == ["Worlds/Test.world@0_0"])
        #expect(mounted.record(only) != nil)
        #expect(streamer.loadedCells(level: 0).contains(WorldCell(1, 1)))
        var volumes = 0
        world.query(WeatherVolume.self) { _, _ in volumes += 1 }
        #expect(volumes == 2)

        // Over to region 1: region 0's pack unmounts once none of its cells is in.
        _ = streamer.finish(world: world, sources: [asset.layout.center(of: WorldCell(6, 2))])
        #expect(mounted.mountedRegions == ["Worlds/Test.world@1_0"])
        #expect(mounted.record(only) == nil)
        #expect(mounted.unmountedAssets.contains(only))
        #expect(streamer.loadedCells(level: 0).allSatisfy { $0.x >= 4 })
    }
}
