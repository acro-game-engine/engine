// Dedicated servers run on macOS and Linux (POSIX sockets).
#if canImport(Darwin) || canImport(Glibc)
import Foundation
import EngineCore
import EngineScene
import EngineGameplay
import EngineViewport
import EngineKit
import EngineGameUI

// Where a dedicated server's gameplay state persists (docs/Server.md "Database"): the inventory,
// quest and character stores, picked by flags. `--database postgres://…` (or ACRO_DATABASE_URL)
// opens a PostgreSQL store through EngineDB, a separate module only server executables link
// (GameRunner, exported servers): it registers itself in `GameplayStores.databaseOpener`
// (`EngineDB.install()`), so Engine itself never links the database client. Without a database a
// `--save-slot` keeps them in save game slots beside the world's; with neither they live in memory.

/// The gameplay stores' state for `/healthz` and logs.
public struct GameplayStoreHealth: Codable, Equatable, Sendable {
    /// "postgres", "savegame", "memory".
    public var backend: String
    /// "ok", or "down" when the last database operation failed (requests that need it are refused).
    public var status: String
    /// The applied schema version (database).
    public var schemaVersion: Int?
    /// Transactions committed and failed since start.
    public var commits: Int?
    public var failures: Int?
    /// Mean commit time over the last commits, in milliseconds.
    public var commitMsMean: Double?
    public var lastError: String?

    public init(backend: String, status: String = "ok", schemaVersion: Int? = nil, commits: Int? = nil, failures: Int? = nil,
                commitMsMean: Double? = nil, lastError: String? = nil) {
        self.backend = backend
        self.status = status
        self.schemaVersion = schemaVersion
        self.commits = commits
        self.failures = failures
        self.commitMsMean = commitMsMean
        self.lastError = lastError
    }
}

/// A server's gameplay stores (`DedicatedServer.stores`).
@MainActor
public final class GameplayStores {
    public let backend: String
    public let inventory: any InventoryStore
    public let quests: any QuestStore
    public let characters: (any CharacterStore)?
    public let records: (any GameRecordStore)?
    /// Social records: mail, guild banks, guilds, friends, channels (ACRO_NEEDS 18).
    public let social: (any SocialStore)?
    /// The stores' health (a database checks its connection at most every few seconds).
    public let health: () -> GameplayStoreHealth
    /// Closes connections (after the shutdown flush).
    public let close: () -> Void

    public init(backend: String, inventory: any InventoryStore, quests: any QuestStore, characters: (any CharacterStore)?, records: (any GameRecordStore)?,
                social: (any SocialStore)? = nil, health: (() -> GameplayStoreHealth)? = nil, close: @escaping () -> Void = {}) {
        self.backend = backend
        self.inventory = inventory
        self.quests = quests
        self.characters = characters
        self.records = records
        self.social = social
        self.health = health ?? { GameplayStoreHealth(backend: backend) }
        self.close = close
    }

    /// Makes `world`'s items, quests and characters use these stores.
    public func install(in world: World) {
        world.items.store = inventory
        world.quests.store = quests
        world.characters.store = characters
        world.characters.records = records
        if let social { world.social.store = social }
    }

    // MARK: Picking

    /// The environment variable with the database URL (when `--database` isn't given).
    public static let databaseURLEnvironmentVariable = "ACRO_DATABASE_URL"

    /// Opens the database store for a URL (`postgres://user:password@host:5432/db`). EngineDB sets
    /// it (`EngineDB.install()`); nil in executables built without EngineDB.
    public static var databaseOpener: (@MainActor (_ url: String, _ log: ServerLog) throws -> GameplayStores)?
    /// Runs `<server> db <command>` (migrate, status). EngineDB sets it.
    public static var databaseCommand: (@MainActor (_ arguments: [String], _ environment: [String: String]) -> Int32)?

    /// The database URL `options` ask for: `--database`, else ACRO_DATABASE_URL.
    public static func databaseURL(options: DedicatedServerOptions, environment: [String: String] = ProcessInfo.processInfo.environment) -> String? {
        if let url = options.databaseURL, !url.isEmpty { return url }
        if let url = environment[databaseURLEnvironmentVariable], !url.isEmpty { return url }
        return nil
    }

    /// The stores `options` ask for: the database, else save game slots named after `--save-slot`
    /// ("<slot>.inventories", "<slot>.quests", "<slot>.characters"), else nil (memory only).
    public static func make(options: DedicatedServerOptions, saves: SaveGames, log: ServerLog,
                            environment: [String: String] = ProcessInfo.processInfo.environment) throws -> GameplayStores? {
        if let url = databaseURL(options: options, environment: environment) {
            guard let opener = databaseOpener else {
                throw ServerError("--database / \(databaseURLEnvironmentVariable) needs a server built with EngineDB (GameRunner, an exported server)")
            }
            return try opener(url, log)
        }
        guard let slot = options.saveSlot else { return nil }
        let characters = try SaveGameCharacterStore(saves: saves, slot: "\(slot).characters")
        return GameplayStores(backend: "savegame", inventory: try SaveGameInventoryStore(saves: saves, slot: "\(slot).inventories"),
                              quests: try SaveGameQuestStore(saves: saves, slot: "\(slot).quests"), characters: characters, records: characters,
                              social: try SaveGameSocialStore(saves: saves, slot: "\(slot).social"))
    }

    /// Every store in memory (`MemoryGameStore`: one transaction across them; nothing survives the process).
    public static func memory() -> GameplayStores {
        let store = MemoryGameStore()
        return GameplayStores(backend: "memory", inventory: store, quests: store, characters: store, records: store, social: store)
    }

    /// Hides the password in a database URL (for logs).
    public static func redacted(_ url: String) -> String {
        guard let at = url.range(of: "@"), let scheme = url.range(of: "://"), scheme.upperBound < at.lowerBound else { return url }
        let credentials = url[scheme.upperBound..<at.lowerBound]
        guard let colon = credentials.firstIndex(of: ":") else { return url }
        return String(url[..<colon]) + ":***" + String(url[at.lowerBound...])
    }
}
#endif
