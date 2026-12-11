// Attributes: named stats, modifiers from many sources, derived stats by formula and resource
// pools (mana, rage, energy, runes, heat…). See docs/Gameplay.md.
//
// - `StatDefinition`s say which stats exist: base value, min / max, category, the name shown in
//   UI, an optional formula over other stats (StatFormula.swift) and who may see it. They come
//   from a stat table (a `.table` file with `base` and `formula` columns; EngineAssets turns it
//   into a `StatSheet`), plus any listed on the component itself.
// - `Attributes` on an entity names that table and holds per-entity base values, the active
//   `StatModifier`s (each tagged with its `source`: an item, an aura, a talent), resource pools
//   and the computed `values`.
// - Each stat's value: base (or its formula, where `base` is the base) → + every `add` →
//   × (1 + sum of `percent` / 100) → × every `multiply` → the `override` with the highest
//   priority (the last added on a tie) replaces the result → clamped to min / max.
// - The "attributes" system (`World.updateAttributes`, added by `addGameplay`) recomputes an
//   entity's values when its inputs change, regenerates pools, writes `Health.max` /
//   resistances from stats when asked to, and mirrors what everyone may see into `VisibleStats`.
//   The world API (`addModifier`, `removeModifiers(source:)`, `spend`, `gain`…) recomputes at once.
//
// Replication: `Attributes` is `.owner` audience (the owning client's full sheet), `VisibleStats`
// `.everyone` (health / power bars of others). List both in `Replicated.components`; the server
// computes, clients show the replicated values.
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Who may see a stat or pool over the network.
public enum StatVisibility: String, Codable, CaseIterable, Sendable {
    /// Only the owning client (it travels in `Attributes`).
    case owner
    /// Every client (it is also copied into `VisibleStats`).
    case everyone
}

/// One stat: what a stat table row or an inline definition says. Every key is optional.
public struct StatDefinition: Codable, Equatable, Hashable, Sendable {
    public var name: String
    public var base: Float
    public var min: Float?
    public var max: Float?
    /// A grouping for UI and tools: "primary", "offense", "resistance"…
    public var category: String
    /// The name shown to players ("" uses `name`).
    public var display: String
    /// A `StatFormula` over other stats ("" for none: the value starts from the base).
    public var formula: String
    public var visibility: StatVisibility

    public init(name: String = "", base: Float = 0, min: Float? = nil, max: Float? = nil, category: String = "", display: String = "",
                formula: String = "", visibility: StatVisibility = .owner) {
        self.name = name
        self.base = base
        self.min = min
        self.max = max
        self.category = category
        self.display = display
        self.formula = formula
        self.visibility = visibility
    }

    private enum CodingKeys: String, CodingKey { case name, base, min, max, category, display, formula, visibility }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? "",
                  base: try c.decodeIfPresent(Float.self, forKey: .base) ?? 0,
                  min: try c.decodeIfPresent(Float.self, forKey: .min),
                  max: try c.decodeIfPresent(Float.self, forKey: .max),
                  category: try c.decodeIfPresent(String.self, forKey: .category) ?? "",
                  display: try c.decodeIfPresent(String.self, forKey: .display) ?? "",
                  formula: try c.decodeIfPresent(String.self, forKey: .formula) ?? "",
                  visibility: try c.decodeIfPresent(StatVisibility.self, forKey: .visibility) ?? .owner)
    }

    /// The name shown to players.
    public var label: String { display.isEmpty ? name : display }
}

/// How a modifier changes a stat (applied in this order; see the notes at the top).
public enum StatModifierKind: String, Codable, CaseIterable, Sendable {
    /// Adds `value` (flat: +10 Strength).
    case add
    /// Adds `value` percent; percents of one stat sum (+10% and +20% make +30%).
    case percent
    /// Multiplies by `value`; multipliers of one stat multiply (×1.5 and ×2 make ×3).
    case multiply
    /// Replaces the value; the highest `priority` wins, the last added on a tie.
    case override
}

/// A change to one stat from one source.
public struct StatModifier: Codable, Equatable, Hashable, Sendable {
    public var stat: String
    public var kind: StatModifierKind
    public var value: Float
    /// What it comes from ("item:sword-of-doom", "aura:blessing"); `removeModifiers(source:)`
    /// removes all of a source's modifiers at once.
    public var source: String
    /// Only used to pick between overrides.
    public var priority: Int
    /// Text for tooltips ("Sword of Doom"); "" uses `source`.
    public var label: String

    public init(stat: String, kind: StatModifierKind = .add, value: Float, source: String = "", priority: Int = 0, label: String = "") {
        self.stat = stat
        self.kind = kind
        self.value = value
        self.source = source
        self.priority = priority
        self.label = label
    }

    private enum CodingKeys: String, CodingKey { case stat, kind, value, source, priority, label }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(stat: try c.decodeIfPresent(String.self, forKey: .stat) ?? "",
                  kind: try c.decodeIfPresent(StatModifierKind.self, forKey: .kind) ?? .add,
                  value: try c.decodeIfPresent(Float.self, forKey: .value) ?? 0,
                  source: try c.decodeIfPresent(String.self, forKey: .source) ?? "",
                  priority: try c.decodeIfPresent(Int.self, forKey: .priority) ?? 0,
                  label: try c.decodeIfPresent(String.self, forKey: .label) ?? "")
    }

    public static func add(_ stat: String, _ value: Float, source: String, label: String = "") -> StatModifier {
        StatModifier(stat: stat, kind: .add, value: value, source: source, label: label)
    }

    public static func percent(_ stat: String, _ value: Float, source: String, label: String = "") -> StatModifier {
        StatModifier(stat: stat, kind: .percent, value: value, source: source, label: label)
    }

    public static func multiply(_ stat: String, _ value: Float, source: String, label: String = "") -> StatModifier {
        StatModifier(stat: stat, kind: .multiply, value: value, source: source, label: label)
    }

    public static func override(_ stat: String, _ value: Float, source: String, priority: Int = 0, label: String = "") -> StatModifier {
        StatModifier(stat: stat, kind: .override, value: value, source: source, priority: priority, label: label)
    }
}

/// How one stat's value came about, for tooltips and tools (`World.statBreakdown`).
public struct StatBreakdown: Codable, Equatable, Sendable {
    public var stat: String
    public var display: String
    public var category: String
    /// The base value (the entity's own, else the definition's).
    public var base: Float
    /// The formula and what it gave (before modifiers), if the stat has one in use.
    public var formula: String?
    public var formulaValue: Float?
    /// Sums and products of the modifiers by kind (add, percent, multiply).
    public var add: Float
    public var percent: Float
    public var multiply: Float
    /// The override in effect, if any.
    public var override: Float?
    public var min: Float?
    public var max: Float?
    public var value: Float
    /// The modifiers on this stat, in the order they were added.
    public var modifiers: [StatModifier]
    /// Tooltip lines: "Base 10", "+5 Sword of Doom", "+10% Blessing", "×1.5 Enrage", "= 23".
    public var lines: [String]
}

/// The stats of a stat table (and any inline ones), checked and ordered so every formula's
/// inputs come first. Formulas that don't parse or form a cycle are reported in `warnings` and
/// ignored (the stat uses its base).
public struct StatSheet: Equatable, Sendable {
    /// One definition per name, in the order given.
    public let stats: [StatDefinition]
    /// Stat names in evaluation order (dependencies first).
    public let order: [String]
    /// The formulas in use (parsed, not part of a cycle), by stat.
    public let formulas: [String: StatFormula]
    public let warnings: [String]
    /// Differs when the definitions differ (within one run of the program).
    public let fingerprint: Int
    private let index: [String: Int]

    public static let empty = StatSheet([])

    public init(_ definitions: [StatDefinition]) {
        var warnings: [String] = []
        var stats: [StatDefinition] = []
        var index: [String: Int] = [:]
        for definition in definitions {
            let name = definition.name.trimmingCharacters(in: .whitespaces)
            if name.isEmpty {
                warnings.append("a stat has no name")
                continue
            }
            if index[name] != nil {
                warnings.append("stat '\(name)' is defined twice; the first is used")
                continue
            }
            var d = definition
            d.name = name
            if let lo = d.min, let hi = d.max, lo > hi { warnings.append("stat '\(name)': min \(Self.format(lo)) is above max \(Self.format(hi))") }
            if !d.base.isFinite { warnings.append("stat '\(name)': base isn't a finite number"); d.base = 0 }
            index[name] = stats.count
            stats.append(d)
        }
        // Parse formulas and find what each reads.
        var formulas: [String: StatFormula] = [:]
        var deps: [String: [String]] = [:]
        for d in stats where !d.formula.trimmingCharacters(in: .whitespaces).isEmpty {
            do {
                let f = try StatFormula(d.formula)
                formulas[d.name] = f
                let refs = f.references
                for ref in refs where index[ref] == nil {
                    warnings.append("stat '\(d.name)': formula reads '\(ref)', which isn't a stat (it reads 0 unless the entity sets it)")
                }
                deps[d.name] = refs.filter { index[$0] != nil }
            } catch let error as StatFormulaError {
                warnings.append("stat '\(d.name)': formula '\(d.formula)' doesn't parse: \(error)")
            } catch {
                warnings.append("stat '\(d.name)': formula doesn't parse: \(error)")
            }
        }
        // Order by dependencies; break cycles by dropping the formulas in them.
        var order: [String] = []
        while true {
            order = []
            var placed: Set<String> = []
            var remaining = stats.map(\.name)
            var progress = true
            while progress && !remaining.isEmpty {
                progress = false
                remaining.removeAll { name in
                    let ready = (formulas[name] == nil ? [] : deps[name] ?? []).allSatisfy { placed.contains($0) }
                    if ready {
                        order.append(name)
                        placed.insert(name)
                        progress = true
                    }
                    return ready
                }
            }
            if remaining.isEmpty { break }
            // Walk from a stuck stat along stuck dependencies until one repeats: that's a cycle.
            let stuck = Set(remaining)
            var path: [String] = [remaining[0]]
            var seenAt: [String: Int] = [remaining[0]: 0]
            var cycle: [String] = []
            while cycle.isEmpty {
                let next = (deps[path.last!] ?? []).first { stuck.contains($0) }!
                if let start = seenAt[next] {
                    cycle = Array(path[start...])
                } else {
                    seenAt[next] = path.count
                    path.append(next)
                }
            }
            if cycle.count == 1 {
                warnings.append("stat '\(cycle[0])': its formula reads itself (use `base` for its base value); the formula is ignored")
            } else {
                warnings.append("stats \((cycle + [cycle[0]]).map { "'\($0)'" }.joined(separator: " → ")) form a cycle; their formulas are ignored")
            }
            for name in cycle { formulas[name] = nil }
        }
        var hasher = Hasher()
        hasher.combine(stats)
        self.stats = stats
        self.order = order
        self.formulas = formulas
        self.warnings = warnings
        self.index = index
        fingerprint = hasher.finalize()
    }

    public static func == (a: StatSheet, b: StatSheet) -> Bool { a.stats == b.stats }

    public func definition(_ name: String) -> StatDefinition? { index[name].map { stats[$0] } }
    public func contains(_ name: String) -> Bool { index[name] != nil }

    /// This sheet with `extra` added; one with a name already here replaces it.
    public func merged(with extra: [StatDefinition]) -> StatSheet {
        guard !extra.isEmpty else { return self }
        var list = stats
        for d in extra {
            if let i = list.firstIndex(where: { $0.name == d.name }) { list[i] = d } else { list.append(d) }
        }
        return StatSheet(list)
    }

    /// Every stat's value for an entity with `base` values and `modifiers`. Stats an entity sets
    /// a base for or modifies without a definition count too (no formula, no limits).
    public func evaluate(base: [String: Float], modifiers: [StatModifier]) -> [String: Float] {
        var byStat: [String: [StatModifier]] = [:]
        for m in modifiers { byStat[m.stat, default: []].append(m) }
        var values: [String: Float] = [:]
        // Undefined stats first: formulas may read them.
        for name in Set(base.keys).union(byStat.keys).sorted() where index[name] == nil {
            values[name] = Self.apply(byStat[name] ?? [], to: finite(base[name] ?? 0), min: nil, max: nil).value
        }
        for name in order {
            let d = stats[index[name]!]
            let b = finite(base[name] ?? d.base)
            let start = formulas[name].map { f in f.evaluate(base: b) { values[$0] ?? 0 } } ?? b
            values[name] = Self.apply(byStat[name] ?? [], to: start, min: d.min, max: d.max).value
        }
        return values
    }

    /// How `stat` came to be what it is, given the entity's base values, modifiers and the
    /// values of the other stats (`values`, for its formula).
    public func breakdown(of stat: String, base: [String: Float], modifiers: [StatModifier], values: [String: Float]) -> StatBreakdown {
        let d = definition(stat) ?? StatDefinition(name: stat)
        let b = finite(base[stat] ?? d.base)
        let mods = modifiers.filter { $0.stat == stat }
        let formula = formulas[stat]
        let start = formula.map { f in f.evaluate(base: b) { values[$0] ?? 0 } } ?? b
        let r = Self.apply(mods, to: start, min: d.min, max: d.max)
        var lines = ["Base \(Self.format(b))"]
        if let formula { lines.append("Formula \(d.formula) = \(Self.format(start))") }
        func label(_ m: StatModifier) -> String {
            let text = m.label.isEmpty ? m.source : m.label
            return text.isEmpty ? "" : " \(text)"
        }
        for m in mods where m.kind == .add { lines.append("\(m.value < 0 ? "-" : "+")\(Self.format(abs(m.value)))\(label(m))") }
        for m in mods where m.kind == .percent { lines.append("\(m.value < 0 ? "-" : "+")\(Self.format(abs(m.value)))%\(label(m))") }
        for m in mods where m.kind == .multiply { lines.append("×\(Self.format(m.value))\(label(m))") }
        if let o = r.override { lines.append("Set to \(Self.format(o.value))\(label(o))") }
        if r.clamped { lines.append("Limited to \(d.min.map(Self.format) ?? "-∞")…\(d.max.map(Self.format) ?? "∞")") }
        lines.append("= \(Self.format(r.value))")
        return StatBreakdown(stat: stat, display: d.label, category: d.category, base: b, formula: formula == nil ? nil : d.formula,
                             formulaValue: formula == nil ? nil : start, add: r.add, percent: r.percent, multiply: r.multiply,
                             override: r.override?.value, min: d.min, max: d.max, value: r.value, modifiers: mods, lines: lines)
    }

    struct Applied {
        var add: Float = 0
        var percent: Float = 0
        var multiply: Float = 1
        var override: StatModifier?
        var clamped = false
        var value: Float = 0
    }

    /// The modifier rules (see the notes at the top of Attributes.swift).
    static func apply(_ modifiers: [StatModifier], to start: Float, min: Float?, max: Float?) -> Applied {
        var r = Applied()
        for m in modifiers where m.value.isFinite {
            switch m.kind {
            case .add: r.add += m.value
            case .percent: r.percent += m.value
            case .multiply: r.multiply *= m.value
            case .override: if r.override == nil || m.priority >= r.override!.priority { r.override = m }
            }
        }
        var v = r.override?.value ?? (start + r.add) * (1 + r.percent / 100) * r.multiply
        if !v.isFinite { v = 0 }
        let unclamped = v
        if let min { v = Swift.max(v, min) }
        if let max { v = Swift.min(v, max) }
        r.clamped = v != unclamped
        r.value = v
        return r
    }

    static func format(_ x: Float) -> String {
        if x == x.rounded() && abs(x) < 1e9 { return String(Int(x)) }
        var s = String(format: "%.2f", Double(x))
        while s.hasSuffix("0") { s.removeLast() }
        if s.hasSuffix(".") { s.removeLast() }
        return s
    }
}

private func finite(_ x: Float) -> Float { x.isFinite ? x : 0 }

// MARK: Resource pools

/// When a regen rule runs.
public enum RegenCondition: String, Codable, CaseIterable, Sendable {
    case always
    case inCombat
    case outOfCombat
}

/// How a pool refills or decays. Every key optional.
///
/// - Mana: `{"amountStat": "manaRegen", "when": "outOfCombat", "delay": 5}`
/// - Energy: `{"amount": 10}`; rage decaying out of combat: `{"amount": 2, "toward": 0, "when": "outOfCombat"}`
/// - Runes: `{"amount": 1, "interval": 10}` (one rune every 10 s); heat: `{"amount": 5, "toward": 0}`
public struct ResourceRegen: Codable, Equatable, Hashable, Sendable {
    /// Per second, or per tick with an `interval`.
    public var amount: Float
    /// A stat giving the amount instead ("" uses `amount`).
    public var amountStat: String
    /// The amount is a percentage of the pool's max.
    public var percentOfMax: Bool
    /// The value it moves toward (decay); nil: it fills toward max (a negative amount drains).
    public var toward: Float?
    public var when: RegenCondition
    /// Seconds between discrete ticks (0: continuous).
    public var interval: Float
    /// Seconds after the last spend before it runs ("five second rule").
    public var delay: Float
    /// Time accumulated toward the next tick (state).
    public var timer: Float

    public init(amount: Float = 0, amountStat: String = "", percentOfMax: Bool = false, toward: Float? = nil, when: RegenCondition = .always,
                interval: Float = 0, delay: Float = 0) {
        self.amount = amount
        self.amountStat = amountStat
        self.percentOfMax = percentOfMax
        self.toward = toward
        self.when = when
        self.interval = interval
        self.delay = delay
        timer = 0
    }

    private enum CodingKeys: String, CodingKey { case amount, amountStat, percentOfMax, toward, when, interval, delay, timer }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(amount: try c.decodeIfPresent(Float.self, forKey: .amount) ?? 0,
                  amountStat: try c.decodeIfPresent(String.self, forKey: .amountStat) ?? "",
                  percentOfMax: try c.decodeIfPresent(Bool.self, forKey: .percentOfMax) ?? false,
                  toward: try c.decodeIfPresent(Float.self, forKey: .toward),
                  when: try c.decodeIfPresent(RegenCondition.self, forKey: .when) ?? .always,
                  interval: try c.decodeIfPresent(Float.self, forKey: .interval) ?? 0,
                  delay: try c.decodeIfPresent(Float.self, forKey: .delay) ?? 0)
        timer = try c.decodeIfPresent(Float.self, forKey: .timer) ?? 0
    }
}

/// A resource that is spent and regained: mana, rage, energy, focus, runes, heat, steam.
public struct ResourcePool: Codable, Equatable, Hashable, Sendable {
    public var name: String
    /// 0...max.
    public var current: Float
    /// The maximum; with `maxStat` it follows that stat.
    public var max: Float
    /// A stat giving the maximum ("" uses `max`). When the maximum changes, a full pool stays
    /// full; otherwise `current` is kept (clamped).
    public var maxStat: String
    public var regen: [ResourceRegen]
    public var visibility: StatVisibility
    /// Seconds since the last spend (for regen `delay`; state).
    public var sinceSpend: Float

    public init(name: String, current: Float? = nil, max: Float = 100, maxStat: String = "", regen: [ResourceRegen] = [],
                visibility: StatVisibility = .everyone) {
        self.name = name
        self.max = max
        self.current = current ?? max
        self.maxStat = maxStat
        self.regen = regen
        self.visibility = visibility
        sinceSpend = 1_000
    }

    private enum CodingKeys: String, CodingKey { case name, current, max, maxStat, regen, visibility, sinceSpend }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? "",
                  current: try c.decodeIfPresent(Float.self, forKey: .current),
                  max: try c.decodeIfPresent(Float.self, forKey: .max) ?? 100,
                  maxStat: try c.decodeIfPresent(String.self, forKey: .maxStat) ?? "",
                  regen: try c.decodeIfPresent([ResourceRegen].self, forKey: .regen) ?? [],
                  visibility: try c.decodeIfPresent(StatVisibility.self, forKey: .visibility) ?? .everyone)
        sinceSpend = try c.decodeIfPresent(Float.self, forKey: .sinceSpend) ?? 1_000
    }

    /// `current / max`, 0...1.
    public var fraction: Float { max > 0 ? Swift.min(Swift.max(current / max, 0), 1) : 0 }

    /// Takes `amount` if there is that much; false (changing nothing) otherwise.
    public mutating func spend(_ amount: Float) -> Bool {
        guard amount.isFinite, amount >= 0, current >= amount else { return false }
        current -= amount
        if amount > 0 { sinceSpend = 0 }
        return true
    }

    /// Adds up to `amount` (not past max); returns what was added.
    @discardableResult
    public mutating func gain(_ amount: Float) -> Float {
        guard amount.isFinite, amount > 0 else { return 0 }
        let before = current
        current = Swift.min(current + amount, max)
        return current - before
    }

    /// Runs the regen rules for `dt` seconds.
    mutating func regenerate(_ dt: Float, inCombat: Bool, stat: (String) -> Float?) {
        guard dt > 0 else { return }
        for i in regen.indices {
            var r = regen[i]
            defer { regen[i] = r }
            let active = r.when == .always || (r.when == .inCombat) == inCombat
            guard active, sinceSpend >= r.delay else {
                r.timer = 0
                continue
            }
            var amount = r.amountStat.isEmpty ? r.amount : (stat(r.amountStat) ?? 0)
            if r.percentOfMax { amount *= max / 100 }
            guard amount.isFinite else { continue }
            // Nothing to do (full, empty, at its decay target): no tick builds up meanwhile, and
            // the component stays unchanged, so it isn't replicated again.
            let settled = r.toward.map { current == Swift.min(Swift.max($0, 0), max) }
                ?? (amount >= 0 ? current >= max : current <= 0)
            guard !settled else {
                r.timer = 0
                continue
            }
            var step = amount * dt
            if r.interval > 0 {
                r.timer += dt
                let ticks = (r.timer / r.interval).rounded(.down)
                r.timer -= ticks * r.interval
                step = amount * ticks
            }
            guard step != 0 else { continue }
            if let toward = r.toward {
                let target = Swift.min(Swift.max(toward, 0), max)
                let distance = target - current
                current += distance > 0 ? Swift.min(abs(step), distance) : Swift.max(-abs(step), distance)
            } else {
                current += step
            }
            current = Swift.min(Swift.max(current, 0), max)
        }
        // Counts only up to the longest delay, so an idle pool doesn't change every frame.
        let longestDelay = regen.map(\.delay).max() ?? 0
        if sinceSpend < longestDelay { sinceSpend = Swift.min(sinceSpend + dt, longestDelay) }
    }
}

/// What everyone may see of a pool.
public struct PoolValue: Codable, Equatable, Hashable, Sendable {
    public var current: Float
    public var max: Float
    public init(current: Float, max: Float) {
        self.current = current
        self.max = max
    }
}

// MARK: Components

/// Named stats, modifiers and resource pools on an entity (see the notes at the top).
///
/// ```json
/// "Attributes": {"table": "Data/stats.table", "base": {"strength": 14},
///                "pools": [{"name": "mana", "maxStat": "maxMana", "regen": [{"amountStat": "manaRegen", "when": "outOfCombat"}]}],
///                "healthMaxStat": "maxHealth"}
/// ```
public struct Attributes: ReplicationScoped, Equatable, Sendable {
    public static let componentName = "Attributes"
    /// The full sheet and its modifiers are for the owning client only.
    public static let replicationAudience = ReplicationAudience.owner
    public static var fieldHints: [String: FieldHints] {
        ["table": FieldHints(tooltip: "A stat table (.table with base and formula columns) that defines the stats"),
         "stats": FieldHints(tooltip: "Stats defined here, over the table's (same name replaces)"),
         "base": FieldHints(tooltip: "This entity's base values, over the definitions' (level, rolled Strength…)"),
         "modifiers": FieldHints(tooltip: "Active modifiers from gear, auras, talents (add, percent, multiply, override; tagged by source)"),
         "pools": FieldHints(tooltip: "Resources: mana, rage, energy, runes… (current/max, regen rules)"),
         "inCombat": FieldHints(tooltip: "Picks in- or out-of-combat regen rules"),
         "healthMaxStat": FieldHints(tooltip: "A stat that sets Health.max (\"\": Health is left alone)"),
         "resistanceStats": FieldHints(tooltip: "Damage type → stat that sets Health.resistances for it (a damage multiplier)"),
         "values": FieldHints(readOnly: true, tooltip: "Every stat's computed value")]
    }

    public var table: String
    public var stats: [StatDefinition]
    public var base: [String: Float]
    public var modifiers: [StatModifier]
    public var pools: [ResourcePool]
    public var inCombat: Bool
    public var healthMaxStat: String
    public var resistanceStats: [String: String]
    /// Computed (by the server, in a networked game).
    public var values: [String: Float]
    /// The inputs `values` were computed from (not saved or replicated).
    var computedKey = 0

    public init(table: String = "", stats: [StatDefinition] = [], base: [String: Float] = [:], modifiers: [StatModifier] = [],
                pools: [ResourcePool] = [], inCombat: Bool = false, healthMaxStat: String = "", resistanceStats: [String: String] = [:]) {
        self.table = table
        self.stats = stats
        self.base = base
        self.modifiers = modifiers
        self.pools = pools
        self.inCombat = inCombat
        self.healthMaxStat = healthMaxStat
        self.resistanceStats = resistanceStats
        values = [:]
    }

    private enum CodingKeys: String, CodingKey { case table, stats, base, modifiers, pools, inCombat, healthMaxStat, resistanceStats, values }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(table: try c.decodeIfPresent(String.self, forKey: .table) ?? "",
                  stats: try c.decodeIfPresent([StatDefinition].self, forKey: .stats) ?? [],
                  base: try c.decodeIfPresent([String: Float].self, forKey: .base) ?? [:],
                  modifiers: try c.decodeIfPresent([StatModifier].self, forKey: .modifiers) ?? [],
                  pools: try c.decodeIfPresent([ResourcePool].self, forKey: .pools) ?? [],
                  inCombat: try c.decodeIfPresent(Bool.self, forKey: .inCombat) ?? false,
                  healthMaxStat: try c.decodeIfPresent(String.self, forKey: .healthMaxStat) ?? "",
                  resistanceStats: try c.decodeIfPresent([String: String].self, forKey: .resistanceStats) ?? [:])
        values = try c.decodeIfPresent([String: Float].self, forKey: .values) ?? [:]
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(table, forKey: .table)
        try c.encode(stats, forKey: .stats)
        try c.encode(base, forKey: .base)
        try c.encode(modifiers, forKey: .modifiers)
        try c.encode(pools, forKey: .pools)
        try c.encode(inCombat, forKey: .inCombat)
        try c.encode(healthMaxStat, forKey: .healthMaxStat)
        try c.encode(resistanceStats, forKey: .resistanceStats)
        try c.encode(values, forKey: .values)
    }

    public static func == (a: Attributes, b: Attributes) -> Bool {
        a.table == b.table && a.stats == b.stats && a.base == b.base && a.modifiers == b.modifiers && a.pools == b.pools
            && a.inCombat == b.inCombat && a.healthMaxStat == b.healthMaxStat && a.resistanceStats == b.resistanceStats && a.values == b.values
    }

    /// A stat's computed value (nil when it has none).
    public subscript(stat: String) -> Float? { values[stat] }

    public func pool(_ name: String) -> ResourcePool? { pools.first { $0.name == name } }

    /// The sources with modifiers, in the order first added.
    public var sources: [String] {
        var seen: Set<String> = []
        return modifiers.map(\.source).filter { seen.insert($0).inserted }
    }

    public func modifiers(from source: String) -> [StatModifier] { modifiers.filter { $0.source == source } }

    /// Removes every modifier from `source`; returns how many.
    @discardableResult
    public mutating func removeModifiers(source: String) -> Int {
        let before = modifiers.count
        modifiers.removeAll { $0.source == source }
        return before - modifiers.count
    }

    /// Takes `amount` from `pool` if it has that much; false (changing nothing) otherwise or
    /// when there is no such pool.
    public mutating func spend(_ amount: Float, from pool: String) -> Bool {
        guard let i = pools.firstIndex(where: { $0.name == pool }) else { return false }
        return pools[i].spend(amount)
    }

    /// Adds up to `amount` to `pool`; returns what was added (0 without the pool).
    @discardableResult
    public mutating func gain(_ amount: Float, to pool: String) -> Float {
        guard let i = pools.firstIndex(where: { $0.name == pool }) else { return 0 }
        return pools[i].gain(amount)
    }

    /// What `values` depends on with `sheet`.
    func inputKey(_ sheet: StatSheet) -> Int {
        var h = Hasher()
        h.combine(sheet.fingerprint)
        h.combine(base)
        h.combine(modifiers)
        for pool in pools { h.combine(pool.name); h.combine(pool.maxStat) }
        h.combine(healthMaxStat)
        h.combine(resistanceStats)
        return h.finalize()
    }

    /// Computes `values` with `sheet` and updates pools' maxima.
    public mutating func recompute(with sheet: StatSheet) {
        values = sheet.evaluate(base: base, modifiers: modifiers)
        for i in pools.indices where !pools[i].maxStat.isEmpty {
            let newMax = Swift.max(values[pools[i].maxStat] ?? pools[i].max, 0)
            let wasFull = pools[i].current >= pools[i].max
            pools[i].max = newMax
            pools[i].current = wasFull ? newMax : Swift.min(pools[i].current, newMax)
        }
        computedKey = inputKey(sheet)
    }

    /// Runs every pool's regen rules for `dt` seconds.
    public mutating func regenerate(_ dt: Float) {
        let values = self.values
        for i in pools.indices { pools[i].regenerate(dt, inCombat: inCombat, stat: { values[$0] }) }
    }

    /// What everyone may see: stats whose definition is `.everyone` and pools that are.
    public func visible(with sheet: StatSheet) -> VisibleStats {
        var shown = VisibleStats()
        for d in sheet.stats where d.visibility == .everyone { shown.values[d.name] = values[d.name] ?? 0 }
        for p in pools where p.visibility == .everyone { shown.pools[p.name] = PoolValue(current: p.current, max: p.max) }
        return shown
    }

    /// Problems with this entity's attributes against `sheet` (besides the sheet's own).
    public func problems(with sheet: StatSheet) -> [String] {
        var found: [String] = []
        func known(_ name: String) -> Bool { sheet.contains(name) || base[name] != nil }
        for m in modifiers where !sheet.contains(m.stat) {
            found.append("a modifier from '\(m.source)' changes '\(m.stat)', which isn't in the stat table")
        }
        var seen: Set<String> = []
        for p in pools {
            if p.name.isEmpty { found.append("a pool has no name") }
            if !seen.insert(p.name).inserted { found.append("two pools are named '\(p.name)'; spend and gain use the first") }
            if !p.maxStat.isEmpty, !known(p.maxStat) { found.append("pool '\(p.name)': max stat '\(p.maxStat)' isn't a stat") }
            for r in p.regen where !r.amountStat.isEmpty && !known(r.amountStat) {
                found.append("pool '\(p.name)': regen stat '\(r.amountStat)' isn't a stat")
            }
        }
        if !healthMaxStat.isEmpty, !known(healthMaxStat) { found.append("health max stat '\(healthMaxStat)' isn't a stat") }
        for (type, stat) in resistanceStats.sorted(by: { $0.key < $1.key }) where !known(stat) {
            found.append("resistance to \(type): '\(stat)' isn't a stat")
        }
        return found
    }
}

/// The stats and pools of an entity that every client may see (health and power bars,
/// nameplates), kept up to date by the "attributes" system from `Attributes`.
public struct VisibleStats: ReplicationScoped, Equatable, Sendable {
    public static let componentName = "VisibleStats"
    public static let replicationAudience = ReplicationAudience.everyone
    public static var fieldHints: [String: FieldHints] {
        ["values": FieldHints(readOnly: true, tooltip: "Stats marked visible to everyone"),
         "pools": FieldHints(readOnly: true, tooltip: "Pools marked visible to everyone")]
    }

    public var values: [String: Float]
    public var pools: [String: PoolValue]

    public init(values: [String: Float] = [:], pools: [String: PoolValue] = [:]) {
        self.values = values
        self.pools = pools
    }

    private enum CodingKeys: String, CodingKey { case values, pools }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        values = try c.decodeIfPresent([String: Float].self, forKey: .values) ?? [:]
        pools = try c.decodeIfPresent([String: PoolValue].self, forKey: .pools) ?? [:]
    }
}

// MARK: World

/// Where a world finds stat tables. `World.attributeState`.
@MainActor
public final class AttributeState {
    /// The sheet of a stat table path (EngineAssets sets this: `World.useStatTables(from:)`).
    /// nil, or nil for a path: the table can't be read, and entities naming it keep their values.
    public var tableSheet: ((String) -> StatSheet?)?
    private var merged: [Int: StatSheet] = [:]
    private var frameTables: [String: StatSheet?]?

    /// The sheet `attributes` uses: its table's merged with its inline stats. nil when it names
    /// a table that can't be read.
    public func sheet(for attributes: Attributes) -> StatSheet? {
        var table = StatSheet.empty
        if !attributes.table.isEmpty {
            let found: StatSheet?
            if let cached = frameTables?[attributes.table] {
                found = cached
            } else {
                found = tableSheet?(attributes.table)
                frameTables?[attributes.table] = .some(found)
            }
            guard let found else { return nil }
            table = found
        }
        guard !attributes.stats.isEmpty else { return table }
        var h = Hasher()
        h.combine(table.fingerprint)
        h.combine(attributes.stats)
        let key = h.finalize()
        if let sheet = merged[key] { return sheet }
        if merged.count > 256 { merged.removeAll() }
        let sheet = table.merged(with: attributes.stats)
        merged[key] = sheet
        return sheet
    }

    /// Table lookups are cached between these calls (one frame of the system).
    func beginFrame() { frameTables = [:] }
    func endFrame() { frameTables = nil }
}

@MainActor
enum AttributeAttachment {
    private struct Entry {
        weak var world: World?
        let state: AttributeState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> AttributeState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = AttributeState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// Where this world finds stat tables.
    public var attributeState: AttributeState { AttributeAttachment.state(for: self) }

    /// The value of `stat` on `entity` (nil without `Attributes` or that stat).
    public func stat(_ stat: String, of entity: Entity) -> Float? { get(Attributes.self, for: entity)?.values[stat] }

    /// Recomputes `entity`'s stats now (when its inputs changed, or always with `force`), and
    /// updates its `Health` and `VisibleStats`. Returns the attributes after.
    @discardableResult
    public func refreshAttributes(_ entity: Entity, force: Bool = false) -> Attributes? {
        guard var a = get(Attributes.self, for: entity) else { return nil }
        let old = a
        let sheet = attributeState.sheet(for: a)
        if let sheet, force || a.inputKey(sheet) != a.computedKey { a.recompute(with: sheet) }
        store(a, old: old, sheet: sheet, for: entity)
        return a
    }

    /// Changes `entity`'s attributes with `body`, then recomputes them.
    @discardableResult
    public func modifyAttributes<R>(_ entity: Entity, _ body: (inout Attributes) throws -> R) rethrows -> R? {
        guard let result = try modify(Attributes.self, for: entity, body) else { return nil }
        refreshAttributes(entity)
        return result
    }

    /// Adds modifiers (an item equipped, an aura applied) and recomputes. False without `Attributes`.
    @discardableResult
    public func addModifiers(_ modifiers: [StatModifier], to entity: Entity) -> Bool {
        modifyAttributes(entity) { $0.modifiers += modifiers } != nil
    }

    @discardableResult
    public func addModifier(_ modifier: StatModifier, to entity: Entity) -> Bool { addModifiers([modifier], to: entity) }

    /// Removes every modifier from `source` (unequip, aura ends) and recomputes; returns how many.
    @discardableResult
    public func removeModifiers(source: String, from entity: Entity) -> Int {
        modifyAttributes(entity) { $0.removeModifiers(source: source) } ?? 0
    }

    /// Sets `entity`'s base value of `stat` (nil: back to the definition's) and recomputes.
    public func setBaseStat(_ stat: String, to value: Float?, on entity: Entity) {
        modifyAttributes(entity) { $0.base[stat] = value }
    }

    /// Takes `amount` of `pool` from `entity` if it has that much: false, changing nothing,
    /// when it hasn't (or has no such pool).
    @discardableResult
    public func spend(_ amount: Float, of pool: String, from entity: Entity) -> Bool {
        guard var a = get(Attributes.self, for: entity) else { return false }
        let old = a
        guard a.spend(amount, from: pool) else { return false }
        store(a, old: old, sheet: attributeState.sheet(for: a), for: entity)
        return true
    }

    /// Adds up to `amount` of `pool` to `entity`; returns what was added.
    @discardableResult
    public func gain(_ amount: Float, of pool: String, to entity: Entity) -> Float {
        guard var a = get(Attributes.self, for: entity) else { return 0 }
        let old = a
        let added = a.gain(amount, to: pool)
        store(a, old: old, sheet: attributeState.sheet(for: a), for: entity)
        return added
    }

    /// How `stat` on `entity` came about (for tooltips). nil without `Attributes`.
    public func statBreakdown(_ stat: String, of entity: Entity) -> StatBreakdown? {
        guard let a = get(Attributes.self, for: entity) else { return nil }
        let sheet = attributeState.sheet(for: a) ?? StatSheet.empty.merged(with: a.stats)
        var b = sheet.breakdown(of: stat, base: a.base, modifiers: a.modifiers, values: a.values)
        if let shown = a.values[stat], shown != b.value {
            // A client without the table: the replicated value is the truth.
            b.lines.append("(server value \(StatSheet.format(shown)))")
            b.value = shown
        }
        return b
    }

    /// Problems with `entity`'s attributes: its sheet's (bad formulas, cycles) and its own.
    public func attributeWarnings(of entity: Entity) -> [String] {
        guard let a = get(Attributes.self, for: entity) else { return [] }
        guard let sheet = attributeState.sheet(for: a) else {
            return ["stat table '\(a.table)' can't be read (missing, not a .table, or no stat tables are loaded here); values are left as they are"]
        }
        return sheet.warnings + a.problems(with: sheet)
    }

    /// The "attributes" system: recomputes changed entities, regenerates pools over `dt` (default
    /// this stage's delta) and updates `Health` and `VisibleStats`.
    public func updateAttributes(dt: Float? = nil) {
        let dt = dt ?? time.delta
        var entities: [Entity] = []
        query(Attributes.self) { e, _ in entities.append(e) }
        attributeState.beginFrame()
        defer { attributeState.endFrame() }
        for entity in entities {
            guard var a = get(Attributes.self, for: entity) else { continue }
            let old = a
            let sheet = attributeState.sheet(for: a)
            if let sheet, a.inputKey(sheet) != a.computedKey { a.recompute(with: sheet) }
            a.regenerate(dt)
            store(a, old: old, sheet: sheet, for: entity)
        }
    }

    /// Writes `a` back if it changed, and its effects on `Health` and `VisibleStats`.
    private func store(_ a: Attributes, old: Attributes, sheet: StatSheet?, for entity: Entity) {
        if a != old || a.computedKey != old.computedKey { add(a, to: entity) }
        if var health = get(Health.self, for: entity) {
            let before = health
            if !a.healthMaxStat.isEmpty, let value = a.values[a.healthMaxStat] {
                let newMax = Swift.max(value, 0)
                if newMax != health.max {
                    let wasFull = health.current >= health.max
                    health.max = newMax
                    if !health.dead { health.current = wasFull ? newMax : Swift.min(health.current, newMax) }
                }
            }
            for (type, stat) in a.resistanceStats { if let value = a.values[stat] { health.resistances[type] = value } }
            if health != before { add(health, to: entity) }
        }
        guard let sheet else { return }
        let shown = a.visible(with: sheet)
        if let existing = get(VisibleStats.self, for: entity) {
            if existing != shown { add(shown, to: entity) }
        } else if !shown.values.isEmpty || !shown.pools.isEmpty {
            add(shown, to: entity)
        }
    }
}
