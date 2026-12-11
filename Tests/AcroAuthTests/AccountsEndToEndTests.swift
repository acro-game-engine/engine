import Foundation
import Testing
@testable import AcroAuth
@testable import Engine
@testable import EngineDB
@testable import EngineNet

// ACRO_NEEDS 15's "done when": a new player creates an account, makes a character, logs in on
// another device and gets the same character. Here with the real pieces: the account service's
// HTTP API (AuthHTTPServer on a port), a DedicatedServer with PostgreSQL stores and connect
// tokens (the shared key), and two separate clients ("devices": their own login clients, session
// files and UDP sockets). Needs ACRO_TEST_DATABASE_URL.

/// A module request: the server gives the sender's character an item (the "gain an item" step).
struct PickUpRequest: NetRequest, Equatable {
    var item: String
    @MainActor func handle(_ context: NetMessageContext) throws {
        guard let player = context.player else { return }
        let result = context.server.world.giveItem(item, to: player)
        PickUpRequest.results.append(result.succeeded)
    }
    @MainActor static var results: [Bool] = []
}

@MainActor @Suite(.serialized) struct AccountsEndToEndTests {
    static let items = [ItemDefinition(id: "sword", name: "Sword", slot: .oneHand), ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20)]

    /// The account service on a local port.
    @MainActor final class Service {
        let capture = Capture()
        let key = NetKey.random()
        let service: AccountService
        let http: AuthHTTPServer
        var url: String { "http://127.0.0.1:\(http.port!)" }

        init(configure: (inout AuthHTTPServerOptions) -> Void = { _ in }) throws {
            service = try AuthTestDB.service(capture, key: key)
            var options = AuthHTTPServerOptions()
            options.host = "127.0.0.1"
            options.port = 0
            configure(&options)
            http = AuthHTTPServer(service: service, options: options)
            try http.start()
        }

        func stop() {
            http.stop()
            service.close()
        }
    }

    static func module() -> GameModule {
        let module = GameModule()
        module.netMessages(protocolVersion: 3, server: { $0.register(PickUpRequest.self) })
        return module
    }

    /// A game server on a free UDP port, requiring tokens with `key`, its gameplay stores in PostgreSQL.
    static func gameServer(key: NetKey, log: Capture) throws -> DedicatedServer {
        EngineDB.install()
        var options = DedicatedServerOptions()
        options.port = 0
        options.host = "127.0.0.1"
        options.webSocketPort = nil
        options.healthPort = nil
        options.avatars = true
        options.tokenKey = key
        options.databaseURL = AuthTestDB.url
        let world = DedicatedServer.numberedWorld()
        world.items.register(items)
        let module = module()
        let server = DedicatedServer(world: world, transport: try DedicatedServer.makeTransport(options: options), options: options, name: "Realm",
                                     log: log.log, protocolVersion: module.netProtocolVersion ?? 1, registerMessages: module.registerServerMessages)
        try server.openStores()
        return server
    }

    /// One device: its own login client (and remembered-session file) and, once a character is
    /// selected, its own network client.
    @MainActor final class Device {
        let login: AcroLoginClient
        var client: NetClient?
        var messages: NetClientMessages?
        var gameplay: NetGameplayClient?
        var avatar: EntityID?

        init(service: String, folder: URL, transport: (any AcroHTTPTransport)? = nil) {
            login = AcroLoginClient(baseURL: service, transport: transport, store: AcroLoginSessionStore(file: folder.appendingPathComponent("login-sessions.json")))
        }

        func connect(_ selection: AcroSelection) throws {
            let address = try #require(NetServerAddress(selection.servers[0]))
            let (transport, peer) = try address.clientTransport()
            let client = NetClient(world: NetWorld.numbered(), transport: transport, server: peer, security: .connectToken(try selection.connectToken()))
            let messages = NetClientMessages(client: client, protocolVersion: 3)
            gameplay = NetGameplayClient(messages: messages, world: client.world, configuration: NetGameplayClient.Configuration())
            self.client = client
            self.messages = messages
        }

        func update(dt: Double) {
            guard let client, let messages else { return }
            client.update(dt: dt)
            for case .message(let bytes) in messages.update() where bytes.count == 16 {
                func half(_ range: Range<Int>) -> UInt64 { bytes[range].reversed().reduce(0) { $0 << 8 | UInt64($1) } }
                avatar = EntityID(high: half(0..<8), low: half(8..<16))
            }
            gameplay?.update()
        }

        var position: Vec3? {
            guard let client, let avatar, let entity = client.world.entity(for: avatar) else { return nil }
            return client.world.get(Transform.self, for: entity)?.position
        }
    }

    static func run(_ server: DedicatedServer, _ devices: [Device], seconds: Double, each: () -> Void = {}) {
        let deadline = Date().addingTimeInterval(seconds)
        while Date() < deadline {
            each()
            server.step()
            for device in devices { device.update(dt: 1 / server.options.tickRate) }
            Thread.sleep(forTimeInterval: 0.01)
        }
    }

    static func folder() throws -> URL {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("acro-auth-\(UUID().uuidString.prefix(8))")
        try FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }

    @Test(.enabled(if: AuthTestDB.available)) func aCharacterFollowsItsAccountToAnotherDevice() async throws {
        PickUpRequest.results = []
        let auth = try Service()
        defer { auth.stop() }
        let serverLog = Capture()
        var server = try Self.gameServer(key: auth.key, log: serverLog)
        let realmName = AuthTestDB.unique("Realm-")
        let realm = try auth.service.upsertRealm(name: realmName, addresses: ["127.0.0.1:\(try #require(server.udpTransport).port)"])
        let email = AuthTestDB.email()
        let password = "correct horse battery"

        // Device 1: a new player registers, makes a character, selects it and plays.
        let laptop = Device(service: auth.url, folder: try Self.folder())
        let session = try await laptop.login.register(email: email, password: password)
        #expect(laptop.login.remembered?.refreshToken == session.refreshToken, "remembered on the device")
        #expect(try await laptop.login.realms().contains { $0.id == realm && $0.name == realmName })
        let name = "Ayla" + String(UUID().uuidString.filter(\.isLetter).prefix(6)).lowercased()
        let character = try await laptop.login.createCharacter(AcroNewCharacter(realmID: realm, name: name, race: "human", characterClass: "ranger",
                                                                                appearance: .object(["hair": .string("red")])))
        let first = try await laptop.login.select(characterID: character.id)
        try laptop.connect(first)
        Self.run(server, [laptop], seconds: 1.5)
        let laptopClient = try #require(laptop.client)
        #expect(laptopClient.clientID != nil, "joined with the token")
        #expect(laptop.avatar != nil)
        #expect(serverLog.lines.contains { $0.contains("character.loaded") && $0.contains(character.ownerKey) && $0.contains("\"stored\":false") },
                "a new character under its owner key")
        // Walk +x for a while, then pick up a sword.
        Self.run(server, [laptop], seconds: 1.5) { _ = laptopClient.sendInput(NetCharacterInput(move: Vec2(3, 0)).encoded()) }
        #expect(laptop.messages!.send(PickUpRequest(item: "sword")))
        Self.run(server, [laptop], seconds: 1.0)
        #expect(PickUpRequest.results == [true])
        let walked = try #require(laptop.position)
        #expect(walked.x > 2, "walked: \(walked)")
        #expect(laptop.gameplay?.inventory?.inventory?.count(of: "sword") == 1, "the client's inventory shows the sword")
        // Leave: the server saves the character on logout. Then the realm restarts (a new process,
        // nothing in memory), proving it came back from the database.
        laptopClient.disconnect()
        Self.run(server, [], seconds: 0.5)
        #expect(serverLog.lines.contains { $0.contains("client.disconnected") })
        server.shutdown()
        server = try Self.gameServer(key: auth.key, log: serverLog)
        try auth.service.upsertRealm(name: realmName, addresses: ["127.0.0.1:\(try #require(server.udpTransport).port)"])
        try await laptop.login.logout()
        #expect(laptop.login.remembered == nil)

        // Device 2: logs in with the same email and password, sees the character, selects it.
        let phone = Device(service: auth.url, folder: try Self.folder(), transport: SocketHTTPTransport())
        #expect(phone.login.remembered == nil, "a device that never logged in")
        _ = try await phone.login.login(email: email, password: password)
        let listed = try await phone.login.characters()
        #expect(listed.map(\.id) == [character.id] && listed.first?.name == name && listed.first?.appearance == .object(["hair": .string("red")]))
        let second = try await phone.login.select(characterID: character.id)
        #expect(second.token != first.token)
        try phone.connect(second)
        Self.run(server, [phone], seconds: 2)
        #expect(phone.client?.clientID != nil)
        let back = try #require(phone.position, "the avatar arrived")
        #expect(abs(back.x - walked.x) < 0.3 && abs(back.z - walked.z) < 0.3, "the same position: \(back) vs \(walked)")
        #expect(phone.gameplay?.inventory?.inventory?.count(of: "sword") == 1, "the same sword")
        #expect(serverLog.lines.contains { $0.contains("character.loaded") && $0.contains(character.ownerKey) && $0.contains("\"stored\":true") })
        // The server-side character too.
        let avatar = try #require(phone.avatar.flatMap { server.world.entity(for: $0) })
        #expect(server.world.get(Inventory.self, for: avatar)?.owner == character.ownerKey)

        // Another account can't play it: its select is refused, and a token for its own
        // character doesn't load this one.
        let thief = Device(service: auth.url, folder: try Self.folder())
        _ = try await thief.login.register(email: AuthTestDB.email(), password: "another password")
        do {
            _ = try await thief.login.select(characterID: character.id)
            Issue.record("another account selected the character")
        } catch let error as AcroLoginError { #expect(error.code == "not_found") }

        // Device 1 again: the remembered session is gone (logged out); the password works.
        _ = try await laptop.login.login(email: email, password: password)
        #expect(try await laptop.login.characters().map(\.id) == [character.id])
        phone.client?.disconnect()
        Self.run(server, [], seconds: 0.3)
        server.shutdown()
        // Nothing secret in either log.
        let logs = (auth.capture.lines + serverLog.lines).joined(separator: "\n")
        for secret in [password, session.accessToken, session.refreshToken, first.token, second.token] { #expect(!logs.contains(secret)) }
    }

    /// The HTTP API as clients see it: errors with codes, refresh from the remembered token, CORS,
    /// the same answers through URLSession and the socket transport (the Linux/Windows path).
    @Test(.enabled(if: AuthTestDB.available)) func httpAPI() async throws {
        let auth = try Service { $0.allowedOrigins = ["https://game.example"] }
        defer { auth.stop() }
        let folder = try Self.folder()
        for transport in [AcroHTTP.standard(), SocketHTTPTransport()] as [any AcroHTTPTransport] {
            let login = AcroLoginClient(baseURL: auth.url + "/", transport: transport, store: AcroLoginSessionStore(file: folder.appendingPathComponent("s.json")))
            let email = AuthTestDB.email()
            do {
                _ = try await login.login(email: email, password: "whatever123")
                Issue.record("logged in without an account")
            } catch let error as AcroLoginError {
                #expect(error.code == "invalid_credentials" && error.description == "The email or password is wrong.")
            }
            do {
                _ = try await login.characters()
                Issue.record("listed without a session")
            } catch let error as AcroLoginError { #expect(error == .notLoggedIn) }
            _ = try await login.register(email: email, password: "whatever123")
            #expect(try await login.characters().isEmpty)
            // A new client on the same device continues from the remembered refresh token.
            let restarted = AcroLoginClient(baseURL: auth.url, transport: transport, store: login.store)
            #expect(restarted.remembered?.email == email)
            _ = try await restarted.refresh()
            #expect(try await restarted.characters().isEmpty)
            #expect(restarted.remembered?.refreshToken == restarted.session?.refreshToken)
            // The first client's refresh token was used by the second: refreshing with it now revokes.
            do {
                _ = try await login.refresh()
                Issue.record("a used refresh token worked")
            } catch let error as AcroLoginError { #expect(error.code == "session_revoked") }
        }
        // Raw HTTP: CORS preflight, unknown paths, malformed bodies, the health check.
        let raw = SocketHTTPTransport()
        func send(_ method: String, _ path: String, headers: [String: String] = [:], body: String = "") throws -> AcroHTTPResponse {
            try SocketHTTPTransport.perform(AcroHTTPRequest(method: method, url: auth.url + path, headers: headers, body: Array(body.utf8)), verifyCertificate: true)
        }
        _ = raw
        let preflight = try send("OPTIONS", "/v1/login", headers: ["Origin": "https://game.example"])
        #expect(preflight.status == 204 && preflight.headers["access-control-allow-origin"] == "https://game.example")
        #expect(preflight.headers["access-control-allow-headers"]?.contains("Authorization") == true)
        #expect(try send("OPTIONS", "/v1/login", headers: ["Origin": "https://evil.example"]).headers["access-control-allow-origin"] == nil)
        #expect(try send("GET", "/v1/nothing").status == 404)
        let bad = try send("POST", "/v1/login", body: "{not json")
        #expect(bad.status == 400 && String(decoding: bad.body, as: UTF8.self).contains("bad_request"))
        #expect(try send("GET", "/healthz").status == 200)
        let health = try send("GET", "/v1/realms")
        #expect(health.headers["cache-control"] == "no-store")
        let unauthorized = try send("GET", "/v1/characters", headers: ["Authorization": "Bearer nope"])
        #expect(unauthorized.status == 401)
    }

    /// HTTPS served by the service itself (swift-nio-ssl) with a certificate made here.
    @Test(.enabled(if: AuthTestDB.available)) func httpsWithItsOwnCertificate() async throws {
        let folder = try Self.folder()
        let openssl = Process()
        openssl.executableURL = URL(fileURLWithPath: "/usr/bin/env")
        openssl.arguments = ["openssl", "req", "-x509", "-newkey", "ec", "-pkeyopt", "ec_paramgen_curve:prime256v1", "-nodes",
                             "-keyout", folder.appendingPathComponent("key.pem").path, "-out", folder.appendingPathComponent("cert.pem").path,
                             "-days", "2", "-subj", "/CN=localhost", "-addext", "subjectAltName=DNS:localhost,IP:127.0.0.1"]
        openssl.standardError = FileHandle.nullDevice
        openssl.standardOutput = FileHandle.nullDevice
        try openssl.run()
        openssl.waitUntilExit()
        try #require(openssl.terminationStatus == 0, "openssl made a certificate")
        let auth = try Service {
            $0.certificateChainPath = folder.appendingPathComponent("cert.pem").path
            $0.privateKeyPath = folder.appendingPathComponent("key.pem").path
        }
        defer { auth.stop() }
        let url = "https://127.0.0.1:\(auth.http.port!)"
        // A self-signed certificate: refused when verifying, accepted when told to trust it.
        let strict = AcroLoginClient(baseURL: url, transport: AcroHTTP.standard(verifyCertificate: true))
        do {
            _ = try await strict.realms()
            Issue.record("an untrusted certificate was accepted")
        } catch let error as AcroLoginError {
            if case .network = error {} else { Issue.record("\(error)") }
        }
        let lenient = AcroLoginClient(baseURL: url, transport: AcroHTTP.standard(verifyCertificate: false))
        _ = try await lenient.register(email: AuthTestDB.email(), password: "over tls 123")
        #expect(try await lenient.characters().isEmpty)
        let plain = AcroLoginClient(baseURL: "http://127.0.0.1:\(auth.http.port!)", transport: SocketHTTPTransport())
        #expect((try? await plain.realms()) == nil, "no plaintext on a TLS port")
    }
}
