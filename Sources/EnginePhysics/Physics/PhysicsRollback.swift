// Physics as rollback state (Roadmap 10C): `addPhysics` / `addPhysics2D` register the physics
// world with `World.addRollbackState`, so `World.rollbackSnapshot()` copies its bodies, contacts
// (with their warm-start impulses), joints, broadphase tree and ECS bookkeeping, and a restore
// puts them back. Everything is a value (shapes are immutable and shared), so a save is a few
// array copies. Settings (gravity, substeps, materials) are configuration and stay.
import EngineCore
import EngineScene

extension PhysicsWorld: RollbackStateful {
    struct RollbackState {
        var bodies: [Body]
        var freeBodies: [Int]
        var contacts: [Contact]
        var contactKeys: Set<UInt64>
        var joints: [JointData]
        var freeJoints: [Int]
        var jointPairs: [UInt64: Int]
        var tree: AABBTree
        var movedProxies: [Int]
        var accumulator: Float
        var bodyForEntity: [Entity: Int]
        var buoyancyStates: [Entity: BuoyancyState]
        var jointForEntity: [Entity: Int]
        var rigs: [Entity: RagdollRuntime.Rig]
        var nextGroup: UInt32
        var events: [PhysicsEvent]
        var stepCount: Int
    }

    public func saveRollbackState() -> Any {
        RollbackState(bodies: bodies, freeBodies: freeBodies, contacts: contacts, contactKeys: contactKeys, joints: joints,
                      freeJoints: freeJoints, jointPairs: jointPairs, tree: tree, movedProxies: movedProxies, accumulator: accumulator,
                      bodyForEntity: bodyForEntity, buoyancyStates: buoyancyStates, jointForEntity: jointForEntity,
                      rigs: ragdolls.rigs, nextGroup: ragdolls.nextGroup, events: events, stepCount: stepCount)
    }

    public func restoreRollbackState(_ state: Any) {
        guard let state = state as? RollbackState else { return }
        bodies = state.bodies
        freeBodies = state.freeBodies
        contacts = state.contacts
        contactKeys = state.contactKeys
        joints = state.joints
        freeJoints = state.freeJoints
        jointPairs = state.jointPairs
        tree = state.tree
        movedProxies = state.movedProxies
        accumulator = state.accumulator
        bodyForEntity = state.bodyForEntity
        buoyancyStates = state.buoyancyStates
        jointForEntity = state.jointForEntity
        ragdolls.rigs = state.rigs
        ragdolls.nextGroup = state.nextGroup
        events = state.events
        stepCount = state.stepCount
    }
}

extension PhysicsWorld2D: RollbackStateful {
    struct RollbackState {
        var bodies: [Body2D]
        var freeBodies: [Int]
        var fixtures: [Fixture2D]
        var freeFixtures: [Int]
        var contacts: [Contact2D]
        var contactKeys: Set<UInt64>
        var joints: [JointData2D]
        var freeJoints: [Int]
        var jointPairs: [UInt64: Int]
        var tree: AABBTree2D
        var movedProxies: [Int]
        var accumulator: Float
        var bodyForEntity: [Entity: Int]
        var jointForEntity: [Entity: Int]
        var events: [PhysicsEvent2D]
        var stepCount: Int
    }

    public func saveRollbackState() -> Any {
        RollbackState(bodies: bodies, freeBodies: freeBodies, fixtures: fixtures, freeFixtures: freeFixtures, contacts: contacts,
                      contactKeys: contactKeys, joints: joints, freeJoints: freeJoints, jointPairs: jointPairs, tree: tree,
                      movedProxies: movedProxies, accumulator: accumulator, bodyForEntity: bodyForEntity, jointForEntity: jointForEntity,
                      events: events, stepCount: stepCount)
    }

    public func restoreRollbackState(_ state: Any) {
        guard let state = state as? RollbackState else { return }
        bodies = state.bodies
        freeBodies = state.freeBodies
        fixtures = state.fixtures
        freeFixtures = state.freeFixtures
        contacts = state.contacts
        contactKeys = state.contactKeys
        joints = state.joints
        freeJoints = state.freeJoints
        jointPairs = state.jointPairs
        tree = state.tree
        movedProxies = state.movedProxies
        accumulator = state.accumulator
        bodyForEntity = state.bodyForEntity
        jointForEntity = state.jointForEntity
        events = state.events
        stepCount = state.stepCount
    }
}
