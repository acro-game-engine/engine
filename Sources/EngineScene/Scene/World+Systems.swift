/// When a system runs within `World.update(dt:)`. Stages run in declaration order; systems
/// within a stage run in registration order (adjustable with `before:` / `after:`), except
/// that systems declared with `access` that don't conflict run in parallel (Roadmap 7A; see
/// `SystemAccess`).
import EngineCore

public enum SystemStage: Int, CaseIterable, Sendable {
    /// Zero or more times per frame, once per elapsed `fixedTimestep` (physics, gameplay
    /// that must not depend on frame rate). `time.delta` is the fixed step.
    case fixedUpdate
    /// Once per frame with the frame's dt (input handling, animation, AI).
    case update
    /// Once per frame after `.update` (cameras following targets, constraints). Transform
    /// propagation runs right after this stage.
    case lateUpdate
    /// Once per frame after transform propagation: gather what the renderer needs from
    /// final world matrices, interpolating fixed-step state with `time.alpha`.
    case renderPrep
}

/// Timing for the stage being run.
public struct WorldTime: Sendable {
    /// Seconds this stage advances: the fixed step in `.fixedUpdate`, the frame's dt otherwise.
    public package(set) var delta: Float = 0
    /// Sum of all frame dts passed to `update(dt:)`.
    public package(set) var elapsed: Double = 0
    /// Simulated time: fixed steps run so far times their length.
    public package(set) var fixedElapsed: Double = 0
    /// How far the frame is between the last fixed step and the next one, in [0, 1). Render
    /// fixed-step state as `previous + (current - previous) * alpha`.
    public package(set) var alpha: Float = 0
    /// Fixed steps run this frame (so far, while in `.fixedUpdate`).
    public package(set) var fixedStepsThisFrame = 0
    /// Total fixed steps run.
    public package(set) var fixedStepCount = 0
    /// The frame's dt before `World.timeScale` and hit stop (real time: camera shake, UI).
    public package(set) var unscaledDelta: Float = 0
    /// Frames (`update(dt:)` calls) completed before this one.
    public package(set) var frame = 0
    /// Whole fixed steps dropped by `maxFixedStepsPerFrame`, in total.
    public package(set) var droppedFixedSteps = 0
}

struct SystemEntry {
    var name: String
    /// What it reads and writes; nil: undeclared (runs alone).
    var access: SystemAccess?
    var run: @MainActor (World) -> Void
}

extension World {
    /// Registers `run` in `stage`, after the stage's existing systems or next to the system
    /// named `before` / `after` (in the same stage; at most one of the two). Names must be
    /// unique within the world.
    ///
    /// With `access` (what the system reads and writes), it runs in parallel with the declared
    /// systems of its stage it doesn't conflict with; read `SystemAccess` for what a
    /// declaration promises. Without one it runs alone, in order, as it always has.
    public func addSystem(
        _ name: String, stage: SystemStage = .update, access: SystemAccess? = nil, before: String? = nil, after: String? = nil,
        _ run: @escaping @MainActor (World) -> Void
    ) {
        precondition(before == nil || after == nil, "Pass before: or after:, not both")
        precondition(systemStage(named: name) == nil, "A system named '\(name)' already exists")
        var list = systems[stage.rawValue]
        var index = list.count
        if let anchor = before ?? after {
            guard let i = list.firstIndex(where: { $0.name == anchor }) else {
                preconditionFailure("No system named '\(anchor)' in \(stage)")
            }
            index = before != nil ? i : i + 1
        }
        list.insert(SystemEntry(name: name, access: access, run: run), at: index)
        systems[stage.rawValue] = list
        levelCache[stage.rawValue] = nil
    }

    /// Removes the system named `name`; returns whether there was one.
    @discardableResult
    public func removeSystem(named name: String) -> Bool {
        guard let stage = systemStage(named: name) else { return false }
        systems[stage.rawValue].removeAll { $0.name == name }
        levelCache[stage.rawValue] = nil
        return true
    }

    /// The levels `stage`'s systems run in, in order: a level's systems run in parallel (a level
    /// of one runs it alone, as every undeclared system is), and each level starts once the one
    /// before it has finished.
    public func systemLevels(in stage: SystemStage) -> [[String]] {
        let list = systems[stage.rawValue]
        return levels(of: stage).map { $0.map { list[$0].name } }
    }

    /// What the system named `name` declared it reads and writes (nil: undeclared, or no such system).
    public func systemAccess(named name: String) -> SystemAccess? {
        for list in systems { if let entry = list.first(where: { $0.name == name }) { return entry.access } }
        return nil
    }

    /// `stage`'s levels as indices into its system list (cached until the list changes).
    private func levels(of stage: SystemStage) -> [[Int]] {
        if let cached = levelCache[stage.rawValue] { return cached }
        let list = systems[stage.rawValue]
        // Deterministic mode leaves unsafe `.fixedUpdate` systems out (World+Deterministic.swift).
        let included = list.indices.filter { !isExcludedFromTicks(list[$0].name, stage: stage) }
        let computed = parallelSystems ? Self.levels(included.map { list[$0].access }).map { $0.map { included[$0] } } : included.map { [$0] }
        levelCache[stage.rawValue] = computed
        return computed
    }

    /// Puts each declared system in the first level after every earlier system it conflicts
    /// with; an undeclared system gets a level of its own after everything before it, and
    /// nothing after it moves before it. Conflicting systems so keep their order.
    nonisolated static func levels(_ access: [SystemAccess?]) -> [[Int]] {
        var levels: [[Int]] = []
        var levelOf = [Int](repeating: 0, count: access.count)
        var floor = 0  // the first level after the last undeclared system
        for (i, declared) in access.enumerated() {
            guard let declared else {
                levelOf[i] = levels.count
                levels.append([i])
                floor = levels.count
                continue
            }
            var level = floor
            for j in 0..<i where levelOf[j] >= floor {
                if let other = access[j], other.conflicts(with: declared) { level = Swift.max(level, levelOf[j] + 1) }
            }
            levelOf[i] = level
            if level == levels.count { levels.append([i]) } else { levels[level].append(i) }
        }
        return levels
    }

    /// The names of `stage`'s systems, in run order.
    public func systemNames(in stage: SystemStage) -> [String] {
        systems[stage.rawValue].map(\.name)
    }

    private func systemStage(named name: String) -> SystemStage? {
        SystemStage.allCases.first { stage in systems[stage.rawValue].contains { $0.name == name } }
    }

    /// Runs one frame: as many `.fixedUpdate` steps as `dt` (plus leftover time from earlier
    /// frames) covers, up to `maxFixedStepsPerFrame`; then `.update`, `.lateUpdate`,
    /// `propagateTransforms()` and `.renderPrep`. `Engine` calls this after `Game.update` when
    /// `engine.world` is set. With a fixed dt (as in screenshot mode) the step sequence is
    /// deterministic. `dt` is scaled by `timeScale` and any hit stop (`time.unscaledDelta` keeps it).
    ///
    /// In deterministic mode (`enterDeterministicMode`, Roadmap 10C) it runs no fixed steps
    /// (`advanceTick()` does), fires pending simulation effects, and runs the other stages.
    public func update(dt realDt: Double) {
        precondition(!isIterating, "World.update can't run inside a query")
        if deterministic.isEnabled {
            updatePresentation(dt: realDt)
            return
        }
        var scale = timeScale
        if hitStopRemaining > 0 {
            scale *= hitStopScale
            hitStopRemaining = max(hitStopRemaining - max(realDt, 0), 0)
        }
        let dt = realDt * scale
        time.unscaledDelta = Float(realDt)
        time.elapsed += dt
        time.fixedStepsThisFrame = 0
        fixedAccumulator += max(dt, 0)
        // Tolerate rounding so e.g. a 1/120 s step runs exactly twice per 1/60 s frame.
        let tolerance = fixedTimestep * 1e-6
        while fixedAccumulator + tolerance >= fixedTimestep {
            if time.fixedStepsThisFrame == maxFixedStepsPerFrame {
                let dropped = (fixedAccumulator / fixedTimestep).rounded(.down)
                time.droppedFixedSteps += Int(dropped)
                fixedAccumulator -= dropped * fixedTimestep
                break
            }
            fixedAccumulator = max(fixedAccumulator - fixedTimestep, 0)
            time.delta = Float(fixedTimestep)
            time.fixedElapsed += fixedTimestep
            time.fixedStepsThisFrame += 1
            time.fixedStepCount += 1
            run(.fixedUpdate)
        }
        time.alpha = min(Float(fixedAccumulator / fixedTimestep), 1)
        time.delta = Float(dt)
        run(.update)
        run(.lateUpdate)
        Profiler.scope("propagateTransforms") { propagateTransforms() }
        run(.renderPrep)
        time.frame += 1
    }

    /// Freezes game time for `seconds` of real time (hit stop: the frame of impact lingers):
    /// dt is multiplied by `scale` (0: frozen) on top of `timeScale` until then. A longer stop
    /// already running wins; the slower scale wins.
    public func hitStop(_ seconds: Double, scale: Double = 0) {
        guard allowsHitStop, seconds > 0, seconds.isFinite else { return }
        hitStopScale = hitStopRemaining > 0 ? min(hitStopScale, max(scale, 0)) : max(scale, 0)
        hitStopRemaining = max(hitStopRemaining, seconds)
    }

    /// Ends any hit stop and sets `timeScale` back to 1.
    public func resetTimeScale() {
        hitStopRemaining = 0
        timeScale = 1
    }

    /// Runs `stage`'s systems once with the current `time`. `update(dt:)` does this for
    /// every stage; call it directly for custom loops and tests.
    public func run(_ stage: SystemStage) {
        let profiling = Profiler.isEnabled
        if profiling { Profiler.begin("stage \(stage)") }
        let timer = systemTimer
        let outer = stageRun
        stageRuns &+= 1
        stageRun = stageRuns
        defer { stageRun = outer }
        // Iterate a snapshot: systems may add or remove systems.
        let list = systems[stage.rawValue]
        for level in levels(of: stage) {
            if level.count == 1 {
                let system = list[level[0]]
                if profiling { Profiler.begin(system.name) }
                if let timer {
                    let started = monotonicNanoseconds()
                    system.run(self)
                    timer.record(system.name, nanoseconds: monotonicNanoseconds() &- started)
                } else {
                    system.run(self)
                }
                if profiling { Profiler.end() }
            } else {
                runParallel(level.map { list[$0] }, timer: timer, profiling: profiling)
            }
        }
        if profiling { Profiler.end() }
    }

    /// Runs a level's systems (declared, not conflicting) at once on `jobs`, each in its own
    /// lane, then applies their deferred structural changes in registration order. The same
    /// for any thread count: one thread runs them in order through the same lanes.
    private func runParallel(_ level: [SystemEntry], timer: WorldSystemTimer?, profiling: Bool) {
        // Creating a store changes the world's store table, which every system reads: make the
        // declared ones now.
        for system in level {
            guard let access = system.access else { continue }
            for resource in access.reads.union(access.writes) {
                if let type = resource.componentType { ensureStore(type) }
            }
        }
        let lanes = level.map { SystemLane(name: $0.name, access: $0.access ?? SystemAccess()) }
        var nanoseconds = [UInt64](repeating: 0, count: level.count)
        precondition(!parallelLevel, "World.run can't run inside a parallel level")
        parallelLevel = true
        nanoseconds.withUnsafeMutableBufferPointer { times in
            jobs.parallelFor(0..<level.count, batchSize: 1, name: "parallel systems") { range in
                for i in range {
                    lanes[i].run {
                        if profiling { Profiler.begin(level[i].name) }
                        let started = timer == nil ? 0 : monotonicNanoseconds()
                        level[i].run(self)
                        if timer != nil { times[i] = monotonicNanoseconds() &- started }
                        if profiling { Profiler.end() }
                    }
                }
            }
        }
        parallelLevel = false
        for (i, lane) in lanes.enumerated() {
            timer?.record(level[i].name, nanoseconds: nanoseconds[i])
            for command in lane.deferred { command() }
        }
    }

    private func ensureStore<C: Component>(_ type: C.Type) {
        _ = store(type)
    }
}

/// Adds up the time each system took (`World.systemTimer`); a reader (the server profiler)
/// takes the totals once per tick with `take()`. Fixed steps that run more than once in a
/// frame add up.
public final class WorldSystemTimer {
    private var names: [String] = []
    private var nanoseconds: [UInt64] = []
    private var runs: [Int] = []
    private var index: [String: Int] = [:]

    public init() {}

    public func record(_ name: String, nanoseconds ns: UInt64) {
        if let i = index[name] {
            nanoseconds[i] &+= ns
            runs[i] += 1
        } else {
            index[name] = names.count
            names.append(name)
            nanoseconds.append(ns)
            runs.append(1)
        }
    }

    /// The systems that ran since the last call (name, total nanoseconds), in first-run order,
    /// and starts over.
    public func take() -> [(name: String, nanoseconds: UInt64)] {
        var out: [(name: String, nanoseconds: UInt64)] = []
        for i in names.indices where runs[i] > 0 {
            out.append((names[i], nanoseconds[i]))
            nanoseconds[i] = 0
            runs[i] = 0
        }
        return out
    }
}
