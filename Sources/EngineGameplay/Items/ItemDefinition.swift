#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Items (ACRO_NEEDS 10): what an item *is*. Definitions come from item tables (a `.table` data
// table, EngineAssets/Assets/ItemTable.swift) or code (`world.items.register`); instances (what a
// player *has*: a stack of 12 potions, a sword at 80% durability bound to its owner) are in
// Inventory.swift, and the operations on them in InventoryOperations.swift.

/// How rare an item is (the color of its name).
public enum ItemQuality: String, Codable, CaseIterable, Sendable, Comparable {
    case poor, common, uncommon, rare, epic, legendary, artifact

    public var rank: Int { Self.allCases.firstIndex(of: self)! }
    public static func < (a: Self, b: Self) -> Bool { a.rank < b.rank }
}

/// Where an item can be equipped (its kind, not the equipment slot: a ring goes in `finger1` or
/// `finger2`, a one-hand weapon in either hand). `none`: it can't be equipped.
public enum ItemSlot: String, Codable, CaseIterable, Sendable {
    case none = ""
    case head, neck, shoulders, back, chest, shirt, tabard, wrists, hands, waist, legs, feet
    case finger, trinket
    case oneHand, mainHand, offHand, twoHand, ranged
    /// A bag: equipped in a bag slot it adds a container of `ItemDefinition.bagSlots` slots.
    case bag

    /// The equipment slots it may go in (in the order equip tries them).
    public func equipmentSlots(bagSlots: Int) -> [String] {
        switch self {
        case .none: []
        case .finger: ["finger1", "finger2"]
        case .trinket: ["trinket1", "trinket2"]
        case .oneHand: ["mainHand", "offHand"]
        case .mainHand, .twoHand: ["mainHand"]
        case .offHand: ["offHand"]
        case .bag: (0..<bagSlots).map { "bag\($0 + 1)" }
        default: [rawValue]
        }
    }

    /// Whether an item in it is held: a `weapon` on it fires (one hand, main hand, off hand, two hand, ranged).
    public var holdsWeapon: Bool { [.oneHand, .mainHand, .offHand, .twoHand, .ranged].contains(self) }

    /// The bone its visual hangs on by default (humanoid Character Builder bones).
    public var defaultBone: String {
        switch self {
        case .head: "head"
        case .neck, .chest, .shirt, .tabard, .back, .shoulders: "chest"
        case .wrists, .hands: "hand.L"
        case .waist, .legs: "hips"
        case .feet: "foot.L"
        case .oneHand, .mainHand, .twoHand: "hand.R"
        case .offHand: "hand.L"
        case .ranged: "chest"
        default: ""
        }
    }
}

/// When an item becomes soulbound to whoever has it (it can't be dropped or given away then).
public enum ItemBind: String, Codable, CaseIterable, Sendable {
    case none = ""
    /// When it enters an inventory (looted, granted).
    case pickup
    /// When it is first equipped.
    case equip
    /// When it is first used.
    case use
}

/// One stat an item gives while equipped: a `StatModifier` without a source (the source is
/// `item:<instance id>`). Item tables write them as text: `strength +10, critChance +5%, armor x1.1, moveSpeed =7`.
public struct ItemStat: Codable, Equatable, Hashable, Sendable {
    public var stat: String
    public var kind: StatModifierKind
    public var value: Float

    public init(_ stat: String, _ value: Float, kind: StatModifierKind = .add) {
        self.stat = stat
        self.kind = kind
        self.value = value
    }

    /// The text form: `strength +10`, `critChance +5%`, `armor x1.1`, `moveSpeed =7`.
    public var text: String {
        let number = value == value.rounded() ? String(Int(value)) : String(value)
        switch kind {
        case .add: return "\(stat) \(value < 0 ? "" : "+")\(number)"
        case .percent: return "\(stat) \(value < 0 ? "" : "+")\(number)%"
        case .multiply: return "\(stat) x\(number)"
        case .override: return "\(stat) =\(number)"
        }
    }

    /// Parses a list like `strength +10, critChance +5%; armor x1.1, moveSpeed =7` (`,` or `;`
    /// between entries; `+`/`-` add, a trailing `%` makes a percent, `x` or `*` multiplies, `=`
    /// overrides; a bare number adds). Entries that don't parse are reported and skipped.
    public static func parseList(_ text: String) -> (stats: [ItemStat], problems: [String]) {
        var stats: [ItemStat] = [], problems: [String] = []
        for raw in text.split(whereSeparator: { $0 == "," || $0 == ";" || $0 == "\n" }) {
            let entry = raw.trimmingCharacters(in: .whitespaces)
            if entry.isEmpty { continue }
            if let stat = parse(entry) { stats.append(stat) } else { problems.append("'\(entry)' isn't a stat and a value (strength +10, critChance +5%, armor x1.1, speed =7)") }
        }
        return (stats, problems)
    }

    /// One entry (see `parseList`).
    public static func parse(_ entry: String) -> ItemStat? {
        let chars = Array(entry)
        var i = 0
        func isNameChar(_ c: Character, first: Bool) -> Bool { c.isLetter || c == "_" || (!first && (c.isNumber || c == ".")) }
        guard i < chars.count, isNameChar(chars[i], first: true) else { return nil }
        while i < chars.count, isNameChar(chars[i], first: false) { i += 1 }
        let name = String(chars[0..<i])
        var rest = String(chars[i...]).trimmingCharacters(in: .whitespaces)
        var kind = StatModifierKind.add
        if rest.hasPrefix("x") || rest.hasPrefix("*") || rest.hasPrefix("×") {
            kind = .multiply
            rest.removeFirst()
        } else if rest.hasPrefix("=") {
            kind = .override
            rest.removeFirst()
        }
        rest = rest.trimmingCharacters(in: .whitespaces)
        if kind == .add, rest.hasSuffix("%") {
            kind = .percent
            rest.removeLast()
        }
        if rest.hasPrefix("+") { rest.removeFirst() }
        guard let value = Float(rest.trimmingCharacters(in: .whitespaces)), value.isFinite else { return nil }
        return ItemStat(name, value, kind: kind)
    }
}

/// What an item is: the row of an item table (or registered in code). Every key is optional.
public struct ItemDefinition: Codable, Equatable, Sendable {
    /// The row id: how instances, grants and loot name it.
    public var id: String
    public var name: String
    public var description: String
    /// An image asset (path under Assets/ or "asset:<id>").
    public var icon: String
    public var quality: ItemQuality
    /// How many fit in one slot (1: doesn't stack).
    public var stackSize: Int
    public var slot: ItemSlot
    /// Stat modifiers while equipped (and not broken).
    public var stats: [ItemStat]
    /// An `.ability` cast when the item is used (a potion's heal, a scroll's buff).
    public var useAbility: String
    /// Using it takes one from the stack (potions); false for reusable items (a hearthstone).
    public var consumeOnUse: Bool
    public var bind: ItemBind
    /// Only one may be owned (in bags and equipped).
    public var unique: Bool
    /// The most durability (0: it doesn't wear). At 0 durability its stats stop applying.
    public var durability: Int
    /// What a vendor pays (item 11, vendors).
    public var sellPrice: Int
    /// Weight of one (each of a stack counts); an inventory with a weight limit refuses what
    /// would take it over (`Inventory.maxWeight`, or the `carryWeight` stat). 0: weightless.
    public var weight: Double
    /// The `level` stat needed to equip or use it.
    public var level: Int
    /// Classes that may equip or use it (`Inventory.characterClass`); empty: every class.
    public var classes: [String]
    /// A condition over the character's stats (the stat formula language), e.g. `strength >= 20`; empty: none.
    public var requires: String
    /// A bag's number of slots.
    public var bagSlots: Int
    /// What it looks like equipped: a `.meshbuild` (path under Assets/) attached to `bone`.
    public var visual: String
    /// The bone the visual hangs on (empty: the slot's default, `ItemSlot.defaultBone`).
    public var bone: String
    /// How it looks on a character with a `CharacterAppearance` (ItemLook.swift): body regions it
    /// covers, the skinned shell over them, hiding hair, dye channels, per-race visuals, sheath.
    /// Not in `init`'s parameters: set it after.
    public var look = ItemLook()
    /// A `.weapon` it fires while equipped in a hand or ranged slot (Roadmap 6B, Weapons/): the
    /// wielder's `Weapon` component uses it when it names no weapon of its own.
    public var weapon: String

    public init(id: String, name: String = "", description: String = "", icon: String = "", quality: ItemQuality = .common,
                stackSize: Int = 1, slot: ItemSlot = .none, stats: [ItemStat] = [], useAbility: String = "", consumeOnUse: Bool = true,
                bind: ItemBind = .none, unique: Bool = false, durability: Int = 0, sellPrice: Int = 0, level: Int = 0, classes: [String] = [],
                requires: String = "", bagSlots: Int = 0, visual: String = "", bone: String = "", weight: Double = 0, weapon: String = "") {
        self.id = id
        self.weapon = weapon
        self.weight = weight
        self.name = name
        self.description = description
        self.icon = icon
        self.quality = quality
        self.stackSize = stackSize
        self.slot = slot
        self.stats = stats
        self.useAbility = useAbility
        self.consumeOnUse = consumeOnUse
        self.bind = bind
        self.unique = unique
        self.durability = durability
        self.sellPrice = sellPrice
        self.level = level
        self.classes = classes
        self.requires = requires
        self.bagSlots = bagSlots
        self.visual = visual
        self.bone = bone
    }

    private enum CodingKeys: String, CodingKey {
        case id, name, description, icon, quality, stackSize, slot, stats, useAbility, consumeOnUse, bind, unique, durability, sellPrice
        case level, classes, requires, bagSlots, visual, bone, look, weight, weapon
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = ItemDefinition(id: "")
        self.init(id: try c.value(.id, d.id), name: try c.value(.name, d.name), description: try c.value(.description, d.description),
                  icon: try c.value(.icon, d.icon), quality: try c.value(.quality, d.quality), stackSize: try c.value(.stackSize, d.stackSize),
                  slot: try c.value(.slot, d.slot), stats: try c.value(.stats, d.stats), useAbility: try c.value(.useAbility, d.useAbility),
                  consumeOnUse: try c.value(.consumeOnUse, d.consumeOnUse), bind: try c.value(.bind, d.bind), unique: try c.value(.unique, d.unique),
                  durability: try c.value(.durability, d.durability), sellPrice: try c.value(.sellPrice, d.sellPrice), level: try c.value(.level, d.level),
                  classes: try c.value(.classes, d.classes), requires: try c.value(.requires, d.requires), bagSlots: try c.value(.bagSlots, d.bagSlots),
                  visual: try c.value(.visual, d.visual), bone: try c.value(.bone, d.bone), weight: try c.value(.weight, d.weight),
                  weapon: try c.value(.weapon, d.weapon))
        look = try c.value(.look, ItemLook())
    }

    /// The name shown to players (the id when it has none).
    public var displayName: String { name.isEmpty ? id : name }
    /// At least 1.
    public var maxStack: Int { max(1, stackSize) }
    public var isEquippable: Bool { slot != .none }
    public var isBag: Bool { slot == .bag && bagSlots > 0 }
    /// The bone its visual hangs on.
    public var visualBone: String { bone.isEmpty ? slot.defaultBone : bone }

    /// Problems with the definition alone (item tables add cross references: abilities, icons, visuals).
    public var problems: [String] {
        var result: [String] = []
        if stackSize < 1 { result.append("stack size \(stackSize) is below 1") }
        if isEquippable, stackSize > 1 { result.append("an equippable item stacks (\(stackSize)); equipment holds one") }
        if slot == .bag, bagSlots < 1 { result.append("a bag needs bagSlots above 0") }
        if slot != .bag, bagSlots > 0 { result.append("bagSlots is set but the slot isn't 'bag'") }
        if bagSlots > Inventory.maxContainerSize { result.append("bagSlots \(bagSlots) is above \(Inventory.maxContainerSize)") }
        if unique, stackSize > 1 { result.append("a unique item stacks (\(stackSize)); only one may be owned") }
        if durability < 0 { result.append("durability is negative") }
        if weight < 0 || !weight.isFinite { result.append("weight \(weight) is negative") }
        if !stats.isEmpty, !isEquippable { result.append("it has stats but can't be equipped (no slot)") }
        if !requires.isEmpty {
            do { _ = try StatFormula(requires) } catch { result.append("requires: \(error)") }
        }
        if !visual.isEmpty, !isEquippable { result.append("it has a visual but can't be equipped") }
        if look != ItemLook(), !isEquippable { result.append("it has a look (covers, shell, dye, visuals, sheath) but can't be equipped") }
        if isEquippable { result += look.problems(slot: slot) }
        if !weapon.isEmpty, !slot.holdsWeapon {
            result.append("it names a weapon but its slot (\(slot == .none ? "none" : slot.rawValue)) isn't a hand or ranged slot")
        }
        return result
    }
}

/// A set of item definitions by id (one item table, or the items registered in code).
public struct ItemCatalog: Equatable, Sendable {
    public var items: [String: ItemDefinition]
    /// Problems found reading it (item table warnings).
    public var problems: [String]

    public init(_ definitions: [ItemDefinition] = [], problems: [String] = []) {
        var items: [String: ItemDefinition] = [:]
        for d in definitions where items[d.id] == nil { items[d.id] = d }
        self.items = items
        self.problems = problems
    }

    public subscript(id: String) -> ItemDefinition? { items[id] }
}

/// Items to put in an inventory: what `World.grantItems` takes (loot, quest rewards, vendors and
/// tools call it). `properties` seeds each new instance's per-instance data (a random suffix, an enchant).
public struct ItemGrant: Codable, Equatable, Hashable, Sendable {
    public var item: String
    public var count: Int
    public var properties: [String: String]

    public init(_ item: String, count: Int = 1, properties: [String: String] = [:]) {
        self.item = item
        self.count = count
        self.properties = properties
    }

    private enum CodingKeys: String, CodingKey { case item, count, properties }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(try c.value(.item, ""), count: try c.value(.count, 1), properties: try c.value(.properties, [:]))
    }
}
