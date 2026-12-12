#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The World API for items (ACRO_NEEDS 10). Every operation reads the entity's `Inventory`, runs
// one `InventoryEdit` on a copy, commits the result to the inventory store (when there is one and
// the inventory has an owner) and only then writes the component, the equipment's stat
// modifiers (`item:<instance id>` sources on `Attributes`) and `EquipmentVisuals`. A refused or
// failed request changes nothing. On a server, `NetInventoryServer` (EngineNet) runs these for
// typed client requests.

/// What an item operation did.
public struct ItemResult: Equatable, Sendable {
    public var failure: ItemFailure?
    public var message: String
    /// Where items went (grants, loot, unequip).
    public var placed: [ItemLocation]
    /// Items that left the inventory (destroyed, used up, dropped).
    public var removed: Int
    /// The instance concerned (a dropped or looted item's id).
    public var instance: UInt64
    /// Its item id (destroy, use, drop, loot).
    public var item: String
    /// A dropped item's new world entity.
    public var entity: Entity?
    /// The inventory's revision after.
    public var revision: UInt64
    /// Money that changed hands (loot, vendors): positive gained, negative paid.
    public var money: Int

    public init(failure: ItemFailure? = nil, message: String = "", placed: [ItemLocation] = [], removed: Int = 0, instance: UInt64 = 0,
                item: String = "", entity: Entity? = nil, revision: UInt64 = 0, money: Int = 0) {
        self.money = money
        self.item = item
        self.failure = failure
        self.message = message
        self.placed = placed
        self.removed = removed
        self.instance = instance
        self.entity = entity
        self.revision = revision
    }

    public var succeeded: Bool { failure == nil }
    static func refused(_ error: ItemError) -> ItemResult { ItemResult(failure: error.failure, message: error.message) }
}

/// One line of the item log (tools, debugging).
public struct ItemLogEntry: Equatable, Sendable {
    public var sequence: Int
    public var entity: Entity
    /// grant, move, split, equip, unequip, destroy, use, drop, loot, sort, durability, refused.
    public var action: String
    public var item: String
    public var count: Int
    public var message: String
}

/// Counters of what item operations did (`World.items.stats`).
public struct ItemStats: Equatable, Sendable {
    public var accepted = 0
    public var refused = 0
    public var storeFailures = 0
    public var granted = 0
    public var destroyed = 0
    public var consumed = 0
    public var dropped = 0
    public var looted = 0
}

/// The world's item definitions, store and hooks (`World.items`).
@MainActor
public final class ItemState {
    /// Reads an item table by path (EngineAssets sets it: `World.useItemTables(from:)`).
    public var catalogLoader: ((String) -> ItemCatalog?)?
    var registered: [String: ItemDefinition] = [:]
    /// Where inventories persist (nil: only in the world).
    public var store: (any InventoryStore)?
    /// Meters from which a character may loot (0: any distance).
    public var lootRange: Float = 6
    /// Whether this world runs item rules (a server or single player). A client mirror sets it
    /// false: its inventory and stats come from the server.
    public var isAuthority = true
    /// Dropped items get `Replicated` (Transform, Name, Loot) so every client sees them.
    public var replicateDrops = true
    /// Shows an equipped item on a character: returns the entity it made (a `.meshbuild` on a
    /// bone; EngineAssets installs one with `World.useItemTables`). Detaching despawns it.
    public var attachVisual: ((World, Entity, EquippedVisual) -> Entity?)?
    /// Called after a player destroyed an item (committed): the entity, its inventory's owner and
    /// what was destroyed. Dedicated servers keep it in the item history GMs restore from
    /// (docs/LiveOps.md "Item history").
    public var onDestroyed: ((Entity, String, ItemInstance) -> Void)?
    /// Weapons drawn (true) or sheathed (false) whatever the combat state, per character; a
    /// character not listed draws in combat (`World.isInCombat`) and sheathes out of it.
    public var sheathing: [Entity: Bool] = [:]
    /// Changed inventories since `takeChanged()` (the net server sends them to their owners).
    public private(set) var changed: Set<Entity> = []
    public private(set) var log: [ItemLogEntry] = []
    public var logCapacity = 256
    public internal(set) var stats = ItemStats()
    var nextSequence = 1
    var nextLocalID: UInt64 = 1
    var idPool: (next: UInt64, end: UInt64) = (0, 0)
    var attached: [Entity: [String: (visual: EquippedVisual, entity: Entity?)]] = [:]
    var synced: [Entity: Inventory] = [:]
    var lastError: ItemError?

    public init() {}

    /// Makes `definition` known without a table (code, tests); it wins over tables.
    public func register(_ definition: ItemDefinition) { registered[definition.id] = definition }
    public func register(_ definitions: [ItemDefinition]) { for d in definitions { register(d) } }
    public func unregisterAll() { registered.removeAll() }

    /// The definition of `item` for an inventory reading `table`.
    public func definition(_ item: String, table: String = "") -> ItemDefinition? {
        if let d = registered[item] { return d }
        guard !table.isEmpty else { return nil }
        return catalogLoader?(table)?[item]
    }

    /// Takes the set of changed inventories (and empties it).
    public func takeChanged() -> Set<Entity> {
        defer { changed.removeAll() }
        return changed
    }

    func markChanged(_ entity: Entity) { changed.insert(entity) }

    func record(_ entity: Entity, _ action: String, _ item: String = "", _ count: Int = 0, _ message: String = "") {
        log.append(ItemLogEntry(sequence: nextSequence, entity: entity, action: action, item: item, count: count, message: message))
        nextSequence += 1
        if log.count > logCapacity { log.removeFirst(log.count - logCapacity) }
    }

    /// A new unique instance id (from the store when there is one), or nil when the store failed.
    func newInstanceID() -> UInt64? {
        guard let store else {
            defer { nextLocalID += 1 }
            return nextLocalID
        }
        if idPool.next >= idPool.end {
            guard let first = try? store.allocateInstanceIDs(64) else { return nil }
            idPool = (first, first + 64)
        }
        defer { idPool.next += 1 }
        return idPool.next
    }
}

@MainActor
enum ItemAttachment {
    private struct Entry {
        weak var world: World?
        let state: ItemState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> ItemState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = ItemState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's item definitions, inventory store, hooks and log.
    public var items: ItemState { ItemAttachment.state(for: self) }

    /// The definition of `item` as `entity`'s inventory sees it (its table, then registered items).
    public func itemDefinition(_ item: String, for entity: Entity? = nil) -> ItemDefinition? {
        items.definition(item, table: entity.flatMap { get(Inventory.self, for: $0)?.table } ?? "")
    }

    /// Why `entity` can't equip or use `definition` (level, class, a stat condition), or nil.
    public func itemRequirementProblem(_ definition: ItemDefinition, for entity: Entity) -> String? {
        let attributes = get(Attributes.self, for: entity)
        if definition.level > 1 {
            let level = attributes?.values["level"] ?? 1
            if level < Float(definition.level) { return "requires level \(definition.level)" }
        }
        if !definition.classes.isEmpty {
            let mine = get(Inventory.self, for: entity)?.characterClass.lowercased() ?? ""
            if !definition.classes.contains(where: { $0.lowercased() == mine }) {
                return "requires class \(definition.classes.joined(separator: " or "))"
            }
        }
        if !definition.requires.isEmpty {
            guard let formula = try? StatFormula(definition.requires) else { return "its requirement '\(definition.requires)' doesn't parse" }
            let values = attributes?.values ?? [:]
            if formula.evaluate({ values[$0] ?? 0 }) == 0 { return "requires \(definition.requires)" }
        }
        return nil
    }

    /// The most `entity`'s items may weigh: its `carryWeight` stat when its `Attributes` have
    /// one above 0, else `Inventory.maxWeight` (0: no limit).
    public func weightLimit(of entity: Entity, _ inventory: Inventory? = nil) -> Double {
        if let carry = get(Attributes.self, for: entity)?.values["carryWeight"], carry > 0 { return Double(carry) }
        return (inventory ?? get(Inventory.self, for: entity))?.maxWeight ?? 0
    }

    /// What `entity`'s items weigh now (bags and equipment).
    public func inventoryWeight(of entity: Entity) -> Double {
        guard let inventory = get(Inventory.self, for: entity) else { return 0 }
        return inventory.weight { [unowned self] in items.definition($0, table: inventory.table)?.weight ?? 0 }
    }

    // MARK: The atomic edit

    /// Runs `body` on a copy of `entity`'s inventory and commits it: store first, then the
    /// component, stats and visuals. Returns nil and the failure when anything refused.
    /// `also` (called after `body` succeeded) adds other stores' changes to the same commit; it
    /// needs a `gameplayTransactionStore` (callers check `world.gameplayTransactionStore`).
    @discardableResult
    func commitInventory(_ entity: Entity, reason: String, also: (() -> GameplayTransaction)? = nil,
                         _ body: (inout InventoryEdit) throws -> Void) -> (Inventory, InventoryEdit)? {
        lastItemError = nil
        guard isAlive(entity), let old = get(Inventory.self, for: entity) else {
            lastItemError = ItemError(.noInventory, "no Inventory on that entity")
            return nil
        }
        let state = items
        var idFailed = false
        var edit = InventoryEdit(old, definition: { [unowned self] in items.definition($0, table: old.table) },
                                 requirements: { [unowned self] in itemRequirementProblem($0, for: entity) },
                                 newID: {
                                     if let id = state.newInstanceID() { return id }
                                     idFailed = true
                                     return 0
                                 })
        edit.weightLimit = weightLimit(of: entity, old)
        do {
            try body(&edit)
        } catch let error as ItemError {
            lastItemError = error
            return nil
        } catch {
            lastItemError = ItemError(.invalidRequest, "\(error)")
            return nil
        }
        if idFailed {
            state.stats.storeFailures += 1
            lastItemError = ItemError(.storeFailed, "couldn't get new item ids from the inventory store")
            return nil
        }
        var new = edit.inventory
        new.revision = old.revision + 1
        if let store = state.store, !new.owner.isEmpty {
            do {
                let change = InventoryCommit(owner: new.owner, expectedRevision: old.revision, inventory: new, reason: reason)
                if let also, let transactional = gameplayTransactionStore {
                    var transaction = also()
                    transaction.inventories.insert(change, at: 0)
                    try transactional.commit(transaction)
                } else {
                    try store.commit([change])
                }
            } catch {
                state.stats.storeFailures += 1
                lastItemError = ItemError(.storeFailed, "the inventory store refused the change: \(error)")
                return nil
            }
        }
        add(new, to: entity)
        applyEquipment(of: entity, new)
        state.markChanged(entity)
        state.stats.accepted += 1
        return (new, edit)
    }

    func run(_ entity: Entity, _ action: String, item: String = "", count: Int = 0, also: (() -> GameplayTransaction)? = nil,
                     _ body: (inout InventoryEdit) throws -> ItemResult) -> ItemResult {
        var result = ItemResult()
        let committed = commitInventory(entity, reason: action, also: also) { edit in result = try body(&edit) }
        guard let (inventory, _) = committed else {
            let error = lastItemError ?? ItemError(.invalidRequest, "refused")
            items.stats.refused += 1
            items.record(entity, "refused", item, count, "\(action): \(error.message)")
            return .refused(error)
        }
        result.revision = inventory.revision
        items.record(entity, action, item, count, result.message)
        return result
    }

    /// The last refusal's reason (internal plumbing for `run`).
    var lastItemError: ItemError? {
        get { items.lastError }
        set { items.lastError = newValue }
    }

    // MARK: Operations

    /// Puts items in `entity`'s bags: all of them or (refused: full, unique, unknown) none. The
    /// hook loot, quest rewards, vendors and mail call. New instances get unique ids and the
    /// grants' `properties`.
    @discardableResult
    public func grantItems(_ grants: [ItemGrant], to entity: Entity) -> ItemResult {
        run(entity, "grant", item: grants.first?.item ?? "", count: grants.reduce(0) { $0 + $1.count }) { edit in
            var placed: [ItemLocation] = []
            for grant in grants {
                guard grant.count >= 1 else { throw ItemError(.badCount, "grant \(grant.count) \(grant.item)") }
                let d = try edit.require(grant.item)
                // Big grants arrive in stack-sized parts (each its own instance).
                var left = grant.count
                while left > 0 {
                    let n = min(left, d.maxStack)
                    placed += try edit.add(ItemInstance(item: grant.item, count: n, properties: grant.properties))
                    left -= n
                }
            }
            items.stats.granted += grants.reduce(0) { $0 + $1.count }
            return ItemResult(placed: placed)
        }
    }

    /// `grantItems` for one item.
    @discardableResult
    public func giveItem(_ item: String, count: Int = 1, to entity: Entity) -> ItemResult { grantItems([ItemGrant(item, count: count)], to: entity) }

    /// Moves `count` (nil: all) from `from` to `to`: into an empty slot (a split for part of a
    /// stack), onto a stack of the same item, or swapping (whole stacks). Equipment slots are
    /// locations too: moving there equips. `expect`: the instance id the requester saw at `from`.
    @discardableResult
    public func moveItem(from: ItemLocation, to: ItemLocation, count: Int? = nil, expect: UInt64? = nil, in entity: Entity) -> ItemResult {
        run(entity, count == nil ? "move" : "split") { edit in
            try edit.move(from: from, to: to, count: count, expect: expect)
            return ItemResult(placed: [to])
        }
    }

    /// Splits `count` off the stack at `from` into the empty slot `to` (or the first free one).
    @discardableResult
    public func splitItem(from: ItemLocation, count: Int, to: ItemLocation? = nil, expect: UInt64? = nil, in entity: Entity) -> ItemResult {
        run(entity, "split") { edit in
            guard let target = to ?? edit.inventory.firstFreeSlot() else { throw ItemError(.inventoryFull, "no free slot to split into") }
            guard edit.inventory.item(at: target) == nil else { throw ItemError(.badLocation, "split into an empty slot") }
            guard let x = edit.inventory.item(at: from), count < x.count else { throw ItemError(.badCount, "split part of a stack") }
            try edit.move(from: from, to: target, count: count, expect: expect)
            return ItemResult(placed: [target])
        }
    }

    /// Equips the item at `from` in `slot` (nil: the first fitting empty slot, else a swap).
    @discardableResult
    public func equipItem(from: ItemLocation, slot: String? = nil, expect: UInt64? = nil, in entity: Entity) -> ItemResult {
        run(entity, "equip") { edit in
            let item = edit.inventory.item(at: from)
            let target = try item.map { try slot ?? edit.equipSlot(for: $0) } ?? slot ?? ""
            try edit.equip(from: from, slot: target, expect: expect)
            return ItemResult(placed: [.equipped(target)], instance: item?.id ?? 0)
        }
    }

    /// Takes off the item in `slot`, into `to` or the first free bag slot.
    @discardableResult
    public func unequipItem(_ slot: String, to: ItemLocation? = nil, expect: UInt64? = nil, in entity: Entity) -> ItemResult {
        run(entity, "unequip") { edit in
            let id = edit.inventory.equipment[slot]?.id ?? 0
            try edit.unequip(slot: slot, to: to, expect: expect)
            return ItemResult(placed: edit.inventory.location(of: id).map { [$0] } ?? [], instance: id)
        }
    }

    /// Destroys `count` (nil: all) of the item at `location`.
    @discardableResult
    public func destroyItem(at location: ItemLocation, count: Int? = nil, expect: UInt64? = nil, in entity: Entity) -> ItemResult {
        var destroyed: ItemInstance?
        let result = run(entity, "destroy") { edit in
            let taken = try edit.remove(at: location, count: count, expect: expect, retire: true)
            items.stats.destroyed += taken.count
            destroyed = taken
            return ItemResult(removed: taken.count, instance: taken.id, item: taken.item)
        }
        if result.succeeded, let destroyed, let hook = items.onDestroyed {
            hook(entity, get(Inventory.self, for: entity)?.owner ?? "", destroyed)
        }
        return result
    }

    /// Takes `count` of `item` from `entity`'s bags (smallest stacks first; equipment isn't
    /// touched), or nothing when it has fewer (`missingMaterials`). Quest hand-ins, scripts.
    @discardableResult
    public func takeItems(_ item: String, count: Int = 1, from entity: Entity) -> ItemResult {
        run(entity, "take", item: item, count: count) { edit in
            guard count >= 1 else { throw ItemError(.badCount, "take \(count) \(item)") }
            do { try edit.removeItems(item, count: count) } catch let error as ItemError where error.failure == .notEnoughMoney {
                throw ItemError(.missingMaterials, error.message)
            }
            return ItemResult(removed: count, item: item)
        }
    }

    /// Adds `amount` of `currency` to `entity`'s inventory ("" or "money": `money`; a negative
    /// amount takes, refused when it has less). One stored edit.
    @discardableResult
    public func grantCurrency(_ currency: String, amount: Int, to entity: Entity) -> ItemResult {
        run(entity, "currency", item: currency.isEmpty ? Inventory.moneyCurrency : currency, count: amount) { edit in
            try edit.changeCurrency(currency, by: amount)
            return ItemResult(item: currency, money: currency.isEmpty || currency == Inventory.moneyCurrency ? amount : 0)
        }
    }

    /// Merges stacks and orders the bags.
    @discardableResult
    public func sortInventory(of entity: Entity) -> ItemResult {
        run(entity, "sort") { edit in
            try edit.sort()
            return ItemResult()
        }
    }

    /// Uses the item at `location`: casts its `useAbility` (on `target`) and, if the cast
    /// started and the item is consumed on use, takes one from the stack. Binds use-bound items.
    @discardableResult
    public func useItem(at location: ItemLocation, target: Entity? = nil, expect: UInt64? = nil, by entity: Entity) -> ItemResult {
        // Check everything but the cast on a dry run, so a refused use casts nothing.
        guard let inventory = get(Inventory.self, for: entity) else { return .refused(ItemError(.noInventory, "no Inventory on that entity")) }
        guard let item = inventory.item(at: location) else { return refuse(entity, "use", ItemError(.noItem, "nothing at \(location)")) }
        if let expect, expect != 0, item.id != expect { return refuse(entity, "use", ItemError(.staleItem, "\(location) holds another item now")) }
        guard let d = items.definition(item.item, table: inventory.table) else {
            return refuse(entity, "use", ItemError(.unknownItem, "no item '\(item.item)'"))
        }
        guard !d.useAbility.isEmpty else { return refuse(entity, "use", ItemError(.notUsable, "\(d.displayName) can't be used")) }
        if let reason = itemRequirementProblem(d, for: entity) { return refuse(entity, "use", ItemError(.requirementsNotMet, reason)) }
        let cast = cast(d.useAbility, by: entity, target: target)
        guard cast.succeeded else { return refuse(entity, "use", ItemError(.useFailed, cast.message.isEmpty ? "the item's ability failed" : cast.message)) }
        guard d.consumeOnUse || (d.bind == .use && item.boundTo.isEmpty) else {
            items.record(entity, "use", item.item, 0, "")
            return ItemResult(instance: item.id, item: item.item, revision: inventory.revision)
        }
        return run(entity, "use", item: item.item, count: d.consumeOnUse ? 1 : 0) { edit in
            if d.consumeOnUse {
                let taken = try edit.remove(at: location, count: 1, expect: item.id, retire: true)
                items.stats.consumed += taken.count
                return ItemResult(removed: 1, instance: item.id, item: item.item)
            }
            var bound = item
            bound.boundTo = edit.inventory.owner
            edit.set(bound, at: location)
            return ItemResult(instance: item.id, item: item.item)
        }
    }

    /// Drops `count` (nil: all) of the item at `location` on the ground in front of `entity`, as
    /// a `Loot` entity anyone can pick up. Soulbound items can't be dropped (destroy them).
    @discardableResult
    public func dropItem(at location: ItemLocation, count: Int? = nil, expect: UInt64? = nil, from entity: Entity) -> ItemResult {
        var dropped: ItemInstance?
        var result = run(entity, "drop") { edit in
            if let item = edit.inventory.item(at: location), !item.boundTo.isEmpty {
                throw ItemError(.soulbound, "soulbound items can't be dropped")
            }
            let taken = try edit.remove(at: location, count: count, expect: expect, retire: false)
            dropped = taken
            return ItemResult(removed: taken.count, instance: taken.id, item: taken.item)
        }
        guard result.succeeded, let dropped else { return result }
        items.stats.dropped += dropped.count
        var position = abilityPosition(entity)
        position.y += 0.1
        let name = itemDefinition(dropped.item, for: entity)?.displayName ?? dropped.item
        let drop = spawn(Transform(position: position), Name(name), Loot(items: [dropped], despawnWhenEmpty: true))
        if items.replicateDrops {
            add(Replicated(components: [Transform.componentName, Name.componentName, Loot.componentName]), to: drop)
        }
        result.entity = drop
        return result
    }

    /// Why `entity` can't loot `source` now (no loot, not dead, too far, nothing of it is theirs), or nil.
    public func lootProblem(_ source: Entity, for entity: Entity) -> ItemError? {
        guard isAlive(source), let loot = get(Loot.self, for: source) else { return ItemError(.cannotLoot, "nothing to loot there") }
        // Out of the looter's phase (Phase, ACRO_NEEDS 12): not there for it.
        guard isVisible(source, toPlayer: entity) else { return ItemError(.cannotLoot, "nothing to loot there") }
        if let health = get(Health.self, for: source), !health.dead { return ItemError(.cannotLoot, "it isn't dead") }
        let owner = get(Inventory.self, for: entity)?.owner ?? ""
        if !loot.mayTakeShared(owner), loot.personal[owner]?.isEmpty ?? true { return ItemError(.cannotLoot, "not yours to loot") }
        if items.lootRange > 0, length(abilityPosition(source) - abilityPosition(entity)) > items.lootRange {
            return ItemError(.tooFar, "too far away to loot")
        }
        return nil
    }

    /// Takes item `index` of what `entity` sees in `source`'s `Loot` (a corpse, a dropped item,
    /// a chest: the shared items, then its own personal ones, `Loot.view(for:)`) into its bags.
    /// `expect`: the instance id the looter saw there (0: any). Locked items (being rolled for,
    /// waiting for the master looter) can't be taken.
    @discardableResult
    public func lootItem(from source: Entity, index: Int = 0, expect: UInt64? = nil, by entity: Entity) -> ItemResult {
        if let problem = lootProblem(source, for: entity) { return refuse(entity, "loot", problem) }
        let loot = get(Loot.self, for: source)!
        let owner = get(Inventory.self, for: entity)?.owner ?? ""
        let own = loot.personal[owner] ?? []
        let personalIndex = index - loot.items.count
        guard index >= 0, index < loot.items.count + own.count else { return refuse(entity, "loot", ItemError(.noItem, "no loot item \(index)")) }
        var item = personalIndex >= 0 ? own[personalIndex] : loot.items[index]
        if let expect, expect != 0, item.id != expect { return refuse(entity, "loot", ItemError(.staleItem, "that item is gone")) }
        if personalIndex < 0 {
            guard loot.mayTakeShared(owner) else { return refuse(entity, "loot", ItemError(.cannotLoot, "not yours to loot")) }
            if item.id != 0, loot.locked.contains(item.id) {
                return refuse(entity, "loot", ItemError(.cannotLoot, "it is being rolled for or waits for the master looter"))
            }
        }
        if item.id == 0 {
            guard let id = items.newInstanceID() else { return refuse(entity, "loot", ItemError(.storeFailed, "no new item ids")) }
            item.id = id
        }
        let looted = item
        var result = run(entity, "loot", item: item.item, count: item.count) { edit in
            ItemResult(placed: try edit.add(looted), instance: looted.id, item: looted.item)
        }
        guard result.succeeded else { return result }
        items.stats.looted += item.count
        var rest = loot
        if personalIndex >= 0 {
            rest.personal[owner]?.remove(at: personalIndex)
            if rest.personal[owner]?.isEmpty == true { rest.personal[owner] = nil }
        } else {
            rest.items.remove(at: index)
        }
        if rest.isEmpty, rest.despawnWhenEmpty {
            despawn(source)
        } else {
            add(rest, to: source)
        }
        result.entity = source
        return result
    }

    /// Adds items to `source`'s `Loot` (creating it): a corpse's drops, a chest's contents.
    /// Loot tables (ACRO_NEEDS 11) call this when a mob dies.
    public func addLoot(_ grants: [ItemGrant], to source: Entity, looter: String = "") {
        var loot = get(Loot.self, for: source) ?? Loot(looter: looter)
        for grant in grants where grant.count > 0 {
            let id = items.newInstanceID() ?? 0
            let durability = itemDefinition(grant.item)?.durability ?? 0
            loot.items.append(ItemInstance(id: id, item: grant.item, count: grant.count, durability: durability, properties: grant.properties))
        }
        add(loot, to: source)
    }

    /// Wears equipped items: takes `amount` durability from each equipped item that has
    /// durability (or those in `slots`). Broken items (0) stop giving stats.
    @discardableResult
    public func damageEquipment(_ amount: Int, slots: [String]? = nil, of entity: Entity) -> ItemResult {
        run(entity, "durability") { edit in
            for (slot, item) in edit.inventory.equipment where slots?.contains(slot) ?? true {
                guard let d = edit.definition(item.item), d.durability > 0 else { continue }
                var worn = item
                worn.durability = min(d.durability, max(0, item.durability - amount))
                edit.set(worn, at: .equipped(slot))
            }
            return ItemResult()
        }
    }

    /// Restores every item's durability to its most (vendors' repair, ACRO_NEEDS 11).
    @discardableResult
    public func repairItems(of entity: Entity) -> ItemResult {
        run(entity, "repair") { edit in
            for (location, item) in edit.inventory.allItems {
                guard let d = edit.definition(item.item), d.durability > 0, item.durability < d.durability else { continue }
                var repaired = item
                repaired.durability = d.durability
                edit.set(repaired, at: location)
            }
            return ItemResult()
        }
    }

    func refuse(_ entity: Entity, _ action: String, _ error: ItemError) -> ItemResult {
        items.stats.refused += 1
        items.record(entity, "refused", "", 0, "\(action): \(error.message)")
        return .refused(error)
    }

    // MARK: Persistence

    /// Replaces `entity`'s inventory with the one stored for its owner, if the store has one.
    /// Returns whether it did.
    @discardableResult
    public func loadInventory(for entity: Entity) throws -> Bool {
        guard let store = items.store, let current = get(Inventory.self, for: entity), !current.owner.isEmpty,
              var stored = try store.load(owner: current.owner) else { return false }
        stored.normalizeLayout()
        add(stored, to: entity)
        applyEquipment(of: entity, stored)
        items.markChanged(entity)
        return true
    }

    /// Writes `entity`'s inventory to the store as it is now (a new character's starting kit).
    public func storeInventory(of entity: Entity) throws {
        guard let store = items.store, var inventory = get(Inventory.self, for: entity), !inventory.owner.isEmpty else { return }
        let expected = try store.load(owner: inventory.owner)?.revision ?? 0
        inventory.revision = expected + 1
        try store.commit([InventoryCommit(owner: inventory.owner, expectedRevision: expected, inventory: inventory, reason: "store")])
        add(inventory, to: entity)
    }

    // MARK: Equipment effects

    /// The stat modifiers `inventory`'s equipment gives (unbroken items, slot order).
    public func equipmentModifiers(_ inventory: Inventory) -> [StatModifier] {
        var result: [StatModifier] = []
        for slot in inventory.allEquipmentSlots {
            guard let item = inventory.equipment[slot], let d = items.definition(item.item, table: inventory.table) else { continue }
            if d.durability > 0, item.durability <= 0 { continue }
            let source = "item:\(item.id)"
            for stat in d.stats {
                result.append(StatModifier(stat: stat.stat, kind: stat.kind, value: stat.value, source: source, label: d.displayName))
            }
        }
        return result
    }

    /// What others see of `inventory`'s equipment.
    public func equipmentVisuals(_ inventory: Inventory) -> EquipmentVisuals {
        var visuals: [EquippedVisual] = []
        for slot in inventory.allEquipmentSlots {
            guard let item = inventory.equipment[slot] else { continue }
            let d = items.definition(item.item, table: inventory.table)
            var look = d?.look ?? ItemLook()
            look.dye = look.dyeColors(properties: item.properties)
            // Resolved here: the equipment slot ("mainHand") no longer says it is a two-hander.
            if let d { look.sheath = look.sheath(in: d.slot) }
            visuals.append(EquippedVisual(slot: slot, item: item.item, visual: d?.visual ?? "", bone: d?.visualBone ?? "", quality: d?.quality ?? .common,
                                          look: look))
        }
        return EquipmentVisuals(items: visuals)
    }

    /// Draws (`true`) or sheathes (`false`) `entity`'s weapons whatever its combat state; nil
    /// returns to drawing them in combat only. The server's "items" system applies it to
    /// `EquipmentVisuals.drawn`.
    public func setWeaponsDrawn(_ entity: Entity, _ drawn: Bool?) {
        items.sheathing[entity] = drawn
        updateWeaponsDrawn()
    }

    /// Sets each character's `EquipmentVisuals.drawn`: its `sheathing` override, else whether it
    /// is in combat. Authority only.
    func updateWeaponsDrawn() {
        let state = items
        guard state.isAuthority else { return }
        var changes: [(Entity, Bool)] = []
        query(EquipmentVisuals.self) { entity, visuals in
            let drawn = state.sheathing[entity] ?? isInCombat(entity)
            if visuals.drawn != drawn { changes.append((entity, drawn)) }
        }
        for (entity, drawn) in changes { modify(EquipmentVisuals.self, for: entity) { $0.drawn = drawn } }
        for entity in state.sheathing.keys where !isAlive(entity) { state.sheathing[entity] = nil }
    }

    /// Makes `entity`'s item stat modifiers and `EquipmentVisuals` match `inventory`.
    func applyEquipment(of entity: Entity, _ inventory: Inventory) {
        items.synced[entity] = inventory
        guard items.isAuthority else { return }
        if let attributes = get(Attributes.self, for: entity) {
            let desired = equipmentModifiers(inventory)
            if attributes.modifiers.filter({ $0.source.hasPrefix("item:") }) != desired {
                modifyAttributes(entity) { a in
                    a.modifiers.removeAll { $0.source.hasPrefix("item:") }
                    a.modifiers += desired
                }
            }
        }
        var visuals = equipmentVisuals(inventory)
        let current = get(EquipmentVisuals.self, for: entity)
        visuals.drawn = current?.drawn ?? false
        if current != visuals { add(visuals, to: entity) }
    }

    // MARK: The "items" system

    /// Applies inventories changed outside the API (scene files, the inspector), keeps
    /// equipment visuals attached to characters and advances crafting (`updateCrafting`). `World.addGameplay` runs it every frame.
    public func updateItems() {
        let state = items
        var inventories: [(Entity, Inventory)] = []
        query(Inventory.self) { entity, inventory in inventories.append((entity, inventory)) }
        for (entity, inventory) in inventories where state.synced[entity] != inventory {
            applyEquipment(of: entity, inventory)
        }
        for entity in state.synced.keys where !isAlive(entity) || !has(Inventory.self, for: entity) { state.synced[entity] = nil }
        updateWeaponsDrawn()
        updateEquipmentAttachments()
        updateCrafting()
    }

    /// Attaches and detaches equipment visuals (`items.attachVisual`) to match each entity's
    /// `EquipmentVisuals`. Characters with a `CharacterAppearance` are left to the "appearance"
    /// system, which dresses them itself (covered regions, shells, sheathed weapons).
    public func updateEquipmentAttachments() {
        let state = items
        var wanted: [Entity: [String: EquippedVisual]] = [:]
        query(EquipmentVisuals.self) { entity, visuals in
            guard !has(CharacterAppearance.self, for: entity) else { return }
            wanted[entity] = Dictionary(visuals.items.filter { !$0.visual.isEmpty }.map { ($0.slot, $0) }, uniquingKeysWith: { a, _ in a })
        }
        for (entity, attached) in state.attached {
            let keep = isAlive(entity) ? wanted[entity] ?? [:] : [:]
            for (slot, current) in attached where keep[slot] != current.visual {
                if let made = current.entity, isAlive(made) { despawn(made) }
                state.attached[entity]?[slot] = nil
            }
            if state.attached[entity]?.isEmpty == true { state.attached[entity] = nil }
        }
        guard let attach = state.attachVisual else { return }
        for (entity, visuals) in wanted {
            for (slot, visual) in visuals where state.attached[entity]?[slot] == nil {
                state.attached[entity, default: [:]][slot] = (visual, attach(self, entity, visual))
            }
        }
    }

    /// The entity showing `entity`'s equipped item in `slot` (nil: none attached).
    public func equipmentAttachment(of entity: Entity, slot: String) -> Entity? { items.attached[entity]?[slot]?.entity }
}
