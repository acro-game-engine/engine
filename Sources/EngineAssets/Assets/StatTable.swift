#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Stat tables: the stat definitions of `Attributes` (EngineScene/Gameplay/Attributes.swift) as a
// data table, edited in the Data Table tab and with the `table.*` tools like any other. A table
// is a stat table when it has a number column `base` and a text column `formula`; each row is
// a stat named by its id:
//
// | id          | base | min | max | category | display          | formula               | visibility |
// |-------------|------|-----|-----|----------|------------------|-----------------------|------------|
// | strength    | 10   | 0   |     | primary  | Strength         |                       | owner      |
// | attackPower | 0    |     |     | offense  | Attack Power     | strength * 2 + agility| owner      |
// | maxHealth   | 50   |     |     | defense  | Health           | base + stamina * 10   | everyone   |
//
// `min` / `max` are number columns (an empty cell: no limit), `category` / `display` text or
// enum, `visibility` "owner" (default) or "everyone". Formula problems (syntax, unknown stats,
// cycles) are reported with the table's other warnings: at import, in the tab's problem list and
// in `table.*` / `attributes.*` tool results.

extension DataTable {
    /// Whether this is a stat table: it has a number column `base` and a text column `formula`.
    public var isStatTable: Bool {
        column("base")?.type == .number && column("formula")?.type == .text
    }

    /// The stat definitions its rows make (see the notes above).
    public var statDefinitions: [StatDefinition] {
        func number(_ row: DataTableRow, _ name: String) -> Float? {
            guard let c = column(name), c.type == .number, row.values[name] != nil else { return nil }
            return DataTableValues.number(value(of: row, c)).map { Float($0) }
        }
        func text(_ row: DataTableRow, _ name: String) -> String {
            guard let c = column(name), c.type == .text || c.type == .choice else { return "" }
            return DataTableValues.string(value(of: row, c)) ?? ""
        }
        return rows.map { row in
            let baseColumn = column("base")
            let base = baseColumn.flatMap { DataTableValues.number(value(of: row, $0)) }.map { Float($0) } ?? 0
            return StatDefinition(name: row.id, base: base, min: number(row, "min"), max: number(row, "max"),
                                  category: text(row, "category"), display: text(row, "display"), formula: text(row, "formula"),
                                  visibility: StatVisibility(rawValue: text(row, "visibility")) ?? .owner)
        }
    }

    /// The table as a `StatSheet`.
    public var statSheet: StatSheet { StatSheet(statDefinitions) }

    /// Problems only a stat table has: formulas that don't parse, read unknown stats or form
    /// cycles, min above max, unknown visibility.
    public func statTableIssues() -> [DataTableIssue] {
        var issues = StatSheet(statDefinitions).warnings.map { DataTableIssue($0) }
        if let c = column("visibility") {
            for row in rows {
                let v = DataTableValues.string(value(of: row, c)) ?? ""
                if !v.isEmpty, StatVisibility(rawValue: v) == nil {
                    issues.append(DataTableIssue(row: row.id, column: c.name, "visibility is 'owner' or 'everyone', not '\(v)'"))
                }
            }
        }
        return issues
    }

    /// A starter stat table: primary stats, derived offense / defense stats and resistances, to
    /// copy and change (`attributes.newTable`, the asset browser's New Stat Table).
    public static var starterStatTable: DataTable {
        let columns = [
            DataTableColumn(name: "base", type: .number, defaultValue: .int(0)),
            DataTableColumn(name: "min", type: .number),
            DataTableColumn(name: "max", type: .number),
            DataTableColumn(name: "category", type: .choice, options: ["primary", "offense", "defense", "resource", "resistance", "other"]),
            DataTableColumn(name: "display", type: .text),
            DataTableColumn(name: "formula", type: .text),
            DataTableColumn(name: "visibility", type: .choice, options: ["owner", "everyone"]),
        ]
        func row(_ id: String, _ base: Double, min: Double? = nil, max: Double? = nil, _ category: String, _ display: String,
                 formula: String = "", everyone: Bool = false) -> DataTableRow {
            var values: [String: JSONValue] = ["base": base == base.rounded() ? .int(Int64(base)) : .double(base), "category": .string(category),
                                               "display": .string(display), "visibility": .string(everyone ? "everyone" : "owner")]
            if let min { values["min"] = min == min.rounded() ? .int(Int64(min)) : .double(min) }
            if let max { values["max"] = max == max.rounded() ? .int(Int64(max)) : .double(max) }
            if !formula.isEmpty { values["formula"] = .string(formula) }
            return DataTableRow(id: id, values: values)
        }
        return DataTable(columns: columns, rows: [
            row("level", 1, min: 1, max: 60, "other", "Level", everyone: true),
            row("strength", 10, min: 0, "primary", "Strength"),
            row("agility", 10, min: 0, "primary", "Agility"),
            row("intellect", 10, min: 0, "primary", "Intellect"),
            row("stamina", 10, min: 0, "primary", "Stamina"),
            row("maxHealth", 50, min: 1, "defense", "Health", formula: "base + stamina * 10 + level * 5", everyone: true),
            row("armor", 0, min: 0, "defense", "Armor", formula: "base + agility * 2"),
            row("attackPower", 0, min: 0, "offense", "Attack Power", formula: "strength * 2 + agility"),
            row("critRating", 0, min: 0, "offense", "Critical Strike Rating"),
            row("critChance", 5, min: 0, max: 75, "offense", "Critical Strike %", formula: "base + agility / 20 + critRating / 45"),
            row("maxMana", 0, min: 0, "resource", "Mana", formula: "intellect * 15", everyone: true),
            row("manaRegen", 0, min: 0, "resource", "Mana per Second", formula: "2 + intellect / 5"),
            row("fireResistance", 0, min: 0, max: 300, "resistance", "Fire Resistance"),
            row("fireDamageTaken", 1, min: 0.25, max: 2, "resistance", "Fire Damage Taken", formula: "1 - fireResistance / 400"),
        ])
    }
}

extension AssetDatabase {
    /// The stat sheet of the stat table at `path` (nil when it isn't a readable `.table`).
    /// Follows hot reload like `dataTable(path:)`.
    public func statSheet(path: String) -> StatSheet? {
        dataTable(path: path).map { StatSheet($0.table.statDefinitions) }
    }
}

extension World {
    /// Makes this world's `Attributes` read their stat tables from `assets` (cached per table
    /// until the file is reimported, so edits apply while playing).
    public func useStatTables(from assets: @escaping () -> AssetDatabase?) {
        final class Cache {
            var sheets: [String: (reader: DataTableReader, sheet: StatSheet)] = [:]
        }
        let cache = Cache()
        attributeState.tableSheet = { path in
            guard let reader = assets()?.dataTable(path: path) else { return nil }
            if let hit = cache.sheets[path], hit.reader === reader { return hit.sheet }
            let sheet = StatSheet(reader.table.statDefinitions)
            cache.sheets[path] = (reader, sheet)
            return sheet
        }
    }
}
