import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif
import Crypto
import Engine
import EngineDB
import PostgresNIO

// The account service (ACRO_NEEDS 15, docs/Accounts.md): accounts with Argon2id passwords,
// sessions (opaque tokens stored hashed, with expiry and rotating refresh tokens), optional email
// verification, login rate limits and lockouts, bans, realms, characters, and connect tokens for
// the game servers. The HTTP API (AuthHTTPServer) is a thin layer over these calls; the calls are
// synchronous and thread-safe (database connections from a small pool, hashing outside them).

/// A refused request: an HTTP status, a stable code for clients and a message for players.
public struct AuthError: Error, Equatable, CustomStringConvertible {
    public var status: Int
    public var code: String
    public var message: String
    public var retryAfter: Int?

    public init(_ status: Int, _ code: String, _ message: String, retryAfter: Int? = nil) {
        self.status = status
        self.code = code
        self.message = message
        self.retryAfter = retryAfter
    }

    public var description: String { "\(status) \(code): \(message)" }

    static let invalidCredentials = AuthError(401, "invalid_credentials", "The email or password is wrong.")
    static let unauthorized = AuthError(401, "unauthorized", "Log in again.")
    static let notFound = AuthError(404, "not_found", "No such character.")
    static func internalError(_ why: String) -> AuthError { AuthError(500, "internal", "The login service had a problem. Try again later. (\(why))") }
}

/// Sends the service's emails (verification codes). Plug in SMTP or a mail API; the default logs
/// that a mail was sent (never its code) and, given a folder, writes the whole message there.
public protocol AccountMailer: Sendable {
    func send(to address: String, subject: String, body: String) throws
}

/// The default mailer: one log line per mail (masked address, subject), and the message as a file
/// in `outbox` when set (development: read the code from there).
public struct LogMailer: AccountMailer {
    public var log: ServerLog?
    public var outbox: URL?

    public init(log: ServerLog? = nil, outbox: URL? = nil) {
        self.log = log
        self.outbox = outbox
    }

    public func send(to address: String, subject: String, body: String) throws {
        var file: String?
        if let outbox {
            let url = outbox.appendingPathComponent("\(Int(Date().timeIntervalSince1970 * 1000))-\(UUID().uuidString.prefix(8)).txt")
            try FileManager.default.createDirectory(at: outbox, withIntermediateDirectories: true)
            try Data("To: \(address)\nSubject: \(subject)\n\n\(body)\n".utf8).write(to: url)
            file = url.lastPathComponent
        }
        var fields: [(String, ServerLogValue)] = [("to", .string(AccountService.mask(email: address))), ("subject", .string(subject))]
        if let file { fields.append(("outbox", .string(file))) }
        log?.log(.info, "mail.sent", fields)
    }
}

public struct AccountServiceConfiguration: Sendable {
    /// The key shared with the game servers (`ACRO_TOKEN_KEY`).
    public var tokenKey: NetKey
    /// The game's protocol id (the servers' `--token-protocol`).
    public var protocolID: UInt64 = DedicatedServerOptions.defaultTokenProtocolID
    /// Seconds a connect token opens a connection for (connect within it; select again after).
    public var connectTokenLifetime: UInt64 = 60
    /// Seconds an access token is valid for, and a refresh token.
    public var accessLifetime = 3600
    public var refreshLifetime = 30 * 24 * 3600
    /// Accounts must verify their email before using characters.
    public var requireVerification = false
    public var verificationLifetime = 24 * 3600
    public var passwords = PasswordHasher.Parameters.standard
    /// Hashes running at once (each takes `passwords.memoryKiB` of memory).
    public var concurrentHashes = 4
    public var minimumPasswordLength = 8
    /// Failed logins in a row before an account is locked, and the first lockout (doubling with each further lockout, up to a day).
    public var lockoutThreshold = 5
    public var lockoutSeconds = 15 * 60
    /// Requests per address: logins (and refreshes) and registrations, per window.
    public var loginsPerAddress = 30
    public var loginWindow: Double = 300
    public var registrationsPerAddress = 10
    public var registrationWindow: Double = 3600
    public var maxCharactersPerAccount = 10
    /// The races and classes a character may have (empty: any short identifier).
    public var races: [String] = []
    public var classes: [String] = []

    public init(tokenKey: NetKey) { self.tokenKey = tokenKey }
}

/// Who an access token belongs to.
public struct AuthenticatedAccount: Sendable, Equatable {
    public var accountID: UInt64
    public var sessionID: Int64
    public var email: String
    public var verified: Bool
}

/// The account service. See the notes at the top of AccountService.swift.
public final class AccountService: @unchecked Sendable {
    public let configuration: AccountServiceConfiguration
    public let hasher: PasswordHasher
    public let mailer: any AccountMailer
    public let log: ServerLog
    /// Prometheus metrics (`GET /metrics`; docs/LiveOps.md "Metrics").
    public let metrics = MetricsRegistry()
    let pool: DatabasePool
    private let hashing: DispatchSemaphore
    private let loginLimiter: RateLimiter
    private let registerLimiter: RateLimiter
    private let decoyHash: String
    private let issuer: NetConnectTokenIssuer

    /// Opens `connections` connections to `url` and applies pending migrations.
    public init(databaseURL: String, configuration: AccountServiceConfiguration, mailer: (any AccountMailer)? = nil,
                log: ServerLog = ServerLog(format: .json), connections: Int = 4, migrate: Bool = true) throws {
        self.configuration = configuration
        self.log = log
        hasher = PasswordHasher(parameters: configuration.passwords)
        self.mailer = mailer ?? LogMailer(log: log)
        let url = try GameDatabaseURL(databaseURL)
        pool = DatabasePool((0..<max(1, connections)).map { _ in GameDatabase(url: url) })
        hashing = DispatchSemaphore(value: max(1, configuration.concurrentHashes))
        loginLimiter = RateLimiter(limit: configuration.loginsPerAddress, window: configuration.loginWindow)
        registerLimiter = RateLimiter(limit: configuration.registrationsPerAddress, window: configuration.registrationWindow)
        decoyHash = hasher.decoy()
        issuer = NetConnectTokenIssuer(key: configuration.tokenKey, protocolID: configuration.protocolID)
        let metrics = self.metrics
        metrics.describe("acro_auth_db_seconds", .histogram, "Time each database use took (waiting for a connection included)")
        pool.observe = { seconds in metrics.observe("acro_auth_db_seconds", seconds) }
        try pool.with { db in
            try db.connect()
            if migrate {
                let applied = try GameDatabaseMigrations.migrate(db, set: AuthSchema.migrations)
                if !applied.isEmpty { log.info("auth.migrated", ["applied": .string(applied.map(String.init).joined(separator: ","))]) }
            }
        }
    }

    public func close() { pool.close() }

    // MARK: Accounts

    /// Makes an account and logs it in. With `requireVerification` the session can only verify until
    /// the emailed code is entered.
    public func register(email rawEmail: String, password: String, ip: String?, device: String?) throws -> AcroSession {
        try limit(registerLimiter, ip: ip, what: "registrations")
        try checkAddressBan(ip: ip)
        let email = rawEmail.trimmingCharacters(in: .whitespacesAndNewlines)
        guard Self.isPlausibleEmail(email) else { throw AuthError(400, "invalid_email", "That doesn't look like an email address.") }
        try checkPassword(password, email: email)
        let hash = try hashed { try hasher.hash(password) }
        var code: String?
        if configuration.requireVerification { code = Self.verificationCode() }
        let session: AcroSession
        do {
            session = try pool.with { db in
                try db.transaction { db in
                    let rows = try db.query("""
                        INSERT INTO acro_accounts (email, email_key, password_hash, verified_at, verify_hash, verify_expires, last_login_at, last_login_ip)
                        VALUES (\(email), \(email.lowercased()), \(hash), \(code == nil ? Date() : nil), \(code.map(Self.digest)),
                                \(code == nil ? nil : Date().addingTimeInterval(Double(configuration.verificationLifetime))), now(), \(ip))
                        RETURNING id
                        """)
                    guard let id = try rows.first?.decode(Int64.self) else { throw AuthError.internalError("no account id") }
                    try audit(db, account: id, ip: ip, event: "account.registered")
                    return try createSession(db, accountID: id, email: email, verified: code == nil, ip: ip, device: device)
                }
            }
        } catch let error as PSQLError where GameDatabase.sqlState(error) == "23505" {
            throw AuthError(409, "email_taken", "An account with that email already exists. Log in instead.")
        }
        if let code {
            sendVerification(to: email, code: code)
        }
        log.info("account.registered", ["account": .int(Int(session.accountID)), "verified": .bool(code == nil)])
        return session
    }

    /// Marks the account verified when `code` is the one emailed (and not expired), and logs it in.
    public func verify(email: String, code: String, ip: String?, device: String?) throws -> AcroSession {
        try limit(loginLimiter, ip: ip, what: "attempts")
        let key = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return try pool.with { db in
            try db.transaction { db in
                let rows = try db.query("SELECT id, email, verify_hash, verify_expires, verified_at FROM acro_accounts WHERE email_key = \(key) FOR UPDATE")
                guard let row = rows.first else { throw AuthError(400, "invalid_code", "That code is wrong or has expired.") }
                let (id, stored, hash, expires, verified) = try row.decode((Int64, String, String?, Date?, Date?).self)
                if verified == nil {
                    guard let hash, let expires, expires > Date(), Self.constantTimeEqual(hash, Self.digest(code.trimmingCharacters(in: .whitespaces).uppercased())) else {
                        try audit(db, account: id, ip: ip, event: "verify.failed")
                        throw AuthError(400, "invalid_code", "That code is wrong or has expired.")
                    }
                    try db.query("UPDATE acro_accounts SET verified_at = now(), verify_hash = NULL, verify_expires = NULL WHERE id = \(id)")
                    try audit(db, account: id, ip: ip, event: "account.verified")
                }
                return try createSession(db, accountID: id, email: stored, verified: true, ip: ip, device: device)
            }
        }
    }

    /// Sends a new verification code to an account that hasn't verified (when verification is required).
    public func resendVerification(account: AuthenticatedAccount) throws {
        guard configuration.requireVerification, !account.verified else { return }
        let code = Self.verificationCode()
        _ = try pool.with { db in
            try db.query("""
                UPDATE acro_accounts SET verify_hash = \(Self.digest(code)), verify_expires = \(Date().addingTimeInterval(Double(configuration.verificationLifetime)))
                WHERE id = \(Int64(account.accountID)) AND verified_at IS NULL
                """)
        }
        sendVerification(to: account.email, code: code)
    }

    public func login(email rawEmail: String, password: String, ip: String?, device: String?) throws -> AcroSession {
        try limit(loginLimiter, ip: ip, what: "login attempts")
        try checkAddressBan(ip: ip)
        let key = rawEmail.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let found = try pool.with { db in
            try db.query("SELECT id, email, password_hash, verified_at, locked_until, failed_logins FROM acro_accounts WHERE email_key = \(key)")
                .first.map { try $0.decode((Int64, String, String, Date?, Date?, Int32).self) }
        }
        guard let (id, email, stored, verifiedAt, lockedUntil, _) = found else {
            // As slow as a real check, so timing doesn't tell which emails have accounts.
            _ = try hashed { hasher.verify(password, encoded: decoyHash) }
            log.info("login.failed", ["reason": .string("unknown"), "ip": .string(ip ?? "?")])
            throw AuthError.invalidCredentials
        }
        if let lockedUntil, lockedUntil > Date() {
            let wait = Int(lockedUntil.timeIntervalSinceNow.rounded(.up))
            throw AuthError(429, "locked", "Too many failed logins. Try again in \(Self.minutes(wait)).", retryAfter: wait)
        }
        let matches = try hashed { hasher.verify(password, encoded: stored) }
        guard matches else {
            try pool.with { db in
                try db.transaction { db in
                    let failures = try db.query("UPDATE acro_accounts SET failed_logins = failed_logins + 1 WHERE id = \(id) RETURNING failed_logins")
                        .first?.decode(Int32.self) ?? 0
                    try audit(db, account: id, ip: ip, event: "login.failed", detail: "\(failures) in a row")
                    if failures >= configuration.lockoutThreshold, failures % Int32(configuration.lockoutThreshold) == 0 {
                        let lockouts = Int(failures) / configuration.lockoutThreshold
                        let seconds = min(24 * 3600, configuration.lockoutSeconds << min(lockouts - 1, 16))
                        try db.query("UPDATE acro_accounts SET locked_until = \(Date().addingTimeInterval(Double(seconds))) WHERE id = \(id)")
                        try audit(db, account: id, ip: ip, event: "account.locked", detail: "\(seconds) s")
                        log.warning("account.locked", ["account": .int(Int(id)), "seconds": .int(seconds), "ip": .string(ip ?? "?")])
                    }
                }
            }
            log.info("login.failed", ["account": .int(Int(id)), "reason": .string("password"), "ip": .string(ip ?? "?")])
            throw AuthError.invalidCredentials
        }
        try checkAccountBan(accountID: id)
        let rehash = hasher.needsRehash(stored) ? try? hashed({ try hasher.hash(password) }) : nil
        let session = try pool.with { db in
            try db.transaction { db in
                try db.query("UPDATE acro_accounts SET failed_logins = 0, locked_until = NULL, last_login_at = now(), last_login_ip = \(ip) WHERE id = \(id)")
                if let rehash { try db.query("UPDATE acro_accounts SET password_hash = \(rehash) WHERE id = \(id)") }
                try audit(db, account: id, ip: ip, event: "login")
                return try createSession(db, accountID: id, email: email, verified: verifiedAt != nil, ip: ip, device: device)
            }
        }
        log.info("login", ["account": .int(Int(id)), "ip": .string(ip ?? "?"), "rehashed": .bool(rehash != nil)])
        return session
    }

    /// A new session for a refresh token (which then stops working). A refresh token presented a
    /// second time means it was copied: the session is revoked.
    public func refresh(refreshToken: String, ip: String?, device: String?) throws -> AcroSession {
        try limit(loginLimiter, ip: ip, what: "attempts")
        try checkAddressBan(ip: ip)
        let hash = Self.digest(refreshToken)
        let result: Result<AcroSession, AuthError> = try pool.with { db in
            try db.transaction { db in
                if let reused = try db.query("SELECT session_id FROM acro_used_refresh WHERE refresh_hash = \(hash)").first?.decode(Int64.self) {
                    try db.query("UPDATE acro_sessions SET revoked_at = now() WHERE id = \(reused) AND revoked_at IS NULL")
                    try audit(db, account: nil, ip: ip, event: "session.refreshReused", detail: "session \(reused)")
                    log.warning("session.refreshReused", ["session": .int(Int(reused)), "ip": .string(ip ?? "?")])
                    return .failure(AuthError(401, "session_revoked", "This login was used somewhere else. Log in again."))
                }
                let rows = try db.query("""
                    SELECT s.id, s.account_id, a.email, a.verified_at FROM acro_sessions s JOIN acro_accounts a ON a.id = s.account_id
                    WHERE s.refresh_hash = \(hash) AND s.revoked_at IS NULL AND s.refresh_expires > now() FOR UPDATE OF s
                    """)
                guard let (sessionID, accountID, email, verifiedAt) = try rows.first?.decode((Int64, Int64, String, Date?).self) else {
                    return .failure(AuthError.unauthorized)
                }
                try db.query("INSERT INTO acro_used_refresh (refresh_hash, session_id) VALUES (\(hash), \(sessionID))")
                let access = Self.randomToken(), next = Self.randomToken()
                try db.query("""
                    UPDATE acro_sessions SET access_hash = \(Self.digest(access)), refresh_hash = \(Self.digest(next)), refreshed_at = now(),
                        access_expires = now() + make_interval(secs => \(Double(configuration.accessLifetime))),
                        refresh_expires = now() + make_interval(secs => \(Double(configuration.refreshLifetime))), ip = \(ip)
                    WHERE id = \(sessionID)
                    """)
                if let ban = try activeBan(db, accountID: accountID, ip: nil) { return .failure(ban) }
                return .success(AcroSession(accountID: UInt64(accountID), email: email, accessToken: access, refreshToken: next,
                                            expiresIn: configuration.accessLifetime, refreshExpiresIn: configuration.refreshLifetime, verified: verifiedAt != nil))
            }
        }
        return try result.get()
    }

    /// The account an access token belongs to.
    public func authenticate(accessToken: String) throws -> AuthenticatedAccount {
        guard !accessToken.isEmpty, accessToken.count <= 128 else { throw AuthError.unauthorized }
        let hash = Self.digest(accessToken)
        let row = try pool.with { db in
            try db.query("""
                SELECT s.id, s.account_id, a.email, a.verified_at FROM acro_sessions s JOIN acro_accounts a ON a.id = s.account_id
                WHERE s.access_hash = \(hash) AND s.revoked_at IS NULL AND s.access_expires > now()
                """).first.map { try $0.decode((Int64, Int64, String, Date?).self) }
        }
        guard let (session, account, email, verified) = row else { throw AuthError.unauthorized }
        return AuthenticatedAccount(accountID: UInt64(account), sessionID: session, email: email, verified: verified != nil)
    }

    public func logout(_ account: AuthenticatedAccount) throws {
        try pool.with { db in
            try db.query("UPDATE acro_sessions SET revoked_at = now() WHERE id = \(account.sessionID)")
            try audit(db, account: Int64(account.accountID), ip: nil, event: "logout")
        }
    }

    // MARK: Realms

    public func realms() throws -> [AcroRealm] {
        try pool.with { db in
            try db.query("SELECT id, name, status, population, capacity, open FROM acro_realms ORDER BY id").map { row in
                let (id, name, status, population, capacity, open) = try row.decode((Int32, String, String, Int32, Int32, Bool).self)
                return AcroRealm(id: Int(id), name: name, status: open ? status : "closed", population: Int(population), capacity: Int(capacity))
            }
        }
    }

    /// The realms with their health URLs, for the monitor.
    func realmHealthURLs() throws -> [(id: Int32, url: String)] {
        try pool.with { db in
            try db.query("SELECT id, health_url FROM acro_realms WHERE health_url IS NOT NULL AND health_url <> ''").map { try $0.decode((Int32, String).self) }
                .map { (id: $0.0, url: $0.1) }
        }
    }

    /// Adds a realm, or changes the one with that name. Returns its id.
    @discardableResult
    public func upsertRealm(name: String, addresses: [String], healthURL: String? = nil, capacity: Int = 0, open: Bool = true,
                            worldURL: String? = nil) throws -> Int {
        guard !name.isEmpty, name.count <= 64 else { throw AuthError(400, "invalid_realm", "A realm needs a name (up to 64 characters).") }
        guard (1...NetConnectToken.maxServerAddresses).contains(addresses.count),
              addresses.reduce(1, { $0 + 1 + $1.utf8.count }) <= NetConnectToken.maxServerAddressBytes,
              addresses.allSatisfy({ NetServerAddress($0) != nil }) else {
            throw AuthError(400, "invalid_realm", "A realm needs 1-\(NetConnectToken.maxServerAddresses) server addresses (host:port, ws://, wss://, https://), \(NetConnectToken.maxServerAddressBytes) bytes in all.")
        }
        let json = String(decoding: try JSONEncoder().encode(addresses), as: UTF8.self)
        return try pool.with { db in
            let id = try db.query("""
                INSERT INTO acro_realms (name, addresses, health_url, capacity, open, world_url)
                VALUES (\(name), \(json)::jsonb, \(healthURL), \(Int32(capacity)), \(open), \(worldURL))
                ON CONFLICT (name) DO UPDATE SET addresses = EXCLUDED.addresses, health_url = EXCLUDED.health_url, world_url = EXCLUDED.world_url,
                    capacity = CASE WHEN EXCLUDED.capacity > 0 THEN EXCLUDED.capacity ELSE acro_realms.capacity END, open = EXCLUDED.open
                RETURNING id
                """).first?.decode(Int32.self) ?? 0
            return Int(id)
        }
    }

    /// A realm's status from its health check or heartbeat.
    public func updateRealm(id: Int, online: Bool, population: Int?, capacity: Int?) throws {
        _ = try pool.with { db in
            if online {
                try db.query("""
                    UPDATE acro_realms SET status = 'online', last_seen = now(), population = COALESCE(\(population.map(Int32.init)), population),
                        capacity = COALESCE(\(capacity.map(Int32.init)), capacity) WHERE id = \(Int32(id))
                    """)
            } else {
                try db.query("UPDATE acro_realms SET status = 'offline', population = 0 WHERE id = \(Int32(id))")
            }
        }
    }

    /// A heartbeat from a game server: `body` is `{"realm": "<name>", "population": n, "capacity": n, "time": <unix seconds>}`,
    /// `signature` hex HMAC-SHA256 of the body under the shared token key (so only game servers can send one).
    public func heartbeat(body: [UInt8], signature: String) throws {
        let mac = HMAC<SHA256>.authenticationCode(for: Array("acro-realm-heartbeat".utf8) + body, using: SymmetricKey(data: configuration.tokenKey.bytes))
        guard let given = Self.hexBytes(signature), HMAC<SHA256>.isValidAuthenticationCode(given, authenticating: Array("acro-realm-heartbeat".utf8) + body,
                                                                                        using: SymmetricKey(data: configuration.tokenKey.bytes)) else {
            _ = mac
            throw AuthError(401, "bad_signature", "The heartbeat's signature is wrong.")
        }
        struct Heartbeat: Decodable { var realm: String; var population: Int; var capacity: Int?; var time: Int }
        guard let beat = try? JSONDecoder().decode(Heartbeat.self, from: Data(body)) else { throw AuthError(400, "bad_request", "Malformed heartbeat.") }
        guard abs(Int(Date().timeIntervalSince1970) - beat.time) <= 60 else { throw AuthError(400, "stale", "The heartbeat's time is off by more than a minute.") }
        let id = try pool.with { db in try db.query("SELECT id FROM acro_realms WHERE name = \(beat.realm)").first?.decode(Int32.self) }
        guard let id else { throw AuthError(404, "not_found", "No realm named \(beat.realm).") }
        try updateRealm(id: Int(id), online: true, population: beat.population, capacity: beat.capacity)
    }

    /// The signature `heartbeat` expects (for game servers and tools that send one).
    public static func heartbeatSignature(body: [UInt8], key: NetKey) -> String {
        let mac = HMAC<SHA256>.authenticationCode(for: Array("acro-realm-heartbeat".utf8) + body, using: SymmetricKey(data: key.bytes))
        return Data(mac).map { String(format: "%02x", $0) }.joined()
    }

    // MARK: Characters

    public func characters(of account: AuthenticatedAccount) throws -> [AcroCharacter] {
        try requireVerified(account)
        return try pool.with { db in
            try db.query("""
                SELECT c.id, c.realm_id, r.name, c.name, c.race, c.class, c.appearance::text, c.owner_key, c.last_played_at
                FROM acro_account_characters c JOIN acro_realms r ON r.id = c.realm_id
                WHERE c.account_id = \(Int64(account.accountID)) AND c.deleted_at IS NULL ORDER BY c.id
                """).map(Self.character)
        }
    }

    public func createCharacter(_ new: AcroNewCharacter, for account: AuthenticatedAccount, ip: String?) throws -> AcroCharacter {
        try requireVerified(account)
        let name = try Self.characterName(new.name)
        guard Self.isIdentifier(new.race), configuration.races.isEmpty || configuration.races.contains(new.race) else {
            throw AuthError(400, "invalid_race", configuration.races.isEmpty ? "Pick a race." : "Pick a race: \(configuration.races.joined(separator: ", ")).")
        }
        guard Self.isIdentifier(new.characterClass), configuration.classes.isEmpty || configuration.classes.contains(new.characterClass) else {
            throw AuthError(400, "invalid_class", configuration.classes.isEmpty ? "Pick a class." : "Pick a class: \(configuration.classes.joined(separator: ", ")).")
        }
        guard case .object = new.appearance else { throw AuthError(400, "invalid_appearance", "The appearance must be a JSON object.") }
        let appearance = String(decoding: try JSONEncoder().encode(new.appearance), as: UTF8.self)
        guard appearance.utf8.count <= 4096 else { throw AuthError(400, "invalid_appearance", "The appearance is over 4 KB.") }
        do {
            return try pool.with { db in
                try db.transaction { db in
                    guard let open = try db.query("SELECT open FROM acro_realms WHERE id = \(Int32(new.realmID))").first?.decode(Bool.self) else {
                        throw AuthError(404, "no_realm", "No such realm.")
                    }
                    guard open else { throw AuthError(403, "realm_closed", "That realm is closed to new characters.") }
                    // Serialize creations per account (the count check below).
                    try db.query("SELECT id FROM acro_accounts WHERE id = \(Int64(account.accountID)) FOR UPDATE")
                    let count = try db.query("SELECT count(*) FROM acro_account_characters WHERE account_id = \(Int64(account.accountID)) AND deleted_at IS NULL")
                        .first?.decode(Int64.self) ?? 0
                    guard count < configuration.maxCharactersPerAccount else {
                        throw AuthError(409, "too_many_characters", "You have the most characters an account can have (\(configuration.maxCharactersPerAccount)).")
                    }
                    let id = try db.query("SELECT nextval('acro_account_characters_id_seq')").first?.decode(Int64.self) ?? 0
                    let owner = NetTokenIdentity.ownerKey(characterID: UInt64(id))
                    try db.query("""
                        INSERT INTO acro_account_characters (id, account_id, realm_id, name, name_key, race, class, appearance, owner_key)
                        VALUES (\(id), \(Int64(account.accountID)), \(Int32(new.realmID)), \(name), \(name.lowercased()), \(new.race), \(new.characterClass),
                                \(appearance)::jsonb, \(owner))
                        """)
                    try audit(db, account: Int64(account.accountID), ip: ip, event: "character.created", detail: "\(id) \(name)")
                    return try db.query("""
                        SELECT c.id, c.realm_id, r.name, c.name, c.race, c.class, c.appearance::text, c.owner_key, c.last_played_at
                        FROM acro_account_characters c JOIN acro_realms r ON r.id = c.realm_id WHERE c.id = \(id)
                        """).first.map(Self.character) ?? { throw AuthError.internalError("the new character is missing") }()
                }
            }
        } catch let error as PSQLError where GameDatabase.sqlState(error) == "23505" {
            throw AuthError(409, "name_taken", "\(name) is taken on that realm. Try another name.")
        }
    }

    /// Deletes a character (its name is free again; the game server's records under its owner key stay, unused).
    public func deleteCharacter(id: UInt64, for account: AuthenticatedAccount, ip: String?) throws {
        try requireVerified(account)
        let deleted = try pool.with { db in
            let rows = try db.query("""
                UPDATE acro_account_characters SET deleted_at = now() WHERE id = \(Int64(id)) AND account_id = \(Int64(account.accountID)) AND deleted_at IS NULL
                RETURNING id
                """)
            let found = rows.first != nil
            if found { try audit(db, account: Int64(account.accountID), ip: ip, event: "character.deleted", detail: "\(id)") }
            return found
        }
        guard deleted else { throw AuthError.notFound }
    }

    /// A connect token for one of the account's characters, for its realm's game servers. Only the
    /// account that owns the character gets one.
    public func select(characterID: UInt64, for account: AuthenticatedAccount, ip: String?) throws -> AcroSelection {
        try requireVerified(account)
        try checkAccountBan(accountID: Int64(account.accountID), ip: ip)
        let row = try pool.with { db in
            try db.query("""
                SELECT c.id, c.realm_id, r.name, c.name, c.race, c.class, c.appearance::text, c.owner_key, c.last_played_at,
                       r.addresses::text, r.status, r.population, r.capacity, r.open, r.world_url
                FROM acro_account_characters c JOIN acro_realms r ON r.id = c.realm_id
                WHERE c.id = \(Int64(characterID)) AND c.account_id = \(Int64(account.accountID)) AND c.deleted_at IS NULL
                """).first.map { row -> (AcroCharacter, String, String, Int32, Int32, Bool, String?) in
                    let columns = try row.decode((Int64, Int32, String, String, String, String, String, String, Date?, String, String, Int32, Int32, Bool,
                                                  String?).self)
                    return (try Self.character(row), columns.9, columns.10, columns.11, columns.12, columns.13, columns.14)
                }
        }
        guard let (character, addressesJSON, status, population, capacity, open, worldURL) = row else { throw AuthError.notFound }
        guard open else { throw AuthError(503, "realm_closed", "\(character.realm) is closed.") }
        guard status != "offline" else { throw AuthError(503, "realm_offline", "\(character.realm) is offline. Try again soon.", retryAfter: 30) }
        guard capacity <= 0 || population < capacity else { throw AuthError(503, "realm_full", "\(character.realm) is full. Try again soon.", retryAfter: 30) }
        var addresses = (try? JSONDecoder().decode([String].self, from: Data(addressesJSON.utf8))) ?? []
        // A multi-zone realm: the token names the zone server that owns the character now.
        if let worldURL, !worldURL.isEmpty {
            guard let zone = locate(owner: character.ownerKey, worldURL: worldURL) else {
                throw AuthError(503, "realm_offline", "\(character.realm)'s zone servers aren't answering. Try again soon.", retryAfter: 10)
            }
            addresses = zone
        }
        let identity = NetTokenIdentity(accountID: account.accountID, characterID: character.id, realmID: UInt32(character.realmID),
                                        ownerKey: character.ownerKey, characterName: character.name,
                                        appearance: Self.compactAppearance(character), role: try role(accountID: account.accountID))
        let token: NetConnectToken
        do {
            token = try issuer.issue(clientID: account.accountID, serverAddresses: addresses, userData: identity.encoded(),
                                     validFor: configuration.connectTokenLifetime)
        } catch {
            throw AuthError.internalError("the realm's addresses can't go in a token")
        }
        _ = try pool.with { db in
            try db.query("UPDATE acro_account_characters SET last_played_at = now() WHERE id = \(Int64(character.id))")
            try audit(db, account: Int64(account.accountID), ip: ip, event: "character.selected", detail: "\(character.id)")
        }
        log.info("character.selected", ["account": .int(Int(account.accountID)), "character": .int(Int(character.id)), "realm": .int(character.realmID)])
        return AcroSelection(character: character, token: token.hex, servers: addresses, expiresAt: Int(token.expireTime))
    }

    /// The character's stored appearance JSON as a `CharacterAppearance` in its compact form for
    /// the connect token (the race from the character when the JSON has none); empty when the JSON
    /// isn't an appearance. The game server validates it against its races.
    static func compactAppearance(_ character: AcroCharacter) -> [UInt8] {
        guard case .object(var fields) = character.appearance, !fields.isEmpty else { return [] }
        if fields["race"] == nil { fields["race"] = .string(character.race) }
        guard let data = try? JSONEncoder().encode(JSONValue.object(fields)),
              let appearance = try? JSONDecoder().decode(CharacterAppearance.self, from: data) else { return [] }
        return appearance.compactBytes
    }

    /// The addresses of the zone server owning `owner`, from the realm's world service
    /// (`GET /v1/locate`, signed with the token key; ACRO_NEEDS 16). Nil when it doesn't answer.
    func locate(owner: String, worldURL: String) -> [String]? {
        let time = String(Int(Date().timeIntervalSince1970))
        let signature = NetServiceSignature.sign(key: configuration.tokenKey, context: "acro-world-locate", message: "\(owner)|\(time)")
        let query = "owner=\(owner.addingPercentEncoding(withAllowedCharacters: .alphanumerics) ?? owner)&time=\(time)&sig=\(signature)"
        guard let url = URL(string: (worldURL.hasSuffix("/") ? String(worldURL.dropLast()) : worldURL) + "/v1/locate?" + query) else { return nil }
        let box = LocateBox()
        let done = DispatchSemaphore(value: 0)
        var request = URLRequest(url: url)
        request.timeoutInterval = 3
        URLSession.shared.dataTask(with: request) { data, response, _ in
            if (response as? HTTPURLResponse)?.statusCode == 200, let data,
               let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any], let text = json["addresses"] as? String {
                box.set(text.split(separator: ",").map(String.init))
            }
            done.signal()
        }.resume()
        _ = done.wait(timeout: .now() + 4)
        return box.value
    }

    // MARK: Bans

    /// Bans an account (by id) and/or an address or network ("203.0.113.7", "203.0.113.0/24") for
    /// `seconds` (nil: until lifted). Banning an account also ends its sessions. Returns the ban's id.
    @discardableResult
    public func ban(accountID: UInt64? = nil, ip: String? = nil, reason: String, seconds: Int? = nil, by: String = "admin") throws -> Int64 {
        guard accountID != nil || ip != nil else { throw AuthError(400, "bad_request", "Ban an account, an address, or both.") }
        return try pool.with { db in
            try db.transaction { db in
                let id = try db.query("""
                    INSERT INTO acro_bans (account_id, ip, reason, expires_at, created_by)
                    VALUES (\(accountID.map(Int64.init)), \(ip)::cidr, \(reason), \(seconds.map { Date().addingTimeInterval(Double($0)) }), \(by))
                    RETURNING id
                    """).first?.decode(Int64.self) ?? 0
                if let accountID {
                    try db.query("UPDATE acro_sessions SET revoked_at = now() WHERE account_id = \(Int64(accountID)) AND revoked_at IS NULL")
                }
                try audit(db, account: accountID.map(Int64.init), ip: ip, event: "ban", detail: "\(id): \(reason)")
                return id
            }
        }
    }

    public func liftBan(id: Int64) throws {
        try pool.with { db in
            try db.query("UPDATE acro_bans SET lifted_at = now() WHERE id = \(id) AND lifted_at IS NULL")
            try audit(db, account: nil, ip: nil, event: "ban.lifted", detail: "\(id)")
        }
    }

    /// The account id for an email (admin tools).
    public func accountID(email: String) throws -> UInt64? {
        try pool.with { db in
            try db.query("SELECT id FROM acro_accounts WHERE email_key = \(email.trimmingCharacters(in: .whitespaces).lowercased())").first?.decode(Int64.self)
        }.map(UInt64.init)
    }

    // MARK: Plumbing

    private func limit(_ limiter: RateLimiter, ip: String?, what: String) throws {
        if let wait = limiter.hit(ip ?? "unknown") {
            throw AuthError(429, "rate_limited", "Too many \(what) from your address. Try again in \(Self.minutes(wait)).", retryAfter: wait)
        }
    }

    private func checkAddressBan(ip: String?) throws {
        guard let ip else { return }
        if let ban = try pool.with({ db in try activeBan(db, accountID: nil, ip: ip) }) { throw ban }
    }

    func checkAccountBan(accountID: Int64, ip: String? = nil) throws {
        if let ban = try pool.with({ db in try activeBan(db, accountID: accountID, ip: ip) }) { throw ban }
    }

    /// The ban in force for the account or address, as the error to answer with.
    private func activeBan(_ db: GameDatabase, accountID: Int64?, ip: String?) throws -> AuthError? {
        let address = ip.flatMap { Self.isIPAddress($0) ? $0 : nil }
        guard accountID != nil || address != nil else { return nil }
        let row = try db.query("""
            SELECT reason, expires_at FROM acro_bans WHERE lifted_at IS NULL AND (expires_at IS NULL OR expires_at > now())
              AND ((\(accountID)::bigint IS NOT NULL AND account_id = \(accountID)::bigint) OR (\(address)::inet IS NOT NULL AND ip >>= \(address)::inet))
            ORDER BY expires_at DESC NULLS FIRST LIMIT 1
            """).first.map { try $0.decode((String, Date?).self) }
        guard let (reason, expires) = row else { return nil }
        let until = expires.map { " until \(ISO8601DateFormatter().string(from: $0))" } ?? ""
        return AuthError(403, "banned", "This account or address is banned\(until): \(reason)",
                         retryAfter: expires.map { max(1, Int($0.timeIntervalSinceNow.rounded(.up))) })
    }

    private func requireVerified(_ account: AuthenticatedAccount) throws {
        if configuration.requireVerification, !account.verified {
            throw AuthError(403, "email_unverified", "Verify your email first: enter the code we sent to \(Self.mask(email: account.email)).")
        }
    }

    private func checkPassword(_ password: String, email: String) throws {
        guard password.count >= configuration.minimumPasswordLength else {
            throw AuthError(400, "weak_password", "Use a password of at least \(configuration.minimumPasswordLength) characters.")
        }
        guard password.utf8.count <= PasswordHasher.maxPasswordBytes else {
            throw AuthError(400, "weak_password", "That password is too long (at most \(PasswordHasher.maxPasswordBytes) bytes).")
        }
        guard password.lowercased() != email.lowercased(), Set(password).count > 2 else {
            throw AuthError(400, "weak_password", "Pick a password that is harder to guess.")
        }
    }

    /// Runs a password hash with at most `concurrentHashes` at once.
    private func hashed<T>(_ body: () throws -> T) throws -> T {
        hashing.wait()
        defer { hashing.signal() }
        return try body()
    }

    private func createSession(_ db: GameDatabase, accountID: Int64, email: String, verified: Bool, ip: String?, device: String?) throws -> AcroSession {
        let access = Self.randomToken(), refresh = Self.randomToken()
        try db.query("""
            INSERT INTO acro_sessions (account_id, access_hash, refresh_hash, access_expires, refresh_expires, ip, device)
            VALUES (\(accountID), \(Self.digest(access)), \(Self.digest(refresh)), now() + make_interval(secs => \(Double(configuration.accessLifetime))),
                    now() + make_interval(secs => \(Double(configuration.refreshLifetime))), \(ip), \(device.map { String($0.prefix(64)) }))
            """)
        return AcroSession(accountID: UInt64(accountID), email: email, accessToken: access, refreshToken: refresh,
                           expiresIn: configuration.accessLifetime, refreshExpiresIn: configuration.refreshLifetime, verified: verified)
    }

    func audit(_ db: GameDatabase, account: Int64?, ip: String?, event: String, detail: String = "") throws {
        try db.query("INSERT INTO acro_auth_audit (account_id, ip, event, detail) VALUES (\(account), \(ip), \(event), \(detail))")
    }

    private func sendVerification(to email: String, code: String) {
        do {
            try mailer.send(to: email, subject: "Your verification code", body: "Your code is \(code). It expires in \(configuration.verificationLifetime / 3600) hours.")
        } catch {
            log.error("mail.failed", ["to": .string(Self.mask(email: email)), "error": .string("\(error)")])
        }
    }

    static func character(_ row: PostgresRow) throws -> AcroCharacter {
        let (id, realmID, realm, name, race, characterClass, appearance, owner, lastPlayed) =
            try row.decode((Int64, Int32, String, String, String, String, String, String, Date?).self)
        return AcroCharacter(id: UInt64(id), realmID: Int(realmID), realm: realm, name: name, race: race, characterClass: characterClass,
                             appearance: (try? JSONDecoder().decode(JSONValue.self, from: Data(appearance.utf8))) ?? .object([:]),
                             ownerKey: owner, lastPlayed: lastPlayed.map { Int($0.timeIntervalSince1970) })
    }

    // MARK: Helpers

    /// 32 random bytes from the system's CSPRNG, base64url (43 characters).
    static func randomToken() -> String {
        var generator = SystemRandomNumberGenerator()
        let bytes = (0..<32).map { _ in UInt8.random(in: 0...255, using: &generator) }
        return Data(bytes).base64EncodedString().replacingOccurrences(of: "+", with: "-").replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }

    /// 8 characters from an alphabet without look-alikes (about 40 bits).
    static func verificationCode() -> String {
        let alphabet = Array("ABCDEFGHJKLMNPQRSTUVWXYZ23456789")
        var generator = SystemRandomNumberGenerator()
        return String((0..<8).map { _ in alphabet[Int.random(in: 0..<alphabet.count, using: &generator)] })
    }

    /// SHA-256 of a token, hex: what the database stores instead of the token.
    static func digest(_ token: String) -> String {
        SHA256.hash(data: Array(token.utf8)).map { String(format: "%02x", $0) }.joined()
    }

    static func constantTimeEqual(_ a: String, _ b: String) -> Bool {
        let x = Array(a.utf8), y = Array(b.utf8)
        guard x.count == y.count else { return false }
        var difference: UInt8 = 0
        for i in 0..<x.count { difference |= x[i] ^ y[i] }
        return difference == 0
    }

    static func hexBytes(_ hex: String) -> [UInt8]? {
        let digits = Array(hex.utf8)
        guard digits.count % 2 == 0, digits.count <= 128 else { return nil }
        var bytes: [UInt8] = []
        var i = 0
        while i < digits.count {
            guard let byte = UInt8(String(decoding: digits[i..<i + 2], as: UTF8.self), radix: 16) else { return nil }
            bytes.append(byte)
            i += 2
        }
        return bytes
    }

    static func isPlausibleEmail(_ email: String) -> Bool {
        guard email.utf8.count <= 254, let at = email.lastIndex(of: "@") else { return false }
        let local = email[..<at], domain = email[email.index(after: at)...]
        return !local.isEmpty && local.count <= 64 && domain.contains(".") && !domain.hasPrefix(".") && !domain.hasSuffix(".")
            && !email.contains(where: { $0.isWhitespace || $0 == "<" || $0 == ">" || $0 == "\"" })
    }

    /// "a***@example.com": an email for logs.
    public static func mask(email: String) -> String {
        guard let at = email.lastIndex(of: "@"), let first = email.first else { return "***" }
        return "\(first)***\(email[at...])"
    }

    /// A character name: 2-16 letters, first one capitalized.
    static func characterName(_ raw: String) throws -> String {
        let name = raw.trimmingCharacters(in: .whitespaces)
        guard (2...16).contains(name.count), name.allSatisfy(\.isLetter) else {
            throw AuthError(400, "invalid_name", "A name is 2 to 16 letters, nothing else.")
        }
        return name.prefix(1).uppercased() + name.dropFirst().lowercased()
    }

    static func isIdentifier(_ text: String) -> Bool {
        (1...32).contains(text.count) && text.allSatisfy { $0.isASCII && ($0.isLetter || $0.isNumber || $0 == "_" || $0 == "-") }
    }

    static func isIPAddress(_ text: String) -> Bool {
        NetAddress(host: text, port: 0) != nil
    }

    static func minutes(_ seconds: Int) -> String {
        seconds < 60 ? "\(max(1, seconds)) seconds" : seconds < 120 ? "a minute" : "\((seconds + 59) / 60) minutes"
    }
}

/// A few database connections, each used by one caller at a time.
final class DatabasePool: @unchecked Sendable {
    private let connections: [GameDatabase]
    private var free: [Int]
    private let lock = NSLock()
    private let available: DispatchSemaphore

    init(_ connections: [GameDatabase]) {
        self.connections = connections
        free = Array(connections.indices)
        available = DispatchSemaphore(value: connections.count)
    }

    /// Called with the seconds each use took (metrics).
    var observe: (@Sendable (Double) -> Void)?

    func with<T>(_ body: (GameDatabase) throws -> T) throws -> T {
        let started = Date().timeIntervalSince1970
        defer { observe?(Date().timeIntervalSince1970 - started) }
        available.wait()
        let index = lock.withLock { free.removeLast() }
        defer {
            lock.withLock { free.append(index) }
            available.signal()
        }
        do {
            return try body(connections[index])
        } catch let error as AuthError {
            throw error
        } catch let error as PSQLError {
            throw error
        } catch let error as GameDatabaseError {
            throw AuthError(503, "unavailable", "The login service can't reach its database. Try again soon. (\(error.message))")
        }
    }

    func close() { for connection in connections { connection.close() } }
}

/// Requests per key in a sliding window (in memory: one service process).
final class RateLimiter: @unchecked Sendable {
    let limit: Int
    let window: Double
    private var hits: [String: [Double]] = [:]
    private let lock = NSLock()
    private var calls = 0

    init(limit: Int, window: Double) {
        self.limit = limit
        self.window = window
    }

    /// Counts a request; nil when it is allowed, else seconds until it would be.
    func hit(_ key: String, now: Double = Date().timeIntervalSince1970) -> Int? {
        lock.withLock {
            calls += 1
            if calls % 1000 == 0 { hits = hits.filter { $0.value.last.map { now - $0 < window } ?? false } }
            var list = (hits[key] ?? []).filter { now - $0 < window }
            if list.count >= limit {
                hits[key] = list
                return max(1, Int((list[0] + window - now).rounded(.up)))
            }
            list.append(now)
            hits[key] = list
            return nil
        }
    }
}

/// The world service's answer, across URLSession's thread.
final class LocateBox: @unchecked Sendable {
    private let lock = NSLock()
    private var stored: [String]?
    func set(_ value: [String]) { lock.lock(); stored = value; lock.unlock() }
    var value: [String]? { lock.lock(); defer { lock.unlock() }; return stored }
}
