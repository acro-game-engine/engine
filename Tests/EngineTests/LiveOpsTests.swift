#if canImport(Darwin) || canImport(Glibc)
import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineMCP
@testable import EngineNet
@testable import EngineScene

// Live operations (ACRO_NEEDS 35, docs/LiveOps.md): Prometheus metrics, roles in connect tokens,
// the GM tools on a dedicated server (with the audit log and the item history), staff chat
// commands, the world service's forwarded calls, crash report parsing.

@MainActor @Suite(.serialized) struct LiveOpsTests {
    final class Lines: @unchecked Sendable {
        private let lock = NSLock()
        private var stored: [String] = []
        var all: [String] { lock.withLock { stored } }
        func append(_ line: String) { lock.withLock { stored.append(line) } }
    }

    /// A server with a token key on a loopback network, and clients with an identity each (a role).
    @MainActor final class Realm {
        let network = LoopbackNetwork(conditions: .perfect, seed: 7)
        let key = NetKey.random()
        let server: DedicatedServer
        var clients: [NetClient] = []
        var messages: [NetClientMessages] = []
        let lines = Lines()

        init(roles: [(String, AcroRole)]) throws {
            var options = DedicatedServerOptions()
            options.healthPort = nil
            options.avatars = true
            options.tokenKey = key
            let world = World()
            world.spawn(Transform(position: Vec3(0, 0, 0)), Name("Ground"))
            world.items.register(ItemDefinition(id: "sword", name: "Sword", quality: .rare))
            world.items.register(ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20))
            let lines = self.lines
            server = DedicatedServer(world: world, transport: network.makeEndpoint(), options: options, name: "LiveOps",
                                     log: ServerLog(format: .json, write: { lines.append($0) }))
            let serverID = (server.net.transport as! LoopbackTransport).id
            let issuer = try NetConnectTokenIssuer(key: key, protocolID: options.tokenProtocolID)
            for (i, (name, role)) in roles.enumerated() {
                let identity = NetTokenIdentity(accountID: UInt64(100 + i), characterID: UInt64(i + 1), realmID: 1,
                                                ownerKey: NetTokenIdentity.ownerKey(characterID: UInt64(i + 1)), characterName: name, role: role)
                let token = try issuer.issue(clientID: UInt64(100 + i), serverAddresses: ["test"], userData: identity.encoded())
                let client = NetClient(world: World(), transport: network.makeEndpoint(), server: serverID, security: .connectToken(token), salt: UInt64(i + 1))
                clients.append(client)
                messages.append(NetClientMessages(client: client, protocolVersion: 1))
            }
        }

        func run(seconds: Double) {
            for _ in 0..<Int(seconds * server.options.tickRate) {
                network.now = server.time
                server.step()
                for (i, client) in clients.enumerated() {
                    client.update(dt: 1 / server.options.tickRate)
                    _ = messages[i].update()
                }
            }
        }

        func actor(_ role: AcroRole, name: String = "Ops") -> GMActor {
            GMActor(id: "900", name: name, role: role, credential: "key 1", via: "mcp")
        }

        func call(_ tool: String, _ arguments: JSON, as role: AcroRole = .gameMaster) -> GMResult {
            switch server.gm.run(tool, arguments, actor: actor(role)) {
            case .done(let result): return result
            case .pending: return .refused("pending")
            }
        }

        func avatar(_ name: String) -> Entity? { server.gm.player(named: name)?.entity }
    }

    @Test func rolesTravelInConnectTokensAndOldTokensReadAsPlayers() throws {
        let gm = NetTokenIdentity(accountID: 7, characterID: 3, realmID: 1, ownerKey: "character-3", characterName: "Ilsa", role: .gameMaster)
        #expect(NetTokenIdentity(userData: gm.encoded())?.role == .gameMaster)
        // A token from before roles (no role byte) is a player's.
        let player = NetTokenIdentity(accountID: 7, characterID: 3, realmID: 1, ownerKey: "character-3", characterName: "Ilsa")
        #expect(player.encoded().count == gm.encoded().count - 1)
        #expect(NetTokenIdentity(userData: player.encoded())?.role == .player)
        // With an appearance (version 2): both travel; a version 2 token from before roles reads as a player's.
        let look: [UInt8] = [1, 2, 3, 4, 5]
        let both = NetTokenIdentity(accountID: 7, characterID: 3, realmID: 1, ownerKey: "character-3", characterName: "Ilsa", appearance: look, role: .admin)
        #expect(NetTokenIdentity(userData: both.encoded()) == both)
        let lookOnly = NetTokenIdentity(accountID: 7, characterID: 3, realmID: 1, ownerKey: "character-3", characterName: "Ilsa", appearance: look)
        #expect(NetTokenIdentity(userData: lookOnly.encoded())?.role == .player && NetTokenIdentity(userData: lookOnly.encoded())?.appearance == look)
        #expect(AcroRole(name: "GM") == .gameMaster && AcroRole(name: "game-master") == .gameMaster && AcroRole(name: "mod") == .moderator)
        #expect(AcroRole.admin > .gameMaster && AcroRole.gameMaster > .moderator && AcroRole.moderator.isStaff && !AcroRole.moderator.isGameMaster)
    }

    @Test func prometheusTextFormat() {
        let m = MetricsRegistry()
        m.constantLabels = ["zone": "west"]
        m.describe("acro_ticks_total", .counter, "Ticks run")
        m.inc("acro_ticks_total", by: 3)
        m.set("acro_players", 2, labels: ["transport": "udp \"x\""])
        m.observe("acro_tick_duration_seconds", 0.004)
        m.observe("acro_tick_duration_seconds", 0.2)
        let text = m.render()
        #expect(text.contains("# HELP acro_ticks_total Ticks run\n# TYPE acro_ticks_total counter\nacro_ticks_total{zone=\"west\"} 3\n"))
        #expect(text.contains("acro_players{zone=\"west\",transport=\"udp \\\"x\\\"\"} 2"))
        #expect(text.contains("acro_tick_duration_seconds_bucket{zone=\"west\",le=\"0.005\"} 1"))
        #expect(text.contains("acro_tick_duration_seconds_bucket{zone=\"west\",le=\"+Inf\"} 2"))
        #expect(text.contains("acro_tick_duration_seconds_count{zone=\"west\"} 2"))
    }

    @Test func chatCommandsParseToTheSameTools() throws {
        #expect(GMTools.parseChat(".tele 10 2 -5", me: "Gm")?.tool == "gm.teleport")
        #expect(GMTools.parseChat(".tele 10 2 -5", me: "Gm")?.arguments["z"]?.doubleValue == -5)
        #expect(GMTools.parseChat(".tele Bob", me: "Gm")?.arguments["to"]?.stringValue == "Bob")
        #expect(GMTools.parseChat(".summon Bob", me: "Gm")?.arguments == ["name": "Bob", "to": "Gm"])
        #expect(GMTools.parseChat(".kick Bob spamming trade", me: "Gm")?.arguments["reason"]?.stringValue == "spamming trade")
        #expect(GMTools.parseChat(".ban Bob 24 gold selling", me: "Gm")?.arguments["hours"]?.doubleValue == 24)
        #expect(GMTools.parseChat(".additem sword 2", me: "Gm")?.arguments == ["name": "Gm", "item": "sword", "count": 2])
        #expect(GMTools.parseChat(".mute Bob 5 caps", me: "Gm")?.arguments["minutes"]?.doubleValue == 5)
        #expect(GMTools.parseChat("hello .tele", me: "Gm") == nil && GMTools.parseChat(".unknown x", me: "Gm") == nil)
        // Every tool the chat names exists, with a unique MCP name.
        #expect(Set(GMTools.all.map(\.name)).count == GMTools.all.count)
        #expect(GMTools.all.allSatisfy { MCPTool.isValidName($0.name) })
    }

    @Test func gmToolsChangeTheLiveWorldAndEveryActionIsAudited() throws {
        let realm = try Realm(roles: [("Gm", .gameMaster), ("Bob", .player), ("Ann", .player)])
        realm.run(seconds: 1.5)
        #expect(realm.server.avatars.count == 3)
        let bob = try #require(realm.avatar("Bob"))

        // Find and inspect.
        let found = realm.call("gm.find", ["name": "bob"], as: .moderator)
        #expect(found.ok && found.data["account"]?.intValue == 101 && found.data["role"]?.stringValue == "player")
        // Teleport (position), summon (to another character).
        let moved = realm.call("gm.teleport", ["name": "Bob", "x": 40, "y": 1, "z": -12])
        #expect(moved.ok && moved.before?["position"] != nil)
        #expect(abs((realm.server.world.get(Transform.self, for: bob)?.position.x ?? 0) - 40) < 0.01)
        #expect(realm.call("gm.summon", ["name": "Ann", "to": "Bob"]).ok)
        let ann = try #require(realm.avatar("Ann"))
        #expect(abs((realm.server.world.get(Transform.self, for: ann)?.position.x ?? 0) - 41.5) < 0.01)
        // Give an item: in the bags, committed, before / after counts.
        let given = realm.call("gm.giveItem", ["name": "Bob", "item": "pelt", "count": 5])
        #expect(given.ok && given.before?["count"]?.intValue == 0 && given.after?["count"]?.intValue == 5)
        #expect(realm.server.world.get(Inventory.self, for: bob)?.count(of: "pelt") == 5)
        #expect(!realm.call("gm.giveItem", ["name": "Bob", "item": "nonsense"]).ok)
        // Stats, revive.
        realm.server.world.modify(Health.self, for: bob) { $0.dead = true; $0.current = 0 }
        let revived = realm.call("gm.revive", ["name": "Bob"])
        #expect(revived.ok && realm.server.world.get(Health.self, for: bob)?.dead == false)
        // Spawn a creature from a template, then despawn it; players can't be despawned.
        realm.server.world.mobs.templates["wolf"] = { world in world.spawn(Transform(), Name("Wolf"), Health(max: 50, team: "wolves")) }
        let spawned = realm.call("gm.spawn", ["prefab": "wolf", "near": "Bob", "count": 2])
        let ids = spawned.data["entities"]?.arrayValue?.compactMap(\.stringValue) ?? []
        #expect(spawned.ok && ids.count == 2)
        #expect(realm.call("gm.despawn", ["entity": .string(ids[0])]).ok)
        #expect(realm.server.world.entity(for: EntityID(ids[0])!) == nil)
        let bobID = try #require(realm.server.world.ensureID(of: bob))
        #expect(!realm.call("gm.despawn", ["entity": .string(bobID.description)]).ok)

        // A moderator can find and kick but not teleport: refused, and the refusal is audited.
        let refused = realm.call("gm.teleport", ["name": "Bob", "x": 0, "z": 0], as: .moderator)
        #expect(!refused.ok && refused.message.contains("needs the gm role"))

        // Kick: the client is disconnected.
        #expect(realm.call("gm.kick", ["name": "Ann", "reason": "testing"], as: .moderator).ok)
        realm.run(seconds: 0.5)
        #expect(realm.server.gm.player(named: "Ann") == nil)

        // The audit log: every change, with who, what, target, before and after; reads aren't logged.
        let rows = try realm.server.gm.audit.query(GMAuditQuery(limit: 100))
        let actions = rows.map(\.action)
        for action in ["gm.teleport", "gm.summon", "gm.giveItem", "gm.revive", "gm.spawn", "gm.despawn", "gm.kick"] {
            #expect(actions.contains(action), "\(action) wasn't audited")
        }
        #expect(!actions.contains("gm.find"))
        let teleport = try #require(rows.first { $0.action == "gm.teleport" && $0.result == "ok" })
        #expect(teleport.actorName == "Ops" && teleport.role == "gm" && teleport.target == "Bob" && teleport.before != nil && teleport.after != nil)
        #expect(rows.contains { $0.action == "gm.teleport" && $0.result == "refused" && $0.role == "moderator" })
        let gifts = try realm.server.gm.audit.query(GMAuditQuery(target: "bob", action: "giveItem"))
        #expect(gifts.filter { $0.result == "ok" }.count == 1 && gifts.filter { $0.result == "refused" }.count == 1)
        // The tool answers it too.
        #expect(realm.call("gm.audit", ["target": "Bob"], as: .moderator).data["entries"]?.arrayValue?.isEmpty == false)

        // Metrics: players, ticks, GM actions.
        let metrics = realm.server.response(method: "GET", path: "/metrics")
        #expect(metrics.status == 200 && metrics.contentType.hasPrefix("text/plain"))
        #expect(metrics.body.contains("acro_players{server=\"LiveOps\"} 2"))
        #expect(metrics.body.contains("acro_tick_duration_seconds_bucket"))
        #expect(metrics.body.contains("acro_gm_actions_total{server=\"LiveOps\",action=\"gm.teleport\",result=\"ok\"} 1"))
        #expect(metrics.body.contains("acro_client_disconnects_total"))
    }

    @Test func destroyedItemsCanBeRestoredOnce() throws {
        let realm = try Realm(roles: [("Gm", .gameMaster), ("Bob", .player)])
        realm.run(seconds: 1.5)
        let bob = try #require(realm.avatar("Bob"))
        let world = realm.server.world
        #expect(world.giveItem("sword", to: bob).succeeded)
        let location = try #require(world.get(Inventory.self, for: bob)?.allItems.first { $0.item.item == "sword" }?.location)
        #expect(world.destroyItem(at: location, in: bob).succeeded)
        #expect(world.get(Inventory.self, for: bob)?.count(of: "sword") == 0)

        let history = realm.call("gm.itemHistory", ["name": "Bob"], as: .moderator)
        let entries = try #require(history.data["items"]?.arrayValue)
        #expect(entries.count == 1 && entries[0]["item"]?.stringValue == "sword" && entries[0]["reason"]?.stringValue == "destroy")
        let id = try #require(entries[0]["id"]?.intValue)
        // Only a GM restores; only to its owner; only once.
        #expect(!realm.call("gm.restoreItem", ["name": "Bob", "historyID": .int(Int64(id))], as: .moderator).ok)
        #expect(!realm.call("gm.restoreItem", ["name": "Gm", "historyID": .int(Int64(id))]).ok)
        let restored = realm.call("gm.restoreItem", ["name": "Bob", "historyID": .int(Int64(id))])
        #expect(restored.ok && world.get(Inventory.self, for: bob)?.count(of: "sword") == 1)
        #expect(!realm.call("gm.restoreItem", ["name": "Bob", "historyID": .int(Int64(id))]).ok)
        let entry = try realm.server.gm.history.entry(id: Int64(id))
        #expect(entry?.restoredBy == "Ops")

        // A GM takes items back (a duplicate): they go to the history too, as "gm.take".
        #expect(world.giveItem("pelt", count: 5, to: bob).succeeded)
        let taken = realm.call("gm.takeItem", ["name": "Bob", "item": "pelt", "count": 2])
        #expect(taken.ok && taken.before?["count"]?.intValue == 5 && taken.after?["count"]?.intValue == 3)
        let latest = try realm.server.gm.history.list(owner: try #require(realm.server.gm.player(named: "Bob")?.owner), limit: 1)
        #expect(latest.first?.reason == "gm.take" && latest.first?.item == "pelt" && latest.first?.count == 2)
        #expect(!realm.call("gm.takeItem", ["name": "Bob", "item": "sword", "count": 1], as: .moderator).ok)
    }

    @Test func staffChatCommandsRunTheToolsAndPlayersCantUseThem() throws {
        let realm = try Realm(roles: [("Gm", .gameMaster), ("Bob", .player)])
        realm.run(seconds: 1.5)
        let gmClient = try #require(realm.server.avatars.first { realm.server.gm.role(of: $0.key) == .gameMaster })
        let playerClient = try #require(realm.server.avatars.first { realm.server.gm.role(of: $0.key) == .player })
        // A player's ".tele" is an ordinary line (not intercepted).
        #expect(realm.server.gm.chatCommand(from: playerClient.key, entity: playerClient.value, text: ".tele 5 0 5") == nil)
        // A GM's moves itself, through the same tool, audited as chat.
        let result = try #require(realm.server.gm.chatCommand(from: gmClient.key, entity: gmClient.value, text: ".tele 5 0 5"))
        #expect(result.succeeded)
        #expect(abs((realm.server.world.get(Transform.self, for: gmClient.value)?.position.z ?? 0) - 5) < 0.01)
        let row = try #require(try realm.server.gm.audit.query(GMAuditQuery(action: "gm.teleport")).first)
        #expect(row.via == "chat" && row.actor == "100" && row.actorName == "Gm")
        // ".summon Bob" brings Bob to the GM.
        #expect(realm.server.gm.chatCommand(from: gmClient.key, entity: gmClient.value, text: ".summon Bob")?.succeeded == true)
        // The social services see the GM's role (no chat limits, may mute).
        #expect(realm.server.world.social.isGameMaster(gmClient.value) && !realm.server.world.social.isGameMaster(playerClient.value))
    }

    @Test func announcementsAndMutesGoThroughTheSocialHub() throws {
        let realm = try Realm(roles: [("Gm", .gameMaster), ("Bob", .player), ("Ann", .player)])
        realm.run(seconds: 1.5)
        // The social node logs characters in on their first request; log them in directly here.
        for entity in realm.server.avatars.values { realm.server.world.social.login(entity, name: realm.server.world.get(Name.self, for: entity)?.value) }
        realm.run(seconds: 0.2)
        #expect(realm.call("gm.announce", ["text": "Server restarts in 5 minutes"], as: .moderator).ok)
        realm.run(seconds: 0.2)
        for name in ["Bob", "Ann"] {
            let owner = try #require(realm.server.gm.player(named: name)?.owner)
            let lines = realm.server.world.social.chatLog[owner] ?? []
            #expect(lines.contains { $0.channel == .system && $0.text == "Server restarts in 5 minutes" }, "\(name) didn't get the announcement")
        }
        #expect(realm.call("gm.mute", ["name": "Bob", "minutes": 5, "reason": "caps"], as: .moderator).ok)
        realm.run(seconds: 0.2)
        let bob = try #require(realm.server.gm.player(named: "Bob")?.owner)
        #expect((realm.server.world.social.mutedUntil[bob] ?? 0) > Date().timeIntervalSince1970 + 200)
        #expect(realm.call("gm.unmute", ["name": "Bob"], as: .moderator).ok)
        realm.run(seconds: 0.2)
        #expect((realm.server.world.social.mutedUntil[bob] ?? 0) < Date().timeIntervalSince1970)
    }

    @Test func theWorldServiceForwardsSignedCallsOnly() throws {
        let realm = try Realm(roles: [("Gm", .gameMaster), ("Bob", .player)])
        realm.run(seconds: 1.5)
        let call = GMForwardedCall(tool: "gm.find", arguments: ["name": "Bob"], actor: MCPPrincipal(id: "5", name: "ops", role: "moderator"), via: "mcp")
        let query = try #require(call.query(key: realm.key))
        let answer = realm.server.response(method: "GET", path: "/v1/gm/call?" + query)
        let found = GMResult(json: try JSON(parsing: answer.body))
        #expect(answer.status == 200 && found.ok)
        // Another key's signature, or an old one: refused.
        let forged = try #require(call.query(key: NetKey.random()))
        #expect(realm.server.response(method: "GET", path: "/v1/gm/call?" + forged).status == 401)
        let stale = try #require(call.query(key: realm.key, time: Int(Date().timeIntervalSince1970) - 120))
        #expect(realm.server.response(method: "GET", path: "/v1/gm/call?" + stale).status == 401)
        // The role in the call still applies.
        let teleport = GMForwardedCall(tool: "gm.teleport", arguments: ["name": "Bob", "x": 1, "z": 1], actor: MCPPrincipal(id: "5", name: "ops", role: "moderator"),
                                       via: "mcp")
        let refused = realm.server.response(method: "GET", path: "/v1/gm/call?" + (teleport.query(key: realm.key) ?? ""))
        let refusal = GMResult(json: try JSON(parsing: refused.body))
        #expect(!refusal.ok)
    }

    @Test func gmEndpointRefusesInsecureConfigurations() throws {
        let log = ServerLog(format: .json, write: { _ in })
        var options = GMEndpointOptions()
        options.port = 0
        // No way to check keys: refused.
        #expect(throws: ServerError.self) { try GMEndpoint.start(options: options, name: "t", log: log, environment: [:]) { _, _, _ in .done(.refused("")) } }
        // A public address without TLS: refused.
        options.host = "0.0.0.0"
        #expect(throws: ServerError.self) {
            try GMEndpoint.start(options: options, name: "t", log: log, environment: ["ACRO_GM_KEY": String(repeating: "a", count: 64)]) { _, _, _ in .done(.refused("")) }
        }
        // A short console key: refused.
        options.host = "127.0.0.1"
        #expect(throws: ServerError.self) {
            try GMEndpoint.start(options: options, name: "t", log: log, environment: ["ACRO_GM_KEY": "short"]) { _, _, _ in .done(.refused("")) }
        }
        let endpoint = try GMEndpoint.start(options: options, name: "t", log: log, environment: ["ACRO_GM_KEY": String(repeating: "b", count: 64)]) { _, _, _ in
            .done(.refused(""))
        }
        defer { endpoint.close() }
        #expect(endpoint.url.hasPrefix("http://127.0.0.1:"))
        #expect(endpoint.authenticator.authenticate("Bearer " + String(repeating: "b", count: 64))?.role == "admin")
        #expect(endpoint.authenticator.authenticate("Bearer " + String(repeating: "c", count: 64)) == nil)
    }

    @Test func engineCrashReportsParseForUpload() throws {
        let text = """
            Engine crash report
            Reason: SIGSEGV (invalid memory access)
            Date: 2026-12-02T10:00:00Z
            Process: GameRunner (pid 42)
            OS: Version 27.2

            Engine
              app: SampleGame
              version: 0.75.0
              platform: macos
              session: abc123

            Backtrace
              0 GameRunner frame0
              1 GameRunner frame1

            Last log lines
              hello
            """
        let report = try #require(CrashReportUploader.parse(text, modified: 0))
        #expect(report.app == "SampleGame" && report.version == "0.75.0" && report.platform == "macos" && report.sessionID == "abc123")
        #expect(report.message == "SIGSEGV (invalid memory access)" && report.kind == "signal")
        #expect(report.backtrace == "0 GameRunner frame0\n1 GameRunner frame1")
        #expect(report.time == 1_796_205_600)
        #expect(CrashReportUploader.parse("not a report", modified: 0) == nil)
    }
}
#endif
