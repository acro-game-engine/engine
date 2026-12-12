#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Pickups and containers that grant real items (Roadmap 5B). The interaction system
// (EngineKit/Gameplay/InteractionSystem.swift) calls these when an interactor with an `Inventory`
// uses a `Pickup` or a `Container`: names that are items of its item table (and "money", and a
// container's `.loot` table and money) go into its bags in one atomic, stored edit, or nothing
// moves (full bags, too heavy) and the pickup stays. Other names (keys for locked doors, quest
// tokens without an item row) still go to `Interactor.items`, as before.

extension World {
    /// Gives `entity` items, money and currencies in one edit: all of it or (refused: full, too
    /// heavy, unique, unknown) none.
    @discardableResult
    public func grantItems(_ grants: [ItemGrant], money: Int, currencies: [String: Int] = [:], to entity: Entity) -> ItemResult {
        run(entity, "grant", item: grants.first?.item ?? "", count: grants.reduce(0) { $0 + $1.count }) { edit in
            var placed: [ItemLocation] = []
            for grant in grants {
                guard grant.count >= 1 else { throw ItemError(.badCount, "grant \(grant.count) \(grant.item)") }
                let d = try edit.require(grant.item)
                var left = grant.count
                while left > 0 {
                    let n = Swift.min(left, d.maxStack)
                    placed += try edit.add(ItemInstance(item: grant.item, count: n, properties: grant.properties))
                    left -= n
                }
            }
            guard money >= 0 else { throw ItemError(.badCount, "a negative grant") }
            if money > 0 { try edit.changeCurrency(Inventory.moneyCurrency, by: money) }
            for (currency, amount) in currencies.sorted(by: { $0.key < $1.key }) {
                guard amount >= 0 else { throw ItemError(.badCount, "a negative grant") }
                try edit.changeCurrency(currency, by: amount)
            }
            items.stats.granted += grants.reduce(0) { $0 + $1.count }
            return ItemResult(placed: placed, money: money)
        }
    }

    /// Splits item names into items of `entity`'s item table and other names (keys, tokens).
    func splitItemNames(_ names: [String: Int], for entity: Entity) -> (items: [ItemGrant], other: [String: Int], money: Int) {
        var grants: [ItemGrant] = [], other: [String: Int] = [:], money = 0
        for (name, count) in names.sorted(by: { $0.key < $1.key }) where count > 0 {
            if name == Inventory.moneyCurrency {
                money += count
            } else if itemDefinition(name, for: entity) != nil {
                grants.append(ItemGrant(name, count: count))
            } else {
                other[name, default: 0] += count
            }
        }
        return (grants, other, money)
    }

    /// `entity` picks up `pickup`'s `Pickup`: an item of its item table (or "money") goes into
    /// its bags. Nil when `entity` has no `Inventory` or the name isn't an item (the interaction
    /// system then counts it in `Interactor.items`); a refused result (full, too heavy) leaves
    /// the pickup where it is.
    public func takePickup(_ pickup: Entity, by entity: Entity) -> ItemResult? {
        guard let p = get(Pickup.self, for: pickup), p.count > 0, has(Inventory.self, for: entity) else { return nil }
        let split = splitItemNames([p.item: p.count], for: entity)
        guard split.other.isEmpty else { return nil }
        return grantItems(split.items, money: split.money, to: entity)
    }

    /// `entity` opens `container`'s `Container`: its items that are items of the opener's item
    /// table and its `money` go into the opener's bags in one edit; its `loot` table is rolled
    /// (for the opener) into its items first, once.
    /// Nil when `entity` has no `Inventory`. Refused (full, too heavy): the container stays
    /// closed and full. On success the other names are returned for `Interactor.items`.
    public func openContainer(_ container: Entity, by entity: Entity) -> (result: ItemResult, other: [String: Int])? {
        guard var c = get(Container.self, for: container), !c.open, has(Inventory.self, for: entity) else { return nil }
        // The table rolls once, into the container: bags too full to take it don't reroll it.
        if !c.loot.isEmpty {
            if let drop = rollLootTable(c.loot, for: entity) {
                for grant in drop.items { c.items[grant.item, default: 0] += grant.count }
                c.money += drop.money
            }
            c.loot = ""
            add(c, to: container)
        }
        var split = splitItemNames(c.items, for: entity)
        split.money += Swift.max(0, c.money)
        return (grantItems(split.items, money: split.money, to: entity), split.other)
    }
}
