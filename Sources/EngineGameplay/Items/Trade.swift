#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Trades between two characters: both inventories change in one store commit
// (`InventoryStore.commit` with two `InventoryCommit`s, one SQL transaction in the database
// store), so a crash or a refusal never leaves an item in both or neither. Items keep their
// instance ids as they change hands. The trade window, its two-step accept and mail are item 18's;
// this is the atomic exchange they end in.

/// One item a side gives: the whole stack at a bag slot, checked against the instance id the player saw.
public struct TradeItem: Equatable, Sendable {
    public var location: ItemLocation
    /// The instance id the player saw there (0: don't check).
    public var expect: UInt64
    public init(_ location: ItemLocation, expect: UInt64 = 0) {
        self.location = location
        self.expect = expect
    }
}

/// What one side of a trade gives.
public struct TradeOffer: Equatable, Sendable {
    public var items: [TradeItem]
    public var money: Int
    public init(items: [TradeItem] = [], money: Int = 0) {
        self.items = items
        self.money = money
    }
}

extension World {
    /// `a` gives `offerA` to `b` and `b` gives `offerB` to `a`, in one commit of both
    /// inventories, or nothing happens. Bound items, equipped items and money a side doesn't
    /// have are refused, as is a side without room for what it gets.
    @discardableResult
    public func tradeItems(_ a: Entity, gives offerA: TradeOffer, _ b: Entity, gives offerB: TradeOffer) -> ItemResult {
        let state = items
        guard a != b, isAlive(a), isAlive(b), let oldA = get(Inventory.self, for: a), let oldB = get(Inventory.self, for: b) else {
            return refuse(a, "trade", ItemError(.noInventory, "a trade needs two characters with inventories"))
        }
        guard oldA.owner.isEmpty || oldA.owner != oldB.owner else { return refuse(a, "trade", ItemError(.invalidRequest, "a trade needs two owners")) }
        var idFailed = false
        let newID: () -> UInt64 = {
            if let id = state.newInstanceID() { return id }
            idFailed = true
            return 0
        }
        var editA = InventoryEdit(oldA, definition: { [unowned self] in items.definition($0, table: oldA.table) }, newID: newID)
        var editB = InventoryEdit(oldB, definition: { [unowned self] in items.definition($0, table: oldB.table) }, newID: newID)
        editA.weightLimit = weightLimit(of: a, oldA)
        editB.weightLimit = weightLimit(of: b, oldB)
        func take(_ offer: TradeOffer, from edit: inout InventoryEdit) throws -> [ItemInstance] {
            guard offer.money >= 0, edit.inventory.money >= offer.money else { throw ItemError(.notEnoughMoney, "not enough money") }
            edit.inventory.money -= offer.money
            var taken: [ItemInstance] = []
            for item in offer.items {
                guard !item.location.isEquipment else { throw ItemError(.badLocation, "unequip it first") }
                guard let x = edit.inventory.item(at: item.location) else { throw ItemError(.noItem, "nothing at \(item.location)") }
                guard x.boundTo.isEmpty else { throw ItemError(.invalidRequest, "\(x.item) is bound") }
                taken.append(try edit.remove(at: item.location, expect: item.expect, retire: false))
            }
            return taken
        }
        func give(_ taken: [ItemInstance], money: Int, to edit: inout InventoryEdit) throws {
            let (sum, overflow) = edit.inventory.money.addingReportingOverflow(money)
            guard !overflow else { throw ItemError(.badCount, "too much money") }
            edit.inventory.money = sum
            for item in taken { try edit.add(item) }
        }
        do {
            let fromA = try take(offerA, from: &editA)
            let fromB = try take(offerB, from: &editB)
            try give(fromA, money: offerA.money, to: &editB)
            try give(fromB, money: offerB.money, to: &editA)
        } catch let error as ItemError {
            return refuse(a, "trade", error)
        } catch {
            return refuse(a, "trade", ItemError(.invalidRequest, "\(error)"))
        }
        if idFailed {
            state.stats.storeFailures += 1
            return refuse(a, "trade", ItemError(.storeFailed, "couldn't get new item ids from the inventory store"))
        }
        var newA = editA.inventory
        var newB = editB.inventory
        newA.revision = oldA.revision + 1
        newB.revision = oldB.revision + 1
        if let store = state.store {
            var changes: [InventoryCommit] = []
            if !newA.owner.isEmpty { changes.append(InventoryCommit(owner: newA.owner, expectedRevision: oldA.revision, inventory: newA, reason: "trade")) }
            if !newB.owner.isEmpty { changes.append(InventoryCommit(owner: newB.owner, expectedRevision: oldB.revision, inventory: newB, reason: "trade")) }
            do {
                if !changes.isEmpty { try store.commit(changes) }
            } catch {
                state.stats.storeFailures += 1
                return refuse(a, "trade", ItemError(.storeFailed, "the inventory store refused the trade: \(error)"))
            }
        }
        for (entity, inventory) in [(a, newA), (b, newB)] {
            add(inventory, to: entity)
            applyEquipment(of: entity, inventory)
            state.markChanged(entity)
        }
        state.stats.accepted += 1
        let count = offerA.items.count + offerB.items.count
        state.record(a, "trade", "", count, "with \(oldB.owner)")
        return ItemResult(revision: newA.revision, money: offerB.money - offerA.money)
    }
}
