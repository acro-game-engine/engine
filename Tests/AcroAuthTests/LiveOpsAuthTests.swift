import Foundation
import Testing
@testable import AcroAuth
@testable import Engine
@testable import EngineDB
@testable import EngineNet

// Live operations at the account service (ACRO_NEEDS 35, docs/LiveOps.md): roles sealed into
// connect tokens, GM API keys, bans asked for by GM tools (by key or by a game server's signed
// call), crash reports and telemetry with their caps, the metrics endpoint. Needs ACRO_TEST_DATABASE_URL.

@Suite(.serialized) struct LiveOpsAuthTests {
    struct Player {
        var account: AuthenticatedAccount
        var email: String
        var character: AcroCharacter
    }

    static func player(_ service: AccountService, realm: Int) throws -> Player {
        let email = AuthTestDB.email()
        let account = try service.authenticate(accessToken: try service.register(email: email, password: "a good password", ip: nil, device: nil).accessToken)
        let name = "Lo" + String(UUID().uuidString.filter(\.isLetter).prefix(8)).lowercased()
        let character = try service.createCharacter(AcroNewCharacter(realmID: realm, name: name, race: "orc", characterClass: "warrior"), for: account, ip: nil)
        return Player(account: account, email: email, character: character)
    }

    @Test(.enabled(if: AuthTestDB.available)) func rolesGoIntoConnectTokensAndKeysAreForStaffOnly() throws {
        let capture = Capture()
        let key = NetKey.random()
        let service = try AuthTestDB.service(capture, key: key)
        defer { service.close() }
        let realm = try service.upsertRealm(name: AuthTestDB.unique("Realm-"), addresses: ["127.0.0.1:7777"])
        let gm = try Self.player(service, realm: realm)
        let plain = try Self.player(service, realm: realm)
        let before = try service.role(accountID: gm.account.accountID)
        #expect(before == .player)

        // A player gets no API key.
        #expect(throws: AuthError.self) { try service.createAPIKey(accountID: plain.account.accountID, name: "nope") }
        try service.setRole(email: gm.email, role: .gameMaster)

        // The role is sealed into the token the game server reads.
        let selection = try service.select(characterID: gm.character.id, for: gm.account, ip: nil)
        let validator = NetConnectTokenValidator(key: key, protocolID: service.configuration.protocolID)
        guard case .success(let contents) = validator.validate(try selection.connectToken()) else { Issue.record("token didn't validate"); return }
        #expect(NetTokenIdentity(userData: contents.userData)?.role == .gameMaster)
        let playerSelection = try service.select(characterID: plain.character.id, for: plain.account, ip: nil)
        guard case .success(let playerContents) = validator.validate(try playerSelection.connectToken()) else { Issue.record("token didn't validate"); return }
        #expect(NetTokenIdentity(userData: playerContents.userData)?.role == .player)

        // A GM's key: shown once, stored hashed, says who it is; revoked, it stops working.
        let apiKey = try service.createAPIKey(accountID: gm.account.accountID, name: "laptop", days: 30)
        #expect(apiKey.key.hasPrefix(AccountService.apiKeyPrefix) && apiKey.expiresAt != nil)
        let identity = try service.staffIdentity(bearer: apiKey.key)
        #expect(identity.accountID == gm.account.accountID && identity.role == .gameMaster && identity.keyID == apiKey.id && identity.email.contains("***"))
        #expect(throws: AuthError.self) { try service.staffIdentity(bearer: AccountService.apiKeyPrefix + "not-a-key") }
        // A player's session isn't staff.
        #expect(throws: AuthError.self) { try service.staffIdentity(bearer: try service.login(email: plain.email, password: "a good password", ip: nil, device: nil).accessToken) }
        try service.revokeAPIKey(id: apiKey.id)
        #expect(throws: AuthError.self) { try service.staffIdentity(bearer: apiKey.key) }
        #expect(!capture.lines.joined().contains(apiKey.key), "an API key was logged")
    }

    @Test(.enabled(if: AuthTestDB.available)) func gmBansByCharacterThroughSignedServerCalls() throws {
        let capture = Capture()
        let key = NetKey.random()
        let service = try AuthTestDB.service(capture, key: key)
        defer { service.close() }
        let realm = try service.upsertRealm(name: AuthTestDB.unique("Realm-"), addresses: ["127.0.0.1:7777"])
        let gm = try Self.player(service, realm: realm)
        let moderator = try Self.player(service, realm: realm)
        let target = try Self.player(service, realm: realm)
        try service.setRole(email: gm.email, role: .gameMaster)
        try service.setRole(email: moderator.email, role: .moderator)

        // A zone server signs the call with the token key and names the acting account.
        func caller(_ actor: UInt64, key signing: NetKey = key, body: AcroBanRequest) throws -> (AcroStaffIdentity, [UInt8]) {
            var json = try JSONSerialization.jsonObject(with: JSONEncoder().encode(body)) as! [String: Any]
            json["actor"] = String(actor)
            let bytes = Array(try JSONSerialization.data(withJSONObject: json))
            let signature = LiveOpsServiceCall.signature(key: signing, time: Int(Date().timeIntervalSince1970), method: "POST", path: "/v1/gm/bans", body: Data(bytes))
            return (try service.staffCaller(bearer: nil, signature: signature, method: "POST", path: "/v1/gm/bans", body: bytes), bytes)
        }
        let request = AcroBanRequest(character: target.character.name.uppercased(), reason: "gold selling", hours: 2)
        // Another key's signature: refused.
        #expect(throws: AuthError.self) { try caller(gm.account.accountID, key: NetKey.random(), body: request) }
        // A moderator can't ban.
        let (mod, _) = try caller(moderator.account.accountID, body: request)
        #expect(mod.role == .moderator)
        #expect(throws: AuthError.self) { try service.gmBan(request, by: mod) }
        // A GM can: by character name (any case); the target can't log in; its sessions end.
        let (staff, _) = try caller(gm.account.accountID, body: request)
        let ban = try service.gmBan(request, by: staff)
        #expect(ban.accountID == target.account.accountID && ban.banID > 0)
        do {
            _ = try service.login(email: target.email, password: "a good password", ip: nil, device: nil)
            Issue.record("a banned account logged in")
        } catch let error as AuthError { #expect(error.code == "banned") }
        // A GM can't ban another GM.
        let peer = try Self.player(service, realm: realm)
        try service.setRole(email: peer.email, role: .gameMaster)
        #expect(throws: AuthError.self) { try service.gmBan(AcroBanRequest(character: peer.character.name, reason: "x"), by: staff) }
        // Unban by character: login works again.
        let lifted = try service.gmUnban(character: target.character.name, banID: nil, by: staff)
        #expect(lifted.lifted == 1 && lifted.accountID == target.account.accountID)
        _ = try service.login(email: target.email, password: "a good password", ip: nil, device: nil)
    }

    @Test(.enabled(if: AuthTestDB.available)) func crashReportsAndTelemetryAreCappedAndRateLimited() throws {
        let capture = Capture()
        let service = try AuthTestDB.service(capture)
        defer { service.close() }
        let app = AuthTestDB.unique("App-")
        let ip = "198.51.100.\(Int.random(in: 1...250))"
        let huge = String(repeating: "frame\n", count: 20_000)
        let id = try service.storeCrash(AcroCrashReport(app: app, version: "1.0", platform: "macos", os: "27.2", kind: "signal", message: "SIGSEGV",
                                                        backtrace: huge, time: Date().timeIntervalSince1970, sessionID: "s1"), ip: ip)
        let listed = try service.crashes(limit: 5, app: app)
        #expect(listed.count == 1 && listed[0].id == id && listed[0].report.message == "SIGSEGV")
        #expect(listed[0].report.backtrace.utf8.count <= 32 * 1024)
        // 20 an hour per address.
        for _ in 0..<19 { _ = try service.storeCrash(listed[0].report, ip: ip) }
        do {
            _ = try service.storeCrash(listed[0].report, ip: ip)
            Issue.record("the 21st crash report was taken")
        } catch let error as AuthError { #expect(error.code == "rate_limited") }

        let install = AuthTestDB.unique("install-")
        let events = [AcroTelemetryEvent(name: "session.start", t: 0), AcroTelemetryEvent(name: "fps", t: 10, value: 60, data: ["avg": "61"]),
                      AcroTelemetryEvent(name: "death", t: 12, data: Dictionary(uniqueKeysWithValues: (0..<10).map { ("k\($0)", String(repeating: "x", count: 500)) }))]
        let stored = try service.storeTelemetry(AcroTelemetryBatch(installID: install, sessionID: "s", app: app, version: "1", platform: "web", events: events), ip: ip)
        #expect(stored == 3)
        let rows = try service.pool.with { db in
            try db.query("SELECT name, data::text FROM acro_telemetry_events WHERE install_id = \(install) ORDER BY id").map { try $0.decode((String, String?).self) }
        }
        #expect(rows.map(\.0) == ["session.start", "fps", "death"])
        let death = try #require(rows[2].1.flatMap { try? JSONDecoder().decode([String: String].self, from: Data($0.utf8)) })
        #expect(death.count <= AcroTelemetryLimits.dataEntries && death.values.allSatisfy { $0.count <= AcroTelemetryLimits.dataLength })
        // Too many events in one batch: refused.
        let tooMany = Array(repeating: AcroTelemetryEvent(name: "fps", t: 1), count: 201)
        #expect(throws: AuthError.self) {
            try service.storeTelemetry(AcroTelemetryBatch(installID: install, sessionID: "s", app: app, version: "1", platform: "web", events: tooMany), ip: ip)
        }
        // No address is stored anywhere.
        let columns = try service.pool.with { db in
            try db.query("SELECT column_name FROM information_schema.columns WHERE table_name IN ('acro_crash_reports', 'acro_telemetry_events')")
                .map { try $0.decode(String.self) }
        }
        #expect(!columns.contains { $0.contains("ip") || $0.contains("account") })
    }

    @Test(.enabled(if: AuthTestDB.available)) @MainActor func httpEndpoints() throws {
        let auth = try AccountsEndToEndTests.Service()
        defer { auth.stop() }
        func send(_ method: String, _ path: String, headers: [String: String] = [:], body: String = "") throws -> AcroHTTPResponse {
            try SocketHTTPTransport.perform(AcroHTTPRequest(method: method, url: auth.url + path, headers: headers, body: Array(body.utf8)), verifyCertificate: true)
        }
        let realm = try auth.service.upsertRealm(name: AuthTestDB.unique("Realm-"), addresses: ["127.0.0.1:7777"])
        let gm = try Self.player(auth.service, realm: realm)
        try auth.service.setRole(email: gm.email, role: .admin)
        let session = try auth.service.login(email: gm.email, password: "a good password", ip: nil, device: nil)
        // A key made with the session over HTTP; whoami with it.
        let made = try send("POST", "/v1/gm/keys", headers: ["Authorization": "Bearer \(session.accessToken)"], body: #"{"name":"ci","days":1}"#)
        #expect(made.status == 201)
        let key = try JSONDecoder().decode(AcroAPIKey.self, from: Data(made.body))
        let whoami = try send("GET", "/v1/gm/whoami", headers: ["Authorization": "Bearer \(key.key)"])
        let who = try JSONDecoder().decode(AcroStaffIdentity.self, from: Data(whoami.body))
        #expect(whoami.status == 200 && who.role == .admin)
        #expect(try send("GET", "/v1/gm/whoami").status == 401)
        // Crash reports from anyone (text/plain bodies too: browsers send them without a preflight); listing needs staff.
        let crash = #"{"app":"web-test","version":"1","platform":"web","os":"x","kind":"js","message":"boom","backtrace":"at f","time":1,"sessionID":"s"}"#
        #expect(try send("POST", "/v1/crash", headers: ["Content-Type": "text/plain"], body: crash).status == 201)
        #expect(try send("GET", "/v1/gm/crashes?limit=1").status == 401)
        let list = try send("GET", "/v1/gm/crashes?limit=5&app=web-test", headers: ["Authorization": "Bearer \(key.key)"])
        #expect(list.status == 200 && String(decoding: list.body, as: UTF8.self).contains("boom"))
        // Metrics from loopback, in the Prometheus format.
        let metrics = try send("GET", "/metrics")
        let text = String(decoding: metrics.body, as: UTF8.self)
        #expect(metrics.status == 200 && metrics.headers["content-type"]?.hasPrefix("text/plain") == true)
        #expect(text.contains("acro_auth_requests_total{") && text.contains("route=\"POST /v1/crash\"") && text.contains("acro_auth_accounts "))
        #expect(text.contains("acro_auth_db_seconds_bucket"))
        #expect(!auth.capture.lines.joined().contains(key.key) && !auth.capture.lines.joined().contains(session.accessToken))
    }
}
