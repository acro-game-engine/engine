// Deterministic fixed-step mode (Roadmap 10C): the simulation advances one tick at a time from
// inputs only, so the same inputs give bit-identical state, and rollback snapshots save and restore
// it (with physics and anything else registered with `addRollbackState`).
//
// ```swift
// world.enterDeterministicMode(seed: 42)   // `update(dt:)` no longer runs `.fixedUpdate`
// let before = world.rollbackSnapshot()
// world.advanceTick()                       // one `.fixedUpdate` step of `fixedTimestep`
// world.restore(rollback: before)           // back to the state before the tick
// ```
//
// What changes in the mode:
// - `.fixedUpdate` runs only through `advanceTick()` (a rollback session calls it), never from
//   `update(dt:)`, so no wall-clock time, frame rate, `timeScale` or hit stop reaches it. The
//   tick number is `currentTick` (`time.fixedStepCount`); simulated time is `time.fixedElapsed`.
//   `update(dt:)` still runs `.update`, `.lateUpdate`, transform propagation and `.renderPrep`
//   for presentation, with `time.alpha` as the session sets it (`setPresentationAlpha`).
// - Systems are sorted by rollback safety (`rollbackReport()`): the engine knows its own
//   (physics and the character controller are safe, ragdolls are not), games mark theirs with
//   `markRollbackSafe` / `markRollbackUnsafe`. Unsafe `.fixedUpdate` systems are left out of
//   ticks unless `enterDeterministicMode(excludeUnsafeSystems: false)`.
// - Simulation code uses `world.random` (seeded, saved in snapshots), never `Float.random`.
// - Sounds and particles a tick starts go through `emitEffect`: they fire once
//   (`flushEffects`, at the start of each `update(dt:)`), a resimulated tick that emits the
//   same effect again doesn't fire it twice, and one a rollback took back is reported to
//   `onEffectCancelled`.
import EngineCore

/// SplitMix64: a small, fast generator whose sequence is the same on every platform and Swift
/// version (unlike `Int.random(in:using:)`, whose mapping the standard library may change).
public struct DeterministicRandom: RandomNumberGenerator, Equatable, Sendable, Codable {
    public private(set) var state: UInt64

    public init(seed: UInt64) { state = seed }

    public mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }

    /// Uniform in [0, 1), 24 random bits.
    public mutating func nextFloat() -> Float { Float(next() >> 40) * 0x1.0p-24 }

    /// Uniform in `range` (the bounds' difference times a [0, 1) value: exact float operations only).
    public mutating func nextFloat(in range: ClosedRange<Float>) -> Float {
        range.lowerBound + (range.upperBound - range.lowerBound) * nextFloat()
    }

    /// Uniform in `range` (multiply-high, no modulo bias worth noting for game ranges).
    public mutating func nextInt(in range: ClosedRange<Int>) -> Int {
        let span = UInt64(bitPattern: Int64(range.upperBound) &- Int64(range.lowerBound)) &+ 1
        if span == 0 { return Int(truncatingIfNeeded: next()) }  // the full 64-bit range
        return range.lowerBound &+ Int(truncatingIfNeeded: next().multipliedFullWidth(by: span).high)
    }

    /// True with probability `p`.
    public mutating func chance(_ p: Float) -> Bool { nextFloat() < p }
}

/// State outside the world's components that a rollback must save and restore with them (a
/// physics world's bodies and contacts, a script runtime's variables). Register it with
/// `World.addRollbackState(_:named:)`.
@MainActor
public protocol RollbackStateful: AnyObject {
    /// A copy of the state (a value: later changes mustn't reach it).
    func saveRollbackState() -> Any
    /// Puts back a state `saveRollbackState` returned; may be called with the same state again.
    func restoreRollbackState(_ state: Any)
}

/// How a system behaves under rollback (`World.rollbackReport()`).
public enum RollbackSafety: String, Codable, Sendable {
    /// Resimulates identically: reads only world state, inputs and `world.random`, and keeps its
    /// own state in components or registered rollback state.
    case safe
    /// Depends on something a snapshot doesn't hold or the frame rate; left out of ticks in
    /// deterministic mode unless the world keeps unsafe systems.
    case unsafe
    /// A `.fixedUpdate` system nobody classified (game code): it runs; check it with a sync test.
    case unknown
    /// Runs once per frame (`.update`, `.lateUpdate`, `.renderPrep`), not per tick: it may read the
    /// simulation but mustn't write what the simulation reads.
    case presentation
}

/// One system in `World.rollbackReport()`.
public struct RollbackSystemReport: Codable, Equatable, Sendable {
    public var name: String
    public var stage: String
    public var safety: RollbackSafety
    public var reason: String?
    /// Left out of ticks (an unsafe `.fixedUpdate` system in deterministic mode).
    public var excluded: Bool
}

/// A sound, particle burst or other one-shot a tick asked for (`World.emitEffect`).
public struct SimulationEffect: Equatable, Sendable {
    /// The tick that emitted it (`World.currentTick` during that tick).
    public var tick: Int
    public var name: String
    public var entity: Entity?
    public var position: Vec3
    public var value: Float

    public init(tick: Int, name: String, entity: Entity? = nil, position: Vec3 = .zero, value: Float = 0) {
        self.tick = tick
        self.name = name
        self.entity = entity
        self.position = position
        self.value = value
    }

    /// Effects with the same tick, name and entity are the same effect (a resimulation may move it a little).
    func sameEffect(as other: SimulationEffect) -> Bool { tick == other.tick && name == other.name && entity == other.entity }
}

/// A world's simulation state at the end of a tick: `World.rollbackSnapshot()`.
public struct RollbackSnapshot {
    let world: WorldSnapshot
    let random: DeterministicRandom
    let participants: [(name: String, state: Any)]
    /// `World.currentTick` when it was taken.
    public let tick: Int
    /// Live entities.
    public var entityCount: Int { world.count }
}

/// Deterministic mode settings and bookkeeping (`World.deterministic`).
struct DeterministicState {
    var isEnabled = false
    var excludesUnsafeSystems = true
    var isResimulating = false
    var presentationAlpha: Float = 0
    var participants: [(name: String, object: any RollbackStateful)] = []
    /// Systems classified by the game (or engine modules), by name.
    var safety: [String: (RollbackSafety, String?)] = [:]
    /// Effects emitted by ticks run since the last flush, by tick (a tick run again replaces its list).
    var produced: [Int: [SimulationEffect]] = [:]
    /// Effects fired, by tick (kept `effectHistory` ticks).
    var fired: [Int: [SimulationEffect]] = [:]
    var onEffect: ((SimulationEffect) -> Void)?
    var onEffectCancelled: ((SimulationEffect) -> Void)?

    static let effectHistory = 240

    /// The engine's own systems.
    static let builtIn: [String: (RollbackSafety, String?)] = [
        "physics.restore": (.safe, "puts exact poses back before the tick; the physics world is rollback state"),
        "character": (.safe, "CharacterController keeps its state in the component"),
        "physics": (.safe, "bodies, contacts, joints and warm-start impulses are rollback state (PhysicsWorld)"),
        "physics2d.restore": (.safe, "as physics.restore"),
        "physics2d": (.safe, "the 2D world is rollback state (PhysicsWorld2D)"),
        "ragdoll": (.unsafe, "follows the animated pose written in .lateUpdate (frame-rate dependent); keep ragdolls cosmetic"),
        "vscript.fixedUpdate": (.safe, "graph variables and node states roll back; latent nodes (Delay, Wait, Move To) and timers don't: avoid them in rollback graphs"),
    ]
}

extension World {
    // MARK: The mode

    /// Whether the world runs in deterministic fixed-step mode (`enterDeterministicMode`).
    public var isDeterministic: Bool { deterministic.isEnabled }

    /// Switches to deterministic fixed-step mode (see the notes at the top of
    /// World+Deterministic.swift): `.fixedUpdate` runs only from `advanceTick()`, `world.random`
    /// starts from `seed`, and unsafe systems are left out of ticks unless `excludeUnsafeSystems`
    /// is false. Every peer of a match enters it with the same seed and timestep.
    public func enterDeterministicMode(seed: UInt64, excludeUnsafeSystems: Bool = true) {
        precondition(!isIterating, "enterDeterministicMode can't run inside a query")
        deterministic.isEnabled = true
        deterministic.excludesUnsafeSystems = excludeUnsafeSystems
        random = DeterministicRandom(seed: seed)
        fixedAccumulator = 0
        levelCache = Array(repeating: nil, count: SystemStage.allCases.count)
    }

    /// Back to the usual wall-clock fixed steps (`update(dt:)` runs `.fixedUpdate` again).
    public func leaveDeterministicMode() {
        deterministic.isEnabled = false
        deterministic.isResimulating = false
        deterministic.produced = [:]
        deterministic.fired = [:]
        levelCache = Array(repeating: nil, count: SystemStage.allCases.count)
    }

    /// The last tick run (`time.fixedStepCount`): 0 before the first.
    public var currentTick: Int { time.fixedStepCount }

    /// Runs one tick: `.fixedUpdate` once with `time.delta` = `fixedTimestep`. Deterministic mode
    /// only (a rollback session calls it; tests and replays may too).
    public func advanceTick() {
        precondition(deterministic.isEnabled, "advanceTick() needs deterministic mode (enterDeterministicMode)")
        precondition(!isIterating, "advanceTick() can't run inside a query")
        time.delta = Float(fixedTimestep)
        time.fixedElapsed += fixedTimestep
        time.fixedStepsThisFrame += 1
        time.fixedStepCount += 1
        deterministic.produced[time.fixedStepCount] = []
        run(.fixedUpdate)
    }

    /// True while a rollback session resimulates ticks it already ran (to skip work only the
    /// newest tick needs, such as logging). Effects need no check: `emitEffect` handles them.
    public var isResimulating: Bool {
        get { deterministic.isResimulating }
        set { deterministic.isResimulating = newValue }
    }

    /// Where the presentation is between the last tick and the next (`time.alpha` in the next
    /// `update(dt:)`), in [0, 1]. A rollback session sets it from its clock.
    public func setPresentationAlpha(_ alpha: Float) {
        deterministic.presentationAlpha = min(max(alpha, 0), 1)
    }

    /// `update(dt:)` in deterministic mode: no fixed steps, then the frame's stages (see
    /// `update(dt:)`). `time.fixedStepsThisFrame` counts the ticks run since the last frame.
    func updatePresentation(dt realDt: Double) {
        flushEffects()
        var scale = timeScale
        if hitStopRemaining > 0 {
            scale *= hitStopScale
            hitStopRemaining = max(hitStopRemaining - max(realDt, 0), 0)
        }
        let dt = realDt * scale
        time.unscaledDelta = Float(realDt)
        time.elapsed += dt
        time.alpha = deterministic.presentationAlpha
        time.delta = Float(dt)
        run(.update)
        run(.lateUpdate)
        Profiler.scope("propagateTransforms") { propagateTransforms() }
        run(.renderPrep)
        time.frame += 1
        time.fixedStepsThisFrame = 0
    }

    // MARK: Snapshots

    /// The simulation state: every entity and component (as `snapshot()`), `random`, the tick, and
    /// every registered rollback state (physics). Cost: a copy of each component store and of
    /// each registered state, no encoding.
    public func rollbackSnapshot() -> RollbackSnapshot {
        RollbackSnapshot(world: snapshot(), random: random,
                         participants: deterministic.participants.map { ($0.name, $0.object.saveRollbackState()) },
                         tick: time.fixedStepCount)
    }

    /// Puts the simulation back to `snapshot` exactly: entity handles and generations, free slots,
    /// components, hierarchy, `random`, the tick and simulated time, and every registered rollback
    /// state. Unlike `restore(_:)` for play mode, slots spawned after the snapshot get their old
    /// generations back, so a resimulation hands out the same handles. Frame time
    /// (`time.elapsed`, `time.frame`) is presentation and stays.
    public func restore(rollback snapshot: RollbackSnapshot) {
        precondition(!isIterating, "restore(rollback:) can't run inside a query")
        let frameTime = time
        let state = snapshot.world
        generations = state.generations
        alive = state.alive
        freeSlots = state.freeSlots
        entityCount = state.entityCount
        storeOrder = state.stores.map { $0.clone() }
        stores = Dictionary(uniqueKeysWithValues: storeOrder.map { (ObjectIdentifier($0.componentType), $0) })
        parents = state.parents
        childLists = state.childLists
        rootList = state.rootList
        rootPos = state.rootPos
        rootHoles = state.rootHoles
        entityIDs = state.entityIDs
        idLookup = state.idLookup
        time = state.time
        time.elapsed = frameTime.elapsed
        time.frame = frameTime.frame
        time.unscaledDelta = frameTime.unscaledDelta
        time.alpha = frameTime.alpha
        time.fixedStepsThisFrame = frameTime.fixedStepsThisFrame
        time.droppedFixedSteps = frameTime.droppedFixedSteps
        fixedAccumulator = 0
        random = snapshot.random
        for (name, saved) in snapshot.participants {
            guard let participant = deterministic.participants.first(where: { $0.name == name }) else { continue }
            participant.object.restoreRollbackState(saved)
        }
    }

    /// Saves and restores `state` with the world's rollback snapshots, under `name` (replacing a
    /// state of that name). `addPhysics` / `addPhysics2D` register their physics worlds.
    public func addRollbackState(_ state: any RollbackStateful, named name: String) {
        deterministic.participants.removeAll { $0.name == name }
        deterministic.participants.append((name, state))
    }

    /// Stops saving the state registered as `name`.
    public func removeRollbackState(named name: String) {
        deterministic.participants.removeAll { $0.name == name }
    }

    /// The names of the registered rollback states, in registration order.
    public var rollbackStateNames: [String] { deterministic.participants.map(\.name) }

    // MARK: Safety

    /// Marks the system named `name` (any stage) as rollback-safe: it resimulates identically.
    public func markRollbackSafe(_ name: String, reason: String? = nil) {
        deterministic.safety[name] = (.safe, reason)
        levelCache = Array(repeating: nil, count: SystemStage.allCases.count)
    }

    /// Marks the system named `name` as unsafe under rollback: deterministic mode leaves it out of
    /// ticks (unless unsafe systems are kept), and `rollbackReport()` says why.
    public func markRollbackUnsafe(_ name: String, reason: String) {
        deterministic.safety[name] = (.unsafe, reason)
        levelCache = Array(repeating: nil, count: SystemStage.allCases.count)
    }

    /// How the system named `name` behaves under rollback (see `RollbackSafety`).
    public func rollbackSafety(of name: String) -> RollbackSafety {
        classify(name, stage: systemStageOf(name) ?? .fixedUpdate).0
    }

    /// Every system with its rollback safety, stage by stage in run order (excluded systems
    /// included, marked).
    public func rollbackReport() -> [RollbackSystemReport] {
        SystemStage.allCases.flatMap { stage in
            systems[stage.rawValue].map { entry in
                let (safety, reason) = classify(entry.name, stage: stage)
                return RollbackSystemReport(name: entry.name, stage: "\(stage)", safety: safety, reason: reason,
                                            excluded: isExcludedFromTicks(entry.name, stage: stage))
            }
        }
    }

    private func classify(_ name: String, stage: SystemStage) -> (RollbackSafety, String?) {
        if let marked = deterministic.safety[name] { return marked }
        if stage != .fixedUpdate { return (.presentation, nil) }
        return DeterministicState.builtIn[name] ?? (.unknown, nil)
    }

    private func systemStageOf(_ name: String) -> SystemStage? {
        SystemStage.allCases.first { stage in systems[stage.rawValue].contains { $0.name == name } }
    }

    /// Whether the scheduler leaves `name` out of `stage` (an unsafe `.fixedUpdate` system in
    /// deterministic mode).
    func isExcludedFromTicks(_ name: String, stage: SystemStage) -> Bool {
        guard deterministic.isEnabled, deterministic.excludesUnsafeSystems, stage == .fixedUpdate else { return false }
        return classify(name, stage: stage).0 == .unsafe
    }

    // MARK: Effects

    /// Asks for a one-shot (a sound, a particle burst) from simulation code. Outside deterministic
    /// mode `onEffect` gets it at once. In deterministic mode it fires at the next `flushEffects`
    /// (the start of the next `update(dt:)`) unless the tick already fired the same effect (same
    /// tick, name and entity) before a rollback resimulated it; an effect a resimulation no
    /// longer emits goes to `onEffectCancelled` (stop the sound).
    public func emitEffect(_ name: String, entity: Entity? = nil, position: Vec3 = .zero, value: Float = 0) {
        let effect = SimulationEffect(tick: time.fixedStepCount, name: name, entity: entity, position: position, value: value)
        guard deterministic.isEnabled else {
            deterministic.onEffect?(effect)
            return
        }
        deterministic.produced[effect.tick, default: []].append(effect)
    }

    /// Called once for each effect (`emitEffect`).
    public var onEffect: ((SimulationEffect) -> Void)? {
        get { deterministic.onEffect }
        set { deterministic.onEffect = newValue }
    }

    /// Called for an effect that fired but that a rollback's resimulation didn't emit again.
    public var onEffectCancelled: ((SimulationEffect) -> Void)? {
        get { deterministic.onEffectCancelled }
        set { deterministic.onEffectCancelled = newValue }
    }

    /// Fires the effects of the ticks run since the last flush that haven't fired, and cancels
    /// those a resimulation took back. `update(dt:)` calls it in deterministic mode.
    public func flushEffects() {
        guard !deterministic.produced.isEmpty else { return }
        let produced = deterministic.produced
        deterministic.produced = [:]
        for tick in produced.keys.sorted() {
            let new = produced[tick]!
            let old = deterministic.fired[tick] ?? []
            for effect in new where !old.contains(where: { $0.sameEffect(as: effect) }) { deterministic.onEffect?(effect) }
            for effect in old where !new.contains(where: { $0.sameEffect(as: effect) }) { deterministic.onEffectCancelled?(effect) }
            deterministic.fired[tick] = new.isEmpty ? nil : new
        }
        let oldest = time.fixedStepCount - DeterministicState.effectHistory
        if deterministic.fired.keys.contains(where: { $0 < oldest }) {
            deterministic.fired = deterministic.fired.filter { $0.key >= oldest }
        }
    }
}
