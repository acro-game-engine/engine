#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// World streaming (ACRO_NEEDS item 19, Roadmap 10B): the cells of a big world load and unload
// around one or more streaming sources (the local player, a camera) while the game runs.
//
// ```swift
// let streamer = WorldStreamer(layout: WorldGridLayout(), settings: WorldStreamingSettings(), source: cells)
// // once per frame, on the main actor:
// streamer.update(world: world, sources: [playerPosition])
// ```
//
// - **Cells and detail levels.** The grid (`WorldGridLayout`) is cut into cells; each cell has
//   content at one or more detail levels (`WorldStreamingSettings.levels`, e.g. "main" out to
//   640 m and small "detail" props out to 256 m), and a distant stand-in, the *proxy* (an
//   impostor or a few boxes), shown out to `proxyRadius` where the main level isn't. A
//   `WorldCellSource` says what each (cell, level) holds. A terrain tile, a scene file, a
//   generated forest patch: anything that turns into `PreparedScene`s.
// - **Hysteresis.** A level loads when a source comes within its `loadRadius` of the cell
//   (distance to the cell's square, so the cell under the player is at 0) and unloads only
//   past its `unloadRadius` (default `loadRadius + hysteresis`), so walking back and forth over
//   a border doesn't load and unload the same cell every few steps.
// - **Background loading.** What a cell needs (reading the scene files, decoding them) runs as a
//   background job on `JobSystem.shared`, at most `concurrentLoads` at once, nearest first.
//   Without worker threads (single-threaded WebAssembly) jobs run on the main actor instead,
//   time-sliced: one or more per frame within `timeBudget`.
// - **A budget per frame.** Prepared content joins the world a slice at a time: at most
//   `entitiesPerFrame` entities (and `timeBudget` seconds) per frame, nearest cell first.
//   Removal is sliced the same way (`removalsPerFrame`). A cell's entities sit under one root
//   entity (`StreamedCell`), which has no `Transform`, so content stays in world space.
// - **Proxies swap without gaps.** A proxy goes away only once its cell's main level is fully
//   added, and a main level leaving range is removed only once its proxy is in.
//
// Everything that happens is reported through `onEvent` (and kept in `events` while
// `recordsEvents` is on), which is how tests check the order of loads and unloads.
//
// Networking: zone servers don't stream (their zone is loaded whole and they keep their own
// relevance grid, NetServer.relevance); a client streams around its local player only.

/// A level of detail cells stream at: its content loads within `loadRadius` meters of a source
/// and unloads beyond `unloadRadius`.
public struct WorldDetailLevel: Codable, Equatable, Sendable {
    /// The level's name: the key a cell's content is listed under ("main", "detail").
    public var name: String
    /// Meters from a source to the cell within which it loads.
    public var loadRadius: Float
    /// Meters beyond which it unloads (default: `loadRadius` plus the settings' `hysteresis`).
    public var unloadRadius: Float?

    public init(name: String, loadRadius: Float, unloadRadius: Float? = nil) {
        self.name = name
        self.loadRadius = loadRadius
        self.unloadRadius = unloadRadius
    }

    private enum CodingKeys: String, CodingKey { case name, loadRadius, unloadRadius }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? "main"
        loadRadius = try c.decodeIfPresent(Float.self, forKey: .loadRadius) ?? 640
        unloadRadius = try c.decodeIfPresent(Float.self, forKey: .unloadRadius)
    }
}

/// How a world streams. Every key is optional in files.
public struct WorldStreamingSettings: Codable, Equatable, Sendable {
    /// The detail levels, the first being the main one (the one proxies stand in for).
    /// Default: "main" within 640 m and "detail" within 320 m.
    public var levels: [WorldDetailLevel]
    /// Meters within which cells whose main level isn't in show their proxy (0: no proxies). Default 2048.
    public var proxyRadius: Float
    /// Meters past a radius before things unload (default 64).
    public var hysteresis: Float
    /// Entities added to the world per frame at most (default 256).
    public var entitiesPerFrame: Int
    /// Entities removed per frame at most (default 1024).
    public var removalsPerFrame: Int
    /// Seconds of main-actor work per frame for adding and removing (and, without worker
    /// threads, for running loads); at least one step runs each frame. Default 0.003.
    public var timeBudget: Double
    /// Loads running at once (default 2).
    public var concurrentLoads: Int

    public init(levels: [WorldDetailLevel] = WorldStreamingSettings.defaultLevels, proxyRadius: Float = 2048, hysteresis: Float = 64,
                entitiesPerFrame: Int = 256, removalsPerFrame: Int = 1024, timeBudget: Double = 0.003, concurrentLoads: Int = 2) {
        self.levels = levels
        self.proxyRadius = proxyRadius
        self.hysteresis = hysteresis
        self.entitiesPerFrame = entitiesPerFrame
        self.removalsPerFrame = removalsPerFrame
        self.timeBudget = timeBudget
        self.concurrentLoads = concurrentLoads
    }

    public static let defaultLevels = [WorldDetailLevel(name: "main", loadRadius: 640), WorldDetailLevel(name: "detail", loadRadius: 320)]

    private enum CodingKeys: String, CodingKey {
        case levels, proxyRadius, hysteresis, entitiesPerFrame, removalsPerFrame, timeBudget, concurrentLoads
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = WorldStreamingSettings()
        levels = try c.decodeIfPresent([WorldDetailLevel].self, forKey: .levels) ?? d.levels
        proxyRadius = try c.decodeIfPresent(Float.self, forKey: .proxyRadius) ?? d.proxyRadius
        hysteresis = try c.decodeIfPresent(Float.self, forKey: .hysteresis) ?? d.hysteresis
        entitiesPerFrame = try c.decodeIfPresent(Int.self, forKey: .entitiesPerFrame) ?? d.entitiesPerFrame
        removalsPerFrame = try c.decodeIfPresent(Int.self, forKey: .removalsPerFrame) ?? d.removalsPerFrame
        timeBudget = try c.decodeIfPresent(Double.self, forKey: .timeBudget) ?? d.timeBudget
        concurrentLoads = try c.decodeIfPresent(Int.self, forKey: .concurrentLoads) ?? d.concurrentLoads
    }

    /// Where `level` unloads (at least where it loads).
    public func unloadRadius(of level: Int) -> Float {
        guard levels.indices.contains(level) else { return proxyRadius + max(hysteresis, 0) }
        let l = levels[level]
        return max(l.unloadRadius ?? l.loadRadius + max(hysteresis, 0), l.loadRadius)
    }

    /// Where `level` loads (`WorldStreamer.proxyLevel`: the proxy radius).
    public func loadRadius(of level: Int) -> Float {
        levels.indices.contains(level) ? levels[level].loadRadius : proxyRadius
    }

    /// The largest unload radius (proxies included): nothing beyond it is kept.
    public var reach: Float {
        (levels.indices.map(unloadRadius(of:)) + [proxyRadius > 0 ? unloadRadius(of: WorldStreamer.proxyLevel) : 0]).max() ?? 0
    }

    /// Problems worth a warning (an empty list when fine).
    public func validationWarnings() -> [String] {
        var warnings: [String] = []
        if levels.isEmpty { warnings.append("no detail levels: nothing streams in") }
        for (i, level) in levels.enumerated() {
            if level.loadRadius <= 0 { warnings.append("level \(level.name): loadRadius must be above 0") }
            if let unload = level.unloadRadius, unload < level.loadRadius {
                warnings.append("level \(level.name): unloadRadius \(unload) is below loadRadius \(level.loadRadius) (used as \(level.loadRadius))")
            }
            if i > 0, level.loadRadius > levels[0].loadRadius {
                warnings.append("level \(level.name) loads farther out (\(level.loadRadius) m) than the main level \(levels[0].name) (\(levels[0].loadRadius) m)")
            }
        }
        if Set(levels.map(\.name)).count != levels.count { warnings.append("two detail levels share a name") }
        if proxyRadius > 0, let main = levels.first, proxyRadius < main.loadRadius {
            warnings.append("proxyRadius \(proxyRadius) is inside the main level's loadRadius \(main.loadRadius): proxies never show")
        }
        if entitiesPerFrame < 1 { warnings.append("entitiesPerFrame must be at least 1") }
        if concurrentLoads < 1 { warnings.append("concurrentLoads must be at least 1") }
        return warnings
    }
}

/// What a cell holds at one level, ready to join the world.
public struct WorldCellContent: Sendable {
    /// Scene files decoded ahead, added in order.
    public var scenes: [PreparedScene]
    /// Main-actor work once every entity is in (e.g. a terrain tile's GPU data), given the
    /// world and the cell's root entity.
    public var finish: (@MainActor @Sendable (World, Entity) -> Void)?

    public init(scenes: [PreparedScene] = [], finish: (@MainActor @Sendable (World, Entity) -> Void)? = nil) {
        self.scenes = scenes
        self.finish = finish
    }

    /// Entities it adds.
    public var entityCount: Int { scenes.reduce(0) { $0 + $1.entityCount } }
}

/// What a `WorldCellSource` answers for a (cell, level).
public enum WorldCellRequest {
    /// Nothing there at this level.
    case none
    /// Not available yet (its region's pack is downloading, say): asked again next frame.
    case pending
    /// Content that a background job prepares: the closure runs on a worker thread (or, without
    /// workers, on the main actor in a time slice).
    case load(@Sendable () throws -> WorldCellContent)
    /// Content ready now (cheap ones, like generated proxies).
    case ready(WorldCellContent)
}

/// Says what each cell of a streamed world holds (`.world` files: EngineAssets' `WorldCellFiles`;
/// tests and generated worlds: their own).
@MainActor
public protocol WorldCellSource: AnyObject {
    /// The content of `cell` at `level` (an index into the settings' levels, or
    /// `WorldStreamer.proxyLevel` for its distant stand-in).
    func content(for cell: WorldCell, level: Int) -> WorldCellRequest
    /// `cell`'s content at `level` left the world, or its load was dropped (to release what
    /// `content` acquired, such as a region pack).
    func released(_ cell: WorldCell, level: Int)
}

extension WorldCellSource {
    public func released(_ cell: WorldCell, level: Int) {}
}

/// Marks the root entity of a streamed cell's content (`WorldStreamer`). Not saved.
public struct StreamedCell: Component, Equatable, Sendable {
    public static let componentName = "StreamedCell"
    public static var isSerialized: Bool { false }
    public static var fieldHints: [String: FieldHints] {
        ["cell": FieldHints(readOnly: true), "level": FieldHints(readOnly: true)]
    }

    public var cell: WorldCell
    /// The detail level's name, or "proxy".
    public var level: String

    public init(cell: WorldCell, level: String) {
        self.cell = cell
        self.level = level
    }
}

/// Where a (cell, level) is in streaming.
public enum WorldCellState: String, Codable, Sendable {
    /// Waiting to start loading (no free load slot yet, or its source said `.pending`).
    case queued
    /// Its background job is running.
    case loading
    /// Prepared, waiting for its turn to join the world.
    case ready
    /// Joining the world, a slice per frame.
    case adding
    /// In the world.
    case loaded
    /// Leaving the world, a slice per frame.
    case removing
    /// Nothing there (the source said `.none`).
    case empty
    /// Its load failed (it is retried once it has left range and comes back).
    case failed
}

/// One thing that happened in streaming (`WorldStreamer.onEvent`).
public struct WorldStreamingEvent: Equatable, Sendable, CustomStringConvertible {
    public enum Kind: String, Codable, Sendable {
        /// Its load started (the background job was scheduled).
        case requested
        /// The load finished; it waits to be added.
        case prepared
        /// Every entity is in the world.
        case added
        /// Its entities started leaving the world.
        case unloading
        /// Every entity left the world.
        case removed
        /// A load finished or was waiting after it went out of range: thrown away.
        case dropped
        case failed
    }

    public var kind: Kind
    public var cell: WorldCell
    /// The detail level's index, or `WorldStreamer.proxyLevel`.
    public var level: Int
    /// `WorldStreamer.frame` when it happened.
    public var frame: Int
    /// For `.failed`, the error.
    public var message: String?

    public var description: String {
        "\(frame): \(kind.rawValue) \(cell) \(level == WorldStreamer.proxyLevel ? "proxy" : "level \(level)")\(message.map { " (\($0))" } ?? "")"
    }
}

/// Numbers about streaming, for overlays, tools and tests.
public struct WorldStreamingStats: Equatable, Sendable, Codable {
    /// (cell, level)s in each state.
    public var states: [String: Int] = [:]
    /// Entities `WorldStreamer` has in the world.
    public var entities = 0
    /// Added and removed in the last update.
    public var addedLastFrame = 0
    public var removedLastFrame = 0
    /// Loads running (or queued to run, without workers).
    public var loadsInFlight = 0
    /// Main-actor milliseconds the last update took, and the most any update took.
    public var lastMilliseconds: Double = 0
    public var maxMilliseconds: Double = 0
    /// Loads finished, and entities added and removed, since the streamer started.
    public var loadsFinished = 0
    public var entitiesAdded = 0
    public var entitiesRemoved = 0
}

/// Loads and unloads a world's cells around streaming sources. See the notes at the top of this file.
@MainActor
public final class WorldStreamer {
    /// The level index of a cell's proxy (distant stand-in).
    nonisolated public static let proxyLevel = -1

    /// How a streamer runs its loads.
    public enum Threading: Sendable {
        /// Background jobs when the job system has workers, else time-sliced on the main actor.
        case automatic
        /// Always on the main actor, time-sliced (deterministic; tests).
        case mainActor
    }

    private struct Key: Hashable {
        var cell: WorldCell
        var level: Int
    }

    private final class Slot {
        let key: Key
        var state: WorldCellState = .queued
        var distance: Float = 0
        var content: WorldCellContent?
        var job: (@Sendable () throws -> WorldCellContent)?
        /// Bumped when a running load should be thrown away.
        var ticket = 0
        var root: Entity?
        /// Every entity added (whole-file scenes: their roots), in order.
        var spawned: [Entity] = []
        /// The current scene's entities, by index in the file (parents for the next slice).
        var sceneSpawned: [Entity] = []
        /// Entities added and removed so far (whole-file scenes add many at once).
        var added = 0
        var removedCount = 0
        var sceneIndex = 0
        var entityIndex = 0
        /// `content(for:level:)` handed out something, so `released` is owed.
        var acquired = false
        init(key: Key) { self.key = key }
    }

    /// Finished background loads, waiting for the main actor.
    private final class Mailbox: @unchecked Sendable {
        private let lock = NSLock()
        private var items: [(Key, Int, Result<WorldCellContent, any Error>)] = []
        func post(_ key: Key, _ ticket: Int, _ result: Result<WorldCellContent, any Error>) { lock.withLock { items.append((key, ticket, result)) } }
        func take() -> [(Key, Int, Result<WorldCellContent, any Error>)] { lock.withLock { defer { items.removeAll() }; return items } }
    }

    public let layout: WorldGridLayout
    public var settings: WorldStreamingSettings
    public let source: any WorldCellSource
    /// Cells outside these (inclusive) are never asked for; nil: unbounded.
    public var bounds: (min: WorldCell, max: WorldCell)?
    public let threading: Threading
    /// Called for every event, on the main actor.
    public var onEvent: ((WorldStreamingEvent) -> Void)?
    /// Keep every event in `events` (tests).
    public var recordsEvents = false
    public var events: [WorldStreamingEvent] = []
    /// Updates so far.
    public private(set) var frame = 0
    public private(set) var stats = WorldStreamingStats()
    /// The sources' positions at the last update.
    public private(set) var lastSources: [Vec3] = []

    private var slots: [Key: Slot] = [:]
    private let mailbox = Mailbox()
    private let jobs: JobSystem
    /// Loads to run on the main actor (no workers), in order.
    private var mainActorLoads: [Key] = []
    private var inFlight = 0
    private var nextTicket = 0

    public init(layout: WorldGridLayout, settings: WorldStreamingSettings, source: any WorldCellSource,
                threading: Threading = .automatic, jobs: JobSystem = .shared) {
        self.layout = layout
        self.settings = settings
        self.source = source
        self.threading = threading
        self.jobs = jobs
    }

    /// Whether loads run on worker threads.
    public var usesWorkers: Bool { threading == .automatic && !jobs.isInline }

    /// The state of `cell` at `level` (nil: nothing there, not in range).
    public func state(of cell: WorldCell, level: Int) -> WorldCellState? { slots[Key(cell: cell, level: level)]?.state }

    /// The root entity of `cell`'s content at `level`, while it is in the world.
    public func root(of cell: WorldCell, level: Int) -> Entity? { slots[Key(cell: cell, level: level)]?.root }

    /// Every (cell, level) the streamer tracks, with its state, nearest first.
    public var tracked: [(cell: WorldCell, level: Int, state: WorldCellState)] {
        slots.values.sorted { ($0.distance, $0.key.cell, $0.key.level) < ($1.distance, $1.key.cell, $1.key.level) }
            .map { ($0.key.cell, $0.key.level, $0.state) }
    }

    /// The cells whose content at `level` is fully in the world.
    public func loadedCells(level: Int) -> [WorldCell] {
        slots.values.filter { $0.key.level == level && $0.state == .loaded }.map(\.key.cell).sorted()
    }

    /// Whether nothing is waiting: every wanted (cell, level) is loaded, empty or failed, and nothing is leaving.
    public var isIdle: Bool {
        slots.values.allSatisfy { [.loaded, .empty, .failed].contains($0.state) } && inFlight == 0
    }

    private func name(of level: Int) -> String {
        level == Self.proxyLevel ? "proxy" : settings.levels.indices.contains(level) ? settings.levels[level].name : "level \(level)"
    }

    private func emit(_ kind: WorldStreamingEvent.Kind, _ key: Key, message: String? = nil) {
        let event = WorldStreamingEvent(kind: kind, cell: key.cell, level: key.level, frame: frame, message: message)
        if recordsEvents { events.append(event) }
        onEvent?(event)
    }

    private func inBounds(_ cell: WorldCell) -> Bool {
        guard let bounds else { return true }
        return cell.x >= bounds.min.x && cell.z >= bounds.min.z && cell.x <= bounds.max.x && cell.z <= bounds.max.z
    }

    private func distance(_ cell: WorldCell, _ sources: [Vec3]) -> Float {
        sources.reduce(Float.infinity) { min($0, layout.distance(from: $1, to: cell)) }
    }

    // MARK: Update

    /// One frame of streaming around `sources` (world positions; usually one, the local
    /// player). With `unlimited`, every load runs to the end and everything is added and
    /// removed now, whatever the budgets (a level's first frame, screenshots, tests).
    public func update(world: World, sources: [Vec3], unlimited: Bool = false) {
        let start = monotonicNanoseconds()
        frame += 1
        lastSources = sources
        stats.addedLastFrame = 0
        stats.removedLastFrame = 0
        let levels = settings.levels.indices
        let proxies = settings.proxyRadius > 0 && !settings.levels.isEmpty

        // 1. What should be in: each level within its load radius (kept out to its unload
        //    radius), proxies within theirs where the main level isn't showing.
        var wanted: [Key: Float] = [:]
        for level in levels {
            let load = settings.loadRadius(of: level), keep = settings.unloadRadius(of: level)
            var near: Set<WorldCell> = []
            for position in sources { near.formUnion(layout.cells(within: load, of: position)) }
            for cell in near where inBounds(cell) { wanted[Key(cell: cell, level: level)] = distance(cell, sources) }
            for slot in slots.values where slot.key.level == level && wanted[slot.key] == nil {
                let d = distance(slot.key.cell, sources)
                if d <= keep { wanted[slot.key] = d }
            }
        }
        if proxies {
            let load = settings.proxyRadius, keep = settings.unloadRadius(of: Self.proxyLevel)
            var near: Set<WorldCell> = []
            for position in sources { near.formUnion(layout.cells(within: load, of: position)) }
            var candidates: [WorldCell: Float] = [:]
            for cell in near where inBounds(cell) { candidates[cell] = distance(cell, sources) }
            for slot in slots.values where slot.key.level == Self.proxyLevel && candidates[slot.key.cell] == nil {
                let d = distance(slot.key.cell, sources)
                if d <= keep { candidates[slot.key.cell] = d }
            }
            for (cell, d) in candidates {
                // The main level shows (or will, once added) when it is wanted and fully in.
                let main = Key(cell: cell, level: 0)
                if wanted[main] != nil, slots[main]?.state == .loaded || slots[main]?.state == .empty { continue }
                wanted[Key(cell: cell, level: Self.proxyLevel)] = d
            }
        }

        // 2. Let go of what isn't wanted any more.
        for slot in Array(slots.values) where wanted[slot.key] == nil {
            // Leaving cells go farthest first from where the sources are now.
            slot.distance = distance(slot.key.cell, sources)
            switch slot.state {
            case .queued, .empty, .failed:
                drop(slot, event: false)
            case .loading:
                emit(.dropped, slot.key)
                if slot.job != nil {
                    // A main-actor load that hasn't run: forget it.
                    slot.job = nil
                    mainActorLoads.removeAll { $0 == slot.key }
                    inFlight -= 1
                    drop(slot, event: false)
                } else {
                    // Its result is thrown away when it comes; the slot stays until then, so it isn't started twice.
                    slot.ticket = -1
                    slot.state = .removing
                }
            case .ready:
                slot.content = nil
                drop(slot, event: true)
            case .adding, .loaded:
                // A main level waits for its proxy (when it has one in range) before it goes.
                if slot.key.level == 0, proxies {
                    let proxy = slots[Key(cell: slot.key.cell, level: Self.proxyLevel)]
                    if wanted[Key(cell: slot.key.cell, level: Self.proxyLevel)] != nil,
                       !(proxy.map { [.loaded, .empty, .failed].contains($0.state) } ?? false) {
                        // Keep it a little longer; the proxy is on its way.
                        wanted[slot.key] = distance(slot.key.cell, sources)
                        continue
                    }
                }
                slot.state = .removing
                emit(.unloading, slot.key)
            case .removing:
                break
            }
        }

        // 3. Start tracking what is newly wanted.
        for (key, d) in wanted {
            if let slot = slots[key] {
                // Back in range while leaving: it finishes leaving and loads again afterwards.
                slot.distance = d
            } else {
                let slot = Slot(key: key)
                slot.distance = d
                slots[key] = slot
            }
        }

        // 4. Collect finished loads, then start new ones (nearest first; main levels and proxies before details).
        collect()
        startLoads(unlimited: unlimited)

        // 5. Main-actor work under the budget: removals first (farthest first), then additions (nearest first).
        let budget = unlimited ? Double.infinity : settings.timeBudget
        let deadline = start + UInt64(min(budget, 3600) * 1e9)
        var removals = unlimited ? Int.max : max(settings.removalsPerFrame, 1)
        for slot in slots.values.filter({ $0.state == .removing && $0.ticket >= 0 }).sorted(by: { $0.distance > $1.distance }) {
            removals -= remove(slot, world: world, limit: removals, deadline: deadline)
            if removals <= 0 || monotonicNanoseconds() > deadline { break }
        }
        runMainActorLoads(deadline: unlimited ? .max : deadline)
        var additions = unlimited ? Int.max : max(settings.entitiesPerFrame, 1)
        let adding = slots.values.filter { $0.state == .ready || $0.state == .adding }
            .sorted { (priority($0), $0.distance) < (priority($1), $1.distance) }
        for slot in adding {
            if additions <= 0 || (!unlimited && monotonicNanoseconds() > deadline && stats.addedLastFrame > 0) { break }
            additions -= add(slot, world: world, limit: additions, deadline: unlimited ? .max : deadline)
        }

        var states: [String: Int] = [:]
        var entities = 0
        for slot in slots.values {
            states[slot.state.rawValue, default: 0] += 1
            entities += max(slot.added - slot.removedCount, 0)
        }
        stats.states = states
        stats.entities = entities
        stats.loadsInFlight = inFlight
        let ms = Double(monotonicNanoseconds() - start) / 1e6
        stats.lastMilliseconds = ms
        stats.maxMilliseconds = max(stats.maxMilliseconds, ms)
    }

    /// Runs `update` without budgets until everything wanted around `sources` is in (or
    /// `timeout` seconds pass, waiting for background loads). Returns whether it got there.
    @discardableResult
    public func finish(world: World, sources: [Vec3], timeout: Double = 30) -> Bool {
        let end = monotonicNanoseconds() + UInt64(timeout * 1e9)
        repeat {
            update(world: world, sources: sources, unlimited: true)
            if isIdle { return true }
            #if !os(WASI)
            if inFlight > 0 { Thread.sleep(forTimeInterval: 0.001) }
            #endif
        } while monotonicNanoseconds() < end
        return false
    }

    /// Removes everything the streamer added, at once (leaving a level, tests). Loads still
    /// running are thrown away when they finish.
    public func unloadAll(world: World) {
        for slot in Array(slots.values) {
            if slot.state == .loading {
                if slot.job != nil {
                    slot.job = nil
                    inFlight -= 1
                    drop(slot, event: false)
                } else {
                    slot.ticket = -1
                    slot.state = .removing
                }
                continue
            }
            if slot.root != nil || !slot.spawned.isEmpty {
                slot.state = .removing
                _ = remove(slot, world: world, limit: .max, deadline: .max)
            } else {
                drop(slot, event: false)
            }
        }
        mainActorLoads.removeAll()
    }

    /// Additions go main level first, then proxies, then details.
    private func priority(_ slot: Slot) -> Int { slot.key.level == 0 ? 0 : slot.key.level == Self.proxyLevel ? 1 : 2 }

    private func drop(_ slot: Slot, event: Bool) {
        slots[slot.key] = nil
        if event { emit(.dropped, slot.key) }
        if slot.acquired {
            slot.acquired = false
            source.released(slot.key.cell, level: slot.key.level)
        }
    }

    // MARK: Loading

    private func startLoads(unlimited: Bool) {
        let limit = unlimited ? Int.max : max(settings.concurrentLoads, 1)
        let queued = slots.values.filter { $0.state == .queued }.sorted { (priority($0), $0.distance) < (priority($1), $1.distance) }
        for slot in queued where inFlight < limit {
            switch source.content(for: slot.key.cell, level: slot.key.level) {
            case .none:
                slot.state = .empty
            case .pending:
                continue
            case .ready(let content):
                slot.acquired = true
                slot.content = content
                slot.state = .ready
                emit(.requested, slot.key)
                emit(.prepared, slot.key)
            case .load(let job):
                slot.acquired = true
                nextTicket += 1
                slot.ticket = nextTicket
                slot.state = .loading
                inFlight += 1
                emit(.requested, slot.key)
                if usesWorkers {
                    let mailbox = mailbox, key = slot.key, ticket = slot.ticket
                    jobs.schedule("world cell \(key.cell) \(name(of: key.level))", priority: .background) {
                        mailbox.post(key, ticket, Result { try job() })
                    }
                } else if unlimited {
                    mailbox.post(slot.key, slot.ticket, Result { try job() })
                } else {
                    slot.job = job
                    mainActorLoads.append(slot.key)
                }
            }
        }
        if unlimited { collect() }
    }

    /// Without workers: runs queued loads on the main actor until `deadline` (at least one per frame).
    private func runMainActorLoads(deadline: UInt64) {
        var ran = 0
        while !mainActorLoads.isEmpty, ran == 0 || monotonicNanoseconds() < deadline {
            let key = mainActorLoads.removeFirst()
            guard let slot = slots[key], slot.state == .loading, let job = slot.job else { continue }
            slot.job = nil
            mailbox.post(key, slot.ticket, Result { try job() })
            ran += 1
        }
        if ran > 0 { collect() }
    }

    private func collect() {
        for (key, ticket, result) in mailbox.take() {
            inFlight -= 1
            stats.loadsFinished += 1
            guard let slot = slots[key] else { continue }
            guard slot.ticket == ticket, slot.state == .loading else {
                // Dropped while it ran.
                if slot.ticket == -1, slot.state == .removing, slot.root == nil { drop(slot, event: false) }
                continue
            }
            switch result {
            case .success(let content):
                slot.content = content
                slot.state = .ready
                emit(.prepared, key)
            case .failure(let error):
                slot.state = .failed
                emit(.failed, key, message: "\(error)")
            }
        }
    }

    // MARK: Adding and removing

    /// Adds up to `limit` of `slot`'s entities. Returns how many it added.
    private func add(_ slot: Slot, world: World, limit: Int, deadline: UInt64) -> Int {
        guard let content = slot.content else { return 0 }
        if slot.root == nil {
            slot.root = world.spawn(Name("World cell \(slot.key.cell) \(name(of: slot.key.level))"),
                                    StreamedCell(cell: slot.key.cell, level: name(of: slot.key.level)))
        }
        slot.state = .adding
        var added = 0
        while added < limit, slot.sceneIndex < content.scenes.count {
            let scene = content.scenes[slot.sceneIndex]
            // Small steps, so the deadline is checked often.
            let before = slot.sceneSpawned.count
            do {
                let count = try world.instantiate(scene, from: slot.entityIndex, limit: min(limit - added, 32), under: slot.root,
                                                  spawned: &slot.sceneSpawned)
                slot.spawned += slot.sceneSpawned[before...]
                slot.entityIndex += count
                added += count
            } catch {
                emit(.failed, slot.key, message: "\(scene.name): \(error)")
                slot.entityIndex = scene.entityCount
            }
            if slot.entityIndex >= scene.entityCount {
                slot.sceneIndex += 1
                slot.entityIndex = 0
                slot.sceneSpawned.removeAll(keepingCapacity: true)
            }
            if monotonicNanoseconds() > deadline { break }
        }
        slot.added += added
        stats.addedLastFrame += added
        stats.entitiesAdded += added
        if slot.sceneIndex >= content.scenes.count {
            content.finish?(world, slot.root!)
            slot.content = nil
            slot.state = .loaded
            emit(.added, slot.key)
        }
        return added
    }

    /// Removes up to `limit` of `slot`'s entities. Returns how many it removed.
    private func remove(_ slot: Slot, world: World, limit: Int, deadline: UInt64) -> Int {
        var removed = 0
        // Last spawned first: children before their parents, so each despawn is a leaf.
        while removed < limit, let entity = slot.spawned.popLast() {
            world.despawn(entity)
            removed += 1
            if removed % 32 == 0, monotonicNanoseconds() > deadline { break }
        }
        slot.removedCount += removed
        stats.removedLastFrame += removed
        stats.entitiesRemoved += removed
        if slot.spawned.isEmpty {
            if let root = slot.root { world.despawn(root) }
            slot.root = nil
            emit(.removed, slot.key)
            drop(slot, event: false)
        }
        return removed
    }
}
