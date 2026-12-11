import Foundation
import Engine
import PostgresNIO

// EngineDB: PostgreSQL persistence for dedicated servers (ACRO_NEEDS 14, docs/Server.md
// "Database"). Only server executables link it; they call `EngineDB.install()` once at start, which
// lets `DedicatedServer` open `--database postgres://…` (ACRO_DATABASE_URL) as its gameplay
// stores and answers `<server> db migrate | status`.

public enum EngineDB {
    /// Registers the database with `GameplayStores` (`databaseOpener`, `databaseCommand`).
    @MainActor
    public static func install() {
        GameplayStores.databaseOpener = { url, log in try openStores(url: url, log: log) }
        GameplayStores.databaseCommand = { arguments, environment in command(arguments, environment: environment) }
        // Multi-zone worlds (ACRO_NEEDS 16): the social bus between zone servers and the hub, over LISTEN/NOTIFY.
        ZoneServer.socialBusOpener = { url, node, log in
            let bus = try PostgresSocialBus(url: url)
            log.info("social.bus", ["kind": .string("postgres"), "node": .string(node)])
            return bus
        }
        // Live operations (ACRO_NEEDS 35): the GM audit log and item history, the GM endpoint's TLS front.
        LiveOpsStores.opener = { url in try PostgresLiveOpsStore(url: url) }
        LiveOpsTLS.frontOpener = { host, port, certificate, key, backend, log in
            try NIOLiveOpsTLSFront(host: host, port: port, certificate: certificate, key: key, backendPort: backend, log: log)
        }
    }

    /// Connects to `url`, applies pending migrations and returns the gameplay stores on it.
    @MainActor
    public static func openStores(url: String, log: ServerLog? = nil, migrate: Bool = true) throws -> GameplayStores {
        let db = GameDatabase(url: try GameDatabaseURL(url))
        let before = (try? GameDatabaseMigrations.version(db)) ?? 0
        let store = try PostgresGameStore(db: db, migrate: migrate)
        if store.schemaVersion != before {
            log?.info("database.migrated", ["from": .int(before), "to": .int(store.schemaVersion)])
        }
        log?.info("database.connected", ["url": .string("\(db.url)"), "schemaVersion": .int(store.schemaVersion)])
        return GameplayStores(backend: "postgres", inventory: store, quests: store, characters: store, records: store, social: store,
                              health: { store.health() }, close: { db.close() })
    }

    public static let usage = """
        Usage: <server> db migrate [--database <postgres://user:password@host:5432/db>]   apply pending schema migrations
               <server> db status  [--database <url>]                                     schema version, pending migrations, row counts
        The URL defaults to the ACRO_DATABASE_URL environment variable.
        """

    /// `db migrate | status`: prints JSON lines, returns the exit status.
    @MainActor
    public static func command(_ arguments: [String], environment: [String: String]) -> Int32 {
        var rest = arguments[...]
        guard let verb = rest.popFirst(), verb == "migrate" || verb == "status" else {
            FileHandle.standardError.write(Data((usage + "\n").utf8))
            return 2
        }
        var url = environment[GameplayStores.databaseURLEnvironmentVariable]
        while let flag = rest.popFirst() {
            if flag == "--database", let value = rest.popFirst() { url = value } else {
                FileHandle.standardError.write(Data("unknown option '\(flag)'\n\(usage)\n".utf8))
                return 2
            }
        }
        guard let url, !url.isEmpty else {
            FileHandle.standardError.write(Data("no database: pass --database <url> or set ACRO_DATABASE_URL\n".utf8))
            return 2
        }
        do {
            let db = GameDatabase(url: try GameDatabaseURL(url))
            defer { db.close() }
            try db.connect()
            switch verb {
            case "migrate":
                let before = try GameDatabaseMigrations.version(db)
                let applied = try GameDatabaseMigrations.migrate(db)
                print(#"{"event":"db.migrated","from":\#(before),"to":\#(try GameDatabaseMigrations.version(db)),"applied":\#(applied)}"#)
            default:
                let applied = try GameDatabaseMigrations.applied(db)
                let pending = GameDatabaseMigrations.all.map(\.version).filter { !applied.contains($0) }
                var counts: [String] = []
                if applied.contains(1) {
                    let tables = ["acro_inventories", "acro_quests", "acro_characters", "acro_records", "acro_item_instances", "acro_audit"]
                        + (applied.contains(2) ? ["acro_social"] : [])
                    for table in tables {
                        let n = try db.query(PostgresQuery(unsafeSQL: "SELECT count(*) FROM \(table)")).first?.decode(Int64.self) ?? 0
                        counts.append("\"\(table.replacingOccurrences(of: "acro_", with: ""))\":\(n)")
                    }
                }
                print(#"{"event":"db.status","url":"\#(db.url)","schemaVersion":\#(applied.max() ?? 0),"latest":\#(GameDatabaseMigrations.latest),"pending":\#(pending),"rows":{\#(counts.joined(separator: ","))}}"#)
                if !pending.isEmpty { return 3 }
            }
            return 0
        } catch {
            FileHandle.standardError.write(Data("db \(verb) failed: \(error)\n".utf8))
            return 1
        }
    }
}
