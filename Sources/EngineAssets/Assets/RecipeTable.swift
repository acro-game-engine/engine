#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Recipe tables: crafting recipes (EngineGameplay/Items/Crafting.swift) as a data table, edited in
// the Data Table tab and with the `table.*` tools like any other. A table is a recipe table when
// it has the columns `inputs` and `outputs`; each row is a recipe named by its id:
//
// | id          | name         | category | inputs                        | outputs     | time | station | money | currencies  | level | requires       |
// |-------------|--------------|----------|-------------------------------|-------------|------|---------|-------|-------------|-------|----------------|
// | smeltCopper | Smelt Copper | Smelting | copperOre x2                  | copperBar   | 2    | forge   |       |             |       |                |
// | copperSword | Copper Sword | Weapons  | copperBar x3, leatherStrip x2 | copperSword | 5    | anvil   | 10    |             |       | smithing >= 10 |
// | signetRing  | Signet       | Jewelry  | copperBar x2                  | signetRing  | 8    | anvil   |       | valeTokens 5 | 10    |                |
//
// Every column but `inputs` and `outputs` is optional. Item lists are text (`copperBar x3,
// leatherStrip`), currencies too (`honor 10`). Problems are warnings at import, in the tab's
// problem list and in `table.*` / `crafting.*` results: lists that don't parse, recipes that make
// or cost nothing, negative times and costs, requirements that don't parse, and (given an item
// table: `crafting.get`) unknown items.

extension DataTable {
    /// Whether this is a recipe table: it has the columns `inputs` and `outputs`.
    public var isRecipeTable: Bool { column("inputs") != nil && column("outputs") != nil }

    private func recipeText(_ row: DataTableRow, _ name: String) -> String {
        guard let c = column(name), row.values[name] != nil || c.defaultValue != nil else { return "" }
        let v = value(of: row, c)
        return DataTableValues.string(v) ?? DataTableValues.number(v).map { DataTableValues.format($0) } ?? ""
    }

    private func recipeNumber(_ row: DataTableRow, _ name: String) -> Double {
        guard let c = column(name), c.type == .number else { return 0 }
        if row.values[name] == nil, c.defaultValue == nil { return 0 }
        return DataTableValues.number(value(of: row, c)) ?? 0
    }

    /// The recipes its rows make.
    public var recipes: [CraftingRecipe] {
        rows.map { row in
            CraftingRecipe(id: row.id, name: recipeText(row, "name"), description: recipeText(row, "description"), icon: recipeText(row, "icon"),
                           category: recipeText(row, "category"), inputs: CraftingRecipe.parseItems(recipeText(row, "inputs")).items,
                           outputs: CraftingRecipe.parseItems(recipeText(row, "outputs")).items, time: recipeNumber(row, "time"),
                           station: recipeText(row, "station"), money: Int(recipeNumber(row, "money")),
                           currencies: CraftingRecipe.parseCurrencies(recipeText(row, "currencies")).currencies,
                           level: Int(recipeNumber(row, "level")), requires: recipeText(row, "requires"))
        }
    }

    /// The table as a `RecipeCatalog` (with its recipe problems).
    public var recipeCatalog: RecipeCatalog { RecipeCatalog(recipes, problems: recipeTableIssues().map(\.description)) }

    /// Problems only a recipe table has; `knownItem` checks item ids (an item table).
    public func recipeTableIssues(knownItem: ((String) -> Bool)? = nil) -> [DataTableIssue] {
        var issues: [DataTableIssue] = []
        for (row, recipe) in zip(rows, recipes) {
            for name in ["inputs", "outputs"] {
                for problem in CraftingRecipe.parseItems(recipeText(row, name)).problems { issues.append(DataTableIssue(row: row.id, column: name, problem)) }
            }
            for problem in CraftingRecipe.parseCurrencies(recipeText(row, "currencies")).problems {
                issues.append(DataTableIssue(row: row.id, column: "currencies", problem))
            }
            for problem in recipe.problems(known: knownItem) { issues.append(DataTableIssue(row: row.id, column: nil, problem)) }
        }
        return issues
    }

    /// A starter recipe table for the starter item table (`crafting.newTable`): smelting at a
    /// forge, a sword and a pouch at an anvil, a potion anywhere, one paid in a currency.
    public static var starterRecipeTable: DataTable {
        let columns = [
            DataTableColumn(name: "name", type: .text),
            DataTableColumn(name: "description", type: .text),
            DataTableColumn(name: "icon", type: .asset),
            DataTableColumn(name: "category", type: .text),
            DataTableColumn(name: "inputs", type: .text),
            DataTableColumn(name: "outputs", type: .text),
            DataTableColumn(name: "time", type: .number, min: 0),
            DataTableColumn(name: "station", type: .text),
            DataTableColumn(name: "money", type: .number, min: 0),
            DataTableColumn(name: "currencies", type: .text),
            DataTableColumn(name: "level", type: .number, min: 0),
            DataTableColumn(name: "requires", type: .text),
        ]
        func row(_ id: String, _ values: [String: Any]) -> DataTableRow {
            DataTableRow(id: id, values: values.compactMapValues { value -> JSONValue? in
                switch value {
                case let v as String: .string(v)
                case let v as Int: .int(Int64(v))
                case let v as Double: .double(v)
                default: nil
                }
            })
        }
        return DataTable(columns: columns, rows: [
            row("smeltCopper", ["name": "Smelt Copper", "category": "Smelting", "inputs": "copperOre x2", "outputs": "copperBar", "time": 2,
                                "station": "forge"]),
            row("copperSword", ["name": "Copper Sword", "category": "Weapons", "inputs": "copperBar x3, leatherStrip x2", "outputs": "copperSword",
                                "time": 5, "station": "anvil", "money": 10, "description": "Needs an anvil and a little coin for the grip."]),
            row("smallBag", ["name": "Small Pouch", "category": "Bags", "inputs": "linenCloth x6, leatherStrip", "outputs": "smallBag", "time": 3]),
            row("healingPotion", ["name": "Minor Healing Potion", "category": "Alchemy", "inputs": "peacebloom x2, emptyVial", "outputs": "healingPotion",
                                  "time": 1.5]),
            row("signetRing", ["name": "Signet of the Vale", "category": "Jewelry", "inputs": "copperBar x2", "outputs": "signetRing", "time": 8,
                               "station": "anvil", "currencies": "valeTokens 5", "level": 10]),
        ])
    }
}

extension AssetDatabase {
    /// The recipe catalog of the recipe table at `path` (nil when it isn't a readable `.table`).
    public func recipeCatalog(path: String) -> RecipeCatalog? { dataTable(path: path).map { $0.table.recipeCatalog } }

    /// Problems with a recipe table, its items checked against the item table at `itemTable` when given.
    public func recipeTableIssues(_ table: DataTable, itemTable: String = "") -> [DataTableIssue] {
        let catalog = itemTable.isEmpty ? nil : itemCatalog(path: itemTable)
        return table.recipeTableIssues(knownItem: catalog.map { c in { c[$0] != nil } })
    }
}
