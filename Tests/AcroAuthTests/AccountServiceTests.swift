import Foundation
import Testing
@testable import AcroAuth
@testable import Engine
@testable import EngineDB
@testable import EngineNet

// The account service (docs/Accounts.md). Password hashing runs without a database; the rest
// needs one: set ACRO_TEST_DATABASE_URL (a throwaway PostgreSQL, e.g. the Docker line in
// docs/Server.md "Database"); without it those tests are skipped. Each test uses its own emails
// and realm names, so they don't clean up after each other.

/// Collects log lines and mails.
final class Capture: @unchecked Sendable, AccountMailer {
    private let lock = NSLock()
    private var storedLines: [String] = []
    private var storedMails: [(to: String, body: String)] = []
    var lines: [String] { lock.withLock { storedLines } }
    var mails: [(to: String, body: String)] { lock.withLock { storedMails } }
    func append(_ line: String) { lock.withLock { storedLines.append(line) } }
    func send(to address: String, subject: String, body: String) throws { lock.withLock { storedMails.append((address, body)) } }
    var log: ServerLog { ServerLog(format: .json, write: { [self] in append($0) }) }
}

enum AuthTestDB {
    static let url: String? = {
        guard let url = ProcessInfo.processInfo.environment["ACRO_TEST_DATABASE_URL"], !url.isEmpty else { return nil }
        let db = GameDatabase(url: (try? GameDatabaseURL(url)) ?? GameDatabaseURL())
        db.connectTimeout = 2
        defer { db.close() }
        return (try? db.connect()) != nil ? url : nil
    }()
    static var available: Bool { url != nil }

    static func unique(_ prefix: String) -> String { "\(prefix)\(UUID().uuidString.prefix(8).lowercased())" }
    static func email() -> String { "\(unique("player-"))@example.com" }

    static func service(_ capture: Capture, key: NetKey = NetKey.random(), configure: (inout AccountServiceConfiguration) -> Void = { _ in }) throws -> AccountService {
        var configuration = AccountServiceConfiguration(tokenKey: key)
        configuration.passwords = .testing
        configuration.loginsPerAddress = 1000
        configuration.registrationsPerAddress = 1000
        configure(&configuration)
        return try AccountService(databaseURL: url!, configuration: configuration, mailer: capture, log: capture.log, connections: 2)
    }
}

@Suite struct PasswordHasherTests {
    /// The reference implementation's own test vectors (phc-winner-argon2 src/test.c).
    @Test func matchesTheReferenceVectors() throws {
        let small = PasswordHasher(parameters: .init(memoryKiB: 256, iterations: 2, parallelism: 1))
        #expect(try small.hash("password", salt: Array("somesalt".utf8))
                == "$argon2id$v=19$m=256,t=2,p=1$c29tZXNhbHQ$nf65EOgLrQMR/uIPnA4rEsF5h7TKyQwu9U1bMCHGi/4")
        let standard = PasswordHasher(parameters: .init(memoryKiB: 65536, iterations: 2, parallelism: 1))
        #expect(try standard.hash("password", salt: Array("somesalt".utf8))
                == "$argon2id$v=19$m=65536,t=2,p=1$c29tZXNhbHQ$CTFhFdXPJO1aFaMaO6Mm5c8y7cJHAph8ArZWb2GRPPc")
        #expect(standard.verify("password", encoded: "$argon2id$v=19$m=256,t=2,p=2$c29tZXNhbHQ$bQk8UB/VmZZF4Oo79iDXuL5/0ttZwg2f/5U52iv1cDc"))
    }

    @Test func saltsAreRandomAndVerificationAndRehashWork() throws {
        let hasher = PasswordHasher(parameters: .testing)
        let a = try hasher.hash("correct horse"), b = try hasher.hash("correct horse")
        #expect(a != b, "a new salt each time")
        #expect(a.hasPrefix("$argon2id$v=19$m=256,t=1,p=1$"))
        #expect(hasher.verify("correct horse", encoded: a) && hasher.verify("correct horse", encoded: b))
        #expect(!hasher.verify("correct horsE", encoded: a))
        #expect(!hasher.verify("correct horse", encoded: "$argon2i$v=19$m=256,t=1,p=1$c29tZXNhbHQ$AAAA"))
        #expect(!hasher.verify("correct horse", encoded: "garbage"))
        #expect(!hasher.needsRehash(a))
        #expect(PasswordHasher(parameters: .standard).needsRehash(a))
        #expect(PasswordHasher.Parameters(text: "m=65536,t=3,p=2") == .init(memoryKiB: 65536, iterations: 3, parallelism: 2))
        #expect(PasswordHasher.Parameters(text: "m=1,t=0") == nil)
        // The default parameters take a noticeable but bounded time.
        let start = Date()
        _ = try PasswordHasher().hash("a password of some length")
        let seconds = Date().timeIntervalSince(start)
        #expect(seconds > 0.005 && seconds < 2, "\(seconds) s for the default parameters")
    }

    @Test func helpers() throws {
        #expect(AccountService.mask(email: "alice@example.com") == "a***@example.com")
        #expect(AccountService.isPlausibleEmail("a.b+c@example.co.uk") && !AccountService.isPlausibleEmail("nope") && !AccountService.isPlausibleEmail("a@b"))
        #expect(try AccountService.characterName("tHRALL") == "Thrall")
        #expect(throws: AuthError.self) { try AccountService.characterName("X") }
        #expect(throws: AuthError.self) { try AccountService.characterName("Robert'); DROP") }
        #expect(AccountService.randomToken().count == 43 && AccountService.randomToken() != AccountService.randomToken())
        #expect(AccountService.digest("x").count == 64)
        #expect(AccountService.constantTimeEqual("abc", "abc") && !AccountService.constantTimeEqual("abc", "abd") && !AccountService.constantTimeEqual("abc", "ab"))
        let limiter = RateLimiter(limit: 3, window: 10)
        #expect((0..<3).allSatisfy { _ in limiter.hit("ip", now: 100) == nil })
        #expect(limiter.hit("ip", now: 101) == 9)
        #expect(limiter.hit("other", now: 101) == nil)
        #expect(limiter.hit("ip", now: 110.5) == nil)
        let identity = NetTokenIdentity(accountID: 7, characterID: 42, realmID: 3, ownerKey: "character-42", characterName: "Thrall")
        #expect(NetTokenIdentity(userData: identity.encoded()) == identity)
        #expect(NetTokenIdentity(userData: [1, 2, 3]) == nil)
        #expect(identity.encoded().count <= NetConnectToken.maxUserData)
    }
}

@Suite(.serialized) struct AccountServiceTests {
    @Test(.enabled(if: AuthTestDB.available)) func registerLoginRefreshLogout() throws {
        let capture = Capture()
        let service = try AuthTestDB.service(capture)
        defer { service.close() }
        let email = AuthTestDB.email()
        let password = "hunter2-but-longer"
        let session = try service.register(email: email.uppercased(), password: password, ip: "203.0.113.5", device: "test")
        #expect(session.verified && session.accessToken.count == 43 && session.refreshToken != session.accessToken)
        #expect(throws: AuthError.self) { try service.register(email: email, password: password, ip: "203.0.113.5", device: nil) }  // taken, any case
        #expect((try? service.register(email: AuthTestDB.email(), password: "short", ip: nil, device: nil)) == nil)
        #expect(try service.authenticate(accessToken: session.accessToken).accountID == session.accountID)
        let again = try service.login(email: email, password: password, ip: "203.0.113.5", device: nil)
        #expect(again.accountID == session.accountID && again.accessToken != session.accessToken)
        do {
            _ = try service.login(email: email, password: "wrong password", ip: nil, device: nil)
            Issue.record("a wrong password logged in")
        } catch let error as AuthError { #expect(error.code == "invalid_credentials") }
        do {
            _ = try service.login(email: AuthTestDB.email(), password: password, ip: nil, device: nil)
            Issue.record("an unknown email logged in")
        } catch let error as AuthError { #expect(error.code == "invalid_credentials", "the same answer as a wrong password") }

        // Refresh rotates: the old refresh token is refused, and presenting it again revokes the session.
        let refreshed = try service.refresh(refreshToken: again.refreshToken, ip: nil, device: nil)
        #expect(refreshed.accessToken != again.accessToken)
        #expect((try? service.authenticate(accessToken: refreshed.accessToken)) != nil)
        #expect((try? service.authenticate(accessToken: again.accessToken)) == nil, "the old access token ended with the refresh")
        do {
            _ = try service.refresh(refreshToken: again.refreshToken, ip: nil, device: nil)
            Issue.record("a used refresh token worked")
        } catch let error as AuthError { #expect(error.code == "session_revoked") }
        #expect((try? service.authenticate(accessToken: refreshed.accessToken)) == nil, "reuse revoked the session")
        #expect((try? service.refresh(refreshToken: refreshed.refreshToken, ip: nil, device: nil)) == nil)

        // Logout ends a session (others stay).
        let account = try service.authenticate(accessToken: session.accessToken)
        try service.logout(account)
        #expect((try? service.authenticate(accessToken: session.accessToken)) == nil)

        // The database holds no token or password, only hashes; the log has neither either.
        let rows = try GameDatabase(url: try GameDatabaseURL(AuthTestDB.url!)).query(
            "SELECT access_hash, refresh_hash FROM acro_sessions WHERE account_id = \(Int64(session.accountID))").map { try $0.decode((String, String).self) }
        #expect(!rows.isEmpty && rows.allSatisfy { $0.0.count == 64 && $0.1.count == 64 })
        #expect(!rows.contains { $0.0 == session.accessToken || $0.1 == session.refreshToken })
        let log = capture.lines.joined(separator: "\n")
        for secret in [password, session.accessToken, session.refreshToken, again.refreshToken, email] { #expect(!log.contains(secret)) }
    }

    @Test(.enabled(if: AuthTestDB.available)) func lockoutAndAddressRateLimit() throws {
        let capture = Capture()
        let service = try AuthTestDB.service(capture) {
            $0.lockoutThreshold = 3
            $0.lockoutSeconds = 60
            $0.loginsPerAddress = 6
        }
        defer { service.close() }
        let email = AuthTestDB.email()
        _ = try service.register(email: email, password: "a good password", ip: "198.51.100.1", device: nil)
        var codes: [String] = []
        for _ in 0..<4 {
            do { _ = try service.login(email: email, password: "nope nope", ip: "198.51.100.1", device: nil) } catch let error as AuthError { codes.append(error.code) }
        }
        #expect(codes == ["invalid_credentials", "invalid_credentials", "invalid_credentials", "locked"])
        // Locked even with the right password, from anywhere.
        do {
            _ = try service.login(email: email, password: "a good password", ip: "198.51.100.2", device: nil)
            Issue.record("a locked account logged in")
        } catch let error as AuthError { #expect(error.code == "locked" && (error.retryAfter ?? 0) > 50) }
        // The address limit: 6 attempts per window from one address, whatever the account.
        for _ in 0..<2 { _ = try? service.login(email: AuthTestDB.email(), password: "x x x x x", ip: "198.51.100.1", device: nil) }
        do {
            _ = try service.login(email: AuthTestDB.email(), password: "x x x x x", ip: "198.51.100.1", device: nil)
            Issue.record("the address limit didn't apply")
        } catch let error as AuthError { #expect(error.code == "rate_limited" && error.status == 429) }
        #expect(capture.lines.contains { $0.contains("account.locked") })
    }

    @Test(.enabled(if: AuthTestDB.available)) func bansOfAccountsAndAddresses() throws {
        let capture = Capture()
        let service = try AuthTestDB.service(capture)
        defer { service.close() }
        let email = AuthTestDB.email()
        let session = try service.register(email: email, password: "a good password", ip: nil, device: nil)
        let ban = try service.ban(accountID: session.accountID, reason: "botting", seconds: 3600)
        #expect((try? service.authenticate(accessToken: session.accessToken)) == nil, "a ban ends the sessions")
        do {
            _ = try service.login(email: email, password: "a good password", ip: nil, device: nil)
            Issue.record("a banned account logged in")
        } catch let error as AuthError { #expect(error.code == "banned" && error.message.contains("botting") && (error.retryAfter ?? 0) > 3500) }
        try service.liftBan(id: ban)
        #expect((try? service.login(email: email, password: "a good password", ip: nil, device: nil)) != nil)
        // An expired ban doesn't count.
        try service.ban(accountID: session.accountID, reason: "old", seconds: -10)
        #expect((try? service.login(email: email, password: "a good password", ip: nil, device: nil)) != nil)
        // A network ban covers its addresses, not others.
        let net = "192.0.2.\(Int.random(in: 0...200))"
        let networkBan = try service.ban(ip: "\(net)/32", reason: "abuse")
        do {
            _ = try service.login(email: email, password: "a good password", ip: net, device: nil)
            Issue.record("a banned address logged in")
        } catch let error as AuthError { #expect(error.code == "banned") }
        #expect((try? service.register(email: AuthTestDB.email(), password: "a good password", ip: net, device: nil)) == nil)
        #expect((try? service.login(email: email, password: "a good password", ip: "198.51.100.77", device: nil)) != nil)
        try service.liftBan(id: networkBan)
    }

    @Test(.enabled(if: AuthTestDB.available)) func charactersNamesAndSelection() throws {
        let capture = Capture()
        let key = NetKey.random()
        let service = try AuthTestDB.service(capture, key: key) {
            $0.races = ["human", "orc"]
            $0.classes = ["warrior", "mage"]
            $0.maxCharactersPerAccount = 3
        }
        defer { service.close() }
        let realmA = try service.upsertRealm(name: AuthTestDB.unique("Realm-"), addresses: ["127.0.0.1:7777", "ws://127.0.0.1:7778"], capacity: 100)
        let realmB = try service.upsertRealm(name: AuthTestDB.unique("Realm-"), addresses: ["127.0.0.1:7787"])
        let alice = try service.authenticate(accessToken: try service.register(email: AuthTestDB.email(), password: "a good password", ip: nil, device: nil).accessToken)
        let bob = try service.authenticate(accessToken: try service.register(email: AuthTestDB.email(), password: "a good password", ip: nil, device: nil).accessToken)
        let name = "Zed" + String(UUID().uuidString.filter(\.isLetter).prefix(8)).lowercased()
        let made = try service.createCharacter(AcroNewCharacter(realmID: realmA, name: name.lowercased(), race: "orc", characterClass: "warrior",
                                                                appearance: .object(["skin": .string("green"), "height": .double(1.9)])), for: alice, ip: nil)
        #expect(made.name == name && made.ownerKey == "character-\(made.id)" && made.appearance == .object(["skin": .string("green"), "height": .double(1.9)]))
        // Names are unique per realm, ignoring case; another realm may reuse one.
        do {
            _ = try service.createCharacter(AcroNewCharacter(realmID: realmA, name: name.uppercased(), race: "human", characterClass: "mage"), for: bob, ip: nil)
            Issue.record("a taken name was accepted")
        } catch let error as AuthError { #expect(error.code == "name_taken") }
        let other = try service.createCharacter(AcroNewCharacter(realmID: realmB, name: name, race: "human", characterClass: "mage"), for: bob, ip: nil)
        for (new, code) in [(AcroNewCharacter(realmID: realmA, name: "Ok", race: "elf", characterClass: "mage"), "invalid_race"),
                            (AcroNewCharacter(realmID: realmA, name: "Ok", race: "orc", characterClass: "bard"), "invalid_class"),
                            (AcroNewCharacter(realmID: realmA, name: "N0pe", race: "orc", characterClass: "mage"), "invalid_name"),
                            (AcroNewCharacter(realmID: 999_999, name: "Okay", race: "orc", characterClass: "mage"), "no_realm"),
                            (AcroNewCharacter(realmID: realmA, name: "Okay", race: "orc", characterClass: "mage", appearance: .array([])), "invalid_appearance")] {
            do {
                _ = try service.createCharacter(new, for: alice, ip: nil)
                Issue.record("\(code) wasn't refused")
            } catch let error as AuthError { #expect(error.code == code) }
        }
        #expect(try service.characters(of: alice).map(\.id) == [made.id])
        #expect(try service.characters(of: bob).map(\.id) == [other.id])

        // Selecting: a token sealed with the shared key, for the realm's servers, naming the character's owner key.
        let selection = try service.select(characterID: made.id, for: alice, ip: nil)
        #expect(selection.servers == ["127.0.0.1:7777", "ws://127.0.0.1:7778"])
        let token = try selection.connectToken()
        let contents = try NetConnectTokenValidator(key: key, protocolID: DedicatedServerOptions.defaultTokenProtocolID).validate(token).get()
        #expect(contents.clientID == alice.accountID)
        #expect(NetTokenIdentity(userData: contents.userData) == NetTokenIdentity(accountID: alice.accountID, characterID: made.id, realmID: UInt32(realmA),
                                                                                  ownerKey: made.ownerKey, characterName: name,
                                                                                  appearance: AccountService.compactAppearance(made)))
        #expect(NetGameplayServer.ownerName(client: NetClientID(1), token: contents) == made.ownerKey)
        #expect(selection.expiresAt > Int(Date().timeIntervalSince1970))
        #expect(throws: (any Error).self) { try NetConnectTokenValidator(key: NetKey.random(), protocolID: DedicatedServerOptions.defaultTokenProtocolID).validate(token).get() }
        // Only its account can select (or delete) a character.
        for attempt in [{ _ = try service.select(characterID: made.id, for: bob, ip: nil) }, { try service.deleteCharacter(id: made.id, for: bob, ip: nil) }] {
            do {
                try attempt()
                Issue.record("another account used the character")
            } catch let error as AuthError { #expect(error.code == "not_found") }
        }
        // Realm status gates selection.
        try service.updateRealm(id: realmA, online: false, population: nil, capacity: nil)
        do {
            _ = try service.select(characterID: made.id, for: alice, ip: nil)
            Issue.record("an offline realm was selected")
        } catch let error as AuthError { #expect(error.code == "realm_offline") }
        try service.updateRealm(id: realmA, online: true, population: 100, capacity: 100)
        #expect((try? service.select(characterID: made.id, for: alice, ip: nil)) == nil, "full")
        try service.updateRealm(id: realmA, online: true, population: 3, capacity: 100)
        #expect(try service.realms().first { $0.id == realmA } == AcroRealm(id: realmA, name: made.realm, status: "online", population: 3, capacity: 100))
        // The cap, and deleting frees the name.
        _ = try service.createCharacter(AcroNewCharacter(realmID: realmA, name: "Second" + name.suffix(6), race: "human", characterClass: "mage"), for: alice, ip: nil)
        _ = try service.createCharacter(AcroNewCharacter(realmID: realmA, name: "Third" + name.suffix(6), race: "human", characterClass: "mage"), for: alice, ip: nil)
        do {
            _ = try service.createCharacter(AcroNewCharacter(realmID: realmA, name: "Fourth" + name.suffix(6), race: "human", characterClass: "mage"), for: alice, ip: nil)
            Issue.record("over the character cap")
        } catch let error as AuthError { #expect(error.code == "too_many_characters") }
        try service.deleteCharacter(id: made.id, for: alice, ip: nil)
        #expect(!(try service.characters(of: alice)).contains { $0.id == made.id })
        let reborn = try service.createCharacter(AcroNewCharacter(realmID: realmA, name: name, race: "orc", characterClass: "warrior"), for: alice, ip: nil)
        #expect(reborn.id != made.id && reborn.ownerKey != made.ownerKey, "a new character, not the deleted one's records")
        #expect((try? service.select(characterID: made.id, for: alice, ip: nil)) == nil)
    }

    @Test(.enabled(if: AuthTestDB.available)) func emailVerification() throws {
        let capture = Capture()
        let service = try AuthTestDB.service(capture) { $0.requireVerification = true }
        defer { service.close() }
        let email = AuthTestDB.email()
        let session = try service.register(email: email, password: "a good password", ip: nil, device: nil)
        #expect(!session.verified)
        let account = try service.authenticate(accessToken: session.accessToken)
        do {
            _ = try service.characters(of: account)
            Issue.record("an unverified account listed characters")
        } catch let error as AuthError { #expect(error.code == "email_unverified") }
        let mail = try #require(capture.mails.last)
        #expect(mail.to == email)
        let code = try #require(mail.body.split(separator: " ").first { $0.count == 9 && $0.hasSuffix(".") }).dropLast()
        #expect((try? service.verify(email: email, code: "WRONGCOD", ip: nil, device: nil)) == nil)
        let verified = try service.verify(email: email, code: String(code).lowercased(), ip: nil, device: nil)
        #expect(verified.verified)
        #expect(try service.characters(of: try service.authenticate(accessToken: verified.accessToken)).isEmpty)
        #expect(!capture.lines.joined().contains(String(code)), "the code isn't logged")
    }

    @Test(.enabled(if: AuthTestDB.available)) func heartbeatsAreSigned() throws {
        let capture = Capture()
        let key = NetKey.random()
        let service = try AuthTestDB.service(capture, key: key)
        defer { service.close() }
        let name = AuthTestDB.unique("Beat-")
        let id = try service.upsertRealm(name: name, addresses: ["127.0.0.1:7777"])
        let body = Array(#"{"realm":"\#(name)","population":12,"capacity":40,"time":\#(Int(Date().timeIntervalSince1970))}"#.utf8)
        #expect(throws: AuthError.self) { try service.heartbeat(body: body, signature: AccountService.heartbeatSignature(body: body, key: NetKey.random())) }
        try service.heartbeat(body: body, signature: AccountService.heartbeatSignature(body: body, key: key))
        #expect(try service.realms().first { $0.id == id }.map { ($0.status, $0.population, $0.capacity) } ?? ("", 0, 0) == ("online", 12, 40))
    }
}
