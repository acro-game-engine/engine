import EngineDB

// The account service's tables (docs/Accounts.md "Tables"). Its own migration set, recorded in
// acro_auth_migrations under its own advisory lock, so it can live in the game's database (one
// PostgreSQL for the realm) or a separate one, and the gameplay stores' migrations stay numbered on
// their own. Append new migrations at the end; never edit one that has shipped.

public enum AuthSchema {
    /// "ACRO" "AU15".
    public static let lockKey: Int64 = 0x4143_524F_4155_3135

    public static let migrations = GameDatabaseMigrationSet(table: "acro_auth_migrations", lockKey: lockKey, migrations: [
        GameDatabaseMigration(version: 1, name: "accounts", sql: """
            CREATE TABLE acro_accounts (
                id bigserial PRIMARY KEY,
                email text NOT NULL,
                -- lower(email): one account per address, whatever its case
                email_key text NOT NULL UNIQUE,
                password_hash text NOT NULL,
                created_at timestamptz NOT NULL DEFAULT now(),
                verified_at timestamptz,
                -- SHA-256 of the emailed verification code, and when it expires
                verify_hash text,
                verify_expires timestamptz,
                -- failed logins in a row, and the lockout they caused
                failed_logins integer NOT NULL DEFAULT 0,
                locked_until timestamptz,
                last_login_at timestamptz,
                last_login_ip text
            );
            -- Sessions: only hashes of the tokens are stored (SHA-256 of 32 random bytes each).
            CREATE TABLE acro_sessions (
                id bigserial PRIMARY KEY,
                account_id bigint NOT NULL REFERENCES acro_accounts (id) ON DELETE CASCADE,
                access_hash text NOT NULL UNIQUE,
                refresh_hash text NOT NULL UNIQUE,
                access_expires timestamptz NOT NULL,
                refresh_expires timestamptz NOT NULL,
                created_at timestamptz NOT NULL DEFAULT now(),
                refreshed_at timestamptz,
                revoked_at timestamptz,
                ip text,
                device text
            );
            CREATE INDEX acro_sessions_account ON acro_sessions (account_id);
            -- A refresh token that was already used: presenting one again revokes its session (theft).
            CREATE TABLE acro_used_refresh (
                refresh_hash text PRIMARY KEY,
                session_id bigint NOT NULL REFERENCES acro_sessions (id) ON DELETE CASCADE,
                used_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE TABLE acro_realms (
                id serial PRIMARY KEY,
                name text NOT NULL UNIQUE,
                -- where clients connect, in order: host:7777, wss://host:7778, https://host:7779 (jsonb array of strings)
                addresses jsonb NOT NULL,
                -- the game server's /healthz, polled for status and population (nil: heartbeats only)
                health_url text,
                status text NOT NULL DEFAULT 'unknown',
                population integer NOT NULL DEFAULT 0,
                capacity integer NOT NULL DEFAULT 0,
                last_seen timestamptz,
                -- closed realms are listed but refuse new characters and logins
                open boolean NOT NULL DEFAULT true,
                created_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE TABLE acro_account_characters (
                id bigserial PRIMARY KEY,
                account_id bigint NOT NULL REFERENCES acro_accounts (id) ON DELETE CASCADE,
                realm_id integer NOT NULL REFERENCES acro_realms (id),
                name text NOT NULL,
                name_key text NOT NULL,
                race text NOT NULL,
                class text NOT NULL,
                appearance jsonb NOT NULL DEFAULT '{}',
                -- what the game server stores the character under (acro_characters.owner, inventories, quests)
                owner_key text NOT NULL UNIQUE,
                created_at timestamptz NOT NULL DEFAULT now(),
                last_played_at timestamptz,
                deleted_at timestamptz
            );
            -- Names are unique per realm, ignoring case, among characters that exist.
            CREATE UNIQUE INDEX acro_account_characters_name ON acro_account_characters (realm_id, name_key) WHERE deleted_at IS NULL;
            CREATE INDEX acro_account_characters_account ON acro_account_characters (account_id) WHERE deleted_at IS NULL;
            CREATE TABLE acro_bans (
                id bigserial PRIMARY KEY,
                account_id bigint REFERENCES acro_accounts (id) ON DELETE CASCADE,
                -- an address or a network (inet / cidr notation)
                ip cidr,
                reason text NOT NULL,
                created_at timestamptz NOT NULL DEFAULT now(),
                -- nil: permanent
                expires_at timestamptz,
                lifted_at timestamptz,
                created_by text NOT NULL DEFAULT 'admin',
                CHECK (account_id IS NOT NULL OR ip IS NOT NULL)
            );
            CREATE INDEX acro_bans_account ON acro_bans (account_id);
            -- One row per security event (logins, failures, lockouts, bans, character changes): the audit trail.
            CREATE TABLE acro_auth_audit (
                id bigserial PRIMARY KEY,
                at timestamptz NOT NULL DEFAULT now(),
                account_id bigint,
                ip text,
                event text NOT NULL,
                detail text NOT NULL DEFAULT ''
            );
            CREATE INDEX acro_auth_audit_account ON acro_auth_audit (account_id, id)
            """),
        GameDatabaseMigration(version: 2, name: "multi-zone realms", sql: """
            -- A realm split over zone servers (ACRO_NEEDS 16): its world service, which says which zone
            -- server owns a character (GET /v1/locate, signed with the token key). Tokens then name
            -- that zone's addresses instead of the realm's.
            ALTER TABLE acro_realms ADD COLUMN world_url text
            """),
        GameDatabaseMigration(version: 3, name: "live operations", sql: """
            -- Live operations (ACRO_NEEDS 35, docs/LiveOps.md). Account roles: what the account may do in
            -- GM tools, sealed into connect tokens.
            ALTER TABLE acro_accounts ADD COLUMN role text NOT NULL DEFAULT 'player'
                CHECK (role IN ('player', 'moderator', 'gm', 'admin'));
            -- GM API keys for the remote GM endpoint: only the SHA-256 of the key is stored.
            CREATE TABLE acro_api_keys (
                id bigserial PRIMARY KEY,
                account_id bigint NOT NULL REFERENCES acro_accounts (id) ON DELETE CASCADE,
                key_hash text NOT NULL UNIQUE,
                name text NOT NULL,
                created_at timestamptz NOT NULL DEFAULT now(),
                expires_at timestamptz,
                revoked_at timestamptz,
                last_used_at timestamptz
            );
            CREATE INDEX acro_api_keys_account ON acro_api_keys (account_id);
            -- Client crash reports (POST /v1/crash). No account or address is stored.
            CREATE TABLE acro_crash_reports (
                id bigserial PRIMARY KEY,
                received_at timestamptz NOT NULL DEFAULT now(),
                app text NOT NULL,
                version text NOT NULL,
                platform text NOT NULL,
                os text NOT NULL,
                kind text NOT NULL,
                message text NOT NULL,
                backtrace text NOT NULL,
                crashed_at timestamptz,
                session_id text NOT NULL
            );
            CREATE INDEX acro_crash_reports_received ON acro_crash_reports (received_at DESC);
            -- Opt-in telemetry events (POST /v1/telemetry): anonymous install and session ids only.
            CREATE TABLE acro_telemetry_events (
                id bigserial PRIMARY KEY,
                received_at timestamptz NOT NULL DEFAULT now(),
                install_id text NOT NULL,
                session_id text NOT NULL,
                app text NOT NULL,
                version text NOT NULL,
                platform text NOT NULL,
                name text NOT NULL,
                t double precision NOT NULL,
                value double precision,
                data jsonb
            );
            CREATE INDEX acro_telemetry_events_received ON acro_telemetry_events (received_at);
            CREATE INDEX acro_telemetry_events_name ON acro_telemetry_events (name, received_at)
            """),
    ])
}
