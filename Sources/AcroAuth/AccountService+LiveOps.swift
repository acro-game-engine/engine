import Foundation
import Engine
import EngineDB
import PostgresNIO

// Live operations at the account service (ACRO_NEEDS 35, docs/LiveOps.md): account roles, GM API
// keys, bans asked for by GM tools, client crash reports and opt-in telemetry.

/// Per address, per service process (like the login limits).
let crashLimiter = RateLimiter(limit: 20, window: 3600)
let telemetryLimiter = RateLimiter(limit: 240, window: 3600)

extension AccountService {
    /// The prefix of GM API keys (so a leaked one is recognizable in logs and scanners).
    public static let apiKeyPrefix = "acro_gm_"

    // MARK: Roles

    public func role(accountID: UInt64) throws -> AcroRole {
        let text = try pool.with { db in
            try db.query("SELECT role FROM acro_accounts WHERE id = \(Int64(accountID))").first?.decode(String.self)
        }
        return text.flatMap { AcroRole(rawValue: $0) } ?? .player
    }

    /// Sets an account's role (admin command). Takes effect for new connect tokens and API key checks.
    public func setRole(email: String, role: AcroRole, by: String = "admin") throws {
        guard let id = try accountID(email: email) else { throw AuthError.notFound }
        try pool.with { db in
            try db.query("UPDATE acro_accounts SET role = \(role.rawValue) WHERE id = \(Int64(id))")
            try audit(db, account: Int64(id), ip: nil, event: "role.set", detail: "\(role.rawValue) by \(by)")
        }
        log.info("account.role", ["account": .int(Int(id)), "role": .string(role.rawValue)])
    }

    // MARK: API keys

    /// A new GM API key for a moderator, GM or admin account. The key is returned once; only its
    /// SHA-256 is stored.
    public func createAPIKey(accountID: UInt64, name: String, days: Int? = 90) throws -> AcroAPIKey {
        guard try role(accountID: accountID).isStaff else { throw AuthError(403, "forbidden", "Only moderators, game masters and admins get GM API keys.") }
        let key = Self.apiKeyPrefix + Self.randomToken()
        let label = String(name.prefix(64))
        let expires = days.map { Date().addingTimeInterval(Double($0) * 86400) }
        let id = try pool.with { db in
            let id = try db.query("""
                INSERT INTO acro_api_keys (account_id, key_hash, name, expires_at) VALUES (\(Int64(accountID)), \(Self.digest(key)), \(label), \(expires))
                RETURNING id
                """).first?.decode(Int64.self) ?? 0
            try audit(db, account: Int64(accountID), ip: nil, event: "apikey.created", detail: "\(id) \(label)")
            return id
        }
        return AcroAPIKey(id: id, key: key, name: label, expiresAt: expires.map { Int($0.timeIntervalSince1970) })
    }

    public func revokeAPIKey(id: Int64) throws {
        try pool.with { db in
            try db.query("UPDATE acro_api_keys SET revoked_at = now() WHERE id = \(id) AND revoked_at IS NULL")
            try audit(db, account: nil, ip: nil, event: "apikey.revoked", detail: "\(id)")
        }
    }

    /// Who a bearer credential (a GM API key or a session access token) belongs to, if staff.
    public func staffIdentity(bearer: String) throws -> AcroStaffIdentity {
        guard !bearer.isEmpty, bearer.count <= 128 else { throw AuthError.unauthorized }
        if bearer.hasPrefix(Self.apiKeyPrefix) {
            let row = try pool.with { db in
                try db.query("""
                    UPDATE acro_api_keys k SET last_used_at = now() FROM acro_accounts a
                    WHERE k.key_hash = \(Self.digest(bearer)) AND k.revoked_at IS NULL AND (k.expires_at IS NULL OR k.expires_at > now()) AND a.id = k.account_id
                    RETURNING k.id, a.id, a.email, a.role
                    """).first.map { try $0.decode((Int64, Int64, String, String).self) }
            }
            guard let (keyID, account, email, roleText) = row, let role = AcroRole(rawValue: roleText) else { throw AuthError.unauthorized }
            try checkAccountBan(accountID: account)
            guard role.isStaff else { throw AuthError(403, "forbidden", "This account isn't staff.") }
            return AcroStaffIdentity(accountID: UInt64(account), email: Self.mask(email: email), role: role, keyID: keyID)
        }
        let account = try authenticate(accessToken: bearer)
        let role = try role(accountID: account.accountID)
        guard role.isStaff else { throw AuthError(403, "forbidden", "This account isn't staff.") }
        return AcroStaffIdentity(accountID: account.accountID, email: Self.mask(email: account.email), role: role, keyID: 0)
    }

    /// The staff account a GM call acts for: a bearer credential, or a request signed with the token
    /// key by a game server or world service (`X-Acro-Signature`) naming the acting account
    /// (`actor` in the body; "console" for the server's console key, as admin).
    func staffCaller(bearer: String?, signature: String?, method: String, path: String, body: [UInt8]) throws -> AcroStaffIdentity {
        if let bearer, !bearer.isEmpty { return try staffIdentity(bearer: bearer) }
        guard let signature, LiveOpsServiceCall.verify(key: configuration.tokenKey, header: signature, method: method, path: path, body: body) else {
            throw AuthError.unauthorized
        }
        let actor = (try? JSONSerialization.jsonObject(with: Data(body)) as? [String: Any])?["actor"] as? String
        if actor == nil || actor == "console" || method == "GET" {
            // The server itself (its console key, or a read such as the crash list).
            return AcroStaffIdentity(accountID: 0, email: "server", role: .admin, keyID: 0)
        }
        guard let id = actor.flatMap({ UInt64($0) }) else { throw AuthError(400, "bad_request", "unknown actor") }
        let role = try role(accountID: id)
        guard role.isStaff else { throw AuthError(403, "forbidden", "The acting account isn't staff.") }
        return AcroStaffIdentity(accountID: id, email: "account \(id)", role: role, keyID: 0)
    }

    // MARK: Bans from GM tools

    /// The account owning a character name (any realm, existing characters).
    public func accountID(character: String) throws -> UInt64? {
        let key = character.trimmingCharacters(in: .whitespaces).lowercased()
        return try pool.with { db in
            try db.query("SELECT account_id FROM acro_account_characters WHERE name_key = \(key) AND deleted_at IS NULL ORDER BY id LIMIT 1")
                .first?.decode(Int64.self)
        }.map(UInt64.init)
    }

    public func gmBan(_ request: AcroBanRequest, by staff: AcroStaffIdentity) throws -> AcroBanResult {
        guard staff.role.isGameMaster else { throw AuthError(403, "forbidden", "Bans need the gm role.") }
        let reason = request.reason.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !reason.isEmpty, reason.count <= 512 else { throw AuthError(400, "bad_request", "A ban needs a reason (at most 512 characters).") }
        var account = request.accountID
        if account == nil, let character = request.character { account = try accountID(character: character) }
        if account == nil, let email = request.email { account = try accountID(email: email) }
        guard let account else { throw AuthError(404, "not_found", "No account owns that character.") }
        guard try role(accountID: account) < staff.role || staff.role == .admin else {
            throw AuthError(403, "forbidden", "Staff can't ban staff of their own rank or higher.")
        }
        let seconds = request.hours.map { Int(max(60, min($0 * 3600, 3600 * 24 * 365 * 10))) }
        let id = try ban(accountID: account, reason: reason, seconds: seconds, by: "gm:\(staff.accountID)")
        log.info("account.banned", ["account": .int(Int(account)), "ban": .int(Int(id)), "by": .int(Int(staff.accountID))])
        return AcroBanResult(banID: id, accountID: account)
    }

    public func gmUnban(character: String?, banID: Int64?, by staff: AcroStaffIdentity) throws -> AcroBanResult {
        guard staff.role.isGameMaster else { throw AuthError(403, "forbidden", "Lifting bans needs the gm role.") }
        if let banID {
            let account = try pool.with { db in
                try db.query("UPDATE acro_bans SET lifted_at = now() WHERE id = \(banID) AND lifted_at IS NULL RETURNING account_id")
                    .first?.decode(Int64?.self)
            }
            try pool.with { db in try audit(db, account: account ?? nil, ip: nil, event: "ban.lifted", detail: "\(banID) by gm:\(staff.accountID)") }
            return AcroBanResult(banID: banID, accountID: UInt64(account.flatMap { $0 } ?? 0), lifted: account == nil ? 0 : 1)
        }
        guard let character, let account = try accountID(character: character) else { throw AuthError(404, "not_found", "No account owns that character.") }
        let lifted = try pool.with { db in
            let rows = try db.query("UPDATE acro_bans SET lifted_at = now() WHERE account_id = \(Int64(account)) AND lifted_at IS NULL RETURNING id")
            var count = 0
            for _ in rows { count += 1 }
            try audit(db, account: Int64(account), ip: nil, event: "ban.lifted", detail: "\(count) by gm:\(staff.accountID)")
            return count
        }
        return AcroBanResult(banID: 0, accountID: account, lifted: lifted)
    }

    // MARK: Crash reports

    static func capped(_ text: String, _ limit: Int) -> String {
        var out = String(text.unicodeScalars.filter { $0 == "\n" || $0 == "\t" || $0.value >= 0x20 }.map(Character.init))
        if out.utf8.count > limit {
            out = String(decoding: Array(out.utf8.prefix(limit)), as: UTF8.self)
        }
        return out
    }

    /// Stores a crash report (20 an hour per address; fields capped; the address isn't stored).
    public func storeCrash(_ report: AcroCrashReport, ip: String?) throws -> Int64 {
        if let wait = crashLimiter.hit(ip ?? "unknown") {
            throw AuthError(429, "rate_limited", "Too many crash reports from your address.", retryAfter: wait)
        }
        let r = report
        let crashed = r.time > 0 && r.time.isFinite ? Date(timeIntervalSince1970: r.time) : nil
        let id = try pool.with { db in
            try db.query("""
                INSERT INTO acro_crash_reports (app, version, platform, os, kind, message, backtrace, crashed_at, session_id)
                VALUES (\(Self.capped(r.app, 64)), \(Self.capped(r.version, 32)), \(Self.capped(r.platform, 16)), \(Self.capped(r.os, 128)),
                        \(Self.capped(r.kind, 16)), \(Self.capped(r.message, 1024)), \(Self.capped(r.backtrace, 32 * 1024)), \(crashed),
                        \(Self.capped(r.sessionID, 64)))
                RETURNING id
                """).first?.decode(Int64.self) ?? 0
        }
        metrics.inc("acro_auth_crash_reports_total", labels: ["platform": Self.capped(r.platform, 16), "kind": Self.capped(r.kind, 16)])
        log.info("crash.received", ["id": .int(Int(id)), "app": .string(Self.capped(r.app, 64)), "platform": .string(Self.capped(r.platform, 16)),
                                    "kind": .string(Self.capped(r.kind, 16))])
        return id
    }

    public func crashes(limit: Int = 50, app: String? = nil) throws -> [AcroStoredCrash] {
        try pool.with { db in
            try db.query("""
                SELECT id, extract(epoch FROM received_at)::float8, app, version, platform, os, kind, message, backtrace,
                       coalesce(extract(epoch FROM crashed_at)::float8, 0), session_id
                FROM acro_crash_reports WHERE (\(app)::text IS NULL OR app = \(app))
                ORDER BY id DESC LIMIT \(Int64(max(1, min(limit, 500))))
                """).map { row in
                    let c = try row.decode((Int64, Double, String, String, String, String, String, String, String, Double, String).self)
                    return AcroStoredCrash(id: c.0, receivedAt: c.1, report: AcroCrashReport(app: c.2, version: c.3, platform: c.4, os: c.5, kind: c.6,
                                                                                         message: c.7, backtrace: c.8, time: c.9, sessionID: c.10))
                }
        }
    }

    // MARK: Telemetry

    /// Stores an opt-in telemetry batch (240 batches an hour per address, 200 events each; the
    /// address isn't stored). Returns the events stored.
    public func storeTelemetry(_ batch: AcroTelemetryBatch, ip: String?) throws -> Int {
        if let wait = telemetryLimiter.hit(ip ?? "unknown") {
            throw AuthError(429, "rate_limited", "Too much telemetry from your address.", retryAfter: wait)
        }
        guard batch.events.count <= AcroTelemetryLimits.eventsPerBatch else { throw AuthError(413, "too_large", "At most 200 events per batch.") }
        let install = Self.capped(batch.installID, 64), session = Self.capped(batch.sessionID, 64)
        let app = Self.capped(batch.app, 64), version = Self.capped(batch.version, 32), platform = Self.capped(batch.platform, 16)
        guard !install.isEmpty, !session.isEmpty else { throw AuthError(400, "bad_request", "installID and sessionID are required.") }
        let events = batch.events.map { event -> (String, Double, Double?, String?) in
            var data: [String: String]?
            if let d = event.data {
                data = Dictionary(d.prefix(AcroTelemetryLimits.dataEntries).map { (Self.capped($0.key, 32), Self.capped($0.value, AcroTelemetryLimits.dataLength)) },
                                  uniquingKeysWith: { a, _ in a })
            }
            let json = data.flatMap { try? JSONEncoder().encode($0) }.map { String(decoding: $0, as: UTF8.self) }
            return (Self.capped(event.name, AcroTelemetryLimits.nameLength), event.t.isFinite ? event.t : 0,
                    event.value.flatMap { $0.isFinite ? $0 : nil }, json)
        }
        try pool.with { db in
            try db.transaction { db in
                for e in events {
                    try db.query("""
                        INSERT INTO acro_telemetry_events (install_id, session_id, app, version, platform, name, t, value, data)
                        VALUES (\(install), \(session), \(app), \(version), \(platform), \(e.0), \(e.1), \(e.2), \(e.3)::jsonb)
                        """)
                }
            }
        }
        for e in events { metrics.inc("acro_auth_telemetry_events_total", labels: ["name": e.0]) }
        return events.count
    }

    /// Deletes telemetry older than `days` (the retention period). Returns the rows deleted.
    @discardableResult
    public func purgeTelemetry(olderThanDays days: Int) throws -> Int {
        try pool.with { db in
            let rows = try db.query("DELETE FROM acro_telemetry_events WHERE received_at < now() - make_interval(days => \(Int32(max(1, days)))) RETURNING id")
            var count = 0
            for _ in rows { count += 1 }
            return count
        }
    }

    /// Gauges read from the database at scrape time (accounts, staff, realms).
    func collectDatabaseMetrics() {
        guard let row = try? pool.with({ db in
            try db.query("""
                SELECT (SELECT count(*) FROM acro_accounts), (SELECT count(*) FROM acro_accounts WHERE role <> 'player'),
                       (SELECT count(*) FROM acro_bans WHERE lifted_at IS NULL AND (expires_at IS NULL OR expires_at > now())),
                       (SELECT count(*) FROM acro_sessions WHERE revoked_at IS NULL AND access_expires > now())
                """).first.map { try $0.decode((Int64, Int64, Int64, Int64).self) }
        }) else { return }
        metrics.set("acro_auth_accounts", Double(row.0))
        metrics.set("acro_auth_staff_accounts", Double(row.1))
        metrics.set("acro_auth_active_bans", Double(row.2))
        metrics.set("acro_auth_active_sessions", Double(row.3))
    }
}
