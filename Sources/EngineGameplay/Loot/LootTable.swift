#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The `.loot` file format (ACRO_NEEDS 11): what a corpse, chest or reward drops. A table is a
// group of entries; an entry is an item, money, another `.loot` table or a nested group, with a
// chance, a weight (for "one of N" groups), a count range and conditions on the looter (level,
// class, a stat formula, a quest or flag through hooks item 12 fills). Every key is optional;
// files are written without the defaults. Rolling is pure (`LootTable.roll`); the world side
// (corpses, group rolls, money) is in LootWorld.swift.

/// A whole-number range: `3`, `"1-3"` or `{"min": 1, "max": 3}` in JSON.
public struct LootRange: Codable, Equatable, Hashable, Sendable, CustomStringConvertible {
    public var min: Int
    public var max: Int

    public init(_ min: Int, _ max: Int? = nil) {
        self.min = min
        self.max = max ?? min
    }

    public static let one = LootRange(1)

    public var description: String { min == max ? "\(min)" : "\(min)-\(max)" }

    /// `"2"`, `"1-3"`, `"1..3"`, `"1 to 3"`.
    public init?(text: String) {
        let t = text.trimmingCharacters(in: .whitespaces)
        if let n = Int(t) {
            self.init(n)
            return
        }
        for separator in ["..", " to ", "-"] {
            // A leading minus sign isn't a separator.
            guard let r = t.dropFirst().range(of: separator) else { continue }
            let a = t[t.startIndex..<r.lowerBound].trimmingCharacters(in: .whitespaces)
            let b = t[r.upperBound...].trimmingCharacters(in: .whitespaces)
            guard let lo = Int(a), let hi = Int(b) else { return nil }
            self.init(lo, hi)
            return
        }
        return nil
    }

    public func contains(_ value: Float) -> Bool { value >= Float(min) && value <= Float(max) }

    /// A uniform pick in `min...max` (`min` when the range is empty or backwards).
    public func roll(_ random: inout LootRandom) -> Int {
        guard max > min else { return min }
        return min + Int(random.next() % UInt64(max - min + 1))
    }

    private enum CodingKeys: String, CodingKey { case min, max }

    public init(from decoder: any Decoder) throws {
        if let single = try? decoder.singleValueContainer() {
            if let n = try? single.decode(Int.self) {
                self.init(n)
                return
            }
            if let d = try? single.decode(Double.self) {
                self.init(Int(d.rounded()))
                return
            }
            if let text = try? single.decode(String.self) {
                guard let parsed = LootRange(text: text) else {
                    throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "'\(text)' isn't a range (3, \"1-3\")"))
                }
                self = parsed
                return
            }
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let lo = try c.value(.min, 1)
        self.init(lo, try c.value(.max, lo))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        if min == max { try c.encode(min) } else { try c.encode(description) }
    }
}

/// A small, fast, seedable random source for loot (SplitMix64), so a preview or a test repeats.
public struct LootRandom: RandomNumberGenerator, Sendable {
    public var state: UInt64
    public init(seed: UInt64) { state = seed }
    public mutating func next() -> UInt64 {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 31)
    }
    /// A uniform number in [0, 1).
    public mutating func unit() -> Double { Double(next() >> 11) / Double(1 << 53) }
    /// True `percent`% of the time.
    public mutating func chance(_ percent: Double) -> Bool { percent >= 100 || (percent > 0 && unit() * 100 < percent) }
}

/// One line of a loot table. Exactly one of `item`, `money`, `table` or `entries` is what it
/// gives; an entry with none of them gives nothing (a "nothing" choice in a pick group).
public struct LootEntry: Codable, Equatable, Sendable {
    /// An item id (a row of the looter's item table).
    public var item: String
    /// Money (the smallest coin) instead of an item.
    public var money: LootRange?
    /// Another `.loot` table to roll (a path under `Assets/`), `count` times.
    public var table: String
    /// A nested group, rolled `count` times (`pick` says how).
    public var entries: [LootEntry]
    /// For a nested group: 0 rolls each entry on its own `chance`; n picks n entries by `weight`
    /// (their own chances aren't rolled; entries whose conditions fail aren't candidates).
    public var pick: Int
    /// Percent (0-100) that this entry drops at all (default 100).
    public var chance: Double
    /// Its share in a pick group (default 1).
    public var weight: Double
    /// How many of the item (or times to roll a table or group).
    public var count: LootRange
    // Conditions on the looter (all must hold):
    /// The looter's `level` stat in this range.
    public var level: LootRange?
    /// Classes (`Inventory.characterClass`) that get it; empty: any.
    public var classes: [String]
    /// A stat formula over the looter's stats that must be non-zero: `strength >= 20`.
    public var requires: String
    /// A quest the looter must have (item 12 answers through `world.loot.hasQuest`). Makes the
    /// entry per-player: each such player rolls it for themselves and only they see it.
    public var quest: String
    /// A game flag the looter must have (`world.loot.hasFlag`).
    public var flag: String
    /// Each eligible player rolls it for themselves and gets their own copy (quest items).
    public var perPlayer: Bool
    /// Per-instance data for the dropped item (a random suffix, a source).
    public var properties: [String: String]

    public init(item: String = "", money: LootRange? = nil, table: String = "", entries: [LootEntry] = [], pick: Int = 0, chance: Double = 100,
                weight: Double = 1, count: LootRange = .one, level: LootRange? = nil, classes: [String] = [], requires: String = "",
                quest: String = "", flag: String = "", perPlayer: Bool = false, properties: [String: String] = [:]) {
        self.item = item
        self.money = money
        self.table = table
        self.entries = entries
        self.pick = pick
        self.chance = chance
        self.weight = weight
        self.count = count
        self.level = level
        self.classes = classes
        self.requires = requires
        self.quest = quest
        self.flag = flag
        self.perPlayer = perPlayer
        self.properties = properties
    }

    public static func item(_ id: String, chance: Double = 100, count: LootRange = .one, weight: Double = 1) -> LootEntry {
        LootEntry(item: id, chance: chance, weight: weight, count: count)
    }

    public static func group(pick: Int = 1, chance: Double = 100, _ entries: [LootEntry]) -> LootEntry {
        LootEntry(entries: entries, pick: pick, chance: chance)
    }

    /// Whether each player rolls it for themselves (a quest item or `perPlayer`).
    public var isPersonal: Bool { perPlayer || !quest.isEmpty }
    public var hasConditions: Bool { level != nil || !classes.isEmpty || !requires.isEmpty || !quest.isEmpty || !flag.isEmpty }

    private enum CodingKeys: String, CodingKey {
        case item, money, table, entries, pick, chance, weight, count, level, classes, requires, quest, flag, perPlayer, properties
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = LootEntry()
        var classes: [String] = []
        if let list = try? c.decodeIfPresent([String].self, forKey: .classes) {
            classes = list
        } else if let text = try c.decodeIfPresent(String.self, forKey: .classes) {
            classes = text.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
        }
        self.init(item: try c.value(.item, d.item), money: try c.decodeIfPresent(LootRange.self, forKey: .money), table: try c.value(.table, d.table),
                  entries: try c.value(.entries, d.entries), pick: try c.value(.pick, d.pick), chance: try c.value(.chance, d.chance),
                  weight: try c.value(.weight, d.weight), count: try c.value(.count, d.count), level: try c.decodeIfPresent(LootRange.self, forKey: .level),
                  classes: classes, requires: try c.value(.requires, d.requires), quest: try c.value(.quest, d.quest),
                  flag: try c.value(.flag, d.flag), perPlayer: try c.value(.perPlayer, d.perPlayer), properties: try c.value(.properties, d.properties))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let d = LootEntry(), full = false
        try c.encode(item, forKey: .item, unless: d.item, full)
        try c.encodeIfPresent(money, forKey: .money)
        try c.encode(table, forKey: .table, unless: d.table, full)
        try c.encode(entries, forKey: .entries, unless: d.entries, full)
        try c.encode(pick, forKey: .pick, unless: d.pick, full)
        try c.encode(chance, forKey: .chance, unless: d.chance, full)
        try c.encode(weight, forKey: .weight, unless: d.weight, full)
        try c.encode(count, forKey: .count, unless: d.count, full)
        try c.encodeIfPresent(level, forKey: .level)
        try c.encode(classes, forKey: .classes, unless: d.classes, full)
        try c.encode(requires, forKey: .requires, unless: d.requires, full)
        try c.encode(quest, forKey: .quest, unless: d.quest, full)
        try c.encode(flag, forKey: .flag, unless: d.flag, full)
        try c.encode(perPlayer, forKey: .perPlayer, unless: d.perPlayer, full)
        try c.encode(properties, forKey: .properties, unless: d.properties, full)
    }

    /// "60% wolfPelt ×1-3", "25% one of 3", "money 10-20", "Loot/Common.loot".
    public var summary: String {
        var parts: [String] = []
        if chance < 100 { parts.append("\(LootTable.percent(chance))%") }
        if !item.isEmpty {
            parts.append(item + (count == .one ? "" : " ×\(count)"))
        } else if let money {
            parts.append("money \(money)")
        } else if !table.isEmpty {
            parts.append(table + (count == .one ? "" : " ×\(count)"))
        } else if !entries.isEmpty {
            parts.append((pick > 0 ? "\(pick == 1 ? "one" : "\(pick)") of \(entries.count)" : "group of \(entries.count)") + (count == .one ? "" : " ×\(count)"))
        } else {
            parts.append("nothing")
        }
        if weight != 1 { parts.append("weight \(LootTable.percent(weight))") }
        if let level { parts.append("level \(level)") }
        if !classes.isEmpty { parts.append(classes.joined(separator: "/")) }
        if !requires.isEmpty { parts.append("if \(requires)") }
        if !quest.isEmpty { parts.append("quest \(quest)") }
        if !flag.isEmpty { parts.append("flag \(flag)") }
        if perPlayer { parts.append("per player") }
        return parts.joined(separator: " · ")
    }
}

/// A `.loot` file: entries rolled `rolls` times, plus optional money.
public struct LootTable: Codable, Equatable, Sendable {
    public var name: String
    public var description: String
    /// The item table its item ids come from (only for warnings; the looter's inventory table is used).
    public var itemTable: String
    /// Times the entries are rolled (default 1).
    public var rolls: Int
    /// 0: each entry rolls its own chance; n: n entries picked by weight per roll.
    public var pick: Int
    public var entries: [LootEntry]
    /// Money dropped (the smallest coin), `moneyChance` percent of the time.
    public var money: LootRange?
    public var moneyChance: Double

    public init(name: String = "", description: String = "", itemTable: String = "", rolls: Int = 1, pick: Int = 0, entries: [LootEntry] = [],
                money: LootRange? = nil, moneyChance: Double = 100) {
        self.name = name
        self.description = description
        self.itemTable = itemTable
        self.rolls = rolls
        self.pick = pick
        self.entries = entries
        self.money = money
        self.moneyChance = moneyChance
    }

    private enum CodingKeys: String, CodingKey { case name, description, itemTable, rolls, pick, entries, money, moneyChance }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = LootTable()
        self.init(name: try c.value(.name, d.name), description: try c.value(.description, d.description), itemTable: try c.value(.itemTable, d.itemTable),
                  rolls: try c.value(.rolls, d.rolls), pick: try c.value(.pick, d.pick), entries: try c.value(.entries, d.entries),
                  money: try c.decodeIfPresent(LootRange.self, forKey: .money), moneyChance: try c.value(.moneyChance, d.moneyChance))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let d = LootTable(), full = false
        try c.encode(name, forKey: .name, unless: d.name, full)
        try c.encode(description, forKey: .description, unless: d.description, full)
        try c.encode(itemTable, forKey: .itemTable, unless: d.itemTable, full)
        try c.encode(rolls, forKey: .rolls, unless: d.rolls, full)
        try c.encode(pick, forKey: .pick, unless: d.pick, full)
        try c.encode(entries, forKey: .entries)
        try c.encodeIfPresent(money, forKey: .money)
        try c.encode(moneyChance, forKey: .moneyChance, unless: d.moneyChance, full)
    }

    public static func decode(_ data: Data) throws -> LootTable { try AssetJSON.decoder().decode(LootTable.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    static func percent(_ value: Double) -> String {
        value == value.rounded() ? String(Int(value)) : String(format: "%.3g", value)
    }

    /// The deepest nesting followed through table references (a guard against cycles).
    public static let maxDepth = 8
}

// MARK: Rolling

/// Who a roll is for: what conditions are checked against. `anyone` passes every condition.
public struct LootLooter {
    public var level: Float?
    public var characterClass: String
    public var stats: [String: Float]
    public var hasQuest: (String) -> Bool
    public var hasFlag: (String) -> Bool
    /// Every condition passes (previews without a looter, chests with no rules).
    public var passesEverything: Bool

    public init(level: Float? = nil, characterClass: String = "", stats: [String: Float] = [:], quests: Set<String> = [], flags: Set<String> = []) {
        self.level = level
        self.characterClass = characterClass
        self.stats = stats
        hasQuest = { quests.contains($0) }
        hasFlag = { flags.contains($0) }
        passesEverything = false
    }

    public init(level: Float?, characterClass: String, stats: [String: Float], hasQuest: @escaping (String) -> Bool, hasFlag: @escaping (String) -> Bool) {
        self.level = level
        self.characterClass = characterClass
        self.stats = stats
        self.hasQuest = hasQuest
        self.hasFlag = hasFlag
        passesEverything = false
    }

    public static var anyone: LootLooter {
        var looter = LootLooter()
        looter.passesEverything = true
        return looter
    }

    /// Whether `entry`'s conditions hold for this looter.
    public func meets(_ entry: LootEntry) -> Bool {
        if passesEverything { return true }
        if let range = entry.level, !range.contains(level ?? stats["level"] ?? 1) { return false }
        if !entry.classes.isEmpty, !entry.classes.contains(where: { $0.lowercased() == characterClass.lowercased() }) { return false }
        if !entry.requires.isEmpty {
            guard let formula = try? StatFormula(entry.requires) else { return false }
            if formula.evaluate({ stats[$0] ?? 0 }) == 0 { return false }
        }
        if !entry.quest.isEmpty, !hasQuest(entry.quest) { return false }
        if !entry.flag.isEmpty, !hasFlag(entry.flag) { return false }
        return true
    }
}

/// What one roll dropped.
public struct LootDrop: Equatable, Sendable {
    public var items: [ItemGrant]
    public var money: Int

    public init(items: [ItemGrant] = [], money: Int = 0) {
        self.items = items
        self.money = money
    }

    public var isEmpty: Bool { items.isEmpty && money == 0 }

    /// Adds `count` of `item`, onto a grant of the same item and properties.
    public mutating func add(_ item: String, count: Int, properties: [String: String] = [:]) {
        guard count > 0, !item.isEmpty else { return }
        if let i = items.firstIndex(where: { $0.item == item && $0.properties == properties }) {
            items[i].count += count
        } else {
            items.append(ItemGrant(item, count: count, properties: properties))
        }
    }

    public mutating func add(_ other: LootDrop) {
        for grant in other.items { add(grant.item, count: grant.count, properties: grant.properties) }
        money += other.money
    }
}

/// Which entries a roll keeps: the shared contents (everything but per-player entries) or one
/// player's own (per-player and quest entries only). Chances are rolled on the way down either way.
public enum LootPass: Sendable {
    case shared, personal, all

    func keeps(_ entry: LootEntry) -> Bool {
        switch self {
        case .shared: !entry.isPersonal
        case .personal: entry.isPersonal
        case .all: true
        }
    }
}

extension LootTable {
    /// Rolls the table once for `looter`. `resolve` finds referenced tables by path. Money is
    /// part of the shared pass only.
    public func roll(for looter: LootLooter = .anyone, pass: LootPass = .all, random: inout LootRandom,
                     resolve: @escaping (String) -> LootTable? = { _ in nil }) -> LootDrop {
        var drop = LootDrop()
        var roller = LootRoller(looter: looter, pass: pass, resolve: resolve)
        roller.rollTable(self, depth: 0, into: &drop, random: &random)
        return drop
    }

    /// Rolls the table `rolls` times and reports how often each item and money dropped.
    public func simulate(rolls: Int, seed: UInt64 = 1, for looter: LootLooter = .anyone, pass: LootPass = .all,
                         resolve: @escaping (String) -> LootTable? = { _ in nil }) -> LootPreview {
        var random = LootRandom(seed: seed)
        var counts: [String: (drops: Int, total: Int, min: Int, max: Int)] = [:]
        var moneyDrops = 0, moneyTotal = 0, empty = 0
        let n = Swift.max(1, rolls)
        for _ in 0..<n {
            let drop = roll(for: looter, pass: pass, random: &random, resolve: resolve)
            if drop.isEmpty { empty += 1 }
            if drop.money > 0 {
                moneyDrops += 1
                moneyTotal += drop.money
            }
            var perItem: [String: Int] = [:]
            for grant in drop.items { perItem[grant.item, default: 0] += grant.count }
            for (item, count) in perItem {
                var c = counts[item] ?? (0, 0, Int.max, 0)
                c.drops += 1
                c.total += count
                c.min = Swift.min(c.min, count)
                c.max = Swift.max(c.max, count)
                counts[item] = c
            }
        }
        let items = counts.map { item, c in
            LootPreview.Item(item: item, rate: Double(c.drops) / Double(n), averageCount: Double(c.total) / Double(c.drops), minCount: c.min, maxCount: c.max)
        }.sorted { $0.rate != $1.rate ? $0.rate > $1.rate : $0.item < $1.item }
        return LootPreview(rolls: n, items: items, moneyRate: Double(moneyDrops) / Double(n),
                           averageMoney: moneyDrops > 0 ? Double(moneyTotal) / Double(moneyDrops) : 0, emptyRate: Double(empty) / Double(n))
    }
}

/// `LootTable.simulate`'s report.
public struct LootPreview: Codable, Equatable, Sendable {
    public struct Item: Codable, Equatable, Sendable {
        public var item: String
        /// The fraction of rolls it dropped in (0-1).
        public var rate: Double
        /// How many dropped when it did.
        public var averageCount: Double
        public var minCount: Int
        public var maxCount: Int
    }
    public var rolls: Int
    public var items: [Item]
    /// The fraction of rolls that dropped money, and the average amount when they did.
    public var moneyRate: Double
    public var averageMoney: Double
    /// The fraction of rolls that dropped nothing.
    public var emptyRate: Double

    /// "wolfPelt 60.1% (×1-3, avg 2)".
    public var lines: [String] {
        var out = items.map { i in
            "\(i.item) \(String(format: "%.1f", i.rate * 100))%" + (i.maxCount > 1 ? " (×\(i.minCount)-\(i.maxCount), avg \(String(format: "%.2g", i.averageCount)))" : "")
        }
        if moneyRate > 0 { out.append("money \(String(format: "%.1f", moneyRate * 100))% (avg \(String(format: "%.1f", averageMoney)))") }
        out.append("nothing \(String(format: "%.1f", emptyRate * 100))%")
        return out
    }
}

private struct LootRoller {
    let looter: LootLooter
    let pass: LootPass
    let resolve: (String) -> LootTable?

    mutating func rollTable(_ table: LootTable, depth: Int, into drop: inout LootDrop, random: inout LootRandom) {
        for _ in 0..<Swift.max(0, table.rolls) {
            rollGroup(table.entries, pick: table.pick, depth: depth, into: &drop, random: &random)
        }
        if pass != .personal, let money = table.money, random.chance(table.moneyChance) {
            drop.money += Swift.max(0, money.roll(&random))
        }
    }

    mutating func rollGroup(_ entries: [LootEntry], pick: Int, depth: Int, into drop: inout LootDrop, random: inout LootRandom) {
        if pick <= 0 {
            for entry in entries where random.chance(entry.chance) && looter.meets(entry) {
                apply(entry, depth: depth, into: &drop, random: &random)
            }
            return
        }
        let candidates = entries.filter { $0.weight > 0 && looter.meets($0) }
        let total = candidates.reduce(0) { $0 + $1.weight }
        guard total > 0 else { return }
        for _ in 0..<pick {
            var x = random.unit() * total
            var chosen = candidates[candidates.count - 1]
            for c in candidates {
                if x < c.weight {
                    chosen = c
                    break
                }
                x -= c.weight
            }
            apply(chosen, depth: depth, into: &drop, random: &random)
        }
    }

    mutating func apply(_ entry: LootEntry, depth: Int, into drop: inout LootDrop, random: inout LootRandom) {
        // A personal entry's whole subtree belongs to the personal pass.
        if entry.isPersonal, pass == .shared { return }
        let inner = entry.isPersonal ? LootRoller(looter: looter, pass: .all, resolve: resolve) : self
        if !entry.item.isEmpty {
            if pass == .personal && !entry.isPersonal { return }
            drop.add(entry.item, count: entry.count.roll(&random), properties: entry.properties)
        } else if let money = entry.money {
            if pass == .personal && !entry.isPersonal { return }
            drop.money += Swift.max(0, money.roll(&random))
        } else if !entry.table.isEmpty {
            guard depth < LootTable.maxDepth, let table = resolve(entry.table) else { return }
            var roller = inner
            for _ in 0..<Swift.max(0, entry.count.roll(&random)) { roller.rollTable(table, depth: depth + 1, into: &drop, random: &random) }
        } else if !entry.entries.isEmpty {
            guard depth < LootTable.maxDepth else { return }
            var roller = inner
            for _ in 0..<Swift.max(0, entry.count.roll(&random)) {
                roller.rollGroup(entry.entries, pick: entry.pick, depth: depth + 1, into: &drop, random: &random)
            }
        }
    }
}

// MARK: Problems

extension LootTable {
    /// Problems with the table: impossible numbers, entries giving two things, formulas that don't
    /// parse, referenced tables that don't exist (`exists`, nil skips it) or that are this file
    /// (`path`), items not in `items` (when given).
    public func problems(exists: ((String) -> Bool)? = nil, path: String = "", items: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        if rolls < 1 { out.append("rolls is \(rolls): the table drops nothing") }
        if pick < 0 { out.append("pick is negative") }
        if let money { out.append(contentsOf: Self.rangeProblems(money, "money")) }
        if moneyChance < 0 || moneyChance > 100 { out.append("moneyChance \(Self.percent(moneyChance)) is outside 0-100") }
        if pick > 0, !entries.contains(where: { $0.weight > 0 }) { out.append("pick \(pick) but no entry has a weight above 0") }
        if entries.isEmpty, money == nil { out.append("the table has no entries and no money") }
        if !itemTable.isEmpty, let exists, !exists(itemTable) { out.append("itemTable '\(itemTable)' isn't in the project") }
        for (i, entry) in entries.enumerated() {
            out += Self.entryProblems(entry, at: "entries.\(i)", inPick: pick > 0, depth: 1, exists: exists, path: path, items: items)
        }
        return out
    }

    static func rangeProblems(_ range: LootRange, _ name: String) -> [String] {
        var out: [String] = []
        if range.min > range.max { out.append("\(name) \(range.min)-\(range.max): min is above max") }
        if range.min < 0 { out.append("\(name) is negative") }
        return out
    }

    static func entryProblems(_ e: LootEntry, at key: String, inPick: Bool, depth: Int, exists: ((String) -> Bool)?, path: String,
                              items: ((String) -> Bool)?) -> [String] {
        var out: [String] = []
        let gives = [!e.item.isEmpty, e.money != nil, !e.table.isEmpty, !e.entries.isEmpty].filter { $0 }.count
        if gives > 1 { out.append("\(key): give one of item, money, table or entries (it has \(gives))") }
        if e.chance < 0 || e.chance > 100 { out.append("\(key): chance \(percent(e.chance)) is outside 0-100") }
        if inPick, e.chance != 100 { out.append("\(key): chance isn't rolled inside a pick group (use weight)") }
        if e.weight < 0 { out.append("\(key): weight is negative") }
        out += rangeProblems(e.count, "\(key): count")
        if let money = e.money { out += rangeProblems(money, "\(key): money") }
        if let level = e.level, level.min > level.max { out.append("\(key): level \(level.min)-\(level.max): min is above max") }
        if !e.requires.isEmpty {
            do { _ = try StatFormula(e.requires) } catch { out.append("\(key): requires '\(e.requires)' doesn't parse: \(error)") }
        }
        if !e.item.isEmpty, let items, !items(e.item) { out.append("\(key): no item '\(e.item)' in the item table") }
        if !e.table.isEmpty {
            if !path.isEmpty, Self.samePath(e.table, path) { out.append("\(key): the table refers to itself") }
            if let exists, !exists(e.table) { out.append("\(key): table '\(e.table)' isn't in the project") }
            if !e.table.lowercased().hasSuffix(".loot"), !e.table.hasPrefix("asset:") { out.append("\(key): table '\(e.table)' isn't a .loot file") }
        }
        if e.pick < 0 { out.append("\(key): pick is negative") }
        if e.pick > 0, e.entries.isEmpty { out.append("\(key): pick \(e.pick) without entries") }
        if e.pick > 0, !e.entries.isEmpty, !e.entries.contains(where: { $0.weight > 0 }) { out.append("\(key): no entry has a weight above 0") }
        if !e.properties.isEmpty, e.item.isEmpty { out.append("\(key): properties only apply to an item") }
        if depth >= maxDepth, !e.entries.isEmpty { out.append("\(key): nested deeper than \(maxDepth) groups (deeper ones don't roll)") }
        for (i, child) in e.entries.enumerated() {
            out += entryProblems(child, at: "\(key).entries.\(i)", inPick: e.pick > 0, depth: depth + 1, exists: exists, path: path, items: items)
        }
        return out
    }

    static func samePath(_ a: String, _ b: String) -> Bool {
        func norm(_ s: String) -> String { (s.hasPrefix("Assets/") ? String(s.dropFirst(7)) : s).lowercased() }
        return norm(a) == norm(b)
    }

    /// Every item id the table names (not following references).
    public var itemIDs: [String] {
        var out: [String] = []
        func walk(_ entries: [LootEntry]) {
            for e in entries {
                if !e.item.isEmpty, !out.contains(e.item) { out.append(e.item) }
                walk(e.entries)
            }
        }
        walk(entries)
        return out
    }

    /// Every table path the table refers to.
    public var tableReferences: [String] {
        var out: [String] = []
        func walk(_ entries: [LootEntry]) {
            for e in entries {
                if !e.table.isEmpty, !out.contains(e.table) { out.append(e.table) }
                walk(e.entries)
            }
        }
        walk(entries)
        return out
    }

    /// One line per entry, nested ones indented.
    public var outline: [String] {
        var out: [String] = []
        func walk(_ entries: [LootEntry], _ indent: String) {
            for (i, e) in entries.enumerated() {
                out.append("\(indent)\(i): \(e.summary)")
                walk(e.entries, indent + "  ")
            }
        }
        if let money { out.append("money \(money)" + (moneyChance < 100 ? " (\(Self.percent(moneyChance))%)" : "")) }
        walk(entries, "")
        return out
    }

    /// "Ogre Boss: 6 entries, 2 rolls, pick 1, money 50-120".
    public var summaryLine: String {
        var parts = ["\(entries.count) entr\(entries.count == 1 ? "y" : "ies")"]
        if rolls != 1 { parts.append("\(rolls) rolls") }
        if pick > 0 { parts.append("pick \(pick) by weight") }
        if let money { parts.append("money \(money)") }
        let personal = entries.contains { $0.isPersonal }
        if personal { parts.append("per-player entries") }
        return (name.isEmpty ? "" : "\(name): ") + parts.joined(separator: ", ")
    }
}
