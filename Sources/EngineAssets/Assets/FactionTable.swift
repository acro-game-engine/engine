#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Faction tables: the factions and reactions of `FactionTable` (EngineScene/Gameplay/Targeting/
// Factions.swift) as a data table, edited in the Data Table tab and with the `table.*` tools like
// any other. A table is a faction table when it has a `reaction` column (text or choice) and no
// `base` column (that would make it a stat table). Each row is a faction named by its id (the
// `Health.team` of its units):
//
// | id       | reaction | friendly | hostile | neutral | display     |
// |----------|----------|----------|---------|---------|-------------|
// | players  | neutral  | guards   | wolves  |         | Adventurers |
// | wolves   | hostile  |          |         |         | Wolves      |
//
// `reaction` is the faction's default toward others (hostile, neutral or friendly; empty:
// hostile), `friendly` / `hostile` / `neutral` list the factions it treats differently (separated
// by commas or spaces), `display` is the name players see. Every column but `reaction` is
// optional. Problems (an unknown reaction, an override naming a faction that doesn't exist, two
// factions that disagree about each other) are warnings at import, in the tab and in tool results.
// A project's faction table is the one named `factions.table`, else the first faction table by path.

extension DataTable {
    /// Whether this is a faction table: a text or choice column `reaction` and no `base` column.
    public var isFactionTable: Bool {
        guard let c = column("reaction"), c.type == .text || c.type == .choice else { return false }
        return column("base") == nil
    }

    /// The factions its rows make (see the notes above).
    public var factionDefinitions: [FactionDefinition] {
        func text(_ row: DataTableRow, _ name: String) -> String {
            guard let c = column(name), c.type == .text || c.type == .choice else { return "" }
            return DataTableValues.string(value(of: row, c)) ?? ""
        }
        func list(_ row: DataTableRow, _ name: String) -> [String] {
            text(row, name).split(whereSeparator: { $0 == "," || $0 == " " || $0 == ";" }).map(String.init)
        }
        return rows.map { row in
            FactionDefinition(id: row.id, display: text(row, "display"),
                              reaction: FactionReaction(rawValue: text(row, "reaction").lowercased()) ?? .hostile,
                              friendly: list(row, "friendly"), hostile: list(row, "hostile"), neutral: list(row, "neutral"))
        }
    }

    /// The table as a `FactionTable`.
    public var factionTable: FactionTable { FactionTable(factionDefinitions) }

    /// Problems only a faction table has: unknown reactions, overrides naming factions that don't
    /// exist or listing one twice, factions that disagree about each other.
    public func factionTableIssues() -> [DataTableIssue] {
        var issues: [DataTableIssue] = []
        if let c = column("reaction") {
            for row in rows {
                let v = DataTableValues.string(value(of: row, c)) ?? ""
                if !v.isEmpty, FactionReaction(rawValue: v.lowercased()) == nil {
                    issues.append(DataTableIssue(row: row.id, column: c.name, "reaction is hostile, neutral or friendly, not '\(v)'"))
                }
            }
        }
        issues += factionTable.warnings.map { DataTableIssue($0) }
        return issues
    }

    /// A starter faction table: players, guards, wolves, bandits and merchants, to copy and
    /// change (`factions.newTable`).
    public static var starterFactionTable: DataTable {
        let columns = [
            DataTableColumn(name: "reaction", type: .choice, options: FactionReaction.allCases.map(\.rawValue)),
            DataTableColumn(name: "friendly", type: .text),
            DataTableColumn(name: "hostile", type: .text),
            DataTableColumn(name: "neutral", type: .text),
            DataTableColumn(name: "display", type: .text),
        ]
        func row(_ id: String, _ reaction: FactionReaction, friendly: String = "", hostile: String = "", neutral: String = "",
                 _ display: String) -> DataTableRow {
            var values: [String: JSONValue] = ["reaction": .string(reaction.rawValue), "display": .string(display)]
            if !friendly.isEmpty { values["friendly"] = .string(friendly) }
            if !hostile.isEmpty { values["hostile"] = .string(hostile) }
            if !neutral.isEmpty { values["neutral"] = .string(neutral) }
            return DataTableRow(id: id, values: values)
        }
        return DataTable(columns: columns, rows: [
            row("players", .neutral, friendly: "guards, merchants", hostile: "wolves, bandits", "Adventurers"),
            row("guards", .neutral, friendly: "players, merchants", hostile: "wolves, bandits", "City Guard"),
            row("merchants", .friendly, hostile: "wolves, bandits", "Traders' Guild"),
            row("wolves", .hostile, "Wolves"),
            row("bandits", .hostile, "Bandits"),
        ])
    }
}

extension AssetDatabase {
    /// The project's faction table: `factions.table` anywhere, else the first faction table by
    /// path (nil without one). Follows hot reload like `dataTable(path:)`.
    public func projectFactionTable() -> (path: String, table: DataTable)? {
        let tables = allRecords.filter { $0.importer == DataTableImporter().name }
        let ordered = tables.filter { $0.fileName == "factions.table" } + tables.filter { $0.fileName != "factions.table" }
        for record in ordered {
            if let reader = dataTable(record.id), reader.table.isFactionTable { return (record.path, reader.table) }
        }
        return nil
    }
}

extension World {
    /// Makes this world's reactions come from the project's faction table (or the table at
    /// `path`): re-read when it is reimported, so edits apply while playing.
    public func useFactions(from assets: @escaping () -> AssetDatabase?, path: String? = nil) {
        final class Cache {
            var reader: DataTableReader?
            var table: FactionTable?
            var recordCount = -1
            var path: String?
        }
        let cache = Cache()
        targeting.factionLoader = {
            guard let assets = assets() else { return nil }
            if let path {
                guard let reader = assets.dataTable(path: path), reader.table.isFactionTable else { return nil }
                if reader !== cache.reader { cache.reader = reader; cache.table = reader.table.factionTable }
                return cache.table
            }
            // Look again when the project's assets change, else reuse the table while its reader holds.
            let count = assets.allRecords.count
            if count == cache.recordCount, let found = cache.path {
                if let reader = assets.dataTable(path: found), reader === cache.reader { return cache.table }
            } else if count == cache.recordCount, cache.path == nil {
                return nil
            }
            cache.recordCount = count
            guard let found = assets.projectFactionTable() else {
                cache.path = nil
                cache.reader = nil
                cache.table = nil
                return nil
            }
            cache.path = found.path
            cache.reader = assets.dataTable(path: found.path)
            cache.table = found.table.factionTable
            return cache.table
        }
    }
}
