#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Item instances, inventories and equipment (ACRO_NEEDS 10). An `Inventory` component holds a
// character's backpack, the bags it has equipped (each adds a container) and its equipment. The
// server changes it through the World API (InventoryWorld.swift), one atomic edit per request;
// clients get the owner's copy through typed messages (EngineNet/Net/InventoryNet.swift) and
// everyone sees `EquipmentVisuals`.

/// One item someone has: a stack of potions, a sword. The id is unique on the server (a split
/// makes a new one, a merge retires one) and stays with the item when it moves, drops and is looted.
public struct ItemInstance: Codable, Equatable, Hashable, Sendable {
    public var id: UInt64
    /// The item definition's id (its item table row).
    public var item: String
    public var count: Int
    /// Durability left (the definition's `durability` is the most; unused when that is 0).
    public var durability: Int
    /// Whose it is when soulbound (`Inventory.owner`); empty: not bound.
    public var boundTo: String
    /// Free-form per-instance data: a random suffix, enchants, a crafter's name.
    public var properties: [String: String]

    public init(id: UInt64 = 0, item: String, count: Int = 1, durability: Int = 0, boundTo: String = "", properties: [String: String] = [:]) {
        self.id = id
        self.item = item
        self.count = count
        self.durability = durability
        self.boundTo = boundTo
        self.properties = properties
    }

    private enum CodingKeys: String, CodingKey { case id, item, count, durability, boundTo, properties }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(id: try c.value(.id, 0), item: try c.value(.item, ""), count: try c.value(.count, 1), durability: try c.value(.durability, 0),
                  boundTo: try c.value(.boundTo, ""), properties: try c.value(.properties, [:]))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        try c.encode(item, forKey: .item)
        try c.encode(count, forKey: .count)
        if durability != 0 { try c.encode(durability, forKey: .durability) }
        if !boundTo.isEmpty { try c.encode(boundTo, forKey: .boundTo) }
        if !properties.isEmpty { try c.encode(properties, forKey: .properties) }
    }

    /// Whether `other` may join this stack: the same item, binding and per-instance data.
    public func stacks(with other: ItemInstance) -> Bool {
        item == other.item && boundTo == other.boundTo && properties == other.properties && durability == other.durability
    }
}

/// Where an item is: a slot of a container (0 is the backpack, 1… the bags in bag slots 1…)
/// or an equipment slot ("head", "mainHand", "bag2"). In JSON either `{"container": 0, "slot": 3}`,
/// `{"equipment": "head"}`, or the text forms `"0:3"` and `"head"`.
public struct ItemLocation: Codable, Hashable, Sendable, CustomStringConvertible {
    public var container: Int
    public var slot: Int
    /// An equipment slot's name; empty for a container slot.
    public var equipment: String

    public init(container: Int, slot: Int) {
        self.container = container
        self.slot = slot
        equipment = ""
    }

    public init(equipment: String) {
        container = -1
        slot = -1
        self.equipment = equipment
    }

    public static func bag(_ container: Int, _ slot: Int) -> ItemLocation { ItemLocation(container: container, slot: slot) }
    public static func equipped(_ slot: String) -> ItemLocation { ItemLocation(equipment: slot) }

    public var isEquipment: Bool { !equipment.isEmpty }
    public var description: String { isEquipment ? equipment : "\(container):\(slot)" }

    /// "0:3" (container:slot) or an equipment slot name.
    public init?(text: String) {
        let t = text.trimmingCharacters(in: .whitespaces)
        if t.isEmpty { return nil }
        let parts = t.split(separator: ":", omittingEmptySubsequences: false)
        if parts.count == 2, let c = Int(parts[0]), let s = Int(parts[1]) {
            self.init(container: c, slot: s)
        } else if parts.count == 1, t.first?.isLetter == true {
            self.init(equipment: t)
        } else {
            return nil
        }
    }

    private enum CodingKeys: String, CodingKey { case container, slot, equipment }

    public init(from decoder: any Decoder) throws {
        if let single = try? decoder.singleValueContainer(), let text = try? single.decode(String.self) {
            guard let parsed = ItemLocation(text: text) else {
                throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "'\(text)' isn't a location (\"0:3\" or \"head\")"))
            }
            self = parsed
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let equipment = try c.value(.equipment, "")
        if !equipment.isEmpty {
            self.init(equipment: equipment)
        } else {
            self.init(container: try c.value(.container, 0), slot: try c.value(.slot, 0))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        if isEquipment {
            try c.encode(equipment, forKey: .equipment)
        } else {
            try c.encode(container, forKey: .container)
            try c.encode(slot, forKey: .slot)
        }
    }
}

/// One container's slots: the backpack or an equipped bag.
public struct ItemContainer: Codable, Equatable, Sendable {
    public var slots: [ItemInstance?]

    public init(size: Int = 0) { slots = Array(repeating: nil, count: max(0, size)) }
    public init(slots: [ItemInstance?]) { self.slots = slots }

    public var isEmpty: Bool { slots.allSatisfy { $0 == nil } }

    private enum CodingKeys: String, CodingKey { case slots }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        slots = try c.value(.slots, [])
    }
}

/// A character's items: the backpack (container 0), the bags equipped in its bag slots
/// (containers 1…`bagSlotCount`, sized by each bag's `bagSlots`) and its equipment. Owner-only
/// when replicated: other clients see `EquipmentVisuals`. Change it through the World API
/// (`grantItems`, `moveItem`, `equipItem`…) so every change is validated, stored and applied
/// (stats, visuals) as one step.
public struct Inventory: ReplicationScoped, Equatable, Sendable {
    public static let componentName = "Inventory"
    public static let replicationAudience = ReplicationAudience.owner
    /// The largest container (backpack or bag).
    public static let maxContainerSize = 64
    public static var fieldHints: [String: FieldHints] {
        ["owner": FieldHints(tooltip: "The character this inventory belongs to: its key in the inventory store and who soulbound items are bound to"),
         "table": FieldHints(tooltip: "The item table (.table) its items come from"),
         "backpackSize": FieldHints(range: 0...64, step: 1, tooltip: "Slots in the backpack (container 0)"),
         "bagSlotCount": FieldHints(range: 0...8, step: 1, tooltip: "Equipment slots for bags (bag1…); each equipped bag adds a container"),
         "characterClass": FieldHints(tooltip: "The class items' class lists are checked against"),
         "money": FieldHints(range: 0...1_000_000_000, step: 1, tooltip: "Money in the smallest coin (copper): looted, paid and earned at vendors"),
         "currencies": FieldHints(tooltip: "Other currencies by name (honor, tokens, gems): earned and spent like money, never negative"),
         "maxWeight": FieldHints(range: 0...100_000, step: 1, tooltip: "The most its items may weigh (0: no limit; a `carryWeight` stat on Attributes wins)"),
         "recipes": FieldHints(tooltip: "The recipe table (.table) it crafts from"),
         "revision": FieldHints(readOnly: true)]
    }

    public var owner: String
    public var table: String
    public var backpackSize: Int
    public var bagSlotCount: Int
    public var characterClass: String
    /// [0] the backpack, [k] the bag in "bag<k>" (empty when that slot has no bag).
    public var containers: [ItemContainer]
    /// Equipment slot name → the item in it.
    public var equipment: [String: ItemInstance]
    /// Money in the smallest coin (one currency; ACRO_NEEDS 11): corpses drop it, vendors take
    /// and pay it. Never negative; it changes with the items in the same atomic edit.
    public var money: Int
    /// Other currencies by name ("honor", "arenaTokens"): earned and spent like `money`, in the
    /// same atomic edits. Never negative; a currency at 0 is removed.
    public var currencies: [String: Int]
    /// The most its items (bags and equipment) may weigh, by `ItemDefinition.weight`; 0: no
    /// limit. A `carryWeight` stat on the entity's `Attributes` replaces it.
    public var maxWeight: Double
    /// The recipe table (a `.table` with `inputs` and `outputs` columns) it crafts from.
    public var recipes: String
    /// Counts committed changes (the store refuses a commit from an older revision).
    public var revision: UInt64

    public init(owner: String = "", table: String = "", backpackSize: Int = 16, bagSlotCount: Int = 4, characterClass: String = "",
                containers: [ItemContainer] = [], equipment: [String: ItemInstance] = [:], money: Int = 0, currencies: [String: Int] = [:],
                maxWeight: Double = 0, recipes: String = "", revision: UInt64 = 0) {
        self.money = max(0, money)
        self.currencies = currencies.filter { !$0.key.isEmpty && $0.value > 0 }
        self.maxWeight = maxWeight.isFinite ? max(0, maxWeight) : 0
        self.recipes = recipes
        self.owner = owner
        self.table = table
        self.backpackSize = min(max(0, backpackSize), Self.maxContainerSize)
        self.bagSlotCount = min(max(0, bagSlotCount), 8)
        self.characterClass = characterClass
        self.containers = containers
        self.equipment = equipment
        self.revision = revision
        normalizeLayout()
    }

    private enum CodingKeys: String, CodingKey {
        case owner, table, backpackSize, bagSlotCount, characterClass, containers, equipment, money, currencies, maxWeight, recipes, revision
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Inventory()
        self.init(owner: try c.value(.owner, d.owner), table: try c.value(.table, d.table), backpackSize: try c.value(.backpackSize, d.backpackSize),
                  bagSlotCount: try c.value(.bagSlotCount, d.bagSlotCount), characterClass: try c.value(.characterClass, d.characterClass),
                  containers: try c.value(.containers, []), equipment: try c.value(.equipment, [:]), money: try c.value(.money, 0),
                  currencies: try c.value(.currencies, [:]), maxWeight: try c.value(.maxWeight, 0), recipes: try c.value(.recipes, ""),
                  revision: try c.value(.revision, 0))
    }

    /// How much of `currency` it has ("" or "money": `money`).
    public func amount(of currency: String) -> Int {
        currency.isEmpty || currency == Self.moneyCurrency ? money : currencies[currency] ?? 0
    }

    /// The name `amount(of:)` and costs use for `money`.
    public static let moneyCurrency = "money"

    /// Adds `delta` (negative: takes) of `currency`; false (and no change) when that would go
    /// below 0 or overflow.
    public mutating func changeCurrency(_ currency: String, by delta: Int) -> Bool {
        let (sum, overflow) = amount(of: currency).addingReportingOverflow(delta)
        guard !overflow, sum >= 0 else { return false }
        if currency.isEmpty || currency == Self.moneyCurrency {
            money = sum
        } else {
            currencies[currency] = sum > 0 ? sum : nil
        }
        return true
    }

    /// What its items weigh (bags and equipment), by `weight(of:)` per item id.
    public func weight(_ weightOf: (String) -> Double) -> Double {
        allItems.reduce(0) { $0 + weightOf($1.item.item) * Double($1.item.count) }
    }

    /// The equipment slot names, in paper-doll order, then the bag slots.
    public static let equipmentSlots = ["head", "neck", "shoulders", "back", "chest", "shirt", "tabard", "wrists", "hands", "waist", "legs", "feet",
                                        "finger1", "finger2", "trinket1", "trinket2", "mainHand", "offHand", "ranged"]
    public var bagSlots: [String] { (0..<bagSlotCount).map { "bag\($0 + 1)" } }
    public var allEquipmentSlots: [String] { Self.equipmentSlots + bagSlots }

    /// The container a bag slot ("bag2" → 2) feeds, or nil.
    public func container(forBagSlot slot: String) -> Int? {
        guard slot.hasPrefix("bag"), let n = Int(slot.dropFirst(3)), n >= 1, n <= bagSlotCount else { return nil }
        return n
    }

    /// Makes sure there is a backpack of `backpackSize` and a container per bag slot (never
    /// drops an item: a container keeps slots that hold items).
    public mutating func normalizeLayout() {
        if containers.isEmpty { containers = [ItemContainer(size: backpackSize)] }
        while containers.count < 1 + bagSlotCount { containers.append(ItemContainer()) }
        if containers[0].slots.count < backpackSize {
            containers[0].slots += Array(repeating: nil, count: backpackSize - containers[0].slots.count)
        }
    }

    // MARK: Reading

    public func item(at location: ItemLocation) -> ItemInstance? {
        if location.isEquipment { return equipment[location.equipment] }
        guard containers.indices.contains(location.container), containers[location.container].slots.indices.contains(location.slot) else { return nil }
        return containers[location.container].slots[location.slot]
    }

    /// Whether `location` exists (a container slot in range, or an equipment slot name).
    public func isValid(_ location: ItemLocation) -> Bool {
        if location.isEquipment { return allEquipmentSlots.contains(location.equipment) }
        return containers.indices.contains(location.container) && containers[location.container].slots.indices.contains(location.slot)
    }

    /// Every item with where it is: containers in order, then equipment in slot order.
    public var allItems: [(location: ItemLocation, item: ItemInstance)] {
        var result: [(ItemLocation, ItemInstance)] = []
        for (c, container) in containers.enumerated() {
            for (s, item) in container.slots.enumerated() { if let item { result.append((.bag(c, s), item)) } }
        }
        for slot in allEquipmentSlots { if let item = equipment[slot] { result.append((.equipped(slot), item)) } }
        // Equipment under names outside the layout (a shrunk bag slot count) still counts.
        for (slot, item) in equipment.sorted(by: { $0.key < $1.key }) where !allEquipmentSlots.contains(slot) { result.append((.equipped(slot), item)) }
        return result
    }

    /// Items in containers (not equipped).
    public var bagItems: [(location: ItemLocation, item: ItemInstance)] { allItems.filter { !$0.location.isEquipment } }

    /// How many of `item` it holds (bags and equipment).
    public func count(of item: String) -> Int { allItems.reduce(0) { $0 + ($1.item.item == item ? $1.item.count : 0) } }

    /// Where the instance `id` is.
    public func location(of id: UInt64) -> ItemLocation? { allItems.first { $0.item.id == id }?.location }

    /// The first empty container slot (backpack first, then the bags in order).
    public func firstFreeSlot(excluding container: Int? = nil) -> ItemLocation? {
        for (c, bag) in containers.enumerated() where c != container {
            if let s = bag.slots.firstIndex(where: { $0 == nil }) { return .bag(c, s) }
        }
        return nil
    }

    public var freeSlotCount: Int { containers.reduce(0) { $0 + $1.slots.filter { $0 == nil }.count } }
}

/// An equipped item as everyone sees it (`EquipmentVisuals`).
public struct EquippedVisual: Codable, Equatable, Hashable, Sendable {
    public var slot: String
    public var item: String
    /// The `.meshbuild` shown (empty: none).
    public var visual: String
    public var bone: String
    public var quality: ItemQuality
    /// How it looks on an appearance-built character (`ItemLook`), dye colors resolved with the
    /// instance's `dye.<channel>` properties.
    public var look: ItemLook

    public init(slot: String, item: String, visual: String = "", bone: String = "", quality: ItemQuality = .common, look: ItemLook = ItemLook()) {
        self.slot = slot
        self.item = item
        self.visual = visual
        self.bone = bone
        self.quality = quality
        self.look = look
    }

    private enum CodingKeys: String, CodingKey { case slot, item, visual, bone, quality, look }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(slot: try c.value(.slot, ""), item: try c.value(.item, ""), visual: try c.value(.visual, ""), bone: try c.value(.bone, ""),
                  quality: try c.value(.quality, .common), look: try c.value(.look, ItemLook()))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(slot, forKey: .slot)
        try c.encode(item, forKey: .item)
        try c.encode(visual, forKey: .visual)
        try c.encode(bone, forKey: .bone)
        try c.encode(quality, forKey: .quality)
        if look != ItemLook() { try c.encode(look, forKey: .look) }
    }

    /// The item slot kind of its equipment slot ("mainHand" → mainHand, "finger1" → finger).
    public var slotKind: ItemSlot {
        if let kind = ItemSlot(rawValue: slot) { return kind }
        if slot.hasPrefix("finger") { return .finger }
        if slot.hasPrefix("trinket") { return .trinket }
        if slot.hasPrefix("bag") { return .bag }
        return .none
    }
}

/// What other players see of a character's equipment: item ids and visuals by slot. The server
/// writes it from the `Inventory`; replicate it to everyone (list it in `Replicated.components`).
/// The "appearance" system (Engine) dresses characters that have a `CharacterAppearance` with
/// it; on other characters the "items" system attaches the visuals to their bones
/// (`ItemState.attachVisual`).
public struct EquipmentVisuals: ReplicationScoped, Equatable, Sendable {
    public static let componentName = "EquipmentVisuals"
    public static let replicationAudience = ReplicationAudience.everyone
    public var items: [EquippedVisual]
    /// Weapons in hand; false: sheathed on the back or at the hip. The server sets it from
    /// combat (`isInCombat`, from targeting and threat) unless `ItemState.sheathing` overrides it.
    public var drawn: Bool

    public init(items: [EquippedVisual] = [], drawn: Bool = false) {
        self.items = items
        self.drawn = drawn
    }

    private enum CodingKeys: String, CodingKey { case items, drawn }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        items = try c.value(.items, [])
        drawn = try c.value(.drawn, false)
    }

    public func item(in slot: String) -> EquippedVisual? { items.first { $0.slot == slot } }
}

/// Items lying in the world to be looted: a dropped item, a corpse's loot (filled from a `.loot`
/// table by `LootDropper` when it dies, or `World.addLoot`), a chest. An entity with `Health`
/// can be looted only when dead. Who may take what (ACRO_NEEDS 11): `looter` / `looters` for the
/// shared `items`, each owner its own `personal` items (quest drops only they see), and `locked`
/// items wait for a group roll or the master looter.
public struct Loot: Component, Equatable, Sendable {
    public static let componentName = "Loot"
    public static var fieldHints: [String: FieldHints] {
        ["items": FieldHints(tooltip: "The shared items (an id of 0 is given a unique id when looted)"),
         "looter": FieldHints(tooltip: "The only owner allowed to loot it (empty: anyone, or `looters`)"),
         "looters": FieldHints(tooltip: "Owners allowed to loot the shared items (with `looter` empty; both empty: anyone)"),
         "personal": FieldHints(tooltip: "Owner → items only that owner sees and may take (quest drops)"),
         "locked": FieldHints(tooltip: "Instance ids being rolled for or waiting for the master looter"),
         "money": FieldHints(range: 0...1_000_000_000, step: 1, tooltip: "Money to loot, split among the looters"),
         "despawnWhenEmpty": FieldHints(tooltip: "Remove the entity once everything is taken (dropped items)")]
    }

    public var items: [ItemInstance]
    public var looter: String
    public var looters: [String]
    public var personal: [String: [ItemInstance]]
    public var locked: [UInt64]
    public var money: Int
    public var despawnWhenEmpty: Bool

    public init(items: [ItemInstance] = [], looter: String = "", looters: [String] = [], personal: [String: [ItemInstance]] = [:], locked: [UInt64] = [],
                money: Int = 0, despawnWhenEmpty: Bool = false) {
        self.items = items
        self.looter = looter
        self.looters = looters
        self.personal = personal
        self.locked = locked
        self.money = money
        self.despawnWhenEmpty = despawnWhenEmpty
    }

    private enum CodingKeys: String, CodingKey { case items, looter, looters, personal, locked, money, despawnWhenEmpty }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(items: try c.value(.items, []), looter: try c.value(.looter, ""), looters: try c.value(.looters, []), personal: try c.value(.personal, [:]),
                  locked: try c.value(.locked, []), money: try c.value(.money, 0), despawnWhenEmpty: try c.value(.despawnWhenEmpty, false))
    }

    /// Whether `owner` may take the shared items (locked ones aside).
    public func mayTakeShared(_ owner: String) -> Bool {
        if !looter.isEmpty { return looter == owner }
        return looters.isEmpty || looters.contains(owner)
    }

    /// What `owner` sees: the shared items, then its own personal ones. Loot requests index this list.
    public func view(for owner: String) -> [ItemInstance] { items + (personal[owner] ?? []) }

    /// Nothing left to take.
    public var isEmpty: Bool { items.isEmpty && money == 0 && personal.values.allSatisfy(\.isEmpty) }
}
