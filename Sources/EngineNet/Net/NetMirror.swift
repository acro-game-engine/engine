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
//
// Besides components, each entity carries its parent (`NetHierarchy.parentKey`) and its previous
// sibling (`WorldMirror.previousSiblingKey`, absent for a first child), so the order of children
// and of the roots is the source's; and world-level state that isn't in components (the weather's
// overrides and surfaces, map discovery...) travels as `WorldMirrorChannel`s under a pseudo entity
// (`WorldMirror.worldStateID`), so it is delta-encoded like the rest.
//
// Edits made on the target's side (an editor inspecting the mirror) go the other way:
// `WorldMirrorTarget.takeLocalEdits()` finds what changed in the target world since the mirror
// last wrote it (components set, added and removed, entities spawned, despawned, reparented,
// reordered) and `WorldMirrorSource.apply(_:)` applies them to the source world. Until the source
// says it applied an edit (`apply(_:acknowledging:)`), frames that predate it leave the edited
// parts alone, so the edit and the stream never fight.

/// What `WorldMirrorSource` and `WorldMirrorTarget` leave out by default, and the keys they add.
public enum WorldMirror {
    /// Derived from Transforms and the hierarchy, which the target propagates itself.
    public static let defaultExcluded: Set<String> = ["GlobalTransform"]
    /// An entity's previous sibling (among its parent's children, or the roots); absent for the first.
    public static let previousSiblingKey = "$prev"
    /// The pseudo entity whose "components" are the world-level state of the `channels`.
    public static let worldStateID = EntityID(high: 0x574F_524C_4453_5441, low: 0x5445_0000_0000_0001)

    /// World-level state mirrored with the entities (register more with `register(_:)`).
    @MainActor public private(set) static var channels: [WorldMirrorChannel] = []

    /// Adds (or replaces, by name) a channel for sources and targets made from now on.
    @MainActor public static func register(_ channel: WorldMirrorChannel) {
        channels.removeAll { $0.name == channel.name }
        channels.append(channel)
    }

    static func isKey(_ name: String) -> Bool { name == NetHierarchy.parentKey || name == previousSiblingKey }
}

/// World-level state (not in components) a mirror copies: `capture` returns it as keyed bytes
/// (each key `name` or "`name`:something"; unchanged bytes cost nothing on the wire), `apply`
/// gets the keys that changed and those that went away.
public struct WorldMirrorChannel: Sendable {
    public var name: String
    public var capture: @MainActor @Sendable (World) -> [String: [UInt8]]
    public var apply: @MainActor @Sendable (World, _ changed: [String: [UInt8]], _ removed: [String]) -> Void

    public init(name: String, capture: @escaping @MainActor @Sendable (World) -> [String: [UInt8]],
                apply: @escaping @MainActor @Sendable (World, [String: [UInt8]], [String]) -> Void) {
        self.name = name
        self.capture = capture
        self.apply = apply
    }

    func owns(_ key: String) -> Bool { key == name || key.hasPrefix(name + ":") }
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

/// Changes made to a target world, for its source (`WorldMirrorTarget.takeLocalEdits()`,
/// `WorldMirrorSource.apply(_:)`).
public struct WorldMirrorEdits: Codable, Equatable, Sendable {
    public struct EntityEdit: Codable, Equatable, Sendable {
        public var id: EntityID
        /// New on the target's side: the source spawns it.
        public var spawn = false
        public var despawn = false
        /// Components set (added or changed), as the mirror encodes them, and removed.
        public var set: [String: [UInt8]] = [:]
        public var remove: [String] = []
        /// The parent changed (to `parent`, nil: a root).
        public var reparent = false
        public var parent: EntityID?
        /// The sibling order changed: it is now at `index` among its siblings, after `previous` (nil: first).
        public var reorder = false
        public var previous: EntityID?
        public var index: Int?

        public init(id: EntityID) { self.id = id }
    }

    /// Increases with every batch of edits a target takes.
    public var sequence: UInt32
    public var entities: [EntityEdit]

    public init(sequence: UInt32, entities: [EntityEdit]) {
        self.sequence = sequence
        self.entities = entities
    }

    public var isEmpty: Bool { entities.isEmpty }

    public func encoded() throws -> [UInt8] { try NetBinaryEncoder().encode(self) }

    public init(decoding bytes: [UInt8]) throws {
        self = try NetBinaryDecoder().decode(WorldMirrorEdits.self, from: bytes)
    }
}

/// The sending side: captures `world` every frame and encodes the change since the last one.
@MainActor
public final class WorldMirrorSource {
    public let world: World
    /// Component names never sent.
    public var excluded: Set<String>
    /// World-level state sent with the entities.
    public var channels: [WorldMirrorChannel]
    /// The state sent last (the receiver's baseline).
    public private(set) var state: NetWorldState = [:]
    /// Frames sent.
    public private(set) var tick: UInt32 = 0
    /// The last `WorldMirrorEdits.sequence` applied (frames from now on include it).
    public private(set) var appliedEdits: UInt32 = 0
    /// Component names that failed to encode (each reported once through `onEncodingFailure`).
    private var failedNames: Set<String> = []
    public var onEncodingFailure: ((String, String) -> Void)?
    /// The last value and bytes of each component, to skip encoding values that didn't change.
    private var cache: [EntityID: [String: (value: any Component, bytes: [UInt8])]] = [:]

    public init(world: World, excluded: Set<String> = WorldMirror.defaultExcluded, channels: [WorldMirrorChannel]? = nil) {
        self.world = world
        self.excluded = excluded
        self.channels = channels ?? WorldMirror.channels
    }

    /// Every entity's components now (giving entities without an id one).
    public func capture() -> NetWorldState {
        let mapping = NetEntityMapping(world: world)
        var captured: NetWorldState = [:]
        var newCache: [EntityID: [String: (value: any Component, bytes: [UInt8])]] = [:]
        captured.reserveCapacity(world.entityCount + 1)
        let previous = WorldMirrorSource.previousSiblings(in: world)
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
            if let before = previous[entity], let beforeID = world.ensureID(of: before) {
                components[WorldMirror.previousSiblingKey] = NetHierarchy.encode(beforeID)
            }
            captured[id] = components
            newCache[id] = entry
        }
        cache = newCache
        if !channels.isEmpty {
            var worldState: [String: [UInt8]] = [:]
            for channel in channels { worldState.merge(channel.capture(world)) { _, new in new } }
            if !worldState.isEmpty { captured[WorldMirror.worldStateID] = worldState }
        }
        return captured
    }

    /// Each entity's previous sibling (children of one parent, and the roots).
    static func previousSiblings(in world: World) -> [Entity: Entity] {
        var previous: [Entity: Entity] = [:]
        func link(_ list: [Entity]) {
            guard list.count > 1 else { return }
            for i in 1..<list.count { previous[list[i]] = list[i - 1] }
        }
        link(world.roots)
        for entity in world.entities { link(world.children(of: entity)) }
        return previous
    }

    /// Forgets the encoded values (after the component types were replaced, e.g. a game code
    /// reload) and makes the next frame a full one. The edits applied so far stay acknowledged.
    public func invalidate() {
        cache = [:]
        failedNames = []
        forceFull = true
    }

    private var forceFull = false

    /// The next frame's wire bytes: the whole state for the first frame (or with `full`), else
    /// the change since the last frame. `time` travels with it (the world's elapsed time).
    public func nextFrame(full: Bool = false) -> (bytes: [UInt8], stats: WorldMirrorFrameStats) {
        let now = capture()
        let isFull = full || tick == 0 || forceFull
        forceFull = false
        tick &+= 1
        let snapshot = NetSnapshot(tick: tick, serverTime: world.time.elapsed, state: now, baseline: isFull ? nil : state,
                                   baselineTick: isFull ? nil : tick &- 1)
        let bytes = snapshot.encoded(baseline: isFull ? nil : state)
        state = now
        let components = snapshot.changed.values.reduce(0) { $0 + $1.count }
        return (bytes, WorldMirrorFrameStats(bytes: bytes.count, changedEntities: snapshot.changed.count, changedComponents: components,
                                             removedEntities: snapshot.removed.count, full: isFull))
    }

    /// Applies edits made on the target's side to `world` (the next frame carries them back as
    /// changes, which the target already has). Components that don't decode are reported by
    /// `onDecodingFailure` and skipped.
    public func apply(_ edits: WorldMirrorEdits, onDecodingFailure: ((String, String) -> Void)? = nil) {
        for edit in edits.entities where edit.spawn && world.entity(for: edit.id) == nil {
            let entity = world.spawn()
            world.setEntityID(edit.id, for: entity)
        }
        let mapping = NetEntityMapping(world: world)
        for edit in edits.entities {
            guard let entity = world.entity(for: edit.id), !edit.despawn else { continue }
            for (name, bytes) in edit.set.sorted(by: { $0.key < $1.key }) {
                do {
                    world.add(try NetComponentCoder.decode(bytes, as: name, entities: mapping), to: entity)
                } catch {
                    onDecodingFailure?(name, "\(error)")
                }
            }
            for name in edit.remove {
                if let type = ComponentRegistry.type(named: name) { world.remove(type, from: entity) }
            }
        }
        for edit in edits.entities where edit.reparent && !edit.despawn {
            guard let entity = world.entity(for: edit.id) else { continue }
            world.setParent(entity, to: edit.parent.flatMap { world.entity(for: $0) })
        }
        // Front to back, each at its index on the editing side (the siblings are the same ones).
        for edit in edits.entities.filter({ $0.reorder && !$0.despawn }).sorted(by: { ($0.index ?? 0) < ($1.index ?? 0) }) {
            guard let entity = world.entity(for: edit.id) else { continue }
            let parent = world.parent(of: entity)
            var index = edit.index ?? 0
            if edit.index == nil, let previous = edit.previous.flatMap({ world.entity(for: $0) }) {
                let siblings = parent.map { world.children(of: $0) } ?? world.roots
                if let at = siblings.firstIndex(of: previous) { index = at + 1 }
            }
            world.setParent(entity, to: parent, at: index)
        }
        for edit in edits.entities where edit.despawn {
            if let entity = world.entity(for: edit.id) { world.despawn(entity) }
        }
        appliedEdits = max(appliedEdits, edits.sequence)
    }
}

/// The receiving side: applies frames from a `WorldMirrorSource` to `world`, matching entities
/// by `EntityID`: spawning, despawning, reparenting, ordering siblings, and adding, replacing and
/// removing components (only those whose bytes changed).
@MainActor
public final class WorldMirrorTarget {
    public let world: World
    /// Component names never touched (the source should exclude the same).
    public var excluded: Set<String>
    public var channels: [WorldMirrorChannel]
    /// The source's state as of the last frame applied.
    public private(set) var state: NetWorldState
    /// The tick of the last frame applied (0: none yet).
    public private(set) var tick: UInt32 = 0
    /// Called for a component that didn't decode (name, error); it is skipped.
    public var onDecodingFailure: ((String, String) -> Void)?

    /// The value of each component as the mirror last wrote it (or the world had it at the
    /// start): what `takeLocalEdits` compares the world with.
    private var written: [EntityID: [String: any Component]] = [:]
    /// The parent and previous sibling as the mirror last left them (nil entry: none).
    private var writtenLinks: [EntityID: (parent: EntityID?, previous: EntityID?)] = [:]
    /// Edits not yet acknowledged by the source, by sequence: what frames must leave alone.
    private var pinnedComponents: [EntityID: [String: UInt32]] = [:]
    private var pinnedSpawns: [EntityID: UInt32] = [:]
    private var pinnedDespawns: [EntityID: UInt32] = [:]
    private var pinnedLinks: [EntityID: UInt32] = [:]
    /// The last edits sequence taken.
    public private(set) var editSequence: UInt32 = 0

    /// `baseline`: what `world` holds now, as a `WorldMirrorSource` with the same exclusions
    /// would capture it (`WorldMirrorTarget.capture(of:excluding:)`), so the first, full frame
    /// only touches what differs.
    public init(world: World, baseline: NetWorldState, excluded: Set<String> = WorldMirror.defaultExcluded, channels: [WorldMirrorChannel]? = nil) {
        self.world = world
        self.state = baseline
        self.excluded = excluded
        self.channels = channels ?? WorldMirror.channels
        rememberWorld()
    }

    /// `world` captured as a source would (for the target's baseline).
    public static func capture(of world: World, excluding excluded: Set<String> = WorldMirror.defaultExcluded) -> NetWorldState {
        WorldMirrorSource(world: world, excluded: excluded).capture()
    }

    /// Takes the world as it is now as what the mirror wrote (call it after replacing the
    /// world's component types, e.g. a game code reload, so the new values don't count as edits).
    /// Edits not yet acknowledged stay pinned.
    public func rememberWorld() {
        written = [:]
        writtenLinks = [:]
        let previous = WorldMirrorSource.previousSiblings(in: world)
        for entity in world.entities {
            guard let id = world.id(of: entity) else { continue }
            var components: [String: any Component] = [:]
            for component in world.components(of: entity) {
                let name = type(of: component).componentName
                if !excluded.contains(name) { components[name] = component }
            }
            written[id] = components
            writtenLinks[id] = (world.parent(of: entity).flatMap { world.id(of: $0) }, previous[entity].flatMap { world.id(of: $0) })
        }
    }

    /// Applies one frame. Throws for bytes that don't decode (nothing is changed then).
    /// `acknowledging`: the last edits sequence the source had applied when it made the frame;
    /// parts of the world edited by later edits are left as they are.
    @discardableResult
    public func apply(_ bytes: [UInt8], acknowledging acknowledged: UInt32? = nil) throws -> WorldMirrorFrameStats {
        let header = try NetSnapshot.header(of: bytes)
        let full = header.baselineTick == nil
        if !full, header.baselineTick != tick { throw NetError.malformed("mirror frame \(header.tick) is against \(header.baselineTick!), not \(tick)") }
        let snapshot = try NetSnapshot(decoding: bytes, baseline: full ? nil : state)
        let new = snapshot.applied(to: full ? nil : state)
        let old = state
        unpin(through: acknowledged ?? editSequence)
        // Entities to look at: all of them for a full frame, else the changed and removed ones.
        let touched: [EntityID] = (full ? Array(Set(old.keys).union(new.keys)) : Array(snapshot.changed.keys) + snapshot.removed)
            .filter { $0 != WorldMirror.worldStateID }
        var spawned: Set<EntityID> = []
        var relink: [EntityID] = []
        var removed: [EntityID] = []
        var changedComponents = 0
        // Spawn first, so components and parents can refer to entities that come later.
        for id in touched.sorted() where new[id] != nil && world.entity(for: id) == nil && pinnedDespawns[id] == nil {
            let entity = world.spawn()
            world.setEntityID(id, for: entity)
            spawned.insert(id)
            written[id] = [:]
        }
        let mapping = NetEntityMapping(world: world)
        for id in touched.sorted() {
            guard let components = new[id] else {
                if (old[id] != nil || world.entity(for: id) != nil) && pinnedSpawns[id] == nil { removed.append(id) }
                continue
            }
            guard let entity = world.entity(for: id) else { continue }
            let before = old[id] ?? [:]
            let fresh = spawned.contains(id)
            let pinned = pinnedComponents[id] ?? [:]
            for (name, value) in components where !WorldMirror.isKey(name) && !excluded.contains(name) && pinned[name] == nil {
                guard fresh || before[name] != value else { continue }
                do {
                    let component = try NetComponentCoder.decode(value, as: name, entities: mapping)
                    world.add(component, to: entity)
                    written[id, default: [:]][name] = component
                    changedComponents += 1
                } catch {
                    onDecodingFailure?(name, "\(error)")
                }
            }
            for name in before.keys where components[name] == nil && !WorldMirror.isKey(name) && !excluded.contains(name) && pinned[name] == nil {
                if let type = ComponentRegistry.type(named: name) { world.remove(type, from: entity) }
                written[id]?[name] = nil
                changedComponents += 1
            }
            if pinnedLinks[id] == nil, fresh || before[NetHierarchy.parentKey] != components[NetHierarchy.parentKey]
                || before[WorldMirror.previousSiblingKey] != components[WorldMirror.previousSiblingKey] {
                relink.append(id)
            }
        }
        // Parents once every entity exists; a move refused as a cycle succeeds once the other moved.
        var moves: [(child: Entity, parent: Entity?)] = []
        for id in relink {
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
            written[id] = nil
            writtenLinks[id] = nil
        }
        // Sibling order, under each parent whose children were relinked.
        var parents: [EntityID?] = []
        var seenParents: Set<EntityID?> = []
        for id in relink {
            let parent = new[id]?[NetHierarchy.parentKey].flatMap(NetHierarchy.decode)
            if seenParents.insert(parent).inserted { parents.append(parent) }
        }
        for parent in parents { order(childrenOf: parent, in: new) }
        for id in relink {
            let links = new[id] ?? [:]
            writtenLinks[id] = (links[NetHierarchy.parentKey].flatMap(NetHierarchy.decode), links[WorldMirror.previousSiblingKey].flatMap(NetHierarchy.decode))
        }
        applyWorldState(old: old[WorldMirror.worldStateID] ?? [:], new: new[WorldMirror.worldStateID] ?? [:], full: full)
        state = new
        tick = header.tick
        world.time.delta = Float(max(snapshot.serverTime - world.time.elapsed, 0))
        world.time.elapsed = snapshot.serverTime
        return WorldMirrorFrameStats(bytes: bytes.count, changedEntities: snapshot.changed.count, changedComponents: changedComponents,
                                     removedEntities: removed.count, full: full)
    }

    /// Puts the children of `parentID` (the roots for nil) in the source's order: the chain of
    /// previous siblings in `state`. Entities the source doesn't have stay after the others.
    private func order(childrenOf parentID: EntityID?, in state: NetWorldState) {
        let parent = parentID.flatMap { world.entity(for: $0) }
        if parentID != nil && parent == nil { return }
        let current = parent.map { world.children(of: $0) } ?? world.roots
        guard current.count > 1 else { return }
        var previousOf: [Entity: Entity] = [:]
        var known: [Entity] = []
        var unknown: [Entity] = []
        for child in current {
            guard let id = world.id(of: child), let components = state[id] else {
                unknown.append(child)
                continue
            }
            known.append(child)
            if let previous = components[WorldMirror.previousSiblingKey].flatMap(NetHierarchy.decode).flatMap({ world.entity(for: $0) }) {
                previousOf[child] = previous
            }
        }
        // Already in order?
        var inOrder = true
        for (i, child) in known.enumerated() where previousOf[child] != (i == 0 ? nil : known[i - 1]) {
            inOrder = false
            break
        }
        if inOrder { return }
        let members = Set(known)
        var next: [Entity: Entity] = [:]
        var heads: [Entity] = []
        for child in known {
            if let previous = previousOf[child], members.contains(previous), next[previous] == nil {
                next[previous] = child
            } else {
                heads.append(child)
            }
        }
        var ordered: [Entity] = []
        var placed: Set<Entity> = []
        for head in heads {
            var cursor: Entity? = head
            while let entity = cursor, placed.insert(entity).inserted {
                ordered.append(entity)
                cursor = next[entity]
            }
        }
        for child in known where !placed.contains(child) { ordered.append(child) }
        ordered += unknown
        for (index, child) in ordered.enumerated() { world.setParent(child, to: parent, at: index) }
    }

    private func applyWorldState(old: [String: [UInt8]], new: [String: [UInt8]], full: Bool) {
        guard !channels.isEmpty, full || old != new else { return }
        for channel in channels {
            var changed: [String: [UInt8]] = [:]
            var removed: [String] = []
            for (key, value) in new where channel.owns(key) && (full || old[key] != value) { changed[key] = value }
            for key in old.keys where channel.owns(key) && new[key] == nil { removed.append(key) }
            if !changed.isEmpty || !removed.isEmpty { channel.apply(world, changed, removed) }
        }
    }

    private func unpin(through sequence: UInt32) {
        pinnedComponents = pinnedComponents.compactMapValues { names in
            let kept = names.filter { $0.value > sequence }
            return kept.isEmpty ? nil : kept
        }
        pinnedSpawns = pinnedSpawns.filter { $0.value > sequence }
        pinnedDespawns = pinnedDespawns.filter { $0.value > sequence }
        pinnedLinks = pinnedLinks.filter { $0.value > sequence }
    }

    /// What changed in `world` since the mirror last wrote it (edits made on this side), as
    /// edits for the source; nil when nothing did. Frames are kept from undoing them until
    /// `apply(_:acknowledging:)` gets their sequence.
    public func takeLocalEdits() -> WorldMirrorEdits? {
        let mapping = NetEntityMapping(world: world)
        let previous = WorldMirrorSource.previousSiblings(in: world)
        var edits: [WorldMirrorEdits.EntityEdit] = []
        var seen: Set<EntityID> = []
        for entity in world.entities {
            let isNew = world.id(of: entity) == nil
            guard let id = world.ensureID(of: entity) else { continue }
            seen.insert(id)
            var edit = WorldMirrorEdits.EntityEdit(id: id)
            let spawn = isNew || (written[id] == nil && state[id] == nil)
            edit.spawn = spawn
            let before = written[id] ?? [:]
            var present: Set<String> = []
            for component in world.components(of: entity) {
                let name = type(of: component).componentName
                if excluded.contains(name) { continue }
                present.insert(name)
                if !spawn, let old = before[name], netSameValue(old, component) { continue }
                guard let bytes = try? NetComponentCoder.encode(component, transform: .exact, entities: mapping) else { continue }
                // Not Equatable (or an equal value): the bytes decide.
                if !spawn, before[name] != nil, state[id]?[name] == bytes {
                    written[id, default: [:]][name] = component
                    continue
                }
                edit.set[name] = bytes
                written[id, default: [:]][name] = component
            }
            for name in before.keys where !present.contains(name) {
                edit.remove.append(name)
                written[id]?[name] = nil
            }
            let parent = world.parent(of: entity).flatMap { world.ensureID(of: $0) }
            let previousID = previous[entity].flatMap { world.ensureID(of: $0) }
            let links = writtenLinks[id]
            if spawn || links == nil || links!.parent != parent {
                edit.reparent = true
                edit.parent = parent
            }
            if spawn || links == nil || links!.previous != previousID {
                edit.reorder = true
                edit.previous = previousID
                edit.index = world.siblingIndex(of: entity)
            }
            writtenLinks[id] = (parent, previousID)
            if spawn { written[id] = written[id] ?? [:] }
            if spawn || !edit.set.isEmpty || !edit.remove.isEmpty || edit.reparent || edit.reorder { edits.append(edit) }
        }
        for id in written.keys where !seen.contains(id) {
            var edit = WorldMirrorEdits.EntityEdit(id: id)
            edit.despawn = true
            edits.append(edit)
        }
        guard !edits.isEmpty else { return nil }
        editSequence &+= 1
        for edit in edits {
            if edit.despawn {
                written[edit.id] = nil
                writtenLinks[edit.id] = nil
                pinnedDespawns[edit.id] = editSequence
                continue
            }
            if edit.spawn { pinnedSpawns[edit.id] = editSequence }
            for name in edit.set.keys { pinnedComponents[edit.id, default: [:]][name] = editSequence }
            for name in edit.remove { pinnedComponents[edit.id, default: [:]][name] = editSequence }
            if edit.reparent || edit.reorder { pinnedLinks[edit.id] = editSequence }
        }
        return WorldMirrorEdits(sequence: editSequence, entities: edits)
    }
}
