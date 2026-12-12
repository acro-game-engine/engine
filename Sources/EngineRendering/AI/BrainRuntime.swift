#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EnginePhysics
import EngineScene
import EngineGameplay

// Runs `.brain` files (Brain.swift, Roadmap 7B) on entities, inside the behavior tree system.
//
// - `BrainRunner` (saved with scenes) names the brain, the target and per-entity blackboard
//   overrides, like `BehaviorTreeRunner`. An entity with both runs its behavior tree only.
// - `BrainState` (not saved) is what the editor's Brain tab debugger and `brain.state` show: the
//   last decision's scores (each action's, or each goal's for goap, with every consideration's
//   input and score), the current action, the goal and its plan, and recent switches.
// - Each frame the system decides when the brain is due (`tickRate` times a second, or at once
//   when the current action finished) and ticks the current action's behavior tree with the
//   entity's `BehaviorTreeState`, so brains and trees share the blackboard, the movement,
//   navigation, crowd avoidance and LOD. `set` values are written when an action starts and its
//   `effects` when it succeeds.
// - utility: the highest score wins (actions on cooldown or with unmet preconditions score 0;
//   the current one gets `momentum`; a non-interruptible one runs until its tree finishes).
// - goap: goals are scored (priority × considerations) and the most wanted unmet one with a plan
//   is pursued (BrainPlanner, A* from the blackboard's facts). The plan's actions run in turn; a
//   failed step, a step whose preconditions no longer hold, a different goal winning, or
//   `replanInterval` plans again (keeping the running action if the new plan starts with it).
//
// Decisions are seeded (`BrainRunner.seed`, else the entity), so a replay decides the same way.

/// Runs a `.brain` on its entity while the world's systems run (see the notes at the top of
/// BrainRuntime.swift).
public struct BrainRunner: Component, Codable, Equatable, Sendable {
    public static let componentName = "BrainRunner"
    public static var fieldHints: [String: FieldHints] {
        ["brain": FieldHints(tooltip: "The .brain asset (asset:<id> or a path under Assets/), or a brain registered with BrainLibrary"),
         "target": FieldHints(tooltip: "What target-based leaves (chase, attack…) aim at when the blackboard has no \"target\""),
         "isRunning": FieldHints(displayName: "Running"),
         "speed": FieldHints(range: 0...50, step: 0.1, tooltip: "Walking speed in m/s (0: the brain's or its tree's)"),
         "blackboard": FieldHints(tooltip: "Starting blackboard values for this entity, over the brain's"),
         "avoidance": FieldHints(tooltip: "Steer around other agents moving at the same time (crowd avoidance)"),
         "radius": FieldHints(range: 0...10, step: 0.05, tooltip: "The agent's radius for avoidance in meters (0: the navigation's agent radius)"),
         "seed": FieldHints(tooltip: "Seeds its random choices (0: from the entity), so runs repeat")]
    }

    public var brain: String
    public var target: EntityRef
    public var isRunning: Bool
    public var speed: Float
    public var blackboard: [BehaviorBlackboardEntry]
    public var avoidance: Bool
    public var radius: Float
    /// Seeds `@random`, score noise and its trees' random waits (0: from the entity's index).
    public var seed: Int

    public init(brain: String = "", target: EntityRef = .none, isRunning: Bool = true, speed: Float = 0,
                blackboard: [BehaviorBlackboardEntry] = [], avoidance: Bool = true, radius: Float = 0, seed: Int = 0) {
        self.brain = brain
        self.target = target
        self.isRunning = isRunning
        self.speed = speed
        self.blackboard = blackboard
        self.avoidance = avoidance
        self.radius = radius
        self.seed = seed
    }

    private enum CodingKeys: String, CodingKey { case brain, target, isRunning, speed, blackboard, avoidance, radius, seed }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        brain = try c.decodeIfPresent(String.self, forKey: .brain) ?? ""
        target = try c.decodeIfPresent(EntityRef.self, forKey: .target) ?? .none
        isRunning = try c.decodeIfPresent(Bool.self, forKey: .isRunning) ?? true
        speed = try c.decodeIfPresent(Float.self, forKey: .speed) ?? 0
        blackboard = try c.decodeIfPresent([BehaviorBlackboardEntry].self, forKey: .blackboard) ?? []
        avoidance = try c.decodeIfPresent(Bool.self, forKey: .avoidance) ?? true
        radius = try c.decodeIfPresent(Float.self, forKey: .radius) ?? 0
        seed = try c.decodeIfPresent(Int.self, forKey: .seed) ?? 0
    }

    /// The behavior tree runner settings its action trees run with.
    var treeRunner: BehaviorTreeRunner {
        BehaviorTreeRunner(tree: "", target: target, isRunning: isRunning, speed: speed, blackboard: blackboard, avoidance: avoidance, radius: radius)
    }
}

/// A change of action, for the debugger's history.
public struct BrainSwitch: Codable, Equatable, Sendable {
    /// `BrainState.clock` when it happened.
    public var time: Double
    /// The new action ("" for none).
    public var action: String
    /// Why: "decided", "planned", "succeeded", "failed".
    public var reason: String

    public init(time: Double, action: String, reason: String) {
        self.time = time
        self.action = action
        self.reason = reason
    }
}

/// The live state of an entity's brain, kept by the system; not saved. The Brain tab's debugger
/// and `brain.state` show it.
public struct BrainState: Component, Sendable {
    public static let componentName = "BrainState"
    public static var isSerialized: Bool { false }
    public static var fieldHints: [String: FieldHints] {
        ["brain": FieldHints(readOnly: true), "action": FieldHints(readOnly: true), "goal": FieldHints(readOnly: true),
         "plan": FieldHints(readOnly: true), "scores": FieldHints(readOnly: true), "decisions": FieldHints(readOnly: true)]
    }

    /// The brain reference this state was made for.
    public internal(set) var brain = ""
    /// The brain's kind ("utility" or "goap").
    public internal(set) var kind = BrainKind.utility.rawValue
    /// The action running now (nil: none).
    public internal(set) var action: String?
    /// How the last action that ended ended.
    public internal(set) var lastResult: BehaviorStatus?
    /// utility: every action's score on the last decision, in file order. goap: every goal's.
    public internal(set) var scores: [BrainScore] = []
    /// goap: the goal pursued, its plan (action ids), the step running and the plan's cost.
    public internal(set) var goal: String?
    public internal(set) var plan: [String] = []
    public internal(set) var planStep = 0
    public internal(set) var planCost: Double = 0
    /// States the planner looked at for the last plan.
    public internal(set) var planExplored = 0
    /// Decisions made, and plans searched for (goap).
    public internal(set) var decisions = 0
    public internal(set) var plansMade = 0
    /// Recent action changes, oldest first (at most 16).
    public internal(set) var history: [BrainSwitch] = []
    /// Problems met (a missing tree), most recent last.
    public internal(set) var problems: [String] = []
    /// Seconds of brain time.
    public internal(set) var clock: Double = 0

    var revision = ""
    var current = -1
    var startedAt: Double = 0
    var endedAt: [Int: Double] = [:]
    var lastDecision: Double = -1
    var plannedAt: Double = -1
    var planActions: [Int] = []
    var random: UInt64 = 0
    /// The compiled tree the entity's node memory is sized for.
    var tree: ObjectIdentifier?

    public init() {}

    /// Seconds the current action has been running.
    public var actionTime: Double { action == nil ? 0 : clock - startedAt }

    /// The score of action (or goal) `id` on the last decision.
    public func score(of id: String) -> Double? { scores.first { $0.id == id }?.score }

    private enum CodingKeys: String, CodingKey { case brain, action, goal, plan, scores, decisions }

    /// Encoded for the inspector and tools only (it isn't saved); decoding gives a fresh state.
    public init(from decoder: any Decoder) throws { self.init() }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(brain, forKey: .brain)
        try c.encode(action ?? "", forKey: .action)
        try c.encode(goal ?? "", forKey: .goal)
        try c.encode(plan.enumerated().map { $0.offset == planStep ? "[\($0.element)]" : $0.element }.joined(separator: " › "), forKey: .plan)
        try c.encode(scores.map { "\($0.id) \(String(format: "%.2f", $0.score))\($0.note.isEmpty ? "" : " (\($0.note))")" }.joined(separator: "; "),
                     forKey: .scores)
        try c.encode(decisions, forKey: .decisions)
    }

    mutating func note(_ problem: String, entity: Entity) {
        guard !problems.contains(problem) else { return }
        problems.append(problem)
        if problems.count > 20 { problems.removeFirst() }
        EngineLog.warning("Brain on entity \(entity.index): \(problem)")
    }

    mutating func randomUnit() -> Double {
        random = random &* 6364136223846793005 &+ 1442695040888963407
        return Double(random >> 11) / Double(UInt64(1) << 53)
    }
}

/// Brains made in code, found by name before `.brain` assets (a runner's `brain` is the name).
@MainActor
public enum BrainLibrary {
    private static var brains: [String: (brain: Brain, revision: Int)] = [:]
    private static var nextRevision = 1

    /// Adds or replaces the brain `name`; runners using it pick up the new one.
    public static func register(_ brain: Brain, as name: String) {
        brains[name] = (brain, nextRevision)
        nextRevision += 1
    }

    public static func unregister(_ name: String) { brains[name] = nil }
    public static func brain(named name: String) -> (brain: Brain, revision: Int)? { brains[name] }
}

// MARK: Driver

/// Decides and ticks brains for one behavior tree system.
@MainActor
final class BrainDriver {
    typealias TreeLookup = (String) -> (key: String, revision: Int, compiled: CompiledBehaviorTree)?

    /// A brain with its actions' trees compiled.
    final class Prepared {
        let revision: String
        let brain: Brain
        let kind: BrainKind
        let trees: [CompiledBehaviorTree?]
        /// Each action's problem compiling (nil: fine or instant).
        let problems: [String?]
        /// The tree an entity holds while no action runs (it carries the brain's blackboard).
        let idle: CompiledBehaviorTree

        init(revision: String, brain: Brain, trees: [CompiledBehaviorTree?], problems: [String?]) {
            self.revision = revision
            self.brain = brain
            kind = brain.brainKind ?? .utility
            self.trees = trees
            self.problems = problems
            idle = CompiledBehaviorTree(BehaviorTree(blackboard: brain.blackboard, speed: brain.speed, turnSpeed: brain.turnSpeed))
        }
    }

    let assets: () -> AssetDatabase?
    let trees: TreeLookup
    private var cache: [String: Prepared] = [:]
    private var missing = Set<String>()

    init(assets: @escaping () -> AssetDatabase?, trees: @escaping TreeLookup) {
        self.assets = assets
        self.trees = trees
    }

    /// The brain a runner names, compiled (re-read when it or a tree it names changes).
    func prepared(_ reference: String) -> Prepared? {
        let found: (key: String, revision: Int, brain: () -> Brain?)?
        if let code = BrainLibrary.brain(named: reference) {
            found = ("library:" + reference, code.revision, { code.brain })
        } else if let assets = assets(), let asset = assets.brainRevision(reference) {
            found = (asset.id.description, asset.revision, { assets.brainContents(of: asset.id) })
        } else {
            found = nil
        }
        guard let found else {
            cache[reference] = nil
            if missing.insert(reference).inserted { EngineLog.warning("BrainRunner: no brain '\(reference)'") }
            return nil
        }
        // The revision covers the trees the actions name, so editing one recompiles.
        var signature = "\(found.key)#\(found.revision)"
        if let hit = cache[reference] {
            for ref in hit.brain.treeReferences { signature += "|" + (trees(ref).map { "\($0.key)#\($0.revision)" } ?? "-") }
            if hit.revision == signature { return hit }
        }
        guard let brain = found.brain() else { return nil }
        signature = "\(found.key)#\(found.revision)"
        for ref in brain.treeReferences { signature += "|" + (trees(ref).map { "\($0.key)#\($0.revision)" } ?? "-") }
        var compiled: [CompiledBehaviorTree?] = []
        var problems: [String?] = []
        for action in brain.actions {
            if var inline = action.inlineTree {
                inline.speed = brain.speed
                inline.turnSpeed = brain.turnSpeed
                compiled.append(CompiledBehaviorTree(inline))
                problems.append(nil)
            } else if !action.tree.isEmpty {
                guard let file = trees(action.tree)?.compiled.tree else {
                    compiled.append(nil)
                    problems.append("action '\(action.id)': no behavior tree '\(action.tree)'")
                    continue
                }
                if !action.node.isEmpty {
                    guard file.index(of: action.node) != nil else {
                        compiled.append(nil)
                        problems.append("action '\(action.id)': no node '\(action.node)' in \(action.tree)")
                        continue
                    }
                    var sub = file
                    sub.root = action.node
                    compiled.append(CompiledBehaviorTree(sub))
                } else {
                    compiled.append(CompiledBehaviorTree(file))
                }
                problems.append(nil)
            } else {
                compiled.append(nil)
                problems.append(nil)
            }
        }
        let entry = Prepared(revision: signature, brain: brain, trees: compiled, problems: problems)
        cache[reference] = entry
        return entry
    }

    /// Runs `entity`'s brain for one frame: decides when due and ticks the current action's
    /// tree. Returns the ticker (its steering is the frame's movement) and the turn speed, or nil
    /// when it isn't running.
    func step(world: World, entity: Entity, runner: BrainRunner, frameDt: Float, rateCap: Double?, physics: PhysicsWorld?,
              names: @escaping () -> [String: Entity]) -> (ticker: BehaviorTicker, turnSpeed: Float)? {
        guard runner.isRunning, let prepared = prepared(runner.brain) else { return nil }
        let brain = prepared.brain
        var mind = world.get(BrainState.self, for: entity) ?? BrainState()
        let existing = world.get(BehaviorTreeState.self, for: entity)
        var state = existing ?? BehaviorTreeState()
        let treeRunner = runner.treeRunner
        let seed = runner.seed != 0 ? UInt64(bitPattern: Int64(runner.seed)) : UInt64(entity.index) &+ 1
        let origin = { let c = world.worldMatrix(of: entity).c3; return Vec3(c.x, c.y, c.z) }()
        if mind.revision != prepared.revision || mind.brain != runner.brain {
            let fresh = mind.brain != runner.brain || existing == nil
            let history = fresh ? [] : mind.history
            mind = BrainState()
            mind.brain = runner.brain
            mind.kind = prepared.kind.rawValue
            mind.revision = prepared.revision
            mind.history = history
            mind.random = (seed &+ 0x5851F42D4C957F2D) &* 0x9E3779B97F4A7C15
            state = World.prepare(state, prepared.idle, runner: treeRunner, seed: seed, origin: origin, fresh: fresh || state.tree != "brain:" + runner.brain)
            state.tree = "brain:" + runner.brain
            state.revision = -1
            mind.tree = ObjectIdentifier(prepared.idle)
            for problem in prepared.problems { if let problem { mind.note(problem, entity: entity) } }
        }
        state.clock += Double(frameDt)
        state.events = []
        mind.clock = state.clock

        // The ticker for `compiled`, with node memory sized for it when the action changed.
        func makeTicker(for compiled: CompiledBehaviorTree, _ state: BehaviorTreeState) -> BehaviorTicker {
            var state = state
            if mind.tree != ObjectIdentifier(compiled) {
                state = World.prepare(state, compiled, runner: treeRunner, seed: seed, origin: origin, fresh: false)
                mind.tree = ObjectIdentifier(compiled)
            }
            return BehaviorTicker(world: world, entity: entity, compiled: compiled, runner: treeRunner, state: state, physics: physics, names: names)
        }
        func currentTree() -> CompiledBehaviorTree { mind.current >= 0 ? prepared.trees[mind.current] ?? prepared.idle : prepared.idle }
        var ticker = makeTicker(for: currentTree(), state)
        // Decide when due (`tickRate`, capped by LOD).
        var rate = brain.tickRate
        if let rateCap, rateCap > 0 { rate = rate > 0 ? min(rate, rateCap) : rateCap }
        if mind.lastDecision < 0 || rate <= 0 || mind.clock - mind.lastDecision >= 1 / rate - 1e-9 {
            decide(prepared, &mind, ticker: ticker, world: world, entity: entity)
        }
        let tree = currentTree()
        if tree !== ticker.compiled { ticker = makeTicker(for: tree, ticker.state) }
        // Tick the current action; when it ends, decide again at once (the next one starts next frame).
        if mind.current >= 0 {
            var ended: BehaviorStatus?
            if prepared.trees[mind.current] != nil {
                ticker.dt = Double(frameDt)
                ticker.state.lastTick = ticker.state.clock
                if let status = ticker.tickRoot(), status != .running {
                    if let root = tree.root { ticker.halt(root) }
                    ended = status
                }
            } else {
                // Instant: nothing to run (or its tree is missing, which fails it).
                ended = prepared.problems[mind.current] == nil ? .success : .failure
            }
            if let ended {
                finish(prepared, &mind, ticker: ticker, status: ended)
                decide(prepared, &mind, ticker: ticker, world: world, entity: entity)
            }
        } else {
            ticker.state.steering = nil
        }
        world.add(mind, to: entity)
        return (ticker, Float(tree.tree.turnSpeed))
    }

    // MARK: Deciding

    /// The value of a consideration's input for action `index` (-1: a goal).
    private func input(_ c: BrainConsideration, index: Int, mind: inout BrainState, ticker: BehaviorTicker, world: World, entity: Entity) -> Double {
        if let builtin = BrainInput(rawValue: c.input) {
            switch builtin {
            case .awareness: return Double(world.get(PerceptionState.self, for: entity)?.awareness ?? 0)
            case .distance:
                guard let target = ticker.target(c.target.isEmpty ? "target" : c.target) else { return .infinity }
                let here = ticker.position
                return Double(length(Vec3(target.position.x - here.x, 0, target.position.z - here.z)))
            case .health: return Double(world.get(Health.self, for: entity)?.fraction ?? 1)
            case .random: return mind.randomUnit()
            case .running: return index >= 0 && index == mind.current ? mind.clock - mind.startedAt : 0
            case .idle: return index >= 0 ? mind.endedAt[index].map { mind.clock - $0 } ?? 1e6 : 0
            case .current: return index >= 0 && index == mind.current ? 1 : 0
            }
        }
        switch ticker.state.blackboard[c.input] {
        case nil: return 0
        case .number(let d)?: return d
        case .bool(let b)?: return b ? 1 : 0
        case .text(let s)?: return Double(s) ?? 1
        case .entity(let e)?: return world.isAlive(e) ? 1 : 0
        case .vector?, .points?: return 1
        }
    }

    private func score(_ considerations: [BrainConsideration], weight: Double, index: Int, mind: inout BrainState, ticker: BehaviorTicker,
                       world: World, entity: Entity) -> (Double, [BrainConsiderationScore]) {
        var parts: [BrainConsiderationScore] = []
        parts.reserveCapacity(considerations.count)
        for c in considerations {
            let value = input(c, index: index, mind: &mind, ticker: ticker, world: world, entity: entity)
            parts.append(BrainConsiderationScore(name: c.title, value: value, score: c.score(value)))
        }
        return (Brain.combine(weight: weight, scores: parts.map(\.score)), parts)
    }

    private func facts(_ ticker: BehaviorTicker) -> [String: JSONValue] {
        var facts: [String: JSONValue] = [:]
        for (key, value) in ticker.state.blackboard { facts[key] = value.json }
        return facts
    }

    private func onCooldown(_ action: BrainAction, _ i: Int, _ mind: BrainState) -> Bool {
        action.cooldown > 0 && (mind.endedAt[i].map { mind.clock - $0 < action.cooldown } ?? false)
    }

    func decide(_ prepared: Prepared, _ mind: inout BrainState, ticker: BehaviorTicker, world: World, entity: Entity) {
        let brain = prepared.brain
        mind.decisions += 1
        mind.lastDecision = mind.clock
        let locked = mind.current >= 0 && !brain.actions[mind.current].interruptible
        switch prepared.kind {
        case .utility:
            var scores: [BrainScore] = []
            scores.reserveCapacity(brain.actions.count)
            var facts: [String: JSONValue]?
            var best = -1
            var bestScore = 0.0
            for (i, action) in brain.actions.enumerated() {
                if onCooldown(action, i, mind) && i != mind.current {
                    scores.append(BrainScore(id: action.id, score: 0, note: "cooldown"))
                    continue
                }
                if !action.preconditions.isEmpty {
                    if facts == nil { facts = self.facts(ticker) }
                    if !BrainFacts.satisfied(action.preconditions, in: facts!) {
                        scores.append(BrainScore(id: action.id, score: 0, note: "preconditions"))
                        continue
                    }
                }
                var (value, parts) = score(action.considerations, weight: action.weight, index: i, mind: &mind, ticker: ticker, world: world, entity: entity)
                if i == mind.current { value *= 1 + max(brain.momentum, 0) }
                if brain.randomness > 0, value > 0 { value += brain.randomness * mind.randomUnit() }
                scores.append(BrainScore(id: action.id, score: value, considerations: parts))
                if value > bestScore { best = i; bestScore = value }
            }
            mind.scores = scores
            if locked { return }
            if best != mind.current { switchTo(best, prepared, &mind, ticker: ticker, reason: "decided") }
        case .goap:
            var scored: [(index: Int, score: Double)] = []
            var scores: [BrainScore] = []
            for (g, goal) in brain.goals.enumerated() {
                let (value, parts) = score(goal.considerations, weight: goal.priority, index: -1, mind: &mind, ticker: ticker, world: world, entity: entity)
                scores.append(BrainScore(id: goal.id, score: value, considerations: parts))
                if value > 0 { scored.append((g, value)) }
            }
            scored.sort { $0.score != $1.score ? $0.score > $1.score : $0.index < $1.index }
            var facts = self.facts(ticker)
            let replanDue = brain.replanInterval > 0 && mind.plannedAt >= 0 && mind.clock - mind.plannedAt >= brain.replanInterval
            var chosen = false
            for (g, _) in scored {
                let goal = brain.goals[g]
                let inProgress = mind.goal == goal.id && mind.planStep < mind.planActions.count
                if !goal.loop || !inProgress, BrainFacts.satisfied(goal.conditions, in: facts) {
                    guard goal.loop, !goal.conditions.isEmpty else {
                        if let k = scores.firstIndex(where: { $0.id == goal.id }) { scores[k].note = "met" }
                        continue
                    }
                    // A standing goal: forget it was met, and go again.
                    for key in goal.conditions.keys {
                        ticker.state.blackboard[key] = nil
                        facts[key] = nil
                    }
                }
                if inProgress, !replanDue || locked {
                    let next = mind.planActions[mind.planStep]
                    if mind.current == next { chosen = true; break }
                    if mind.current < 0 || locked == false,
                       BrainFacts.satisfied(brain.actions[next].preconditions, in: facts), !onCooldown(brain.actions[next], next, mind) {
                        if !locked { switchTo(next, prepared, &mind, ticker: ticker, reason: "planned") }
                        chosen = true
                        break
                    }
                }
                mind.plansMade += 1
                let current = mind.current
                guard let plan = BrainPlanner.plan(from: facts, goal: goal.conditions, actions: brain.actions, maxLength: brain.maxPlanLength,
                                                   maxNodes: brain.maxPlanNodes, usable: { [mind] i in i == current || !self.onCooldown(brain.actions[i], i, mind) })
                else {
                    if let k = scores.firstIndex(where: { $0.id == goal.id }) { scores[k].note = "no plan" }
                    continue
                }
                mind.goal = goal.id
                mind.planActions = plan.actions
                mind.plan = plan.actions.map { brain.actions[$0].id }
                mind.planStep = 0
                mind.planCost = plan.cost
                mind.planExplored = plan.explored
                mind.plannedAt = mind.clock
                chosen = true
                if locked { break }
                let first = plan.actions.first ?? -1
                if first != mind.current { switchTo(first, prepared, &mind, ticker: ticker, reason: "planned") }
                break
            }
            mind.scores = scores
            if !chosen {
                mind.goal = nil
                mind.plan = []
                mind.planActions = []
                mind.planStep = 0
                if !locked, mind.current >= 0 { switchTo(-1, prepared, &mind, ticker: ticker, reason: "decided") }
            }
        }
    }

    /// Stops the current action (its tree is halted) and starts `next` (-1: none).
    private func switchTo(_ next: Int, _ prepared: Prepared, _ mind: inout BrainState, ticker: BehaviorTicker, reason: String) {
        if mind.current >= 0 {
            mind.endedAt[mind.current] = mind.clock
            if let root = ticker.compiled.root, ticker.compiled === prepared.trees[mind.current] { ticker.halt(root) }
        }
        mind.current = next
        mind.startedAt = mind.clock
        mind.action = next >= 0 ? prepared.brain.actions[next].id : nil
        ticker.state.steering = nil
        if next >= 0 {
            for (key, value) in prepared.brain.actions[next].set { ticker.state.blackboard[key] = BehaviorValue(json: value) }
        }
        record(&mind, BrainSwitch(time: mind.clock, action: mind.action ?? "", reason: reason))
    }

    /// The current action ended with `status`: its effects apply on success, and the brain
    /// decides again on its next frame.
    private func finish(_ prepared: Prepared, _ mind: inout BrainState, ticker: BehaviorTicker, status: BehaviorStatus) {
        let i = mind.current
        guard i >= 0 else { return }
        let action = prepared.brain.actions[i]
        if status == .success {
            for (key, value) in action.effects { ticker.state.blackboard[key] = BehaviorValue(json: value) }
            if prepared.kind == .goap, mind.planStep < mind.planActions.count, mind.planActions[mind.planStep] == i { mind.planStep += 1 }
        } else if prepared.kind == .goap {
            mind.planActions = []
            mind.plan = []
            mind.planStep = 0
        }
        mind.endedAt[i] = mind.clock
        mind.lastResult = status
        mind.current = -1
        mind.action = nil
        ticker.state.steering = nil
        record(&mind, BrainSwitch(time: mind.clock, action: action.id, reason: status == .success ? "succeeded" : "failed"))
    }

    private func record(_ mind: inout BrainState, _ change: BrainSwitch) {
        mind.history.append(change)
        if mind.history.count > 16 { mind.history.removeFirst(mind.history.count - 16) }
    }
}

extension World {
    /// `entity`'s brain state (nil: it runs no brain, or it hasn't run yet).
    public func brainState(of entity: Entity) -> BrainState? { get(BrainState.self, for: entity) }
}
