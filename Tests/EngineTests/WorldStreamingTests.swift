import Foundation
import Testing
@testable import EngineCore
@testable import EngineScene

// World streaming (ACRO_NEEDS 19): the order cells load and unload in around a moving source,
// hysteresis, the per-frame budgets, proxies swapping with the main level without gaps, loads
// dropped when they go out of range, background loading, and scene files prepared off the main
// actor matching `World.load`.

/// A test component (prefixed with the suite's name so it can't clash with another suite's).
struct WorldStreamingTestsMarker: Component, Equatable, Sendable {
    static let componentName = "WorldStreamingTests.Marker"
    var cell: WorldCell
    var index: Int
}

struct WorldStreamingTestsLink: Component, Equatable, Sendable {
    static let componentName = "WorldStreamingTests.Link"
    var target: Entity
}

/// Cells with `entities` markers each, at every level; proxies with 1.
@MainActor final class WorldStreamingTestsSource: WorldCellSource {
    var entities: Int
    var background: Bool
    /// Cells answered `.pending` (their "pack" is downloading).
    var pending: Set<WorldCell> = []
    var requests: [(WorldCell, Int)] = []
    var releases: [(WorldCell, Int)] = []

    init(entities: Int = 3, background: Bool = true) {
        self.entities = entities
        self.background = background
    }

    func content(for cell: WorldCell, level: Int) -> WorldCellRequest {
        if pending.contains(cell) { return .pending }
        requests.append((cell, level))
        let count = level == WorldStreamer.proxyLevel ? 1 : entities
        let make: @Sendable () -> WorldCellContent = {
            WorldCellContent(scenes: [PreparedScene(name: "cell \(cell)", entities: (0..<count).map { i in
                (parent: nil, components: [Transform(position: Vec3(Float(cell.x) * 256 + 1, 0, Float(cell.z) * 256 + 1)),
                                           WorldStreamingTestsMarker(cell: cell, index: i)] as [any Component])
            })])
        }
        return background ? .load(make) : .ready(make())
    }

    func released(_ cell: WorldCell, level: Int) { releases.append((cell, level)) }
}

@MainActor @Suite(.serialized) struct WorldStreamingTests {
    /// One level, loading within 400 m, unloading past 500 m; no proxies.
    static func settings(proxies: Bool = false, perFrame: Int = 10_000) -> WorldStreamingSettings {
        WorldStreamingSettings(levels: [WorldDetailLevel(name: "main", loadRadius: 400)], proxyRadius: proxies ? 900 : 0, hysteresis: 100,
                               entitiesPerFrame: perFrame, removalsPerFrame: perFrame, timeBudget: 10, concurrentLoads: 64)
    }

    func markers(_ world: World) -> [WorldCell: Int] {
        var counts: [WorldCell: Int] = [:]
        world.query(WorldStreamingTestsMarker.self) { _, m in counts[m.cell, default: 0] += 1 }
        return counts
    }

    @Test func gridMath() {
        let layout = WorldGridLayout(cellSize: 256, origin: Vec2(-512, 0), regionSize: 4)
        #expect(layout.cell(containing: Vec3(-512, 0, 0)) == WorldCell(0, 0))
        #expect(layout.cell(containing: Vec3(-513, 0, -1)) == WorldCell(-1, -1))
        #expect(layout.distance(from: Vec3(-400, 9, 100), to: WorldCell(0, 0)) == 0)
        #expect(layout.distance(from: Vec3(-512 + 256 + 30, 0, 100), to: WorldCell(0, 0)) == 30)
        #expect(layout.region(of: WorldCell(5, -1)) == WorldCell(1, -1))
        #expect(layout.region(of: WorldCell(-4, 3)) == WorldCell(-1, 0))
        #expect(layout.region(of: WorldCell(-5, 3)) == WorldCell(-2, 0))
        #expect(layout.cells(inRegion: WorldCell(1, 0)).count == 16)
        #expect(WorldCell(-3, 2).fileName == "m3_2")
        // Cells within a radius: the 3 x 3 block around a cell center at 200 m, corners excluded at 256 m... included.
        let near = layout.cells(within: 200, of: layout.center(of: WorldCell(2, 2)))
        #expect(near.count == 9)
    }

    @Test func nearestCellsLoadFirstAndBudgetsHold() {
        let world = World()
        let source = WorldStreamingTestsSource(entities: 7, background: false)
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: Self.settings(perFrame: 10), source: source, threading: .mainActor)
        streamer.recordsEvents = true
        let here = Vec3(128, 0, 128)  // the middle of cell 0,0
        var frames = 0
        repeat {
            streamer.update(world: world, sources: [here])
            #expect(streamer.stats.addedLastFrame <= 10)
            frames += 1
        } while !streamer.isIdle && frames < 100
        #expect(streamer.isIdle)
        // 400 m from the middle of a cell reaches the 3 x 3 block around it (at most 128 m away) and the 4 cells
        // straight across beyond (384 m); not the others two cells out (405 m and more).
        let loaded = streamer.loadedCells(level: 0)
        #expect(loaded.count == 13)
        #expect(markers(world).values.allSatisfy { $0 == 7 })
        // Added nearest first: the cell under the source, then its neighbors.
        let added = streamer.events.filter { $0.kind == .added }.map(\.cell)
        #expect(added.first == WorldCell(0, 0))
        let layout = WorldGridLayout()
        let distances = added.map { layout.distance(from: here, to: $0) }
        #expect(distances == distances.sorted())
        // 13 cells x 7 entities at 10 per frame: at least 10 frames.
        #expect(frames >= 10)
        // Every cell's root holds its entities.
        let root = streamer.root(of: WorldCell(0, 0), level: 0)!
        #expect(world.children(of: root).count == 7)
        #expect(world.get(StreamedCell.self, for: root)?.cell == WorldCell(0, 0))
    }

    @Test func hysteresisKeepsCellsUntilTheUnloadRadius() {
        let world = World()
        let source = WorldStreamingTestsSource(background: false)
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: Self.settings(), source: source, threading: .mainActor)
        streamer.recordsEvents = true
        let far = WorldCell(2, 0)  // x 512...768
        // At x = 230, cell 2,0 is 282 m away: in (it loads within 400 m, from x = 112).
        streamer.finish(world: world, sources: [Vec3(230, 0, 128)])
        #expect(streamer.state(of: far, level: 0) == .loaded)
        // Walk back and forth across its load radius (inside the 100 m band): it stays.
        for step in 0..<40 {
            let x: Float = step % 2 == 0 ? 60 : 140
            streamer.update(world: world, sources: [Vec3(x, 0, 128)])
        }
        #expect(streamer.state(of: far, level: 0) == .loaded)
        #expect(streamer.events.filter { $0.cell == far && $0.kind == .unloading }.isEmpty)
        #expect(source.requests.filter { $0.0 == far }.count == 1)
        // Past 500 m (x < 12): it leaves, once, then is gone.
        streamer.update(world: world, sources: [Vec3(0, 0, 128)])
        #expect(streamer.state(of: far, level: 0) == nil)
        let farEvents = streamer.events.filter { $0.cell == far }.map(\.kind)
        #expect(farEvents == [.requested, .prepared, .added, .unloading, .removed])
        #expect(markers(world)[far] == nil)
        #expect(source.releases.contains { $0.0 == far && $0.1 == 0 })
        // Back within 400 m: loaded again.
        streamer.finish(world: world, sources: [Vec3(230, 0, 128)])
        #expect(streamer.state(of: far, level: 0) == .loaded)
        #expect(markers(world)[far] == 3)
    }

    @Test func unloadsFarthestFirstWhenTheSourceJumps() {
        let world = World()
        let source = WorldStreamingTestsSource(background: false)
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: Self.settings(perFrame: 3), source: source, threading: .mainActor)
        streamer.recordsEvents = true
        streamer.finish(world: world, sources: [Vec3(128, 0, 128)])
        let before = Set(streamer.loadedCells(level: 0))
        streamer.events.removeAll()
        // Teleport 10 km away: everything goes, farthest from the new place first, 3 entities per frame.
        let there = Vec3(10_128, 0, 128)
        var frames = 0
        repeat {
            streamer.update(world: world, sources: [there])
            #expect(streamer.stats.removedLastFrame <= 3)
            frames += 1
        } while !streamer.isIdle && frames < 500
        let removed = streamer.events.filter { $0.kind == .removed && before.contains($0.cell) }.map(\.cell)
        #expect(Set(removed) == before)
        let layout = WorldGridLayout()
        let distances = removed.map { layout.distance(from: there, to: $0) }
        #expect(distances == distances.sorted(by: >), "\(removed) \(distances)")
        #expect(markers(world).keys.allSatisfy { !before.contains($0) })
    }

    @Test func proxiesSwapWithTheMainLevelWithoutGaps() {
        let world = World()
        let source = WorldStreamingTestsSource(background: false)
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: Self.settings(proxies: true, perFrame: 2), source: source,
                                     threading: .mainActor)
        streamer.recordsEvents = true
        let cell = WorldCell(3, 0)  // x 768...1024
        // At x = 128 it is 640 m away: proxy only.
        streamer.finish(world: world, sources: [Vec3(128, 0, 128)])
        #expect(streamer.state(of: cell, level: WorldStreamer.proxyLevel) == .loaded)
        #expect(streamer.state(of: cell, level: 0) == nil)
        // Walk toward it; every frame the cell shows something once it has shown anything.
        func shows() -> Bool {
            streamer.state(of: cell, level: WorldStreamer.proxyLevel) == .loaded || streamer.state(of: cell, level: 0) == .loaded
        }
        var x: Float = 128
        while x < 900 {
            x += 7
            streamer.update(world: world, sources: [Vec3(x, 0, 128)])
            #expect(shows(), "a gap at x = \(x)")
        }
        streamer.finish(world: world, sources: [Vec3(x, 0, 128)])
        #expect(streamer.state(of: cell, level: 0) == .loaded)
        #expect(streamer.state(of: cell, level: WorldStreamer.proxyLevel) == nil)
        // The proxy left only after the main level was in.
        let kinds = streamer.events.filter { $0.cell == cell }
        let mainAdded = kinds.firstIndex { $0.level == 0 && $0.kind == .added }!
        let proxyLeaving = kinds.firstIndex { $0.level == WorldStreamer.proxyLevel && $0.kind == .unloading }!
        #expect(mainAdded < proxyLeaving)
        // And back out: the main level leaves only once the proxy is in again.
        streamer.events.removeAll()
        while x > 0 {
            x -= 7
            streamer.update(world: world, sources: [Vec3(x, 0, 128)])
            #expect(shows(), "a gap at x = \(x)")
        }
        let back = streamer.events.filter { $0.cell == cell }
        let proxyAdded = back.firstIndex { $0.level == WorldStreamer.proxyLevel && $0.kind == .added }!
        let mainLeaving = back.firstIndex { $0.level == 0 && $0.kind == .unloading }!
        #expect(proxyAdded < mainLeaving)
    }

    @Test func loadsOutOfRangeAreDroppedAndPendingCellsWait() {
        let world = World()
        let source = WorldStreamingTestsSource(background: true)
        source.pending = [WorldCell(1, 0)]
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: Self.settings(), source: source, threading: .mainActor)
        streamer.recordsEvents = true
        streamer.settings.timeBudget = 0  // one main-actor load per frame
        streamer.update(world: world, sources: [Vec3(128, 0, 128)])
        // A pending cell stays queued and is asked again.
        #expect(streamer.state(of: WorldCell(1, 0), level: 0) == .queued)
        let loading = streamer.tracked.filter { $0.state == .loading }.count
        #expect(loading > 1)
        // Jump away before most loads ran: they are dropped, never added.
        streamer.update(world: world, sources: [Vec3(50_000, 0, 128)])
        streamer.finish(world: world, sources: [Vec3(50_000, 0, 128)])
        #expect(markers(world).keys.allSatisfy { $0.x > 100 })
        #expect(streamer.events.contains { $0.kind == .dropped })
        #expect(streamer.stats.loadsInFlight == 0, "\(streamer.tracked) \(streamer.stats)")
        // The pending cell, once available, loads when the source returns.
        source.pending = []
        streamer.finish(world: world, sources: [Vec3(128, 0, 128)])
        #expect(streamer.state(of: WorldCell(1, 0), level: 0) == .loaded)
    }

    @Test func backgroundLoadsRunOnWorkers() {
        let world = World()
        let jobs = JobSystem(threadCount: 3)
        defer { jobs.shutdown() }
        let source = WorldStreamingTestsSource(entities: 20, background: true)
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: Self.settings(perFrame: 50), source: source, jobs: jobs)
        #expect(streamer.usesWorkers)
        let deadline = Date().addingTimeInterval(20)
        repeat {
            streamer.update(world: world, sources: [Vec3(128, 0, 128)])
            Thread.sleep(forTimeInterval: 0.001)
        } while !streamer.isIdle && Date() < deadline
        #expect(streamer.isIdle)
        #expect(streamer.loadedCells(level: 0).count == 13)
        #expect(markers(world).values.allSatisfy { $0 == 20 })
        #expect(streamer.stats.entities == 13 * 20)
        streamer.unloadAll(world: world)
        #expect(markers(world).isEmpty)
        #expect(world.entityCount == 0)
    }

    @Test func detailLevelsStreamOnTheirOwnRadii() {
        let world = World()
        let source = WorldStreamingTestsSource(background: false)
        var settings = Self.settings()
        settings.levels = [WorldDetailLevel(name: "main", loadRadius: 400), WorldDetailLevel(name: "detail", loadRadius: 50)]
        let streamer = WorldStreamer(layout: WorldGridLayout(), settings: settings, source: source, threading: .mainActor)
        streamer.finish(world: world, sources: [Vec3(128, 0, 128)])
        #expect(streamer.loadedCells(level: 1) == [WorldCell(0, 0)])
        #expect(streamer.loadedCells(level: 0).count == 13)
        let root = streamer.root(of: WorldCell(0, 0), level: 1)!
        #expect(world.get(StreamedCell.self, for: root)?.level == "detail")
    }

    // MARK: Prepared scenes

    @Test func preparedScenesMatchWorldLoad() async throws {
        ComponentRegistry.register(WorldStreamingTestsMarker.self, WorldStreamingTestsLink.self)
        let source = World()
        let parent = source.spawn(Transform(position: Vec3(1, 2, 3)), Name("Parent"), WorldStreamingTestsMarker(cell: WorldCell(1, 2), index: 0))
        for i in 0..<9 {
            let child = source.spawn(Transform(position: Vec3(Float(i), 0, 0)), WorldStreamingTestsMarker(cell: WorldCell(1, 2), index: i + 1))
            source.setParent(child, to: parent)
        }
        _ = source.spawn(Name("Second root"))
        let data = try source.save()

        let types = ComponentRegistry.snapshot()
        let prepared = try await Task.detached { try PreparedScene(data, types: types, name: "test") }.value
        #expect(!prepared.needsWholeLoad)
        #expect(prepared.entityCount == 11)
        let sliced = World()
        var spawned: [Entity] = []
        var cursor = 0
        while cursor < prepared.entityCount {
            cursor += try sliced.instantiate(prepared, from: cursor, limit: 4, spawned: &spawned)
        }
        sliced.propagateTransforms()
        let loaded = World()
        try loaded.load(data)
        #expect(try sliced.save() == loaded.save())
        #expect(try sliced.save() == data)
    }

    @Test func scenesWithEntityHandlesLoadWhole() throws {
        ComponentRegistry.register(WorldStreamingTestsMarker.self, WorldStreamingTestsLink.self)
        let source = World()
        let a = source.spawn(Name("A"))
        _ = source.spawn(Name("B"), WorldStreamingTestsLink(target: a))
        let data = try source.save()
        let prepared = try PreparedScene(data, types: ComponentRegistry.snapshot())
        #expect(prepared.needsWholeLoad)
        #expect(prepared.entityCount == 2)
        let world = World()
        let holder = world.spawn(Name("Holder"))
        var spawned: [Entity] = []
        #expect(try world.instantiate(prepared, from: 0, limit: 1, under: holder, spawned: &spawned) == 2)
        var target: Entity?
        world.query(WorldStreamingTestsLink.self) { _, link in target = link.target }
        #expect(target.map { world.get(Name.self, for: $0)?.value } == "A")
        #expect(world.children(of: holder).count == 2)
    }
}
