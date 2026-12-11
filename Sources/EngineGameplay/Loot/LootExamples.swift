#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Ready-made `.loot` tables and `.vendor` files (`loot.examples`, `vendor.examples`), written
/// against the starter item table (`item.newTable`: copperSword, greatAxe, buckler, leatherCap,
/// apprenticeRobe, signetRing, smallBag, travelersPack, healingPotion, linenCloth, wolfPelt).
public enum LootExamples {
    public struct Example: Codable, Equatable, Sendable {
        public var name: String
        public var description: String
        public var table: LootTable
    }

    public struct VendorExample: Codable, Equatable, Sendable {
        public var name: String
        public var description: String
        public var vendor: VendorDefinition
    }

    public static let all: [Example] = [
        Example(name: "Wolf", description: "A common beast: pelts most of the time, a little money, a rare potion.",
                table: LootTable(name: "Wolf", itemTable: "Data/Items.table", entries: [
                    .item("wolfPelt", chance: 70, count: LootRange(1, 2)),
                    .item("healingPotion", chance: 5),
                ], money: LootRange(2, 8), moneyChance: 60)),
        Example(name: "Common Drops", description: "One of N by weight, with a weighted 'nothing': cloth, potions or a bag. Other tables refer to it.",
                table: LootTable(name: "Common Drops", itemTable: "Data/Items.table", pick: 1, entries: [
                    .item("linenCloth", count: LootRange(1, 3), weight: 6),
                    .item("healingPotion", weight: 2),
                    .item("smallBag", weight: 1),
                    LootEntry(weight: 3),
                ])),
        Example(name: "Ogre Boss", description: "Two rolls of shared loot (one epic-ish weapon from a group of three), a reference to Common Drops, a quest item per player, and money.",
                table: LootTable(name: "Ogre Boss", itemTable: "Data/Items.table", entries: [
                    .group(pick: 1, [.item("greatAxe", weight: 2), .item("signetRing", weight: 1), .item("buckler", weight: 2)]),
                    LootEntry(table: "Loot/Common Drops.loot", count: LootRange(2)),
                    LootEntry(item: "wolfPelt", count: LootRange(1, 2), quest: "ogreTusks"),
                    .item("travelersPack", chance: 15),
                ], money: LootRange(150, 300))),
        Example(name: "Class Loot", description: "Conditions on the looter: class-restricted drops, a level range, a stat formula and a game flag.",
                table: LootTable(name: "Class Loot", itemTable: "Data/Items.table", entries: [
                    LootEntry(item: "greatAxe", chance: 20, classes: ["warrior", "paladin"]),
                    LootEntry(item: "apprenticeRobe", chance: 20, classes: ["mage", "priest"]),
                    LootEntry(item: "leatherCap", chance: 30, level: LootRange(1, 10)),
                    LootEntry(item: "signetRing", chance: 10, requires: "strength >= 20"),
                    LootEntry(item: "healingPotion", flag: "alchemist"),
                ])),
    ]

    public static func named(_ name: String) -> Example? { all.first { $0.name.lowercased() == name.lowercased() } }

    public static let vendors: [VendorExample] = [
        VendorExample(name: "General Goods", description: "Potions and bags for money, a limited bag that restocks every 10 minutes, buyback of the last 12 sold items.",
                      vendor: VendorDefinition(name: "General Goods", greeting: "Need supplies?", itemTable: "Data/Items.table", items: [
                          VendorItem(item: "healingPotion", price: 25, count: 5),
                          VendorItem(item: "linenCloth", price: 4),
                          VendorItem(item: "smallBag", price: 40),
                          VendorItem(item: "travelersPack", price: 400, stock: 2, restock: 600),
                      ])),
        VendorExample(name: "Blacksmith", description: "Weapons and armor, repairs at 1 money per durability point, a ring that costs wolf pelts as well as money.",
                      vendor: VendorDefinition(name: "Blacksmith", itemTable: "Data/Items.table", items: [
                          VendorItem(item: "copperSword", price: 120),
                          VendorItem(item: "buckler", price: 90),
                          VendorItem(item: "leatherCap", price: 60),
                          VendorItem(item: "signetRing", price: 200, cost: [ItemGrant("wolfPelt", count: 10)], stock: 1, restock: 3600),
                      ], repairs: true, repairCost: 1)),
    ]

    public static func vendorNamed(_ name: String) -> VendorExample? { vendors.first { $0.name.lowercased() == name.lowercased() } }
}
