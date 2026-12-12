#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGameplay
import EngineScene

// Achievements defined in a Data Table (Roadmap 7C): `Data/achievements.table` by default
// (`ProjectRuntimeSettings.achievements.table`). One row per achievement, the row id is the
// achievement's id; every column is optional:
//
// | column | type | |
// |---|---|---|
// | name, description | text | shown when there is no localization key |
// | nameKey, descriptionKey | text | `Localization` keys (`.strings` tables) |
// | icon, lockedIcon | asset | project images |
// | hidden | bool | hidden until unlocked |
// | stat | text | the stat that unlocks it ("" = manual: `Achievements.unlock`) |
// | threshold | number | the stat value that unlocks it |
// | statType | enum int, float | Steam's stat type |
// | steamName | text | the Steam API name ("" = the id) |
// | order | number | list order |
//
// `achievements.new` (editor) writes `AchievementTable.starter`; `AchievementTable.validate`
// adds the checks a plain table can't make (a stat without a threshold, duplicate Steam names).

/// Reads and checks achievement tables.
public enum AchievementTable {
    /// The table path projects use unless `runtime.achievements.table` says otherwise.
    public static let defaultPath = "Data/achievements.table"

    /// The columns an achievement table has.
    public static var columns: [DataTableColumn] {
        [
            DataTableColumn(name: "name", type: .text),
            DataTableColumn(name: "description", type: .text),
            DataTableColumn(name: "nameKey", type: .text),
            DataTableColumn(name: "descriptionKey", type: .text),
            DataTableColumn(name: "icon", type: .asset),
            DataTableColumn(name: "lockedIcon", type: .asset),
            DataTableColumn(name: "hidden", type: .bool, defaultValue: .bool(false)),
            DataTableColumn(name: "stat", type: .text),
            DataTableColumn(name: "threshold", type: .number, defaultValue: .int(0), min: 0),
            DataTableColumn(name: "statType", type: .choice, options: AchievementStatType.allCases.map(\.rawValue)),
            DataTableColumn(name: "steamName", type: .text),
            DataTableColumn(name: "order", type: .number, defaultValue: .int(0)),
        ]
    }

    /// A new achievements table: the columns and three examples (a manual one, a stat one and a hidden one).
    public static var starter: DataTable {
        func row(_ id: String, _ values: [String: JSONValue]) -> DataTableRow { DataTableRow(id: id, values: values) }
        return DataTable(columns: columns, rows: [
            row("firstSteps", ["name": .string("First Steps"), "description": .string("Start a new game."), "order": .int(1)]),
            row("collector", ["name": .string("Collector"), "description": .string("Pick up 100 coins."), "stat": .string("coins"),
                              "threshold": .int(100), "statType": .string("int"), "order": .int(2)]),
            row("secretRoom", ["name": .string("Off the Map"), "description": .string("Find the hidden room."),
                               "hidden": .bool(true), "order": .int(3)]),
        ])
    }

    /// The table's achievements, in table order (rows without an id are skipped).
    public static func definitions(_ table: DataTableReader) -> [AchievementDefinition] {
        table.rows.compactMap { row in
            guard !row.id.isEmpty else { return nil }
            return AchievementDefinition(
                id: row.id, name: row.string("name") ?? "", description: row.string("description") ?? "",
                nameKey: row.string("nameKey") ?? "", descriptionKey: row.string("descriptionKey") ?? "",
                icon: row.assetPath("icon") ?? "", lockedIcon: row.assetPath("lockedIcon") ?? "", hidden: row.bool("hidden") ?? false,
                stat: (row.string("stat") ?? "").trimmingCharacters(in: .whitespaces), threshold: row.number("threshold") ?? 0,
                statType: row.choice("statType").flatMap(AchievementStatType.init(rawValue:)) ?? .int,
                platformID: row.string("steamName") ?? "", order: row.int("order") ?? 0)
        }
    }

    public static func definitions(_ table: DataTable) -> [AchievementDefinition] {
        definitions(DataTableReader(table))
    }

    /// Problems a Data Table's own checks miss: a stat with no threshold above 0, a threshold
    /// without a stat, a Steam name used twice, missing names, and localization keys no
    /// `.strings` table has (when `localization` is given).
    public static func validate(_ table: DataTable, localization: Localization? = nil) -> [DataTableIssue] {
        var issues: [DataTableIssue] = []
        var platformNames: [String: String] = [:]
        for definition in definitions(table) {
            let id = definition.id
            if !definition.stat.isEmpty, definition.threshold <= 0 {
                issues.append(DataTableIssue(row: id, column: "threshold", "stat '\(definition.stat)' needs a threshold above 0"))
            }
            if definition.stat.isEmpty, definition.threshold > 0 {
                issues.append(DataTableIssue(row: id, column: "stat", "a threshold without a stat never unlocks; name the stat or clear the threshold"))
            }
            if let other = platformNames[definition.platformName] {
                issues.append(DataTableIssue(row: id, column: "steamName", "Steam name '\(definition.platformName)' is also '\(other)''s"))
            } else {
                platformNames[definition.platformName] = id
            }
            if definition.name.isEmpty, definition.nameKey.isEmpty {
                issues.append(DataTableIssue(row: id, column: "name", "no name or nameKey: players see the id"))
            }
            if let localization {
                for (column, key) in [("nameKey", definition.nameKey), ("descriptionKey", definition.descriptionKey)]
                where !key.isEmpty && !localization.contains(key) {
                    issues.append(DataTableIssue(row: id, column: column, "no localized string '\(key)'"))
                }
            }
            if definition.platformName.contains(where: { !($0.isLetter || $0.isNumber || $0 == "_") }) {
                issues.append(DataTableIssue(row: id, column: "steamName", "Steam API names take letters, digits and _ only"))
            }
        }
        return issues
    }
}

extension AssetDatabase {
    /// The achievements defined in the table at `path` (default `Data/achievements.table`).
    public func achievementDefinitions(path: String = AchievementTable.defaultPath) throws -> [AchievementDefinition] {
        guard let reader = dataTable(path: path) else { throw AchievementError("no achievements table '\(path)'") }
        return AchievementTable.definitions(reader)
    }
}

// MARK: Project settings

/// `Project.json`'s `runtime.achievements`: where the achievements are defined and how their
/// unlocks are shown. Every key is optional.
///
/// ```json
/// "achievements": {"table": "Data/achievements.table", "toastLayout": "UI/achievement.ui", "toastSeconds": 4}
/// ```
public struct AchievementSettings: Equatable, Sendable, Codable {
    /// The Data Table (default `Data/achievements.table`; a project without it has no achievements).
    public var table: String?
    /// The toast shown on unlock: a `.ui` layout ("" or nil: the `achievementToast` preset).
    public var toastLayout: String?
    /// Whether unlocks show a toast (default true). Turn it off when the store front shows its
    /// own (Steam's overlay does).
    public var toasts: Bool?
    /// How long a toast stays (default 4 seconds).
    public var toastSeconds: Double?

    public init(table: String? = nil, toastLayout: String? = nil, toasts: Bool? = nil, toastSeconds: Double? = nil) {
        self.table = table
        self.toastLayout = toastLayout
        self.toasts = toasts
        self.toastSeconds = toastSeconds
    }

    public var isEmpty: Bool { self == AchievementSettings() }
    public var tablePath: String { (table ?? "").isEmpty ? AchievementTable.defaultPath : table! }
}

/// `Project.json`'s `runtime.steam`: Steam integration in exported games and GameRunner
/// (EngineSteam). Off unless `enabled`. Never commit a real app ID to a public repository you
/// don't own; Valve's documentation uses placeholders, and so do the engine's tests.
///
/// ```json
/// "steam": {"enabled": true, "appID": 0, "cloudSaves": true, "richPresence": true, "pauseOnOverlay": true}
/// ```
public struct SteamRuntimeSettings: Equatable, Sendable, Codable {
    public var enabled: Bool?
    /// The game's Steam app ID (development runs without steam_appid.txt set `SteamAppId` from it).
    public var appID: UInt32?
    /// Mirror `SaveGames` to Steam Cloud (Remote Storage) and sync at startup (default true).
    public var cloudSaves: Bool?
    /// Set rich presence from the scene name (`steam_display` = `#Status_<scene>`; default true).
    public var richPresence: Bool?
    /// Open the pause menu when the Steam overlay opens (default true; Steam Deck Verified expects the game to pause).
    public var pauseOnOverlay: Bool?
    /// Relaunch through Steam when started outside it (`SteamAPI_RestartAppIfNecessary`; default false, true for release).
    public var restartThroughSteam: Bool?
    /// Start Steam Input (default true). Controllers then reach the game as XInput gamepads, with
    /// the player's Steam layouts applied.
    public var steamInput: Bool?

    public init(enabled: Bool? = nil, appID: UInt32? = nil, cloudSaves: Bool? = nil, richPresence: Bool? = nil,
                pauseOnOverlay: Bool? = nil, restartThroughSteam: Bool? = nil, steamInput: Bool? = nil) {
        self.enabled = enabled
        self.appID = appID
        self.cloudSaves = cloudSaves
        self.richPresence = richPresence
        self.pauseOnOverlay = pauseOnOverlay
        self.restartThroughSteam = restartThroughSteam
        self.steamInput = steamInput
    }

    public var isEnabled: Bool { enabled ?? false }
    public var isEmpty: Bool { self == SteamRuntimeSettings() }
}

/// `Project.json`'s `build.steam`: the depots `game.build {steam: true}` and `steam.depots` lay
/// out for `steamcmd` (Roadmap 7C). IDs here are placeholders until the project has real ones
/// from the Steamworks partner site; nothing is uploaded by the engine.
///
/// ```json
/// "steam": {"appID": 1000, "depots": {"windows": 1001, "macos": 1002, "linux": 1003},
///           "description": "Nightly", "branch": "beta", "output": "Build/steam"}
/// ```
public struct SteamBuildSettings: Equatable, Sendable, Codable {
    public var appID: UInt32?
    /// The depot ID of each platform's build ("windows", "macos", "linux").
    public var depots: [String: UInt32]?
    /// The build's description on the partner site.
    public var description: String?
    /// The branch to set the build live on ("" or nil: none; Steam never sets `default` live from a script).
    public var branch: String?
    /// Where the depot layout goes, relative to the project folder (default `Build/steam`).
    public var output: String?

    public init(appID: UInt32? = nil, depots: [String: UInt32]? = nil, description: String? = nil, branch: String? = nil,
                output: String? = nil) {
        self.appID = appID
        self.depots = depots
        self.description = description
        self.branch = branch
        self.output = output
    }
}
