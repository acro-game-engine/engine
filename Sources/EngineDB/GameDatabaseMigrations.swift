import Foundation
import PostgresNIO

// Versioned schema migrations. Each is SQL run in its own transaction, recorded in
// acro_schema_migrations. `migrate` holds a session advisory lock while it runs, so several
// servers starting at once apply each migration exactly once (the others wait, then find nothing
// to do). Append new migrations at the end; never edit one that has shipped.

public struct GameDatabaseMigration: Sendable {
    public var version: Int
    public var name: String
    public var sql: String

    public init(version: Int, name: String, sql: String) {
        self.version = version
        self.name = name
        self.sql = sql
    }
}

public enum GameDatabaseMigrations {
    /// The advisory lock key migrations hold ("ACRO" "DB14").
    public static let lockKey: Int64 = 0x4143_524F_4442_3134

    public static let all: [GameDatabaseMigration] = [
        GameDatabaseMigration(version: 1, name: "gameplay stores", sql: """
            CREATE TABLE acro_inventories (
                owner text PRIMARY KEY,
                revision bigint NOT NULL,
                money bigint NOT NULL DEFAULT 0,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            -- Every item instance and who holds it ("inventory/<owner>", "buyback/<owner>"): the
            -- primary key makes it impossible to commit one instance in two places.
            CREATE TABLE acro_item_instances (
                id bigint PRIMARY KEY,
                holder text NOT NULL,
                item text NOT NULL,
                count integer NOT NULL CHECK (count > 0)
            );
            CREATE INDEX acro_item_instances_holder ON acro_item_instances (holder);
            CREATE INDEX acro_item_instances_item ON acro_item_instances (item);
            CREATE TABLE acro_quests (
                owner text PRIMARY KEY,
                revision bigint NOT NULL,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE TABLE acro_characters (
                owner text PRIMARY KEY,
                revision bigint NOT NULL,
                scene text NOT NULL DEFAULT '',
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE TABLE acro_records (
                kind text NOT NULL,
                key text NOT NULL,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now(),
                PRIMARY KEY (kind, key)
            );
            CREATE TABLE acro_counters (
                name text PRIMARY KEY,
                value bigint NOT NULL
            );
            INSERT INTO acro_counters (name, value) VALUES ('itemInstance', 1);
            -- One row per stored change (what, whose, which revision, why): the audit trail.
            CREATE TABLE acro_audit (
                id bigserial PRIMARY KEY,
                at timestamptz NOT NULL DEFAULT now(),
                kind text NOT NULL,
                holder text NOT NULL,
                revision bigint,
                reason text NOT NULL
            );
            CREATE INDEX acro_audit_holder ON acro_audit (holder, id);
            """),
        GameDatabaseMigration(version: 2, name: "social records", sql: """
            -- Social services (ACRO_NEEDS 18): characters' friends, ignores, channels and mutes,
            -- guilds, guild banks, mail and custom channels, one row per record with a revision.
            -- index_key is a search key (a lowercased name, a letter's recipient), and names of
            -- characters, guilds and channels are unique. Items in letters and banks are held in
            -- acro_item_instances by "<kind>/<key>", like inventories.
            CREATE TABLE acro_social (
                kind text NOT NULL,
                key text NOT NULL,
                index_key text NOT NULL DEFAULT '',
                revision bigint NOT NULL,
                expires_at double precision,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now(),
                PRIMARY KEY (kind, key)
            );
            CREATE INDEX acro_social_index ON acro_social (kind, index_key);
            CREATE UNIQUE INDEX acro_social_unique_names ON acro_social (kind, index_key)
                WHERE kind IN ('social.character', 'social.guild', 'social.channel') AND index_key <> '';
            CREATE INDEX acro_social_expires ON acro_social (kind, expires_at) WHERE expires_at IS NOT NULL
            """),
        GameDatabaseMigration(version: 3, name: "zone presence and bus", sql: """
            -- Multi-zone worlds (ACRO_NEEDS 16): which zone server owns each character. Every change
            -- is a compare-and-set on epoch (UPDATE ... WHERE epoch = expected), so a handoff's
            -- commit, its abort and a crashed zone's release can't both win. transfer holds the
            -- in-flight state (auras, cooldowns, the cast) while a character is between zones.
            CREATE TABLE acro_zone_presence (
                owner text PRIMARY KEY,
                zone text NOT NULL,
                state text NOT NULL,
                target text NOT NULL DEFAULT '',
                epoch bigint NOT NULL,
                transfer jsonb,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE INDEX acro_zone_presence_zone ON acro_zone_presence (zone, state);
            -- The social bus between processes: envelopes too big for a NOTIFY payload wait here
            -- (the notification carries their id), swept after a few minutes.
            CREATE TABLE acro_bus_messages (
                id bigserial PRIMARY KEY,
                channel text NOT NULL,
                payload text NOT NULL,
                created_at timestamptz NOT NULL DEFAULT now()
            )
            """),
        GameDatabaseMigration(version: 4, name: "live operations", sql: """
            -- Live operations (ACRO_NEEDS 35, docs/LiveOps.md): every GM action, append-only. A
            -- trigger refuses UPDATE, DELETE and TRUNCATE, so the log can't be rewritten through the
            -- game's own connection (a database superuser can still drop the trigger: back the
            -- table up off the machine, or ship it to a log store, for a stronger guarantee).
            CREATE TABLE acro_gm_audit (
                id bigserial PRIMARY KEY,
                at timestamptz NOT NULL DEFAULT now(),
                actor text NOT NULL,
                actor_name text NOT NULL,
                role text NOT NULL,
                credential text NOT NULL,
                via text NOT NULL,
                action text NOT NULL,
                target text NOT NULL,
                zone text NOT NULL,
                arguments jsonb NOT NULL,
                before jsonb,
                after jsonb,
                result text NOT NULL,
                message text NOT NULL
            );
            CREATE INDEX acro_gm_audit_target ON acro_gm_audit (lower(target), id);
            CREATE INDEX acro_gm_audit_actor ON acro_gm_audit (actor, id);
            CREATE FUNCTION acro_gm_audit_immutable() RETURNS trigger LANGUAGE plpgsql AS $$
            BEGIN
                RAISE EXCEPTION 'acro_gm_audit is append-only';
            END $$;
            CREATE TRIGGER acro_gm_audit_no_update BEFORE UPDATE OR DELETE ON acro_gm_audit
                FOR EACH ROW EXECUTE FUNCTION acro_gm_audit_immutable();
            CREATE TRIGGER acro_gm_audit_no_truncate BEFORE TRUNCATE ON acro_gm_audit
                FOR EACH STATEMENT EXECUTE FUNCTION acro_gm_audit_immutable();
            -- Items players destroyed (and GM takes), so a GM can restore them once.
            CREATE TABLE acro_item_history (
                id bigserial PRIMARY KEY,
                at timestamptz NOT NULL DEFAULT now(),
                owner text NOT NULL,
                item text NOT NULL,
                count integer NOT NULL,
                durability integer NOT NULL DEFAULT -1,
                properties jsonb NOT NULL DEFAULT '{}',
                instance bigint NOT NULL,
                reason text NOT NULL,
                restored_at timestamptz,
                restored_by text
            );
            CREATE INDEX acro_item_history_owner ON acro_item_history (owner, id)
            """),
    ]

    public static var latest: Int { all.map(\.version).max() ?? 0 }

    /// The gameplay stores' schema (`all`, recorded in acro_schema_migrations).
    public static let gameplay = GameDatabaseMigrationSet(table: "acro_schema_migrations", lockKey: lockKey, migrations: all)

    /// The applied versions (empty for a new database).
    public static func applied(_ db: GameDatabase) throws -> [Int] { try applied(db, set: gameplay) }

    /// Applies every migration not applied yet, under the advisory lock. Returns the versions it applied.
    @discardableResult
    public static func migrate(_ db: GameDatabase) throws -> [Int] { try migrate(db, set: gameplay) }

    /// The versions of `set` applied to `db`.
    public static func applied(_ db: GameDatabase, set: GameDatabaseMigrationSet) throws -> [Int] {
        try db.query(PostgresQuery(unsafeSQL: """
            CREATE TABLE IF NOT EXISTS \(set.table) (
                version integer PRIMARY KEY, name text NOT NULL, applied_at timestamptz NOT NULL DEFAULT now())
            """))
        return try db.query(PostgresQuery(unsafeSQL: "SELECT version FROM \(set.table) ORDER BY version")).map { try Int($0.decode(Int32.self)) }
    }

    /// Applies `set`'s migrations not applied yet, each in its own transaction, under its advisory lock.
    @discardableResult
    public static func migrate(_ db: GameDatabase, set: GameDatabaseMigrationSet) throws -> [Int] {
        try db.query("SELECT pg_advisory_lock(\(set.lockKey))")
        defer { _ = try? db.query("SELECT pg_advisory_unlock(\(set.lockKey))") }
        let done = Set(try applied(db, set: set))
        var ran: [Int] = []
        for migration in set.migrations.sorted(by: { $0.version < $1.version }) where !done.contains(migration.version) {
            do {
                try db.transaction { db in
                    for statement in statements(migration.sql) { try db.query(PostgresQuery(unsafeSQL: statement)) }
                    try db.query("INSERT INTO \(unescaped: set.table) (version, name) VALUES (\(Int32(migration.version)), \(migration.name))")
                }
            } catch {
                throw GameDatabaseError("migration \(migration.version) (\(migration.name)) failed: \(GameDatabase.describe(error))")
            }
            ran.append(migration.version)
        }
        return ran
    }

    /// A migration's statements. PostgresNIO runs one statement per query (the extended protocol),
    /// so migrations are split at semicolons: they must not contain one inside a string or comment;
    /// a function body between `$$` quotes keeps its semicolons.
    public static func statements(_ sql: String) -> [String] {
        var joined: [String] = []
        var open: String?
        for fragment in sql.split(separator: ";", omittingEmptySubsequences: false).map(String.init) {
            if let current = open {
                open = current + ";" + fragment
            } else {
                open = fragment
            }
            if open!.components(separatedBy: "$$").count % 2 == 1 {
                joined.append(open!)
                open = nil
            }
        }
        if let open { joined.append(open) }
        return joined.map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { fragment in
            fragment.split(separator: "\n").contains { !$0.trimmingCharacters(in: .whitespaces).hasPrefix("--") && !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        }
    }

    /// The schema version (the highest applied), or 0.
    public static func version(_ db: GameDatabase) throws -> Int { try applied(db).max() ?? 0 }
}

/// A schema of its own in a database: its migrations, the table that records which ran and the
/// advisory lock `migrate` holds. The gameplay stores are one (`GameDatabaseMigrations.gameplay`);
/// the account service (AcroAuth) is another, so each can add migrations without renumbering the other's.
public struct GameDatabaseMigrationSet: Sendable {
    public var table: String
    public var lockKey: Int64
    public var migrations: [GameDatabaseMigration]

    public init(table: String, lockKey: Int64, migrations: [GameDatabaseMigration]) {
        precondition(table.allSatisfy { $0.isLetter || $0.isNumber || $0 == "_" }, "a plain table name")
        self.table = table
        self.lockKey = lockKey
        self.migrations = migrations
    }

    public var latest: Int { migrations.map(\.version).max() ?? 0 }
}
