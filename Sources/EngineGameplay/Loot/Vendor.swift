#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Vendors (ACRO_NEEDS 11): an NPC with a `Vendor` component sells the offers of a `.vendor` file
// (and its own inline offers) for money and/or items, in limited stock that restocks on a timer;
// buys items for their item table `sellPrice`; keeps each player's last sold items for buyback;
// and repairs durability for money. Every trade is one atomic, stored inventory edit (money and
// items together); `NetVendorServer` (EngineNet) runs them for typed client requests.

/// One thing a vendor sells.
public struct VendorItem: Codable, Equatable, Sendable {
    /// The item id (a row of the buyer's item table).
    public var item: String
    /// Money per purchase (the smallest coin).
    public var price: Int
    /// Items taken per purchase (tokens, badges, a trade-in).
    public var cost: [ItemGrant]
    /// Other currencies taken per purchase, by name (`Inventory.currencies`): `{"honor": 50}`.
    public var currencies: [String: Int]
    /// How many items one purchase gives (a stack of 5 arrows).
    public var count: Int
    /// Purchases available before it sells out (0: unlimited).
    public var stock: Int
    /// Seconds after the first purchase from full stock until the stock refills (0: never).
    public var restock: Double

    public init(item: String, price: Int = 0, cost: [ItemGrant] = [], currencies: [String: Int] = [:], count: Int = 1, stock: Int = 0,
                restock: Double = 0) {
        self.item = item
        self.currencies = currencies
        self.price = price
        self.cost = cost
        self.count = count
        self.stock = stock
        self.restock = restock
    }

    private enum CodingKeys: String, CodingKey { case item, price, cost, currencies, count, stock, restock }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(item: try c.value(.item, ""), price: try c.value(.price, 0), cost: try c.value(.cost, []), currencies: try c.value(.currencies, [:]),
                  count: try c.value(.count, 1), stock: try c.value(.stock, 0), restock: try c.value(.restock, 0))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(item, forKey: .item)
        try c.encode(price, forKey: .price, unless: 0, false)
        try c.encode(cost, forKey: .cost, unless: [], false)
        try c.encode(currencies, forKey: .currencies, unless: [:], false)
        try c.encode(count, forKey: .count, unless: 1, false)
        try c.encode(stock, forKey: .stock, unless: 0, false)
        try c.encode(restock, forKey: .restock, unless: 0, false)
    }

    /// "copperSword ×1 for 120 (stock 3, restock 600 s)".
    public var summary: String {
        var parts = ["\(item)\(count > 1 ? " ×\(count)" : "")"]
        var costs: [String] = []
        if price > 0 { costs.append("\(price)") }
        costs += cost.map { "\($0.count) \($0.item)" }
        costs += currencies.sorted { $0.key < $1.key }.map { "\($0.value) \($0.key)" }
        parts.append("for " + (costs.isEmpty ? "free" : costs.joined(separator: " + ")))
        if stock > 0 { parts.append("(stock \(stock)" + (restock > 0 ? ", restock \(LootTable.percent(restock)) s)" : ")")) }
        return parts.joined(separator: " ")
    }
}

/// A `.vendor` file: what a vendor sells and how it trades. Every key is optional.
public struct VendorDefinition: Codable, Equatable, Sendable {
    public var name: String
    public var greeting: String
    /// The item table its items come from (only for warnings).
    public var itemTable: String
    public var items: [VendorItem]
    /// How many sold items each player can buy back (0: no buyback).
    public var buyback: Int
    /// Whether it repairs.
    public var repairs: Bool
    /// Money per point of missing durability.
    public var repairCost: Double
    /// What it pays, times the item's `sellPrice`.
    public var sellRate: Double
    /// Meters from which players may trade (0: any distance).
    public var range: Float

    public init(name: String = "", greeting: String = "", itemTable: String = "", items: [VendorItem] = [], buyback: Int = 12, repairs: Bool = false,
                repairCost: Double = 1, sellRate: Double = 1, range: Float = 6) {
        self.name = name
        self.greeting = greeting
        self.itemTable = itemTable
        self.items = items
        self.buyback = buyback
        self.repairs = repairs
        self.repairCost = repairCost
        self.sellRate = sellRate
        self.range = range
    }

    private enum CodingKeys: String, CodingKey { case name, greeting, itemTable, items, buyback, repairs, repairCost, sellRate, range }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = VendorDefinition()
        self.init(name: try c.value(.name, d.name), greeting: try c.value(.greeting, d.greeting), itemTable: try c.value(.itemTable, d.itemTable),
                  items: try c.value(.items, d.items), buyback: try c.value(.buyback, d.buyback), repairs: try c.value(.repairs, d.repairs),
                  repairCost: try c.value(.repairCost, d.repairCost), sellRate: try c.value(.sellRate, d.sellRate), range: try c.value(.range, d.range))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let d = VendorDefinition(), full = false
        try c.encode(name, forKey: .name, unless: d.name, full)
        try c.encode(greeting, forKey: .greeting, unless: d.greeting, full)
        try c.encode(itemTable, forKey: .itemTable, unless: d.itemTable, full)
        try c.encode(items, forKey: .items)
        try c.encode(buyback, forKey: .buyback, unless: d.buyback, full)
        try c.encode(repairs, forKey: .repairs, unless: d.repairs, full)
        try c.encode(repairCost, forKey: .repairCost, unless: d.repairCost, full)
        try c.encode(sellRate, forKey: .sellRate, unless: d.sellRate, full)
        try c.encode(range, forKey: .range, unless: d.range, full)
    }

    public static func decode(_ data: Data) throws -> VendorDefinition { try AssetJSON.decoder().decode(VendorDefinition.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    /// Problems: impossible numbers, offers that give or cost nothing, unknown items (`items`, when given).
    public func problems(exists: ((String) -> Bool)? = nil, items known: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        if buyback < 0 { out.append("buyback is negative") }
        if repairCost < 0 { out.append("repairCost is negative") }
        if sellRate < 0 { out.append("sellRate is negative") }
        if range < 0 { out.append("range is negative") }
        if !itemTable.isEmpty, let exists, !exists(itemTable) { out.append("itemTable '\(itemTable)' isn't in the project") }
        for (i, offer) in items.enumerated() {
            let key = "items.\(i)"
            if offer.item.isEmpty { out.append("\(key): no item") }
            if offer.price < 0 { out.append("\(key): price is negative") }
            if offer.count < 1 { out.append("\(key): count must be at least 1") }
            if offer.stock < 0 { out.append("\(key): stock is negative (0 is unlimited)") }
            if offer.restock < 0 { out.append("\(key): restock is negative") }
            if offer.restock > 0, offer.stock == 0 { out.append("\(key): restock without a limited stock does nothing") }
            if offer.price == 0, offer.cost.isEmpty, offer.currencies.isEmpty { out.append("\(key): it is free (no price, no cost)") }
            for (name, amount) in offer.currencies.sorted(by: { $0.key < $1.key }) {
                if name.isEmpty || name == Inventory.moneyCurrency { out.append("\(key): a currency needs a name other than money (use price)") }
                if amount < 1 { out.append("\(key): currency \(name) costs \(amount); it must be at least 1") }
            }
            for cost in offer.cost where cost.count < 1 || cost.item.isEmpty { out.append("\(key): a cost needs an item and a count of at least 1") }
            if offer.cost.contains(where: { $0.item == offer.item }) { out.append("\(key): it costs the item it sells") }
            if let known {
                if !offer.item.isEmpty, !known(offer.item) { out.append("\(key): no item '\(offer.item)' in the item table") }
                for cost in offer.cost where !cost.item.isEmpty && !known(cost.item) { out.append("\(key): no cost item '\(cost.item)' in the item table") }
            }
        }
        let ids = items.map(\.item)
        if Set(ids).count != ids.count { out.append("an item is offered twice (fine for different prices, confusing for players)") }
        return out
    }
}

/// Makes an entity a vendor: the offers of `file` (a `.vendor`), then its own `items`.
public struct Vendor: Component, Equatable, Sendable {
    public static let componentName = "Vendor"
    public static var fieldHints: [String: FieldHints] {
        ["file": FieldHints(tooltip: "The .vendor file: offers, buyback, repairs, sell rate"),
         "items": FieldHints(tooltip: "Offers of its own, after the file's")]
    }

    public var file: String
    public var items: [VendorItem]

    public init(file: String = "", items: [VendorItem] = []) {
        self.file = file
        self.items = items
    }

    private enum CodingKeys: String, CodingKey { case file, items }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(file: try c.value(.file, ""), items: try c.value(.items, []))
    }
}

/// An offer as a buyer sees it now: its stock left (-1: unlimited) and seconds to the restock.
public struct VendorOffer: Codable, Equatable, Sendable {
    public var index: Int
    public var item: VendorItem
    public var left: Int
    public var restockIn: Double
}

/// A sold item a player can buy back, for what it sold for.
public struct VendorBuyback: Codable, Equatable, Sendable {
    public var item: ItemInstance
    public var price: Int
}

/// What vendors did (`World.vendors.stats`): the ledger a conservation check uses.
public struct VendorStats: Equatable, Sendable {
    public var purchases = 0
    public var sales = 0
    public var buybacks = 0
    public var repairs = 0
    public var refused = 0
    /// Items players got from purchases, by item.
    public var bought: [String: Int] = [:]
    /// Items purchases took as cost, by item.
    public var costTaken: [String: Int] = [:]
    /// Items players sold, by item.
    public var sold: [String: Int] = [:]
    /// Items players bought back, by item.
    public var boughtBack: [String: Int] = [:]
    /// Sold items that fell off a full buyback list (gone for good), by item.
    public var discarded: [String: Int] = [:]
    /// Money players paid (purchases, buybacks, repairs) and were paid (sales).
    public var moneyIn = 0
    public var moneyOut = 0
    /// Other currencies players paid for purchases, by name.
    public var currencyIn: [String: Int] = [:]
}

/// The world's vendor files, stock, buyback lists and ledger (`World.vendors`).
@MainActor
public final class VendorState {
    /// Reads a `.vendor` file by path (EngineAssets sets it: `World.useLootTables(from:)`).
    public var definitionLoader: ((String) -> VendorDefinition?)?
    var registered: [String: VendorDefinition] = [:]
    public internal(set) var time: Double = 0
    /// Vendor → offer index → (purchases left, when it refills).
    var stock: [Entity: [Int: (left: Int, restockAt: Double?)]] = [:]
    /// Player (owner) → items sold, oldest first. Saved per player with a records store
    /// (`world.characters.records`; Persistence/CharacterWorld.swift).
    public internal(set) var buyback: [String: [VendorBuyback]] = [:]
    public internal(set) var stats = VendorStats()

    public init() {}

    public func register(_ definition: VendorDefinition, as path: String) { registered[path] = definition }
    public func definition(_ path: String) -> VendorDefinition? { registered[path] ?? definitionLoader?(path) }
}

@MainActor
enum VendorAttachment {
    private struct Entry {
        weak var world: World?
        let state: VendorState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> VendorState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = VendorState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's vendor files, stock, buyback lists and ledger.
    public var vendors: VendorState { VendorAttachment.state(for: self) }

    /// `vendor`'s definition: its file's (or the defaults) with its own offers appended. Nil when it has no `Vendor`.
    public func vendorDefinition(of vendor: Entity) -> VendorDefinition? {
        guard isAlive(vendor), let component = get(Vendor.self, for: vendor) else { return nil }
        var definition = component.file.isEmpty ? VendorDefinition() : vendors.definition(component.file) ?? VendorDefinition()
        definition.items += component.items
        return definition
    }

    /// Why `player` can't trade with `vendor` now (not a vendor, dead, too far), or nil.
    public func vendorProblem(_ vendor: Entity, for player: Entity) -> ItemError? {
        guard let definition = vendorDefinition(of: vendor) else { return ItemError(.noVendor, "that isn't a vendor") }
        if get(Health.self, for: vendor)?.dead == true { return ItemError(.noVendor, "the vendor is dead") }
        if definition.range > 0, length(abilityPosition(vendor) - abilityPosition(player)) > definition.range {
            return ItemError(.tooFar, "too far from the vendor")
        }
        return nil
    }

    /// The vendor's offers with their stock now.
    public func vendorOffers(of vendor: Entity) -> [VendorOffer] {
        guard let definition = vendorDefinition(of: vendor) else { return [] }
        return definition.items.enumerated().map { i, item in
            guard item.stock > 0 else { return VendorOffer(index: i, item: item, left: -1, restockIn: 0) }
            let s = stockState(vendor, i, item)
            return VendorOffer(index: i, item: item, left: s.left, restockIn: s.restockAt.map { Swift.max(0, $0 - vendors.time) } ?? 0)
        }
    }

    private func stockState(_ vendor: Entity, _ index: Int, _ item: VendorItem) -> (left: Int, restockAt: Double?) {
        let state = vendors
        var s = state.stock[vendor]?[index] ?? (item.stock, nil)
        if let at = s.restockAt, state.time >= at { s = (item.stock, nil) }
        s.left = Swift.min(s.left, item.stock)
        return s
    }

    /// What `player` can buy back (oldest first).
    public func vendorBuyback(for player: Entity) -> [VendorBuyback] {
        vendors.buyback[get(Inventory.self, for: player)?.owner ?? ""] ?? []
    }

    private func vendorRefuse(_ player: Entity, _ action: String, _ error: ItemError) -> ItemResult {
        vendors.stats.refused += 1
        return refuse(player, action, error)
    }

    /// Buys offer `index` of `vendor` `quantity` times: money and cost items leave the bags and
    /// the items arrive in one edit, or nothing happens. `expect`: the item id the buyer saw there.
    @discardableResult
    public func buyFromVendor(_ vendor: Entity, index: Int, quantity: Int = 1, expect: String? = nil, by player: Entity) -> ItemResult {
        if let problem = vendorProblem(vendor, for: player) { return vendorRefuse(player, "buy", problem) }
        let definition = vendorDefinition(of: vendor)!
        guard definition.items.indices.contains(index) else { return vendorRefuse(player, "buy", ItemError(.noVendor, "no offer \(index)")) }
        let offer = definition.items[index]
        if let expect, !expect.isEmpty, expect != offer.item { return vendorRefuse(player, "buy", ItemError(.staleItem, "that offer changed")) }
        guard quantity >= 1, quantity <= 1000 else { return vendorRefuse(player, "buy", ItemError(.badCount, "buy 1 to 1000 at a time")) }
        var stock: (left: Int, restockAt: Double?) = offer.stock > 0 ? stockState(vendor, index, offer) : (Int.max, nil)
        guard stock.left >= quantity else { return vendorRefuse(player, "buy", ItemError(.outOfStock, "only \(stock.left) left")) }
        let (price, overflow) = offer.price.multipliedReportingOverflow(by: quantity)
        guard !overflow, offer.count >= 1, offer.price >= 0 else { return vendorRefuse(player, "buy", ItemError(.badCount, "a bad offer")) }
        let result = run(player, "buy", item: offer.item, count: offer.count * quantity) { edit in
            guard edit.inventory.money >= price else { throw ItemError(.notEnoughMoney, "costs \(price), you have \(edit.inventory.money)") }
            for cost in offer.cost { try edit.removeItems(cost.item, count: cost.count * quantity) }
            for (currency, amount) in offer.currencies.sorted(by: { $0.key < $1.key }) {
                let (total, overflow) = amount.multipliedReportingOverflow(by: quantity)
                guard !overflow, amount > 0 else { throw ItemError(.badCount, "a bad offer") }
                try edit.changeCurrency(currency, by: -total)
            }
            edit.inventory.money -= price
            let d = try edit.require(offer.item)
            var placed: [ItemLocation] = []
            var left = offer.count * quantity
            while left > 0 {
                let n = Swift.min(left, d.maxStack)
                placed += try edit.add(ItemInstance(item: offer.item, count: n))
                left -= n
            }
            return ItemResult(placed: placed, item: offer.item, money: -price)
        }
        guard result.succeeded else {
            vendors.stats.refused += 1
            return result
        }
        let state = vendors
        if offer.stock > 0 {
            stock.left -= quantity
            if stock.restockAt == nil, offer.restock > 0 { stock.restockAt = state.time + offer.restock }
            state.stock[vendor, default: [:]][index] = stock
        }
        state.stats.purchases += 1
        state.stats.bought[offer.item, default: 0] += offer.count * quantity
        for cost in offer.cost { state.stats.costTaken[cost.item, default: 0] += cost.count * quantity }
        for (currency, amount) in offer.currencies { state.stats.currencyIn[currency, default: 0] += amount * quantity }
        state.stats.moneyIn += price
        return result
    }

    /// Sells `count` (nil: all) of the item at `location` (a bag slot) to `vendor` for its
    /// `sellPrice` × the vendor's `sellRate` each. The item goes on the player's buyback list.
    @discardableResult
    public func sellToVendor(_ vendor: Entity, at location: ItemLocation, count: Int? = nil, expect: UInt64? = nil, by player: Entity) -> ItemResult {
        if let problem = vendorProblem(vendor, for: player) { return vendorRefuse(player, "sell", problem) }
        let definition = vendorDefinition(of: vendor)!
        guard !location.isEquipment else { return vendorRefuse(player, "sell", ItemError(.cannotSell, "unequip it first")) }
        guard let owner = get(Inventory.self, for: player)?.owner else { return vendorRefuse(player, "sell", ItemError(.noInventory, "no Inventory")) }
        var sold: ItemInstance?
        var price = 0
        func withSale(_ list: [VendorBuyback]) -> (list: [VendorBuyback], discarded: [VendorBuyback]) {
            guard let sold else { return (list, []) }
            var list = list
            list.append(VendorBuyback(item: sold, price: price))
            let over = Swift.max(0, list.count - definition.buyback)
            return (Array(list.dropFirst(over)), Array(list.prefix(over)))
        }
        // With a database store the buyback list is saved in the sale's transaction.
        let persist = definition.buyback > 0 && gameplayTransactionStore != nil
        let result = run(player, "sell", also: persist ? { [unowned self] in
            GameplayTransaction(records: buybackRecord(owner, withSale(vendors.buyback[owner] ?? []).list).map { [$0] } ?? [])
        } : nil) { edit in
            guard let x = edit.inventory.item(at: location) else { throw ItemError(.noItem, "nothing at \(location)") }
            let d = try edit.require(x.item)
            guard d.sellPrice > 0 else { throw ItemError(.cannotSell, "\(d.displayName) can't be sold") }
            let taken = try edit.remove(at: location, count: count, expect: expect, retire: false)
            price = Int((Double(d.sellPrice) * Double(taken.count) * Swift.max(0, definition.sellRate)).rounded(.down))
            edit.inventory.money += price
            sold = taken
            return ItemResult(removed: taken.count, instance: taken.id, item: taken.item, money: price)
        }
        guard result.succeeded, let sold else {
            vendors.stats.refused += 1
            return result
        }
        let state = vendors
        state.stats.sales += 1
        state.stats.sold[sold.item, default: 0] += sold.count
        state.stats.moneyOut += price
        if definition.buyback > 0 {
            let (list, discarded) = withSale(state.buyback[owner] ?? [])
            for gone in discarded { state.stats.discarded[gone.item.item, default: 0] += gone.item.count }
            state.buyback[owner] = list
        } else {
            state.stats.discarded[sold.item, default: 0] += sold.count
        }
        return result
    }

    /// Buys back item `index` of `player`'s buyback list for what it sold for. `expect`: its instance id.
    @discardableResult
    public func buyBack(from vendor: Entity, index: Int, expect: UInt64? = nil, by player: Entity) -> ItemResult {
        if let problem = vendorProblem(vendor, for: player) { return vendorRefuse(player, "buyback", problem) }
        guard let owner = get(Inventory.self, for: player)?.owner else { return vendorRefuse(player, "buyback", ItemError(.noInventory, "no Inventory")) }
        let state = vendors
        let list = state.buyback[owner] ?? []
        guard list.indices.contains(index) else { return vendorRefuse(player, "buyback", ItemError(.noItem, "nothing to buy back at \(index)")) }
        let entry = list[index]
        if let expect, expect != 0, entry.item.id != expect { return vendorRefuse(player, "buyback", ItemError(.staleItem, "that item is gone")) }
        var remaining = list
        remaining.remove(at: index)
        let persist = gameplayTransactionStore != nil
        let result = run(player, "buyback", item: entry.item.item, count: entry.item.count, also: persist ? { [unowned self] in
            GameplayTransaction(records: buybackRecord(owner, remaining).map { [$0] } ?? [])
        } : nil) { edit in
            guard edit.inventory.money >= entry.price else { throw ItemError(.notEnoughMoney, "costs \(entry.price), you have \(edit.inventory.money)") }
            edit.inventory.money -= entry.price
            return ItemResult(placed: try edit.add(entry.item), instance: entry.item.id, item: entry.item.item, money: -entry.price)
        }
        guard result.succeeded else {
            state.stats.refused += 1
            return result
        }
        state.buyback[owner]?.remove(at: index)
        state.stats.buybacks += 1
        state.stats.boughtBack[entry.item.item, default: 0] += entry.item.count
        state.stats.moneyIn += entry.price
        return result
    }

    /// What repairing everything `player` has would cost at `vendor` (nil: it doesn't repair).
    public func repairCost(of player: Entity, at vendor: Entity) -> Int? {
        guard let definition = vendorDefinition(of: vendor), definition.repairs, let inventory = get(Inventory.self, for: player) else { return nil }
        return Self.repairCost(inventory, rate: definition.repairCost) { [unowned self] in items.definition($0, table: inventory.table) }
    }

    static func repairCost(_ inventory: Inventory, rate: Double, definition: (String) -> ItemDefinition?) -> Int {
        var missing = 0
        for (_, item) in inventory.allItems {
            guard let d = definition(item.item), d.durability > 0 else { continue }
            missing += Swift.max(0, d.durability - item.durability)
        }
        return Int((Double(missing) * Swift.max(0, rate)).rounded(.up))
    }

    /// Repairs everything `player` has (equipped and in bags) for money, or nothing if it can't pay.
    @discardableResult
    public func repairAtVendor(_ vendor: Entity, by player: Entity) -> ItemResult {
        if let problem = vendorProblem(vendor, for: player) { return vendorRefuse(player, "repair", problem) }
        let definition = vendorDefinition(of: vendor)!
        guard definition.repairs else { return vendorRefuse(player, "repair", ItemError(.noVendor, "this vendor doesn't repair")) }
        var paid = 0
        let result = run(player, "repair") { edit in
            let cost = Self.repairCost(edit.inventory, rate: definition.repairCost, definition: edit.definition)
            guard cost > 0 else { throw ItemError(.noItem, "nothing needs repair") }
            guard edit.inventory.money >= cost else { throw ItemError(.notEnoughMoney, "repairs cost \(cost), you have \(edit.inventory.money)") }
            edit.inventory.money -= cost
            for (location, item) in edit.inventory.allItems {
                guard let d = edit.definition(item.item), d.durability > 0, item.durability < d.durability else { continue }
                var repaired = item
                repaired.durability = d.durability
                edit.set(repaired, at: location)
            }
            paid = cost
            return ItemResult(money: -cost)
        }
        guard result.succeeded else {
            vendors.stats.refused += 1
            return result
        }
        vendors.stats.repairs += 1
        vendors.stats.moneyIn += paid
        return result
    }

    /// Advances vendor time (restock timers). The "loot" system runs it.
    public func updateVendors(dt: Float? = nil) {
        vendors.time += Double(Swift.max(dt ?? time.delta, 0))
    }
}

extension InventoryEdit {
    /// Takes `count` of `item` from the bags (smallest stacks first; equipment isn't touched),
    /// or throws `notEnoughMoney` when there aren't that many.
    mutating func removeItems(_ item: String, count: Int) throws {
        guard count > 0 else { return }
        let stacks = inventory.bagItems.filter { $0.item.item == item }.sorted { $0.item.count < $1.item.count }
        guard stacks.reduce(0, { $0 + $1.item.count }) >= count else {
            throw ItemError(.notEnoughMoney, "needs \(count) \(definition(item)?.displayName ?? item)")
        }
        var left = count
        for (location, stack) in stacks where left > 0 {
            let n = Swift.min(left, stack.count)
            _ = try remove(at: location, count: n, retire: true)
            left -= n
        }
    }
}
