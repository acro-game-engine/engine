#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The rules of moving items, as edits of an `Inventory` value. The World API
// (InventoryWorld.swift) runs each request as one `InventoryEdit` on a copy and only commits it
// (store, component, stats, visuals) when every step succeeded, so a request is all or nothing.

/// Why an item operation was refused.
public enum ItemFailure: String, Codable, CaseIterable, Sendable, Error {
    case noInventory
    /// Nothing at the source location.
    case noItem
    /// The source holds a different instance than the request expected (it moved meanwhile).
    case staleItem
    case unknownItem
    case badLocation
    case badCount
    case cannotEquipThere
    case requirementsNotMet
    case bagNotEmpty
    case bagInsideItself
    case inventoryFull
    case unique
    case soulbound
    case notUsable
    case useFailed
    case cannotLoot
    case tooFar
    case storeFailed
    case duplicateRequest
    case invalidRequest
    // Loot and vendors (ACRO_NEEDS 11).
    /// Not enough money (or cost items) for a purchase, buyback or repair.
    case notEnoughMoney
    /// A vendor's limited stock is sold out.
    case outOfStock
    /// The item has no sell price (or is equipped).
    case cannotSell
    /// No vendor there, or not that offer.
    case noVendor
    /// No such roll, it is over, or the player isn't in it.
    case noRoll
    /// The player can't need-roll it (class), or the choice isn't allowed in this loot mode.
    case cannotRoll
    // Weight, currencies and crafting (Roadmap 5B).
    /// It would take the inventory over its weight limit.
    case tooHeavy
    /// Not enough of a currency other than money.
    case notEnoughCurrency
    /// No such recipe in the character's recipe table.
    case unknownRecipe
    /// The recipe's input items aren't all in the bags.
    case missingMaterials
    /// The recipe needs a crafting station of its kind in range.
    case noStation
    /// Already crafting (cancel first), or not crafting when cancelling.
    case busy
}

/// A refused item operation: why, and a sentence for players and logs.
public struct ItemError: Error, Equatable, Sendable, CustomStringConvertible {
    public var failure: ItemFailure
    public var message: String
    public init(_ failure: ItemFailure, _ message: String) {
        self.failure = failure
        self.message = message
    }
    public var description: String { message }
}

/// One atomic change to an inventory, made on a copy. Throwing at any step leaves the original untouched.
public struct InventoryEdit {
    public var inventory: Inventory
    /// The definition of an item id (nil: unknown).
    public let definition: (String) -> ItemDefinition?
    /// Why the character can't equip or use `definition` (level, class, a stat condition), or nil.
    public let requirements: (ItemDefinition) -> String?
    /// A new unique instance id (splits, stacks over the stack size).
    public let newID: () -> UInt64
    /// Instance ids that left this inventory for good (merged into another stack, destroyed, used up).
    public private(set) var retired: [UInt64] = []
    /// Items that left it whole (dropped, moved to another inventory): count by item id.
    public private(set) var removedCounts: [String: Int] = [:]
    /// The most its items may weigh (0: no limit). Adding items past it is refused (`tooHeavy`);
    /// moves inside the inventory don't change the weight. Starts at `Inventory.maxWeight`; the
    /// World API uses the `carryWeight` stat when the entity has one.
    public var weightLimit: Double

    public init(_ inventory: Inventory, definition: @escaping (String) -> ItemDefinition?, requirements: @escaping (ItemDefinition) -> String? = { _ in nil },
                newID: @escaping () -> UInt64) {
        self.inventory = inventory
        self.inventory.normalizeLayout()
        self.definition = definition
        self.requirements = requirements
        self.newID = newID
        weightLimit = inventory.maxWeight
    }

    /// What the items weigh now.
    public var weight: Double { inventory.weight { definition($0)?.weight ?? 0 } }

    /// Throws `tooHeavy` when `adding` more weight would take it over its limit.
    func checkWeight(adding: Double) throws {
        guard weightLimit > 0, adding > 0 else { return }
        let total = weight
        if total > weightLimit + 1e-9 {
            throw ItemError(.tooHeavy, "too heavy: \(Self.format(total)) of \(Self.format(weightLimit)) carried")
        }
    }

    static func format(_ value: Double) -> String {
        guard value.isFinite, abs(value) < 1e15 else { return "\(value)" }
        let tenths = (value * 10).rounded() / 10
        return tenths == tenths.rounded() ? String(Int(tenths)) : String(tenths)
    }

    /// Adds `delta` of `currency` ("" or "money": `money`), or throws (not enough, overflow).
    public mutating func changeCurrency(_ currency: String, by delta: Int) throws {
        guard inventory.changeCurrency(currency, by: delta) else {
            let isMoney = currency.isEmpty || currency == Inventory.moneyCurrency
            if delta < 0 {
                throw ItemError(isMoney ? .notEnoughMoney : .notEnoughCurrency,
                                "needs \(-delta) \(isMoney ? "money" : currency), has \(inventory.amount(of: currency))")
            }
            throw ItemError(.badCount, "too much \(isMoney ? "money" : currency)")
        }
    }

    func require(_ item: String) throws -> ItemDefinition {
        guard let d = definition(item) else { throw ItemError(.unknownItem, "no item '\(item)' in the item table") }
        return d
    }

    // MARK: Slots

    /// Writes `item` at `location` (no rules: `place` checks them).
    mutating func set(_ item: ItemInstance?, at location: ItemLocation) {
        if location.isEquipment {
            inventory.equipment[location.equipment] = item
        } else {
            inventory.containers[location.container].slots[location.slot] = item
        }
    }

    /// Empties `location`, which must hold an item. Taking a bag out of its bag slot needs its container empty.
    mutating func take(at location: ItemLocation) throws -> ItemInstance {
        guard let item = inventory.item(at: location) else { throw ItemError(.noItem, "nothing at \(location)") }
        if location.isEquipment, let c = inventory.container(forBagSlot: location.equipment) {
            guard inventory.containers[c].isEmpty else { throw ItemError(.bagNotEmpty, "empty the bag before moving it") }
            inventory.containers[c] = ItemContainer()
        }
        set(nil, at: location)
        return item
    }

    /// Puts `item` in the empty `location`, checking that it may go there (equipment slot kind,
    /// requirements, binding on equip, a bag's container).
    mutating func place(_ item: ItemInstance, at location: ItemLocation) throws {
        guard inventory.isValid(location) else { throw ItemError(.badLocation, "no slot \(location)") }
        guard inventory.item(at: location) == nil else { throw ItemError(.badLocation, "\(location) isn't empty") }
        guard item.count > 0 else { throw ItemError(.badCount, "an empty stack") }
        var item = item
        let d = try require(item.item)
        guard item.count <= d.maxStack else { throw ItemError(.badCount, "\(d.displayName) stacks to \(d.maxStack)") }
        if location.isEquipment {
            guard d.slot.equipmentSlots(bagSlots: inventory.bagSlotCount).contains(location.equipment) else {
                throw ItemError(.cannotEquipThere, "\(d.displayName) can't be equipped in \(location.equipment)")
            }
            guard item.count == 1 else { throw ItemError(.badCount, "equip one at a time") }
            if let reason = requirements(d) { throw ItemError(.requirementsNotMet, reason) }
            if d.bind == .equip, item.boundTo.isEmpty { item.boundTo = inventory.owner }
            if let c = inventory.container(forBagSlot: location.equipment) {
                // An empty bag slot's container is empty, so this loses nothing.
                inventory.containers[c] = ItemContainer(size: min(d.bagSlots, Inventory.maxContainerSize))
            }
        }
        set(item, at: location)
    }

    // MARK: Operations

    /// Moves `count` (nil: all) of the item at `from` to `to`: into an empty slot (a split when
    /// it is part of the stack), onto a stack of the same item (merging up to the stack size) or
    /// swapping with what is there (whole stacks only). `expect` guards against a stale request:
    /// the instance id the caller saw at `from`.
    public mutating func move(from: ItemLocation, to: ItemLocation, count: Int? = nil, expect: UInt64? = nil) throws {
        guard from != to else { throw ItemError(.badLocation, "the source and destination are the same slot") }
        guard inventory.isValid(from), inventory.isValid(to) else { throw ItemError(.badLocation, "no slot \(inventory.isValid(from) ? to : from)") }
        guard let x = inventory.item(at: from) else { throw ItemError(.noItem, "nothing at \(from)") }
        if let expect, expect != 0, x.id != expect { throw ItemError(.staleItem, "\(from) holds another item now") }
        let n = count ?? x.count
        guard n >= 1, n <= x.count else { throw ItemError(.badCount, "can't move \(n) of \(x.count)") }
        let d = try require(x.item)
        if let bag = inventory.container(forBagSlot: from.equipment), !to.isEquipment, to.container == bag {
            throw ItemError(.bagInsideItself, "a bag can't go inside itself")
        }
        if let y = inventory.item(at: to) {
            if y.stacks(with: x), d.maxStack > 1, y.count < d.maxStack {
                let moved = min(n, d.maxStack - y.count)
                var target = y
                target.count += moved
                set(target, at: to)
                if moved == x.count {
                    set(nil, at: from)
                    retired.append(x.id)
                } else {
                    var source = x
                    source.count -= moved
                    set(source, at: from)
                }
                return
            }
            guard n == x.count else { throw ItemError(.badCount, "only whole stacks swap") }
            if let bag = inventory.container(forBagSlot: to.equipment), !from.isEquipment, from.container == bag {
                throw ItemError(.bagInsideItself, "a bag can't go inside itself")
            }
            let a = try take(at: from), b = try take(at: to)
            try place(b, at: from)
            try place(a, at: to)
        } else if n == x.count {
            let a = try take(at: from)
            try place(a, at: to)
        } else {
            var source = x
            source.count -= n
            set(source, at: from)
            var part = x
            part.id = newID()
            part.count = n
            try place(part, at: to)
        }
        try fixHands(placedIn: to.isEquipment ? to.equipment : from.equipment)
    }

    /// A two-hand weapon in the main hand leaves no room for an off-hand: whichever was not just
    /// placed goes to the bags.
    mutating func fixHands(placedIn slot: String) throws {
        guard let main = inventory.equipment["mainHand"], inventory.equipment["offHand"] != nil,
              definition(main.item)?.slot == .twoHand else { return }
        let evict = slot == "offHand" ? "mainHand" : "offHand"
        guard let free = inventory.firstFreeSlot() else { throw ItemError(.inventoryFull, "no room in the bags for the \(evict) item") }
        let item = try take(at: .equipped(evict))
        try place(item, at: free)
    }

    /// The equipment slot `equip` puts the item at `from` in: the first acceptable empty one,
    /// else the first acceptable one (a swap).
    public func equipSlot(for item: ItemInstance) throws -> String {
        let d = try require(item.item)
        let slots = d.slot.equipmentSlots(bagSlots: inventory.bagSlotCount)
        guard let first = slots.first else { throw ItemError(.cannotEquipThere, "\(d.displayName) can't be equipped") }
        return slots.first { inventory.equipment[$0] == nil } ?? first
    }

    /// Equips the item at `from` (in `slot`, or the best one).
    public mutating func equip(from: ItemLocation, slot: String? = nil, expect: UInt64? = nil) throws {
        guard !from.isEquipment else { throw ItemError(.badLocation, "already equipped") }
        guard let x = inventory.item(at: from) else { throw ItemError(.noItem, "nothing at \(from)") }
        try move(from: from, to: .equipped(try slot ?? equipSlot(for: x)), count: x.count, expect: expect)
    }

    /// Takes off what is in `slot`, to `to` or the first free slot.
    public mutating func unequip(slot: String, to: ItemLocation? = nil, expect: UInt64? = nil) throws {
        let from = ItemLocation.equipped(slot)
        guard inventory.item(at: from) != nil else { throw ItemError(.noItem, "nothing in \(slot)") }
        let excluded = inventory.container(forBagSlot: slot)
        guard let target = to ?? inventory.firstFreeSlot(excluding: excluded) else { throw ItemError(.inventoryFull, "no room in the bags") }
        guard !target.isEquipment else { throw ItemError(.badLocation, "unequip to a bag slot") }
        try move(from: from, to: target, expect: expect)
    }

    /// Takes `count` (nil: all) of the item at `location` out of the inventory (destroy, drop,
    /// use). Returns what was taken; when a whole stack goes, the instance keeps its id.
    public mutating func remove(at location: ItemLocation, count: Int? = nil, expect: UInt64? = nil, retire: Bool) throws -> ItemInstance {
        guard inventory.isValid(location) else { throw ItemError(.badLocation, "no slot \(location)") }
        guard let x = inventory.item(at: location) else { throw ItemError(.noItem, "nothing at \(location)") }
        if let expect, expect != 0, x.id != expect { throw ItemError(.staleItem, "\(location) holds another item now") }
        let n = count ?? x.count
        guard n >= 1, n <= x.count else { throw ItemError(.badCount, "can't take \(n) of \(x.count)") }
        var taken = x
        if n == x.count {
            _ = try take(at: location)
            if retire { retired.append(x.id) }
        } else {
            var rest = x
            rest.count -= n
            set(rest, at: location)
            taken.count = n
            taken.id = retire ? 0 : newID()
        }
        if !retire { removedCounts[x.item, default: 0] += n }
        return taken
    }

    /// Adds `item` to the bags: onto stacks of the same item first, then into free slots (a
    /// stack bigger than the stack size is split, the extra parts with new ids). Unique items
    /// are refused when one is already owned; pickup-bound items are bound to the owner.
    /// Returns where the parts went.
    @discardableResult
    public mutating func add(_ item: ItemInstance) throws -> [ItemLocation] {
        let d = try require(item.item)
        guard item.count >= 1 else { throw ItemError(.badCount, "an empty stack") }
        if d.unique, inventory.count(of: d.id) + item.count > 1 { throw ItemError(.unique, "\(d.displayName) is unique; one is already owned") }
        var item = item
        if item.id == 0 { item.id = newID() }
        if d.bind == .pickup, item.boundTo.isEmpty { item.boundTo = inventory.owner }
        if d.durability > 0, item.durability == 0, item.properties["broken"] == nil { item.durability = d.durability }
        var left = item.count
        var placed: [ItemLocation] = []
        if d.maxStack > 1 {
            for (location, existing) in inventory.bagItems where left > 0 && existing.stacks(with: item) && existing.count < d.maxStack {
                let moved = min(left, d.maxStack - existing.count)
                var stack = existing
                stack.count += moved
                set(stack, at: location)
                left -= moved
                placed.append(location)
            }
        }
        var idUsed = false
        while left > 0 {
            guard let free = inventory.firstFreeSlot() else { throw ItemError(.inventoryFull, "no room for \(left) \(d.displayName)") }
            var part = item
            part.count = min(left, d.maxStack)
            part.id = idUsed ? newID() : item.id
            idUsed = true
            try place(part, at: free)
            left -= part.count
            placed.append(free)
        }
        // The id went nowhere when every part joined existing stacks.
        if !idUsed { retired.append(item.id) }
        try checkWeight(adding: d.weight * Double(item.count))
        return placed
    }

    /// Merges stacks and orders the bags: bags (the items) last, then by quality (best first),
    /// equipment slot, name and id. Equipment stays.
    public mutating func sort() throws {
        var items = inventory.bagItems.map(\.item)
        // Merge partial stacks of the same item into the first ones.
        var merged: [ItemInstance] = []
        for item in items {
            let max = definition(item.item)?.maxStack ?? 1
            var left = item
            for i in merged.indices where left.count > 0 && merged[i].stacks(with: left) && merged[i].count < max {
                let moved = min(left.count, max - merged[i].count)
                merged[i].count += moved
                left.count -= moved
            }
            if left.count > 0 { merged.append(left) } else { retired.append(item.id) }
        }
        items = merged.sorted { a, b in
            let da = definition(a.item), db = definition(b.item)
            let ka = (da?.slot == .bag ? 1 : 0, -(da?.quality.rank ?? 0), da?.slot.rawValue ?? "", da?.displayName ?? a.item, a.id)
            let kb = (db?.slot == .bag ? 1 : 0, -(db?.quality.rank ?? 0), db?.slot.rawValue ?? "", db?.displayName ?? b.item, b.id)
            return ka < kb
        }
        for c in inventory.containers.indices {
            for s in inventory.containers[c].slots.indices { inventory.containers[c].slots[s] = nil }
        }
        for item in items {
            guard let free = inventory.firstFreeSlot() else { throw ItemError(.inventoryFull, "sorting lost a slot") }
            set(item, at: free)
        }
    }
}

// Tuples of five elements aren't Comparable in the standard library.
private func < (a: (Int, Int, String, String, UInt64), b: (Int, Int, String, String, UInt64)) -> Bool {
    if a.0 != b.0 { return a.0 < b.0 }
    if a.1 != b.1 { return a.1 < b.1 }
    if a.2 != b.2 { return a.2 < b.2 }
    if a.3 != b.3 { return a.3 < b.3 }
    return a.4 < b.4
}
