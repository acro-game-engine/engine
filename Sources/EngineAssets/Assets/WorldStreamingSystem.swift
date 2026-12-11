#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Streaming a `.world` in a running scene: a scene with a `WorldStreaming` entity streams that
// world's cells around its `WorldStreamingSource` (the local player; without one, the first
// active camera). `ScenePlayback` (exported games, GameRunner) and the editor's play mode call
// `World.addWorldStreaming(assets:)`.
//
// ```json
// {"components": {"Name": "World", "WorldStreaming": {"world": "Worlds/Vale.world"}}}
// {"components": {"Name": "Player", "WorldStreamingSource": {}, "Transform": {...}}}
// ```
//
// A networked client streams around its own avatar only (`WorldStreamingSystem.source`; the
// replicated copies of other players aren't sources). Servers don't stream: a zone server loads
// the main level of every cell at start (`.everything`, its colliders and gameplay entities) and
// keeps its own relevance grid for what each client gets (docs/Networking.md, "Interest management").

/// Streams a `.world` file's cells around the scene's streaming source while the scene plays.
public struct WorldStreaming: Component, Codable, Equatable, Sendable {
    public static let componentName = "WorldStreaming"
    public static var fieldHints: [String: FieldHints] {
        ["world": FieldHints(tooltip: "The .world file: a path under Assets/ or asset:<id>"),
         "preload": FieldHints(tooltip: "Load what is around the source before the first frame (no pop-in at the start)"),
         "showsCellBounds": FieldHints(tooltip: "Draw the borders of loaded cells (debug lines)")]
    }

    public var world: String
    public var isEnabled: Bool
    public var preload: Bool
    public var showsCellBounds: Bool

    public init(world: String = "", isEnabled: Bool = true, preload: Bool = true, showsCellBounds: Bool = false) {
        self.world = world
        self.isEnabled = isEnabled
        self.preload = preload
        self.showsCellBounds = showsCellBounds
    }

    private enum CodingKeys: String, CodingKey { case world, isEnabled, preload, showsCellBounds }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        world = try c.decodeIfPresent(String.self, forKey: .world) ?? ""
        isEnabled = try c.decodeIfPresent(Bool.self, forKey: .isEnabled) ?? true
        preload = try c.decodeIfPresent(Bool.self, forKey: .preload) ?? true
        showsCellBounds = try c.decodeIfPresent(Bool.self, forKey: .showsCellBounds) ?? false
    }
}

/// What a streamed world loads around: put it on the local player (or a camera rig).
public struct WorldStreamingSource: Component, Codable, Equatable, Sendable {
    public static let componentName = "WorldStreamingSource"
    public var isEnabled: Bool

    public init(isEnabled: Bool = true) { self.isEnabled = isEnabled }

    public init(from decoder: any Decoder) throws {
        enum Key: String, CodingKey { case isEnabled }
        isEnabled = try decoder.container(keyedBy: Key.self).decodeIfPresent(Bool.self, forKey: .isEnabled) ?? true
    }
}

/// How a host runs a scene's `WorldStreaming`.
public enum WorldStreamingMode: Sendable {
    /// Cells come and go around the source (games).
    case stream
    /// Every cell's main level, loaded at start and kept (servers: their whole zone's colliders and gameplay entities).
    case everything
}

/// The system `World.addWorldStreaming(assets:)` installs. `remove()` takes it out and unloads what it streamed.
@MainActor
public final class WorldStreamingSystem {
    public static let systemName = "builtin.worldStreaming"
    public let world: World
    /// The `.world`'s path under `Assets/`.
    public let worldPath: String
    public let streamer: WorldStreamer
    public let cells: WorldCellFiles
    public let mode: WorldStreamingMode
    /// Where to stream around, overriding the scene's `WorldStreamingSource`s (a networked
    /// client sets its avatar's position). Nil result: fall back to the scene's sources.
    public var source: (@MainActor () -> Vec3?)?
    private var preloaded = false
    private let preload: Bool

    init(world: World, worldPath: String, asset: WorldAsset, assets: AssetDatabase, mode: WorldStreamingMode, preload: Bool) {
        self.world = world
        self.worldPath = worldPath
        self.mode = mode
        self.preload = preload
        cells = WorldCellFiles(world: asset, worldPath: worldPath, assets: assets)
        var settings = asset.streaming
        if mode == .everything {
            settings.levels = Array(settings.levels.prefix(1))
            settings.proxyRadius = 0
        }
        streamer = WorldStreamer(layout: asset.layout, settings: settings, source: cells)
        if let bounds = asset.effectiveBounds { streamer.bounds = (bounds.min, bounds.max) }
    }

    /// Where the world streams around now: `source`, else every enabled `WorldStreamingSource`,
    /// else the first active camera.
    public func sources() -> [Vec3] {
        if let position = source?() { return [position] }
        var found: [Vec3] = []
        if world.existingStore(WorldStreamingSource.self) != nil {
            world.query(WorldStreamingSource.self) { entity, s in
                guard s.isEnabled else { return }
                let m = world.worldMatrix(of: entity); found.append(Vec3(m.c3.x, m.c3.y, m.c3.z))
            }
        }
        if found.isEmpty, world.existingStore(Camera.self) != nil {
            var best: Entity?
            world.query(Camera.self) { entity, camera in
                if camera.isActive, best == nil || entity.index < best!.index { best = entity }
            }
            if let best { let m = world.worldMatrix(of: best); found.append(Vec3(m.c3.x, m.c3.y, m.c3.z)) }
        }
        return found
    }

    func update() {
        switch mode {
        case .everything:
            guard !preloaded, let bounds = cells.world.effectiveBounds else { return }
            preloaded = true
            // Every cell is "near" a source at its center.
            let centers = bounds.cells.map { streamer.layout.center(of: $0) }
            streamer.finish(world: world, sources: centers, timeout: 600)
        case .stream:
            let sources = sources()
            guard !sources.isEmpty else { return }
            if preload, !preloaded {
                preloaded = true
                streamer.finish(world: world, sources: sources)
            } else {
                streamer.update(world: world, sources: sources)
            }
        }
    }

    /// Unloads everything and takes the system out.
    public func remove() {
        streamer.unloadAll(world: world)
        world.removeSystem(named: Self.systemName)
        WorldStreamingAttachment.set(nil, for: world)
    }
}

enum WorldStreamingAttachment {
    private struct Entry {
        weak var world: World?
        let system: WorldStreamingSystem
    }
    @MainActor private static var entries: [ObjectIdentifier: Entry] = [:]

    @MainActor static func system(for world: World) -> WorldStreamingSystem? {
        guard let entry = entries[ObjectIdentifier(world)], entry.world === world else { return nil }
        return entry.system
    }

    @MainActor static func set(_ system: WorldStreamingSystem?, for world: World) {
        entries = entries.filter { $0.value.world != nil }
        entries[ObjectIdentifier(world)] = system.map { Entry(world: world, system: $0) }
    }
}

extension World {
    /// The streaming system `addWorldStreaming` installed, while it runs.
    @MainActor public var worldStreaming: WorldStreamingSystem? { WorldStreamingAttachment.system(for: self) }

    /// Streams the `.world` the scene's first enabled `WorldStreaming` names (in `.lateUpdate`,
    /// after sources moved). Returns nil, adding nothing, when the scene has none, or its world
    /// can't be read (printed). Replaces a system added before.
    @MainActor @discardableResult
    public func addWorldStreaming(assets: @escaping () -> AssetDatabase?, mode: WorldStreamingMode = .stream) -> WorldStreamingSystem? {
        worldStreaming?.remove()
        guard existingStore(WorldStreaming.self) != nil else { return nil }
        var component: WorldStreaming?
        query(WorldStreaming.self) { _, s in if component == nil, s.isEnabled, !s.world.isEmpty { component = s } }
        guard let component else { return nil }
        guard let database = assets(), let (id, asset) = database.worldAsset(component.world) else {
            EngineLog.warning("WorldStreaming: no world '\(component.world)'", category: .assets)
            return nil
        }
        let path = database.path(of: id) ?? component.world
        let system = WorldStreamingSystem(world: self, worldPath: path, asset: asset, assets: database, mode: mode, preload: component.preload)
        WorldStreamingAttachment.set(system, for: self)
        addSystem(WorldStreamingSystem.systemName, stage: .lateUpdate) { [weak system] _ in system?.update() }
        return system
    }

    /// Takes out the streaming system and unloads what it streamed (scene switches).
    @MainActor public func removeWorldStreaming() {
        worldStreaming?.remove()
    }
}
