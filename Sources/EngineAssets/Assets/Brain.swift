#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// NPC brains (Roadmap 7B): the contents of a `.brain` file (JSON, every key optional), an
// alternative to a behavior tree at the top of an NPC's AI. Two kinds:
//
// - **utility**: every action is scored from its considerations (an input, a blackboard value or
//   a built-in like `@awareness`, normalized between `min` and `max` and shaped by a response
//   curve) times its `weight`; the best one runs. The running action gets `momentum` on top so
//   close scores don't flip back and forth.
// - **goap**: the most wanted goal (its `priority` times its considerations) that isn't met yet is
//   planned for: A* over the actions' `preconditions` and `effects` (facts, blackboard values)
//   from the NPC's blackboard, cheapest plan by `cost`. The plan's actions run in turn; a failed
//   step or a changed goal plans again.
//
// ```json
// {
//   "kind": "utility",
//   "tickRate": 4, "momentum": 0.15,
//   "actions": [
//     {"id": "patrol", "weight": 0.2, "nodes": [{"id": "p", "type": "patrol", "points": [[-6, 0, 0], [6, 0, 0]], "relative": true}]},
//     {"id": "attack", "considerations": [
//        {"input": "seesTarget", "curve": "step"},
//        {"input": "@distance", "target": "perceivedTarget", "min": 0, "max": 20, "curve": "linear", "invert": true}],
//      "tree": "AI/Fight.behavior", "node": "melee"}
//   ]
// }
// ```
//
// An action runs a behavior tree: a `.behavior` file (`tree`), the subtree under one of its
// nodes (`node`), or nodes written inline (`nodes`, the first is the root unless `node` names
// one), so brains reuse the trees' movement, navigation and leaves. One with none of them is
// instant (it succeeds at once). `set` writes blackboard values when it starts; `effects` are
// written when it succeeds (goap plans read them). Problems come back from `Brain.validate`.

/// How a brain picks what to do.
public enum BrainKind: String, Codable, CaseIterable, Sendable {
    /// Scored actions: the best score runs.
    case utility
    /// Goal-oriented action planning: a plan of actions toward the most wanted goal.
    case goap
}

/// The shape of a consideration's response curve (x and y in 0…1).
public enum ResponseCurveType: String, Codable, CaseIterable, Sendable {
    /// y = slope (x − shift) + offset.
    case linear
    /// y = slope (x − shift)^exponent + offset.
    case polynomial
    /// An S: y = 1 / (1 + e^(−10 slope (x − 0.5 − shift))) + offset.
    case logistic
    /// The S on its side (steep at both ends): the logistic's inverse.
    case logit
    /// y = 1 at or above `threshold`, else 0 (plus offset).
    case step
    /// Straight lines through `points` [[x, y], …].
    case points

    /// One line on the shape.
    public var doc: String {
        switch self {
        case .linear: "y = slope·(x − shift) + offset"
        case .polynomial: "y = slope·(x − shift)^exponent + offset"
        case .logistic: "S-curve centered at 0.5 + shift, steepness 10·slope"
        case .logit: "inverse S: steep near 0 and 1, flat around 0.5 + shift"
        case .step: "1 at or above threshold, else 0"
        case .points: "piecewise linear through points [[x, y], …]"
        }
    }
}

/// Inputs every brain has besides blackboard keys (named with a leading `@`).
public enum BrainInput: String, CaseIterable, Sendable {
    /// The NPC's highest perception awareness (0…1).
    case awareness = "@awareness"
    /// Meters to the consideration's `target` (a blackboard key holding an entity, entity name or vector; default "target").
    case distance = "@distance"
    /// The NPC's health fraction (`Health`; 1 without one).
    case health = "@health"
    /// A seeded random number per decision.
    case random = "@random"
    /// Seconds this action has been running (0 when it isn't the current one).
    case running = "@running"
    /// Seconds since this action last ended (large if it never ran).
    case idle = "@idle"
    /// 1 when this action is the current one, else 0.
    case current = "@current"

    public var doc: String {
        switch self {
        case .awareness: "the NPC's highest perception awareness, 0…1"
        case .distance: "meters to `target` (blackboard key: entity, name or vector; default \"target\")"
        case .health: "its Health fraction (1 without Health)"
        case .random: "a seeded random number per decision"
        case .running: "seconds this action has been running"
        case .idle: "seconds since this action last ended (1e6 if never)"
        case .current: "1 while this action is the current one"
        }
    }
}

/// One factor of an action's (or goal's) score: an input normalized to 0…1 by `min` / `max`,
/// through a response curve.
public struct BrainConsideration: Codable, Equatable, Sendable {
    /// A label for the debugger ("" shows the input).
    public var name: String
    /// A blackboard key, or a built-in (`BrainInput`, "@awareness", "@distance", …).
    public var input: String
    /// The input value that maps to 0, and the one that maps to 1.
    public var min: Double
    public var max: Double
    /// A `ResponseCurveType` raw value (kept as written so an unknown one is reported, not lost).
    public var curve: String
    public var slope: Double
    public var exponent: Double
    public var shift: Double
    public var offset: Double
    /// For `step`.
    public var threshold: Double
    /// For `points`: [[x, y], …] in 0…1.
    public var points: [[Double]]
    /// Use 1 − y.
    public var invert: Bool
    /// For `@distance`: the blackboard key holding what to measure to.
    public var target: String

    public init(name: String = "", input: String = "", min: Double = 0, max: Double = 1, curve: ResponseCurveType = .linear,
                slope: Double = 1, exponent: Double = 2, shift: Double = 0, offset: Double = 0, threshold: Double = 0.5,
                points: [[Double]] = [], invert: Bool = false, target: String = "") {
        self.name = name
        self.input = input
        self.min = min
        self.max = max
        self.curve = curve.rawValue
        self.slope = slope
        self.exponent = exponent
        self.shift = shift
        self.offset = offset
        self.threshold = threshold
        self.points = points
        self.invert = invert
        self.target = target
    }

    public var curveType: ResponseCurveType? { ResponseCurveType(rawValue: curve) }
    /// The label shown in the debugger.
    public var title: String { name.isEmpty ? input : name }

    private enum CodingKeys: String, CodingKey { case name, input, min, max, curve, slope, exponent, shift, offset, threshold, points, invert, target }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? ""
        input = try c.decodeIfPresent(String.self, forKey: .input) ?? ""
        min = try c.decodeIfPresent(Double.self, forKey: .min) ?? 0
        max = try c.decodeIfPresent(Double.self, forKey: .max) ?? 1
        curve = try c.decodeIfPresent(String.self, forKey: .curve) ?? ResponseCurveType.linear.rawValue
        slope = try c.decodeIfPresent(Double.self, forKey: .slope) ?? 1
        exponent = try c.decodeIfPresent(Double.self, forKey: .exponent) ?? 2
        shift = try c.decodeIfPresent(Double.self, forKey: .shift) ?? 0
        offset = try c.decodeIfPresent(Double.self, forKey: .offset) ?? 0
        threshold = try c.decodeIfPresent(Double.self, forKey: .threshold) ?? 0.5
        points = try c.decodeIfPresent([[Double]].self, forKey: .points) ?? []
        invert = try c.decodeIfPresent(Bool.self, forKey: .invert) ?? false
        target = try c.decodeIfPresent(String.self, forKey: .target) ?? ""
    }

    /// Only the keys that differ from the defaults, so files stay short.
    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        if !name.isEmpty { try c.encode(name, forKey: .name) }
        try c.encode(input, forKey: .input)
        if min != 0 { try c.encode(min, forKey: .min) }
        if max != 1 { try c.encode(max, forKey: .max) }
        try c.encode(curve, forKey: .curve)
        if slope != 1 { try c.encode(slope, forKey: .slope) }
        if exponent != 2 { try c.encode(exponent, forKey: .exponent) }
        if shift != 0 { try c.encode(shift, forKey: .shift) }
        if offset != 0 { try c.encode(offset, forKey: .offset) }
        if threshold != 0.5 { try c.encode(threshold, forKey: .threshold) }
        if !points.isEmpty { try c.encode(points, forKey: .points) }
        if invert { try c.encode(invert, forKey: .invert) }
        if !target.isEmpty { try c.encode(target, forKey: .target) }
    }

    /// `value` mapped to 0…1 by `min` / `max` (clamped).
    public func normalized(_ value: Double) -> Double {
        guard max != min, value.isFinite else { return value >= max ? 1 : 0 }
        return Swift.min(Swift.max((value - min) / (max - min), 0), 1)
    }

    /// The curve at `x` (0…1), clamped to 0…1 (NaN gives 0).
    public func response(_ x: Double) -> Double {
        let x = Swift.min(Swift.max(x, 0), 1)
        var y: Double
        switch curveType ?? .linear {
        case .linear: y = slope * (x - shift) + offset
        case .polynomial:
            let d = x - shift
            y = slope * (d < 0 ? -Foundation.pow(-d, exponent) : Foundation.pow(d, exponent)) + offset
        case .logistic: y = 1 / (1 + Foundation.exp(-10 * slope * (x - 0.5 - shift))) + offset
        case .logit:
            let p = Swift.min(Swift.max(x - shift, 1e-4), 1 - 1e-4)
            y = 0.5 + Foundation.log(p / (1 - p)) / (10 * (slope == 0 ? 1 : slope)) + offset
        case .step: y = (x >= threshold ? 1 : 0) + offset
        case .points:
            let sorted = points.filter { $0.count >= 2 }.sorted { $0[0] < $1[0] }
            if sorted.isEmpty { y = x }
            else if x <= sorted[0][0] { y = sorted[0][1] }
            else if x >= sorted[sorted.count - 1][0] { y = sorted[sorted.count - 1][1] }
            else {
                y = sorted[0][1]
                for k in 1..<sorted.count where x <= sorted[k][0] {
                    let a = sorted[k - 1], b = sorted[k]
                    let t = b[0] > a[0] ? (x - a[0]) / (b[0] - a[0]) : 1
                    y = a[1] + (b[1] - a[1]) * t
                    break
                }
            }
        }
        if invert { y = 1 - y }
        guard y.isFinite else { return 0 }
        return Swift.min(Swift.max(y, 0), 1)
    }

    /// `response(normalized(value))`.
    public func score(_ value: Double) -> Double { response(normalized(value)) }
}

/// One thing a brain can do.
public struct BrainAction: Codable, Equatable, Sendable {
    public var id: String
    /// A label for the editor ("" shows the id).
    public var name: String
    /// Multiplies the considerations' product (utility); also its score with no considerations.
    public var weight: Double
    public var considerations: [BrainConsideration]
    /// A `.behavior` file (`asset:<id>` or a path under Assets/) or a tree in `BehaviorTreeLibrary`.
    public var tree: String
    /// Run only the subtree under this node of `tree` (or of `nodes`).
    public var node: String
    /// Behavior tree nodes written here instead of a file (the first is the root unless `node` names one).
    public var nodes: [BehaviorNode]
    /// Blackboard values written when the action starts (null removes a key).
    public var set: [String: JSONValue]
    /// goap: what it costs in a plan (more than 0).
    public var cost: Double
    /// Facts (blackboard values) that must hold for it to run (goap plans; utility: a score of 0 otherwise).
    public var preconditions: [String: JSONValue]
    /// Facts it makes true; written to the blackboard when it succeeds.
    public var effects: [String: JSONValue]
    /// Another action may take over while it runs (off: it runs until its tree finishes).
    public var interruptible: Bool
    /// Seconds after it ends before it can be picked again.
    public var cooldown: Double

    public init(id: String = "", name: String = "", weight: Double = 1, considerations: [BrainConsideration] = [], tree: String = "",
                node: String = "", nodes: [BehaviorNode] = [], set: [String: JSONValue] = [:], cost: Double = 1,
                preconditions: [String: JSONValue] = [:], effects: [String: JSONValue] = [:], interruptible: Bool = true, cooldown: Double = 0) {
        self.id = id
        self.name = name
        self.weight = weight
        self.considerations = considerations
        self.tree = tree
        self.node = node
        self.nodes = nodes
        self.set = set
        self.cost = cost
        self.preconditions = preconditions
        self.effects = effects
        self.interruptible = interruptible
        self.cooldown = cooldown
    }

    /// The label shown in the editor.
    public var title: String { name.isEmpty ? id : name }
    /// Whether it runs a tree (else it is instant).
    public var runsTree: Bool { !tree.isEmpty || !nodes.isEmpty }

    /// The inline tree `nodes` make (rooted at `node`, else the first node), if any.
    public var inlineTree: BehaviorTree? {
        guard !nodes.isEmpty else { return nil }
        return BehaviorTree(root: node.isEmpty ? nodes[0].id : node, nodes: nodes)
    }

    private enum CodingKeys: String, CodingKey {
        case id, name, weight, considerations, tree, node, nodes, set, cost, preconditions, effects, interruptible, cooldown
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decodeIfPresent(String.self, forKey: .id) ?? ""
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? ""
        weight = try c.decodeIfPresent(Double.self, forKey: .weight) ?? 1
        considerations = try c.decodeIfPresent([BrainConsideration].self, forKey: .considerations) ?? []
        tree = try c.decodeIfPresent(String.self, forKey: .tree) ?? ""
        node = try c.decodeIfPresent(String.self, forKey: .node) ?? ""
        nodes = try c.decodeIfPresent([BehaviorNode].self, forKey: .nodes) ?? []
        set = try c.decodeIfPresent([String: JSONValue].self, forKey: .set) ?? [:]
        cost = try c.decodeIfPresent(Double.self, forKey: .cost) ?? 1
        preconditions = try c.decodeIfPresent([String: JSONValue].self, forKey: .preconditions) ?? [:]
        effects = try c.decodeIfPresent([String: JSONValue].self, forKey: .effects) ?? [:]
        interruptible = try c.decodeIfPresent(Bool.self, forKey: .interruptible) ?? true
        cooldown = try c.decodeIfPresent(Double.self, forKey: .cooldown) ?? 0
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        if !name.isEmpty { try c.encode(name, forKey: .name) }
        if weight != 1 { try c.encode(weight, forKey: .weight) }
        if !considerations.isEmpty { try c.encode(considerations, forKey: .considerations) }
        if !tree.isEmpty { try c.encode(tree, forKey: .tree) }
        if !node.isEmpty { try c.encode(node, forKey: .node) }
        if !nodes.isEmpty { try c.encode(nodes, forKey: .nodes) }
        if !set.isEmpty { try c.encode(set, forKey: .set) }
        if cost != 1 { try c.encode(cost, forKey: .cost) }
        if !preconditions.isEmpty { try c.encode(preconditions, forKey: .preconditions) }
        if !effects.isEmpty { try c.encode(effects, forKey: .effects) }
        if !interruptible { try c.encode(interruptible, forKey: .interruptible) }
        if cooldown != 0 { try c.encode(cooldown, forKey: .cooldown) }
    }
}

/// Something a goap brain wants: facts to make true.
public struct BrainGoal: Codable, Equatable, Sendable {
    public var id: String
    public var name: String
    /// How much it is wanted (times its considerations' product). The most wanted unmet goal with a plan is pursued.
    public var priority: Double
    public var considerations: [BrainConsideration]
    /// Facts (blackboard values) that mean it is met.
    public var conditions: [String: JSONValue]
    /// A standing goal (patrol, guard): when it is met and nothing more wanted is pending, its
    /// condition keys are cleared from the blackboard so it is planned for again.
    public var loop: Bool

    public init(id: String = "", name: String = "", priority: Double = 1, considerations: [BrainConsideration] = [],
                conditions: [String: JSONValue] = [:], loop: Bool = false) {
        self.id = id
        self.name = name
        self.priority = priority
        self.considerations = considerations
        self.conditions = conditions
        self.loop = loop
    }

    public var title: String { name.isEmpty ? id : name }

    private enum CodingKeys: String, CodingKey { case id, name, priority, considerations, conditions, loop }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = try c.decodeIfPresent(String.self, forKey: .id) ?? ""
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? ""
        priority = try c.decodeIfPresent(Double.self, forKey: .priority) ?? 1
        considerations = try c.decodeIfPresent([BrainConsideration].self, forKey: .considerations) ?? []
        conditions = try c.decodeIfPresent([String: JSONValue].self, forKey: .conditions) ?? [:]
        loop = try c.decodeIfPresent(Bool.self, forKey: .loop) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        if !name.isEmpty { try c.encode(name, forKey: .name) }
        if priority != 1 { try c.encode(priority, forKey: .priority) }
        if !considerations.isEmpty { try c.encode(considerations, forKey: .considerations) }
        try c.encode(conditions, forKey: .conditions)
        if loop { try c.encode(loop, forKey: .loop) }
    }
}

/// The contents of a `.brain` file.
public struct Brain: Codable, Equatable, Sendable {
    /// A `BrainKind` raw value ("utility" or "goap"; kept as written).
    public var kind: String
    public var actions: [BrainAction]
    /// goap only.
    public var goals: [BrainGoal]
    /// Starting blackboard values (as in a `.behavior` file), written for keys the NPC doesn't have yet.
    public var blackboard: [String: JSONValue]
    /// Decisions per second (0: every frame). A finished action decides again at once.
    public var tickRate: Double
    /// utility: the current action's score is multiplied by 1 + momentum.
    public var momentum: Double
    /// utility: up to this much seeded noise added to each score (0: none), to vary similar NPCs.
    public var randomness: Double
    /// Walking speed and turn speed for inline action trees.
    public var speed: Double
    public var turnSpeed: Double
    /// goap: the longest plan and the most states the planner looks at.
    public var maxPlanLength: Int
    public var maxPlanNodes: Int
    /// goap: seconds between replans while a plan runs (0: only when a step fails or the goal changes).
    public var replanInterval: Double

    public init(kind: BrainKind = .utility, actions: [BrainAction] = [], goals: [BrainGoal] = [], blackboard: [String: JSONValue] = [:],
                tickRate: Double = 4, momentum: Double = 0.15, randomness: Double = 0, speed: Double = 3, turnSpeed: Double = 10,
                maxPlanLength: Int = 8, maxPlanNodes: Int = 2000, replanInterval: Double = 1) {
        self.kind = kind.rawValue
        self.actions = actions
        self.goals = goals
        self.blackboard = blackboard
        self.tickRate = tickRate
        self.momentum = momentum
        self.randomness = randomness
        self.speed = speed
        self.turnSpeed = turnSpeed
        self.maxPlanLength = maxPlanLength
        self.maxPlanNodes = maxPlanNodes
        self.replanInterval = replanInterval
    }

    public var brainKind: BrainKind? { BrainKind(rawValue: kind) }

    private enum CodingKeys: String, CodingKey {
        case kind, actions, goals, blackboard, tickRate, momentum, randomness, speed, turnSpeed, maxPlanLength, maxPlanNodes, replanInterval
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = Brain()
        kind = try c.decodeIfPresent(String.self, forKey: .kind) ?? d.kind
        actions = try c.decodeIfPresent([BrainAction].self, forKey: .actions) ?? []
        goals = try c.decodeIfPresent([BrainGoal].self, forKey: .goals) ?? []
        blackboard = try c.decodeIfPresent([String: JSONValue].self, forKey: .blackboard) ?? [:]
        tickRate = try c.decodeIfPresent(Double.self, forKey: .tickRate) ?? d.tickRate
        momentum = try c.decodeIfPresent(Double.self, forKey: .momentum) ?? d.momentum
        randomness = try c.decodeIfPresent(Double.self, forKey: .randomness) ?? d.randomness
        speed = try c.decodeIfPresent(Double.self, forKey: .speed) ?? d.speed
        turnSpeed = try c.decodeIfPresent(Double.self, forKey: .turnSpeed) ?? d.turnSpeed
        maxPlanLength = try c.decodeIfPresent(Int.self, forKey: .maxPlanLength) ?? d.maxPlanLength
        maxPlanNodes = try c.decodeIfPresent(Int.self, forKey: .maxPlanNodes) ?? d.maxPlanNodes
        replanInterval = try c.decodeIfPresent(Double.self, forKey: .replanInterval) ?? d.replanInterval
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    public func action(_ id: String) -> BrainAction? { actions.first { $0.id == id } }
    public func goal(_ id: String) -> BrainGoal? { goals.first { $0.id == id } }

    /// An action or goal id not used yet, from `base`.
    public func uniqueID(_ base: String) -> String {
        let base = base.isEmpty ? "action" : base
        let ids = Set(actions.map(\.id) + goals.map(\.id))
        guard ids.contains(base) else { return base }
        var n = 2
        while ids.contains("\(base)\(n)") { n += 1 }
        return "\(base)\(n)"
    }

    /// Every `.behavior` reference its actions name (for cooking and validation).
    public var treeReferences: [String] { Array(Set(actions.map(\.tree).filter { !$0.isEmpty })).sorted() }
}

// MARK: Scoring

/// How a consideration scored on one decision (the debugger shows these).
public struct BrainConsiderationScore: Codable, Equatable, Sendable {
    public var name: String
    /// The raw input value.
    public var value: Double
    /// After the response curve, 0…1.
    public var score: Double

    public init(name: String, value: Double, score: Double) {
        self.name = name
        self.value = value
        self.score = score
    }
}

extension Brain {
    /// The utility score of `weight` × the product of `scores`, with Dave Mark's compensation so
    /// that many considerations don't drag every score toward 0.
    public static func combine(weight: Double, scores: [Double]) -> Double {
        guard !scores.isEmpty else { return Swift.max(weight, 0) }
        let modification = 1 - 1 / Double(scores.count)
        var total = 1.0
        for s in scores {
            let s = Swift.min(Swift.max(s, 0), 1)
            total *= s + (1 - s) * modification * s
            if total == 0 { break }
        }
        return Swift.max(weight, 0) * total
    }
}

/// How an action (or a goap goal) scored on a decision.
public struct BrainScore: Codable, Equatable, Sendable {
    public var id: String
    /// The final score (0: it can't be picked).
    public var score: Double
    public var considerations: [BrainConsiderationScore]
    /// Why it scored 0 or was skipped ("cooldown", "preconditions", "met", "no plan"), else "".
    public var note: String

    public init(id: String, score: Double, considerations: [BrainConsiderationScore] = [], note: String = "") {
        self.id = id
        self.score = score
        self.considerations = considerations
        self.note = note
    }
}

/// What a brain would pick from given inputs (`Brain.evaluate`; the editor's `brain.preview`).
public struct BrainEvaluation: Codable, Equatable, Sendable {
    /// utility: every action's score, in file order. goap: every goal's.
    public var scores: [BrainScore]
    /// The action it would start ("" for none).
    public var action: String
    /// goap: the goal it would pursue, its plan and cost, and the states the planner looked at.
    public var goal: String
    public var plan: [String]
    public var planCost: Double
    public var explored: Int
}

extension Brain {
    /// What the brain would decide with the blackboard `facts` (defaults: its own `blackboard`)
    /// and the built-in inputs in `builtins` ("@awareness", "@distance", "@health"…; @health
    /// defaults to 1, @idle to 1e6, the rest to 0). Static: no momentum, cooldowns or randomness.
    public func evaluate(facts: [String: JSONValue] = [:], builtins: [String: Double] = [:]) -> BrainEvaluation {
        var state = blackboard
        for (k, v) in facts { state[k] = v == .null ? nil : v }
        func value(_ c: BrainConsideration) -> Double {
            if let builtin = BrainInput(rawValue: c.input) {
                if let v = builtins[builtin.rawValue] { return v }
                switch builtin {
                case .health: return 1
                case .idle: return 1e6
                default: return 0
                }
            }
            switch state[c.input] {
            case nil, .null?: return 0
            case .bool(let b)?: return b ? 1 : 0
            case .int(let n)?: return Double(n)
            case .double(let d)?: return d
            case .string(let s)?: return Double(s) ?? 1
            default: return 1
            }
        }
        func score(_ considerations: [BrainConsideration], _ weight: Double) -> (Double, [BrainConsiderationScore]) {
            let parts = considerations.map { c in let v = value(c); return BrainConsiderationScore(name: c.title, value: v, score: c.score(v)) }
            return (Brain.combine(weight: weight, scores: parts.map(\.score)), parts)
        }
        var result = BrainEvaluation(scores: [], action: "", goal: "", plan: [], planCost: 0, explored: 0)
        switch brainKind ?? .utility {
        case .utility:
            var best = 0.0
            for action in actions {
                guard BrainFacts.satisfied(action.preconditions, in: state) else {
                    result.scores.append(BrainScore(id: action.id, score: 0, note: "preconditions"))
                    continue
                }
                let (s, parts) = score(action.considerations, action.weight)
                result.scores.append(BrainScore(id: action.id, score: s, considerations: parts))
                if s > best { best = s; result.action = action.id }
            }
        case .goap:
            var order: [(Int, Double)] = []
            for (g, goal) in goals.enumerated() {
                let (s, parts) = score(goal.considerations, goal.priority)
                result.scores.append(BrainScore(id: goal.id, score: s, considerations: parts))
                if s > 0 { order.append((g, s)) }
            }
            order.sort { $0.1 != $1.1 ? $0.1 > $1.1 : $0.0 < $1.0 }
            for (g, _) in order {
                var from = state
                if BrainFacts.satisfied(goals[g].conditions, in: from) {
                    guard goals[g].loop else { result.scores[g].note = "met"; continue }
                    for key in goals[g].conditions.keys { from[key] = nil }
                }
                guard let plan = BrainPlanner.plan(from: from, goal: goals[g].conditions, actions: actions, maxLength: maxPlanLength,
                                                   maxNodes: maxPlanNodes) else {
                    result.scores[g].note = "no plan"
                    continue
                }
                result.goal = goals[g].id
                result.plan = plan.actions.map { actions[$0].id }
                result.planCost = plan.cost
                result.explored = plan.explored
                result.action = result.plan.first ?? ""
                break
            }
        }
        return result
    }
}

// MARK: Facts

/// Facts compare blackboard values with what a precondition, effect or goal names.
public enum BrainFacts {
    /// Whether `value` (nil: unset) satisfies `expected`: true / false compare as booleans (unset
    /// is false), numbers as numbers (unset is 0), text as text, null means unset.
    public static func matches(_ value: JSONValue?, _ expected: JSONValue) -> Bool {
        switch expected {
        case .null: return value == nil || value == .null
        case .bool(let b): return (value.flatMap(BehaviorJSON.bool) ?? false) == b
        case .int, .double:
            let a = value.flatMap(BehaviorJSON.number) ?? (value.flatMap(BehaviorJSON.bool).map { $0 ? 1 : 0 }) ?? 0
            return a == BehaviorJSON.number(expected)
        case .string(let s):
            if case .string(let t)? = value { return s == t }
            return false
        default: return value == expected
        }
    }

    /// Whether every fact in `conditions` holds in `state`.
    public static func satisfied(_ conditions: [String: JSONValue], in state: [String: JSONValue]) -> Bool {
        conditions.allSatisfy { matches(state[$0.key], $0.value) }
    }

    /// How many facts in `conditions` don't hold in `state`.
    public static func unmet(_ conditions: [String: JSONValue], in state: [String: JSONValue]) -> Int {
        conditions.reduce(0) { $0 + (matches(state[$1.key], $1.value) ? 0 : 1) }
    }
}

// MARK: Planning

/// A goap plan: the actions (indices into `Brain.actions`) in order, its cost and how many states
/// the search looked at.
public struct BrainPlan: Equatable, Sendable {
    public var actions: [Int]
    public var cost: Double
    public var explored: Int
}

/// A* over actions' preconditions and effects (forward, from the current facts).
public enum BrainPlanner {
    /// The cheapest plan from `state` that makes `goal` hold, using the actions `usable` allows
    /// (default all). nil when there is none within `maxLength` steps and `maxNodes` states. An
    /// empty plan means the goal already holds. Deterministic: ties go to the earlier action.
    public static func plan(from state: [String: JSONValue], goal: [String: JSONValue], actions: [BrainAction],
                            maxLength: Int = 8, maxNodes: Int = 2000, usable: (Int) -> Bool = { _ in true }) -> BrainPlan? {
        if BrainFacts.satisfied(goal, in: state) { return BrainPlan(actions: [], cost: 0, explored: 0) }
        let candidates = actions.indices.filter { usable($0) && !actions[$0].effects.isEmpty }
        guard !candidates.isEmpty else { return nil }
        let minCost = Swift.max(candidates.map { Swift.max(actions[$0].cost, 1e-3) }.min() ?? 1, 1e-3)
        // Only the facts the goal and actions talk about matter to the search.
        var relevant = Set(goal.keys)
        for i in candidates { relevant.formUnion(actions[i].preconditions.keys); relevant.formUnion(actions[i].effects.keys) }
        func key(_ s: [String: JSONValue]) -> String {
            relevant.sorted().map { k in "\(k)=\(s[k].map(AssetJSON.canonical) ?? "∅")" }.joined(separator: ";")
        }
        struct Node { var state: [String: JSONValue]; var g: Double; var f: Double; var parent: Int; var action: Int; var depth: Int; var order: Int }
        var nodes: [Node] = []
        var open: [Int] = []  // indices into nodes, kept as a binary heap by (f, order)
        var best: [String: Double] = [:]
        var order = 0
        func less(_ a: Int, _ b: Int) -> Bool { nodes[a].f != nodes[b].f ? nodes[a].f < nodes[b].f : nodes[a].order < nodes[b].order }
        func push(_ n: Int) {
            open.append(n)
            var i = open.count - 1
            while i > 0 {
                let p = (i - 1) / 2
                guard less(open[i], open[p]) else { break }
                open.swapAt(i, p)
                i = p
            }
        }
        func pop() -> Int {
            let top = open[0]
            open[0] = open[open.count - 1]
            open.removeLast()
            var i = 0
            while true {
                let l = 2 * i + 1, r = l + 1
                var m = i
                if l < open.count, less(open[l], open[m]) { m = l }
                if r < open.count, less(open[r], open[m]) { m = r }
                guard m != i else { break }
                open.swapAt(i, m)
                i = m
            }
            return top
        }
        let h0 = Double(BrainFacts.unmet(goal, in: state)) * minCost
        nodes.append(Node(state: state, g: 0, f: h0, parent: -1, action: -1, depth: 0, order: order))
        order += 1
        best[key(state)] = 0
        push(0)
        var explored = 0
        while !open.isEmpty {
            let n = pop()
            let node = nodes[n]
            if let known = best[key(node.state)], known < node.g { continue }
            explored += 1
            if BrainFacts.satisfied(goal, in: node.state) {
                var steps: [Int] = []
                var k = n
                while k > 0 { steps.append(nodes[k].action); k = nodes[k].parent }
                return BrainPlan(actions: steps.reversed(), cost: node.g, explored: explored)
            }
            guard explored < maxNodes, node.depth < maxLength else { continue }
            for i in candidates where BrainFacts.satisfied(actions[i].preconditions, in: node.state) {
                var next = node.state
                for (k, v) in actions[i].effects { next[k] = v == .null ? nil : v }
                let g = node.g + Swift.max(actions[i].cost, 1e-3)
                let k = key(next)
                if let known = best[k], known <= g { continue }
                best[k] = g
                let h = Double(BrainFacts.unmet(goal, in: next)) * minCost
                nodes.append(Node(state: next, g: g, f: g + h, parent: n, action: i, depth: node.depth + 1, order: order))
                order += 1
                push(nodes.count - 1)
            }
        }
        return nil
    }
}

// MARK: Validation

/// A problem with a brain, on an action or goal (`item`) or the whole brain.
public struct BrainIssue: Equatable, Sendable, CustomStringConvertible {
    public var item: String?
    public var message: String

    public init(item: String? = nil, _ message: String) {
        self.item = item
        self.message = message
    }

    public var description: String { item.map { "'\($0)': \(message)" } ?? message }
}

extension Brain {
    /// Everything wrong with the brain. `tree` (when given) reads a `.behavior` reference, so
    /// missing files and `node`s are reported; `customLeaves` as in `BehaviorTree.validate`.
    public func validate(tree: ((String) -> BehaviorTree?)? = nil, customLeaves: Set<String>? = nil) -> [BrainIssue] {
        var issues: [BrainIssue] = []
        guard let kind = brainKind else {
            return [BrainIssue("unknown kind '\(kind)' (one of \(BrainKind.allCases.map(\.rawValue).joined(separator: ", ")))")]
        }
        if actions.isEmpty { issues.append(BrainIssue("the brain has no actions")) }
        var seen = Set<String>()
        for action in actions {
            if action.id.isEmpty { issues.append(BrainIssue("an action has no id")) }
            else if !seen.insert(action.id).inserted { issues.append(BrainIssue(item: action.id, "the id is used more than once")) }
            let item = action.id
            if action.weight < 0 { issues.append(BrainIssue(item: item, "weight is negative")) }
            if action.cost <= 0 { issues.append(BrainIssue(item: item, "cost must be more than 0")) }
            if action.cooldown < 0 { issues.append(BrainIssue(item: item, "cooldown is negative")) }
            if !action.tree.isEmpty, !action.nodes.isEmpty { issues.append(BrainIssue(item: item, "has both `tree` and `nodes`; `nodes` is used")) }
            if let inline = action.inlineTree {
                if !action.node.isEmpty, inline.index(of: action.node) == nil { issues.append(BrainIssue(item: item, "no node '\(action.node)' in its nodes")) }
                let root = BehaviorTree(root: inline.root, nodes: inline.nodes.filter { inline.subtree(inline.root).contains($0.id) })
                for issue in root.validate(customLeaves: customLeaves) { issues.append(BrainIssue(item: item, "tree: \(issue)")) }
            } else if !action.tree.isEmpty, let tree {
                if let file = tree(action.tree) {
                    if !action.node.isEmpty, file.index(of: action.node) == nil {
                        issues.append(BrainIssue(item: item, "no node '\(action.node)' in \(action.tree)"))
                    }
                } else {
                    issues.append(BrainIssue(item: item, "no behavior tree '\(action.tree)'"))
                }
            }
            issues += considerationIssues(action.considerations, item: item)
            if kind == .goap, action.effects.isEmpty { issues.append(BrainIssue(item: item, "has no effects, so plans never use it")) }
        }
        switch kind {
        case .utility:
            if !goals.isEmpty { issues.append(BrainIssue("goals are only used by goap brains")) }
        case .goap:
            if goals.isEmpty { issues.append(BrainIssue("a goap brain needs goals")) }
            let produced = Set(actions.flatMap { $0.effects.keys })
            for goal in goals {
                if goal.id.isEmpty { issues.append(BrainIssue("a goal has no id")) }
                else if !seen.insert(goal.id).inserted { issues.append(BrainIssue(item: goal.id, "the id is used more than once")) }
                if goal.conditions.isEmpty { issues.append(BrainIssue(item: goal.id, "has no conditions, so it is always met")) }
                for key in goal.conditions.keys.sorted() where !produced.contains(key) {
                    issues.append(BrainIssue(item: goal.id, "no action's effects set '\(key)'; only the blackboard can meet it"))
                }
                if goal.priority < 0 { issues.append(BrainIssue(item: goal.id, "priority is negative")) }
                issues += considerationIssues(goal.considerations, item: goal.id)
            }
        }
        if tickRate < 0 { issues.append(BrainIssue("tickRate is negative")) }
        if momentum < 0 { issues.append(BrainIssue("momentum is negative")) }
        if randomness < 0 { issues.append(BrainIssue("randomness is negative")) }
        if speed < 0 { issues.append(BrainIssue("speed is negative")) }
        if maxPlanLength < 1 { issues.append(BrainIssue("maxPlanLength must be at least 1")) }
        return issues
    }

    private func considerationIssues(_ considerations: [BrainConsideration], item: String) -> [BrainIssue] {
        var issues: [BrainIssue] = []
        for (i, c) in considerations.enumerated() {
            let label = "consideration \(i + 1)\(c.name.isEmpty ? "" : " (\(c.name))")"
            if c.input.isEmpty { issues.append(BrainIssue(item: item, "\(label) has no input")) }
            else if c.input.hasPrefix("@"), BrainInput(rawValue: c.input) == nil {
                issues.append(BrainIssue(item: item, "\(label): unknown input '\(c.input)' (built-ins: \(BrainInput.allCases.map(\.rawValue).joined(separator: ", ")))"))
            }
            if c.curveType == nil {
                issues.append(BrainIssue(item: item, "\(label): unknown curve '\(c.curve)' (one of \(ResponseCurveType.allCases.map(\.rawValue).joined(separator: ", ")))"))
            }
            if c.min == c.max { issues.append(BrainIssue(item: item, "\(label): min and max are equal, so it is always 0 or 1")) }
            if c.curveType == .points, c.points.filter({ $0.count >= 2 }).count < 2 {
                issues.append(BrainIssue(item: item, "\(label): a points curve needs at least two [x, y] points"))
            }
        }
        return issues
    }
}

// MARK: Editing

/// Changes to a brain, applied in this order: removeActions, addActions, updateActions,
/// removeGoals, addGoals, updateGoals, blackboard, settings. What `brain.edit` takes.
public struct BrainEdit: Codable, Equatable, Sendable {
    public var removeActions: [String]?
    public var addActions: [BrainAction]?
    /// Action id → fields to change (any key of an action; `id` renames).
    public var updateActions: [String: JSONValue]?
    public var removeGoals: [String]?
    public var addGoals: [BrainGoal]?
    public var updateGoals: [String: JSONValue]?
    /// Blackboard keys to set (null removes one).
    public var blackboard: [String: JSONValue]?
    public var kind: BrainKind?
    public var tickRate: Double?
    public var momentum: Double?
    public var randomness: Double?
    public var speed: Double?
    public var turnSpeed: Double?
    public var replanInterval: Double?

    public init(removeActions: [String]? = nil, addActions: [BrainAction]? = nil, updateActions: [String: JSONValue]? = nil,
                removeGoals: [String]? = nil, addGoals: [BrainGoal]? = nil, updateGoals: [String: JSONValue]? = nil,
                blackboard: [String: JSONValue]? = nil, kind: BrainKind? = nil, tickRate: Double? = nil, momentum: Double? = nil,
                randomness: Double? = nil, speed: Double? = nil, turnSpeed: Double? = nil, replanInterval: Double? = nil) {
        self.removeActions = removeActions
        self.addActions = addActions
        self.updateActions = updateActions
        self.removeGoals = removeGoals
        self.addGoals = addGoals
        self.updateGoals = updateGoals
        self.blackboard = blackboard
        self.kind = kind
        self.tickRate = tickRate
        self.momentum = momentum
        self.randomness = randomness
        self.speed = speed
        self.turnSpeed = turnSpeed
        self.replanInterval = replanInterval
    }
}

public enum BrainEditError: Error, CustomStringConvertible, Equatable {
    case noAction(String)
    case noGoal(String)
    case badField(String)

    public var description: String {
        switch self {
        case .noAction(let id): "no action '\(id)'"
        case .noGoal(let id): "no goal '\(id)'"
        case .badField(let message): message
        }
    }
}

extension Brain {
    /// The brain with `edit` applied. Throws (changing nothing) when it names a missing action or
    /// goal or a field doesn't decode.
    public func applying(_ edit: BrainEdit) throws -> Brain {
        var brain = self
        for id in edit.removeActions ?? [] {
            guard brain.action(id) != nil else { throw BrainEditError.noAction(id) }
            brain.actions.removeAll { $0.id == id }
        }
        for var action in edit.addActions ?? [] {
            action.id = brain.uniqueID(action.id)
            brain.actions.append(action)
        }
        for (id, fields) in (edit.updateActions ?? [:]).sorted(by: { $0.key < $1.key }) {
            guard let i = brain.actions.firstIndex(where: { $0.id == id }) else { throw BrainEditError.noAction(id) }
            brain.actions[i] = try Self.merged(brain.actions[i], fields, "updateActions.\(id)")
        }
        for id in edit.removeGoals ?? [] {
            guard brain.goal(id) != nil else { throw BrainEditError.noGoal(id) }
            brain.goals.removeAll { $0.id == id }
        }
        for var goal in edit.addGoals ?? [] {
            goal.id = brain.uniqueID(goal.id.isEmpty ? "goal" : goal.id)
            brain.goals.append(goal)
        }
        for (id, fields) in (edit.updateGoals ?? [:]).sorted(by: { $0.key < $1.key }) {
            guard let i = brain.goals.firstIndex(where: { $0.id == id }) else { throw BrainEditError.noGoal(id) }
            brain.goals[i] = try Self.merged(brain.goals[i], fields, "updateGoals.\(id)")
        }
        for (key, value) in edit.blackboard ?? [:] {
            if value == .null { brain.blackboard[key] = nil } else { brain.blackboard[key] = value }
        }
        if let kind = edit.kind { brain.kind = kind.rawValue }
        if let v = edit.tickRate { brain.tickRate = v }
        if let v = edit.momentum { brain.momentum = v }
        if let v = edit.randomness { brain.randomness = v }
        if let v = edit.speed { brain.speed = v }
        if let v = edit.turnSpeed { brain.turnSpeed = v }
        if let v = edit.replanInterval { brain.replanInterval = v }
        return brain
    }

    /// `value` with the keys of `fields` (a JSON object) put over its own; null removes a key.
    static func merged<T: Codable>(_ value: T, _ fields: JSONValue, _ label: String) throws -> T {
        guard case .object(let changes) = fields else { throw BrainEditError.badField("\(label) must be an object") }
        guard case .object(var object) = try JSONValue.encoding(value) else { throw BrainEditError.badField("\(label): can't edit") }
        for (key, change) in changes { object[key] = change == .null ? nil : change }
        do { return try JSONValue.object(object).decode(T.self) } catch {
            throw BrainEditError.badField("\(label): \(error)")
        }
    }
}

// MARK: Presets

/// Ready-made brains for `brain.new {preset}` and the editor's preset buttons.
public enum BrainPreset: String, Codable, CaseIterable, Sendable {
    /// One idle action: a start to build on.
    case empty
    /// Utility guard: patrols; investigates what it hears or half-saw; searches around the last
    /// known position as its memory fades; chases and attacks what it sees (needs `Perception`).
    case guardian = "guard"
    /// The same guard as goals and a plan (goap).
    case goapGuard
    /// Utility worker: picks between eating, resting and working by hunger and energy (blackboard numbers 0…100).
    case worker

    public var summary: String {
        switch self {
        case .empty: "one idle action"
        case .guardian: "utility guard: patrol, investigate noises, search the last known position, chase and attack what it sees (needs Perception)"
        case .goapGuard: "goap guard: goals patrol / investigate / take down the intruder, planned from patrol, go to lead, search, chase and attack"
        case .worker: "utility needs: eat when hungry, rest when tired, else work (hunger and energy on the blackboard)"
        }
    }
}

extension Brain {
    public static func preset(_ preset: BrainPreset) -> Brain {
        let square: JSONValue = .array([.array([.int(-5), .int(0), .int(-5)]), .array([.int(5), .int(0), .int(-5)]),
                                        .array([.int(5), .int(0), .int(5)]), .array([.int(-5), .int(0), .int(5)])])
        func patrol(loop: Bool) -> [BehaviorNode] {
            [BehaviorNode("patrol", .patrol, ["points": square, "relative": .bool(true), "wait": .int(1), "loop": .bool(loop)])]
        }
        let investigate: [BehaviorNode] = [
            BehaviorNode("investigate", .sequence, children: ["goThere", "look"]),
            BehaviorNode("goThere", .moveTo, ["key": .string("lastKnownPosition"), "arriveDistance": .int(1), "speed": .double(3.5)]),
            BehaviorNode("look", .wait, ["seconds": .double(1.5), "randomness": .int(1)]),
        ]
        let search: [BehaviorNode] = [BehaviorNode("search", .search, ["key": .string("lastKnownPosition"), "radius": .int(6), "seconds": .int(10)])]
        let attack: [BehaviorNode] = [
            BehaviorNode("fight", .sequence, children: ["chase", "hit"], ["memory": .bool(false)]),
            BehaviorNode("chase", .chase, ["target": .string("perceivedTarget"), "stopDistance": .double(1.5), "speed": .double(4.5)]),
            BehaviorNode("hit", .attack, ["target": .string("perceivedTarget"), "range": .int(2), "damage": .int(10), "cooldown": .int(1)]),
        ]
        let seesTarget = BrainConsideration(name: "sees target", input: "seesTarget", curve: .step)
        let unseen = BrainConsideration(name: "can't see it", input: "seesTarget", curve: .step, invert: true)
        switch preset {
        case .empty:
            return Brain(actions: [BrainAction(id: "idle", weight: 0.1, nodes: [BehaviorNode("idle", .wait, ["seconds": .int(1)])])])
        case .guardian:
            return Brain(actions: [
                BrainAction(id: "patrol", name: "Patrol", weight: 0.2, nodes: patrol(loop: true)),
                BrainAction(id: "investigate", name: "Investigate", weight: 0.7, considerations: [
                    BrainConsideration(name: "suspicious", input: "@awareness", curve: .points, points: [[0, 0], [0.44, 0], [0.45, 1], [1, 1]]),
                    unseen,
                ], nodes: investigate),
                BrainAction(id: "search", name: "Search", weight: 0.5, considerations: [
                    BrainConsideration(name: "remembers", input: "@awareness", curve: .points, points: [[0, 0], [0.01, 1], [0.45, 1], [0.46, 0.3]]),
                    BrainConsideration(name: "has a lead", input: "lastKnownPosition", curve: .step),
                    unseen,
                ], nodes: search),
                BrainAction(id: "attack", name: "Chase and attack", weight: 1, considerations: [
                    seesTarget,
                    BrainConsideration(name: "sure", input: "@awareness", curve: .logistic, slope: 1.2, shift: 0.1),
                ], nodes: attack),
            ], tickRate: 5)
        case .goapGuard:
            return Brain(kind: .goap, actions: [
                BrainAction(id: "patrol", name: "Patrol", nodes: patrol(loop: false), set: ["atLead": .bool(false), "areaSearched": .bool(false)],
                            effects: ["patrolled": .bool(true)]),
                BrainAction(id: "goToLead", name: "Go to lead", nodes: investigate, cost: 2, preconditions: ["seesTarget": .bool(false)],
                            effects: ["atLead": .bool(true)]),
                BrainAction(id: "search", name: "Search", nodes: search, cost: 2, preconditions: ["atLead": .bool(true)],
                            effects: ["areaSearched": .bool(true)]),
                BrainAction(id: "chase", name: "Chase", nodes: [attack[1]], preconditions: ["seesTarget": .bool(true)],
                            effects: ["inReach": .bool(true)]),
                BrainAction(id: "attack", name: "Attack", nodes: [BehaviorNode("hit", .attack, ["target": .string("perceivedTarget"), "range": .int(2),
                                                                                                     "damage": .int(10), "cooldown": .int(1)])],
                            preconditions: ["inReach": .bool(true)], effects: ["intruderDown": .bool(true), "inReach": .bool(false)]),
            ], goals: [
                BrainGoal(id: "takeDown", name: "Take down the intruder", priority: 10, considerations: [seesTarget],
                          conditions: ["intruderDown": .bool(true)], loop: true),
                BrainGoal(id: "checkLead", name: "Check the lead", priority: 5, considerations: [
                    BrainConsideration(name: "remembers", input: "@awareness", curve: .step, threshold: 0.01),
                ], conditions: ["areaSearched": .bool(true)]),
                BrainGoal(id: "patrolArea", name: "Patrol", priority: 1, conditions: ["patrolled": .bool(true)], loop: true),
            ], blackboard: ["patrolled": .bool(false)], tickRate: 5)
        case .worker:
            return Brain(actions: [
                BrainAction(id: "work", name: "Work", weight: 0.5, considerations: [
                    BrainConsideration(name: "energy", input: "energy", max: 100, curve: .logistic, slope: 0.8),
                ], nodes: [BehaviorNode("work", .sequence, children: ["toil", "tire"]),
                           BehaviorNode("toil", .wait, ["seconds": .int(2)]),
                           BehaviorNode("tire", .setBlackboard, ["key": .string("energy"), "value": .int(40)])],
                            effects: ["hunger": .int(70)]),
                BrainAction(id: "eat", name: "Eat", considerations: [
                    BrainConsideration(name: "hunger", input: "hunger", max: 100, curve: .polynomial, exponent: 3),
                ], nodes: [BehaviorNode("eat", .wait, ["seconds": .int(1)])], effects: ["hunger": .int(0)], cooldown: 2),
                BrainAction(id: "rest", name: "Rest", considerations: [
                    BrainConsideration(name: "tired", input: "energy", max: 100, curve: .polynomial, exponent: 2, invert: true),
                ], nodes: [BehaviorNode("rest", .wait, ["seconds": .int(2)])], effects: ["energy": .int(100)]),
            ], blackboard: ["hunger": .int(20), "energy": .int(100)], tickRate: 2)
        }
    }
}
