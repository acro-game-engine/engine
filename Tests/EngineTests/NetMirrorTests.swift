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
}
