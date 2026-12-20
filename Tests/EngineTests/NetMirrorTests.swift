import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineNet

/// World mirroring (NetMirror.swift): a source world's entities, components, hierarchy, entity
/// references and time copied into a target world frame by frame through the wire bytes; the
/// first frame only touches what differs; unchanged frames are a few bytes.
@MainActor @Suite struct NetMirrorTests {
    struct NetMirrorTestsTag: Component, Equatable {
        static let componentName = "NetMirrorTestsTag"
        var label: String
        var target: Entity = .invalid
    }

    init() {
        ComponentRegistry.register(NetMirrorTestsTag.self)
    }

    /// A world with two entities (one a child of the other), and its copy with the same ids.
    func makeWorlds() throws -> (source: World, target: World, parent: Entity, child: Entity) {
        let source = World()
        source.assignsEntityIDs = true
        let parent = source.spawn()
        source.add(Transform(position: Vec3(1, 2, 3)), to: parent)
        source.add(Name("Parent"), to: parent)
        let child = source.spawn()
        source.add(Transform(position: Vec3(0, 1, 0)), to: child)
        source.add(NetMirrorTestsTag(label: "a", target: parent), to: child)
        source.setParent(child, to: parent)
        source.ensureIDs(inSubtreeOf: parent)
        let target = World()
        _ = try target.load(try source.save())
        return (source, target, parent, child)
    }

    func entity(_ world: World, like other: Entity, in source: World) -> Entity? {
        source.id(of: other).flatMap { world.entity(for: $0) }
    }

    @Test func mirrorsChangesSpawnsDespawnsAndReparenting() throws {
        let (source, target, parent, child) = try makeWorlds()
        let mirror = WorldMirrorSource(world: source)
        let applier = WorldMirrorTarget(world: target, baseline: WorldMirrorTarget.capture(of: target))

        // The first frame is full, but the target already has all of it: nothing changes.
        let first = try applier.apply(mirror.nextFrame().bytes)
        #expect(first.full)
        #expect(first.changedComponents == 0)
        #expect(target.entityCount == 2)

        // Moves, a new component, an entity spawned under the child, a reference to it.
        source.modify(Transform.self, for: parent) { $0.position = Vec3(5, 0, 0) }
        let spawned = source.spawn()
        source.add(Transform(position: Vec3(0, 0, 9)), to: spawned)
        source.add(NetMirrorTestsTag(label: "new", target: child), to: spawned)
        source.setParent(spawned, to: child)
        source.add(Name("Child"), to: child)
        source.time.elapsed = 1.5
        let frame = mirror.nextFrame()
        #expect(!frame.stats.full)
        try applier.apply(frame.bytes)
        let tParent = try #require(entity(target, like: parent, in: source))
        let tChild = try #require(entity(target, like: child, in: source))
        let tSpawned = try #require(entity(target, like: spawned, in: source))
        #expect(target.get(Transform.self, for: tParent)?.position == Vec3(5, 0, 0))
        #expect(target.get(Name.self, for: tChild)?.value == "Child")
        #expect(target.parent(of: tSpawned) == tChild)
        #expect(target.get(NetMirrorTestsTag.self, for: tSpawned)?.target == tChild)
        #expect(target.get(NetMirrorTestsTag.self, for: tChild)?.target == tParent)
        #expect(target.time.elapsed == 1.5)

        // Nothing changed: a small frame.
        let idle = mirror.nextFrame()
        #expect(idle.stats.changedEntities == 0)
        #expect(idle.bytes.count < 32)
        try applier.apply(idle.bytes)

        // Reparent to the root, remove a component, despawn the parent (its subtree goes, the
        // moved entity stays).
        source.setParent(spawned, to: nil)
        source.remove(Name.self, from: child)
        source.despawn(parent)
        try applier.apply(mirror.nextFrame().bytes)
        #expect(target.entity(for: source.id(of: spawned)!) != nil)
        #expect(target.parent(of: tSpawned) == nil)
        #expect(target.entityCount == 1)
    }

    @Test func transformsAreExactAndFramesMustFollowEachOther() throws {
        let (source, target, parent, _) = try makeWorlds()
        let mirror = WorldMirrorSource(world: source)
        let applier = WorldMirrorTarget(world: target, baseline: WorldMirrorTarget.capture(of: target))
        try applier.apply(mirror.nextFrame().bytes)
        let odd = Transform(position: Vec3(0.123456, -7.654321, 1e-4), rotation: Quat(angle: 0.3, axis: normalize(Vec3(1, 2, 3))),
                            scale: Vec3(1.5, 1, 0.25))
        source.add(odd, to: parent)
        let frame = mirror.nextFrame()
        _ = mirror.nextFrame()  // skipped: the next one is against a frame the target lacks
        #expect(throws: (any Error).self) { try applier.apply(mirror.nextFrame().bytes) }
        try applier.apply(frame.bytes)
        let tParent = try #require(entity(target, like: parent, in: source))
        #expect(target.get(Transform.self, for: tParent) == odd)
    }

    @Test func siblingOrderAndRootOrderFollowTheSource() throws {
        let (source, target, parent, child) = try makeWorlds()
        let mirror = WorldMirrorSource(world: source)
        let applier = WorldMirrorTarget(world: target, baseline: WorldMirrorTarget.capture(of: target))
        try applier.apply(mirror.nextFrame().bytes)
        // Three more children; then the last moves to the front, and a new root goes first.
        var children = [child]
        for i in 0..<3 {
            let e = source.spawn()
            source.add(Name("c\(i)"), to: e)
            source.setParent(e, to: parent)
            children.append(e)
        }
        try applier.apply(mirror.nextFrame().bytes)
        func names(_ world: World, _ list: [Entity]) -> [EntityID?] { list.map { world.id(of: $0) } }
        let tParent = try #require(entity(target, like: parent, in: source))
        #expect(names(target, target.children(of: tParent)) == names(source, source.children(of: parent)))
        source.setParent(children[3], to: parent, at: 0)
        source.setParent(children[1], to: parent, at: 2)
        let root = source.spawn()
        source.add(Name("first"), to: root)
        source.setParent(root, to: nil, at: 0)
        try applier.apply(mirror.nextFrame().bytes)
        #expect(names(target, target.children(of: tParent)) == names(source, source.children(of: parent)))
        #expect(names(target, target.roots) == names(source, source.roots))
        // Removing one changes only its next sibling's link.
        source.despawn(children[3])
        let frame = mirror.nextFrame()
        #expect(frame.stats.changedEntities == 1)
        try applier.apply(frame.bytes)
        #expect(names(target, target.children(of: tParent)) == names(source, source.children(of: parent)))
    }

    @Test func editsOnTheTargetGoToTheSourceAndFramesLeaveThemAlone() throws {
        let (source, target, parent, child) = try makeWorlds()
        let mirror = WorldMirrorSource(world: source)
        let applier = WorldMirrorTarget(world: target, baseline: WorldMirrorTarget.capture(of: target))
        try applier.apply(mirror.nextFrame().bytes)
        #expect(applier.takeLocalEdits() == nil)
        let tParent = try #require(entity(target, like: parent, in: source))
        let tChild = try #require(entity(target, like: child, in: source))

        // The source moves the parent every frame; the target edits it (a gizmo drag), renames
        // the child, adds an entity under it and removes the child's tag.
        source.modify(Transform.self, for: parent) { $0.position.x += 1 }
        let inFlight = mirror.nextFrame()  // made before the edit reached the source
        target.modify(Transform.self, for: tParent) { $0.position = Vec3(100, 0, 0) }
        target.add(Name("Renamed"), to: tChild)
        target.remove(NetMirrorTestsTag.self, from: tChild)
        let added = target.spawn()
        target.add(Name("Added"), to: added)
        target.add(NetMirrorTestsTag(label: "ref", target: tParent), to: added)
        target.setParent(added, to: tChild)
        let edits = try #require(applier.takeLocalEdits())
        #expect(edits.entities.count == 3)
        #expect(applier.takeLocalEdits() == nil)
        // The frame from before the edit doesn't undo it.
        try applier.apply(inFlight.bytes, acknowledging: 0)
        #expect(target.get(Transform.self, for: tParent)?.position == Vec3(100, 0, 0))
        #expect(target.entity(for: target.id(of: added)!) != nil)
        #expect(target.get(Name.self, for: tChild)?.value == "Renamed")

        // Over the wire to the source, then the next frames carry the source's own changes again.
        source.modify(Transform.self, for: parent) { $0.position.x += 1 }
        mirror.apply(try WorldMirrorEdits(decoding: edits.encoded()))
        #expect(mirror.appliedEdits == edits.sequence)
        #expect(source.get(Transform.self, for: parent)?.position == Vec3(100, 0, 0))
        #expect(source.get(Name.self, for: child)?.value == "Renamed")
        #expect(!source.has(NetMirrorTestsTag.self, for: child))
        let sAdded = try #require(source.entity(for: target.id(of: added)!))
        #expect(source.parent(of: sAdded) == child)
        #expect(source.get(NetMirrorTestsTag.self, for: sAdded)?.target == parent)
        source.modify(Transform.self, for: parent) { $0.position.x += 1 }
        try applier.apply(mirror.nextFrame().bytes, acknowledging: mirror.appliedEdits)
        #expect(target.get(Transform.self, for: tParent)?.position == Vec3(101, 0, 0))
        #expect(applier.takeLocalEdits() == nil)

        // Deleting and reordering on the target.
        target.despawn(added)
        let other = target.spawn()
        target.setParent(other, to: tParent)
        target.setParent(other, to: tParent, at: 0)
        let more = try #require(applier.takeLocalEdits())
        mirror.apply(more)
        #expect(source.entity(for: target.id(of: other)!).map { source.children(of: parent).first == $0 } == true)
        #expect(source.entity(for: edits.entities.first { $0.spawn }!.id) == nil)
        try applier.apply(mirror.nextFrame().bytes, acknowledging: mirror.appliedEdits)
        #expect(applier.takeLocalEdits() == nil)
        #expect(target.children(of: tParent).map { target.id(of: $0) } == source.children(of: parent).map { source.id(of: $0) })
    }

    @Test func weatherTravelsAsWorldState() throws {
        WorldMirror.registerStandardChannels()
        let (source, target, _, _) = try makeWorlds()
        for world in [source, target] {
            let volume = world.spawn()
            world.add(Transform(), to: volume)
            world.add(WeatherVolume(profile: "preset:rain", isGlobal: true), to: volume)
        }
        let mirror = WorldMirrorSource(world: source)
        let applier = WorldMirrorTarget(world: target, baseline: WorldMirrorTarget.capture(of: target))
        try applier.apply(mirror.nextFrame().bytes)
        source.weather.clockOffset = 1234
        source.weather.setSurfaces(wetness: 0.75, snow: 0.25)
        try applier.apply(mirror.nextFrame().bytes)
        #expect(target.weather.isMirrored)
        #expect(target.weather.clockOffset == 1234)
        #expect(target.weather.surfaceWetness == 0.75 && target.weather.surfaceSnow == 0.25)
        // Unchanged weather costs nothing.
        let idle = mirror.nextFrame()
        #expect(idle.stats.changedEntities == 0)
    }

    /// A game code reload replaces component values on both sides: `invalidate` makes the next
    /// frame full (re-encoding everything) and keeps edits acknowledged; `rememberWorld` takes
    /// the target's replaced values as written, so they aren't sent back as edits.
    @Test func invalidateAndRememberWorldAfterReplacingComponents() throws {
        let (source, target, _, child) = try makeWorlds()
        let mirror = WorldMirrorSource(world: source)
        let applier = WorldMirrorTarget(world: target, baseline: WorldMirrorTarget.capture(of: target))
        try applier.apply(mirror.nextFrame().bytes, acknowledging: mirror.appliedEdits)
        let targetChild = try #require(entity(target, like: child, in: source))

        // An edit on the target's side, applied by the source.
        target.modify(Transform.self, for: targetChild) { $0.position.x = 7 }
        let edits = try #require(applier.takeLocalEdits())
        mirror.apply(edits)
        try applier.apply(mirror.nextFrame().bytes, acknowledging: mirror.appliedEdits)

        // "Reload": the target's component replaced by an equal-content value set without the mirror.
        let old = try #require(target.get(NetMirrorTestsTag.self, for: targetChild))
        target.remove(NetMirrorTestsTag.self, from: targetChild)
        target.add(NetMirrorTestsTag(label: old.label, target: old.target), to: targetChild)
        applier.rememberWorld()
        #expect(applier.takeLocalEdits() == nil)

        mirror.invalidate()
        let frame = mirror.nextFrame()
        #expect(frame.stats.full)
        #expect(mirror.appliedEdits == edits.sequence)
        let applied = try applier.apply(frame.bytes, acknowledging: mirror.appliedEdits)
        #expect(applied.full && applied.changedComponents == 0)
        #expect(target.get(Transform.self, for: targetChild)?.position.x == 7)
        // Back to deltas.
        #expect(!mirror.nextFrame().stats.full)
    }
}
