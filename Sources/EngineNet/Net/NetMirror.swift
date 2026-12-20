#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene

// World mirroring: one world's entities and components copied into another world, frame by
// frame, over a reliable ordered byte stream (a pipe between two processes). The editor's play
// host uses it: game code runs in a child process and the editor's world mirrors the child's so
// the Scene and Game views render it (Editor: EditorPlayHost.swift).
//
// It reuses replication's state and wire format (NetSnapshot.swift): a `NetWorldState` of every
// entity's components as bytes (Transforms exact, the rest in the compact binary Codable format,
// `Entity` fields as `EntityID`s, the parent as `NetHierarchy.parentKey`), and each frame the
// `NetSnapshot` delta against the previous frame. The stream is reliable, so there are no acks:
// the baseline is always the frame before. Unlike replication nothing is opted in: every entity
// and every registered component type is mirrored, except `excluded` names (derived state the
// receiving side recomputes, like `GlobalTransform`).
//
// Both worlds must start from the same scene with the same entity ids (the child loads the
// editor's world as a scene file with its uids); the first frame is a full state, and the target
// applies only components whose bytes differ from its own capture, so starting play doesn't
// rewrite the whole world.

/// What `WorldMirrorSource` and `WorldMirrorTarget` leave out by default.
public enum WorldMirror {
    /// Derived from Transforms and the hierarchy, which the target propagates itself.
    public static let defaultExcluded: Set<String> = ["GlobalTransform"]
}

/// One mirrored frame's numbers.
public struct WorldMirrorFrameStats: Equatable, Sendable {
    /// Wire bytes of the frame.
    public var bytes: Int
    /// Entities with changed components (all of them in a full frame), and entities removed.
    public var changedEntities: Int
    public var changedComponents: Int
    public var removedEntities: Int
    public var full: Bool
}

/// The sending side: captures `world` every frame and encodes the change since the last one.
@MainActor
public final class WorldMirrorSource {
    public let world: World
    /// Component names never sent.
    public var excluded: Set<String>
    /// The state sent last (the receiver's baseline).
    public private(set) var state: NetWorldState = [:]
    /// Frames sent.
    public private(set) var tick: UInt32 = 0
    /// Component names that failed to encode (each reported once through `onEncodingFailure`).
    private var failedNames: Set<String> = []
    public var onEncodingFailure: ((String, String) -> Void)?
    /// The last value and bytes of each component, to skip encoding values that didn't change.
    private var cache: [EntityID: [String: (value: any Component, bytes: [UInt8])]] = [:]

    public init(world: World, excluded: Set<String> = WorldMirror.defaultExcluded) {
        self.world = world
        self.excluded = excluded
    }

    /// Every entity's components now (giving entities without an id one).
    public func capture() -> NetWorldState {
        let mapping = NetEntityMapping(world: world)
        var captured: NetWorldState = [:]
        var newCache: [EntityID: [String: (value: any Component, bytes: [UInt8])]] = [:]
        captured.reserveCapacity(world.entityCount)
        for entity in world.entities {
            guard let id = world.ensureID(of: entity) else { continue }
            var components: [String: [UInt8]] = [:]
            var entry: [String: (value: any Component, bytes: [UInt8])] = [:]
            let old = cache[id]
            for component in world.components(of: entity) {
                let name = type(of: component).componentName
                if excluded.contains(name) || failedNames.contains(name) { continue }
                if !(component is Transform), let previous = old?[name], netSameValue(previous.value, component) {
                    components[name] = previous.bytes
                    entry[name] = previous
                    continue
                }
                do {
                    let bytes = try NetComponentCoder.encode(component, transform: .exact, entities: mapping)
                    components[name] = bytes
                    entry[name] = (component, bytes)
                } catch {
                    failedNames.insert(name)
                    onEncodingFailure?(name, "\(error)")
                }
            }
            if let parent = world.parent(of: entity), let parentID = world.ensureID(of: parent) {
                components[NetHierarchy.parentKey] = NetHierarchy.encode(parentID)
            }
            captured[id] = components
            newCache[id] = entry
        }
        cache = newCache
        return captured
    }

    /// The next frame's wire bytes: the whole state for the first frame (or with `full`), else
    /// the change since the last frame. `time` travels with it (the world's elapsed time).
    public func nextFrame(full: Bool = false) -> (bytes: [UInt8], stats: WorldMirrorFrameStats) {
        let now = capture()
        let isFull = full || tick == 0
        tick &+= 1
        let snapshot = NetSnapshot(tick: tick, serverTime: world.time.elapsed, state: now, baseline: isFull ? nil : state,
                                   baselineTick: isFull ? nil : tick &- 1)
        let bytes = snapshot.encoded(baseline: isFull ? nil : state)
        state = now
        let components = snapshot.changed.values.reduce(0) { $0 + $1.count }
        return (bytes, WorldMirrorFrameStats(bytes: bytes.count, changedEntities: snapshot.changed.count, changedComponents: components,
                                             removedEntities: snapshot.removed.count, full: isFull))
    }
}

/// The receiving side: applies frames from a `WorldMirrorSource` to `world`, matching entities
/// by `EntityID`: spawning, despawning, reparenting, and adding, replacing and removing
/// components (only those whose bytes changed).
@MainActor
public final class WorldMirrorTarget {
    public let world: World
    /// Component names never touched (the source should exclude the same).
    public var excluded: Set<String>
    /// The source's state as of the last frame applied.
    public private(set) var state: NetWorldState
    /// The tick of the last frame applied (0: none yet).
    public private(set) var tick: UInt32 = 0
    /// Called for a component that didn't decode (name, error); it is skipped.
    public var onDecodingFailure: ((String, String) -> Void)?

    /// `baseline`: what `world` holds now, as a `WorldMirrorSource` with the same exclusions
    /// would capture it (`WorldMirrorTarget.capture(of:excluding:)`), so the first, full frame
    /// only touches what differs.
    public init(world: World, baseline: NetWorldState, excluded: Set<String> = WorldMirror.defaultExcluded) {
        self.world = world
        self.state = baseline
        self.excluded = excluded
    }

    /// `world` captured as a source would (for the target's baseline).
    public static func capture(of world: World, excluding excluded: Set<String> = WorldMirror.defaultExcluded) -> NetWorldState {
        WorldMirrorSource(world: world, excluded: excluded).capture()
    }

    /// Applies one frame. Throws for bytes that don't decode (nothing is changed then).
    @discardableResult
    public func apply(_ bytes: [UInt8]) throws -> WorldMirrorFrameStats {
        let header = try NetSnapshot.header(of: bytes)
        let full = header.baselineTick == nil
        if !full, header.baselineTick != tick { throw NetError.malformed("mirror frame \(header.tick) is against \(header.baselineTick!), not \(tick)") }
        let snapshot = try NetSnapshot(decoding: bytes, baseline: full ? nil : state)
        let new = snapshot.applied(to: full ? nil : state)
        let old = state
        // Entities to look at: all of them for a full frame, else the changed and removed ones.
        let touched: [EntityID] = full ? Array(Set(old.keys).union(new.keys)) : Array(snapshot.changed.keys) + snapshot.removed
        var spawned: [EntityID] = []
        var reparent: [EntityID] = []
        var removed: [EntityID] = []
        var changedComponents = 0
        // Spawn first, so components and parents can refer to entities that come later.
        for id in touched.sorted() where new[id] != nil && world.entity(for: id) == nil {
            let entity = world.spawn()
            world.setEntityID(id, for: entity)
            spawned.append(id)
        }
        for id in touched.sorted() {
            guard let components = new[id] else {
                if old[id] != nil || world.entity(for: id) != nil { removed.append(id) }
                continue
            }
            guard let entity = world.entity(for: id) else { continue }
            let before = old[id] ?? [:]
            let fresh = spawned.contains(id)
            let mapping = NetEntityMapping(world: world)
            for (name, value) in components where name != NetHierarchy.parentKey && !excluded.contains(name) {
                guard fresh || before[name] != value else { continue }
                do {
                    let component = try NetComponentCoder.decode(value, as: name, entities: mapping)
                    world.add(component, to: entity)
                    changedComponents += 1
                } catch {
                    onDecodingFailure?(name, "\(error)")
                }
            }
            for name in before.keys where components[name] == nil && name != NetHierarchy.parentKey && !excluded.contains(name) {
                if let type = ComponentRegistry.type(named: name) { world.remove(type, from: entity) }
                changedComponents += 1
            }
            if fresh || before[NetHierarchy.parentKey] != components[NetHierarchy.parentKey] { reparent.append(id) }
        }
        // Parents once every entity exists; a move refused as a cycle succeeds once the other moved.
        var moves: [(child: Entity, parent: Entity?)] = []
        for id in reparent {
            guard let entity = world.entity(for: id) else { continue }
            let parent = new[id]?[NetHierarchy.parentKey].flatMap(NetHierarchy.decode).flatMap { world.entity(for: $0) }
            if world.parent(of: entity) != parent { moves.append((entity, parent)) }
        }
        while !moves.isEmpty {
            let before = moves.count
            moves.removeAll { world.setParent($0.child, to: $0.parent) }
            if moves.count == before { break }
        }
        for id in removed {
            guard let entity = world.entity(for: id) else { continue }
            // Children the source still has were moved (or will be): they stay.
            for child in world.children(of: entity) where world.id(of: child).map({ new[$0] != nil }) == true {
                world.setParent(child, to: nil)
            }
            world.despawn(entity)
        }
        state = new
        tick = header.tick
        world.time.delta = Float(max(snapshot.serverTime - world.time.elapsed, 0))
        world.time.elapsed = snapshot.serverTime
        return WorldMirrorFrameStats(bytes: bytes.count, changedEntities: snapshot.changed.count, changedComponents: changedComponents,
                                     removedEntities: removed.count, full: full)
    }
}
