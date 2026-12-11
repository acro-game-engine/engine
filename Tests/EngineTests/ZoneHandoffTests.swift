#if canImport(Darwin) || canImport(Glibc)
import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineNet
@testable import EngineScene

// Multi-zone worlds (ACRO_NEEDS 16, docs/Server.md "Multi-zone worlds"): two zone servers of one
// world in this process on a loopback network, sharing a store (presence rows, characters) and a
// social bus with one hub, and clients that walk across the border. The multi-process proof with
// PostgreSQL is Scripts/zone-proof.sh.

@MainActor @Suite(.serialized) struct ZoneHandoffTests {
    static let key = NetKey.random()
    static let channel = "Spells/Meditate.ability"
    static let buff = "Spells/Inspire.ability"

    final class Lines: @unchecked Sendable {
        private let lock = NSLock()
        private var stored: [String] = []
        func append(_ line: String) { lock.lock(); stored.append(line); lock.unlock() }
        var lines: [String] { lock.lock(); defer { lock.unlock() }; return stored }
    }

    /// Two zones split at x = 0, their servers, the shared store and hub, and player clients.
    @MainActor final class World2 {
        let network = LoopbackNetwork(conditions: LinkConditions(latency: 0.01), seed: 7)
        let store = MemoryGameStore()
        let bus = InProcessSocialBus()
        let hub: SocialHub
        let config: ZoneWorldConfig
        var servers: [String: DedicatedServer] = [:]
        var serverPeers: [UInt16: PeerID] = [:]
        let logs = Lines()
        var time = 0.0
        var players: [Player] = []
        let configPath: String

        init(overlap: Float = 100) throws {
            bus.encodes = true
            hub = SocialHub(bus: bus, store: store)
            config = ZoneWorldConfig(realm: "Test", overlap: overlap, handoffMargin: 2, zones: [
                ZoneDefinition(id: "west", rects: [ZoneRect(minX: -1000, minZ: -1000, maxX: 0, maxZ: 1000)], port: 7801, healthPort: 8801),
                ZoneDefinition(id: "east", rects: [ZoneRect(minX: 0, minZ: -1000, maxX: 1000, maxZ: 1000)], port: 7802, healthPort: 8802),
            ])
            configPath = NSTemporaryDirectory() + "zone-test-\(UUID().uuidString).json"
            try JSONEncoder().encode(config).write(to: URL(fileURLWithPath: configPath))
            for zone in config.zones { try startServer(zone.id) }
        }

        func startServer(_ id: String) throws {
            let zone = config.zone(id: id)!
            var options = DedicatedServerOptions()
            options.healthPort = nil
            options.avatars = true
            options.tokenKey = ZoneHandoffTests.key
            options.worldConfigPath = configPath
            options.zoneID = id
            options.characterSaveInterval = 0
            let world = World()
            world.spawn(Transform(position: Vec3(-1, 0, 0)), Name("West post"))
            world.spawn(Transform(position: Vec3(1, 0, 0)), Name("East post"))
            for (i, e) in world.roots.enumerated() { world.setEntityID(EntityID(high: 1, low: UInt64(i + 1)), for: e) }
            var gameplay = NetGameplayServer.Configuration()
            gameplay.socialBus = bus
            let stores = GameplayStores(backend: "memory", inventory: store, quests: store, characters: store, records: store, social: store)
            let logs = self.logs
            let server = DedicatedServer(world: world, transport: network.makeEndpoint(), options: options, name: id,
                                         log: ServerLog(format: .json, write: { logs.append($0) }), gameplay: gameplay, stores: stores)
            world.abilities.register(AbilityDefinition(name: "Meditate", gcdCategory: "none", channel: 6, ticks: 6,
                                                       targeting: AbilityTargeting(type: .caster), castWhileMoving: true, effects: [.heal(1)]),
                                     as: ZoneHandoffTests.channel)
            world.abilities.register(AbilityDefinition(name: "Inspire", cooldown: 120, gcdCategory: "none", targeting: AbilityTargeting(type: .caster),
                                                       effects: [AbilityEffect(type: .applyAura, aura: "inspired")],
                                                       auras: [AuraDefinition(id: "inspired", name: "Inspired", duration: 60, harmful: false)]),
                                     as: ZoneHandoffTests.buff)
            let peers = self.serverPeers
            _ = peers
            server.zone?.linkTransport = { [unowned self] target in (network.makeEndpoint(), serverPeers[target.port]!) }
            #expect(server.zone?.problem == nil)
            server.zone?.start()
            servers[id] = server
            serverPeers[zone.port] = (server.net.transport as! LoopbackTransport).id
        }

        /// A character saved at `x` (so it logs in on that side) with a token for that zone.
        func addPlayer(_ name: String, id: UInt64, x: Float) throws -> Player {
            let owner = NetTokenIdentity.ownerKey(characterID: id)
            try store.commit(CharacterRecord(owner: owner, revision: 1, position: [x, 0.05, 0], savedAt: 1), expectedRevision: 0, reason: "seed")
            let zone = config.zone(at: x, 0)
            let identity = NetTokenIdentity(accountID: id, characterID: id, realmID: 1, ownerKey: owner, characterName: name)
            let token = try NetConnectTokenIssuer(key: ZoneHandoffTests.key, protocolID: DedicatedServerOptions.defaultTokenProtocolID)
                .issue(clientID: id, serverAddresses: zone.addresses, userData: identity.encoded(), validFor: 120)
            let player = try Player(name: name, owner: owner, world: self, zone: zone, token: token)
            players.append(player)
            return player
        }

        func run(seconds: Double, each: () -> Void = {}) {
            let dt = 0.05
            for _ in 0..<Int((seconds / dt).rounded()) {
                each()
                time += dt
                network.now = time
                for id in servers.keys.sorted() { servers[id]!.step() }
                for player in players { player.update(dt: dt) }
            }
        }

        func presence(_ owner: String) -> ZonePresence? { try? store.loadPresence(owner: owner) }
        func dump() {
            guard ProcessInfo.processInfo.environment["ZONE_TEST_DUMP"] != nil else { return }
            for line in logs.lines where line.contains("zone.") || line.contains("character.") { print(line) }
        }
        func lines(_ event: String) -> [String] { logs.lines.filter { $0.contains("\"event\":\"\(event)\"") } }
    }

    @MainActor final class Player {
        let name: String
        let owner: String
        let world = World()
        let zone: NetZoneClient
        let messages: NetClientMessages
        let gameplay: NetGameplayClient
        var events: [NetClientEvent] = []
        var move = Vec2(0, 0)
        var inputs = 0

        init(name: String, owner: String, world w: World2, zone definition: ZoneDefinition, token: NetConnectToken) throws {
            self.name = name
            self.owner = owner
            let transport = w.network.makeEndpoint()
            let client = NetClient(world: world, transport: transport, server: w.serverPeers[definition.port]!, security: .connectToken(token))
            messages = NetClientMessages(client: client, protocolVersion: 1)
            gameplay = NetGameplayClient(messages: messages, world: world)
            zone = NetZoneClient(world: world, client: client, messages: messages)
            zone.makeTransport = { [unowned w] address in
                guard case .udp(_, let port) = address, let peer = w.serverPeers[port] else { throw NetServerAddress.Failure.unparsable("\(address)") }
                return (w.network.makeEndpoint(), peer)
            }
        }

        func update(dt: Double) {
            if move != .zero, gameplay.player != nil {
                zone.sendInput(NetCharacterInput(move: move).encoded())
                inputs += 1
            }
            events += zone.update(dt: dt)
            gameplay.update()
            world.propagateTransforms()
        }

        var position: Vec3? { gameplay.player.flatMap { world.get(Transform.self, for: $0)?.position } }

        /// The entity named `name` in this client's world.
        func entity(named name: String) -> Entity? {
            var found: Entity?
            world.query(Name.self) { e, n in if n.value == name { found = e } }
            return found
        }
    }

    // MARK: Tests

    @Test func configGeometryNeighborsAndValidation() throws {
        let config = ZoneWorldConfig(overlap: 100, zones: [
            ZoneDefinition(id: "a", rects: [ZoneRect(minX: 0, minZ: 0, maxX: 100, maxZ: 100)], port: 1, healthPort: 2),
            ZoneDefinition(id: "b", rects: [ZoneRect(minX: 100, minZ: 0, maxX: 200, maxZ: 100), ZoneRect(minX: 0, minZ: 100, maxX: 200, maxZ: 200)],
                           port: 3, webSocketPort: 4, healthPort: 5),
            ZoneDefinition(id: "c", rects: [ZoneRect(minX: 1000, minZ: 0, maxX: 1100, maxZ: 100)], port: 6, healthPort: 7),
        ])
        try config.validate()
        #expect(config.zone(at: 99.9, 50).id == "a")
        #expect(config.zone(at: 100, 50).id == "b")       // half-open: the edge belongs to one zone
        #expect(config.zone(at: 50, 150).id == "b")       // b's second rect
        #expect(config.zone(at: 2000, 50).id == "c")      // off the map: the nearest
        #expect(config.neighbors(of: "a").map(\.id) == ["b"])
        #expect(config.zone(id: "b")!.addresses == ["127.0.0.1:3", "ws://127.0.0.1:4/"])
        #expect(abs(config.zone(id: "b")!.distance(x: 40, z: 50) - 50) < 0.001)
        let decoded = try JSONDecoder().decode(ZoneWorldConfig.self, from: JSONEncoder().encode(config))
        #expect(decoded == config)
        var overlapping = config
        overlapping.zones[2].rects = [ZoneRect(minX: 50, minZ: 50, maxX: 60, maxZ: 60)]
        #expect(throws: ZoneConfigError.self) { try overlapping.validate() }
        #expect(ZoneControl(decoding: ZoneControl.prepare(owner: "character-7", epoch: 9, entity: EntityID(high: 3, low: 4)).encoded())
                == .prepare(owner: "character-7", epoch: 9, entity: EntityID(high: 3, low: 4)))
        #expect(ZoneControl(decoding: [0xA7, 1, 2]) == nil)
    }

    @Test func transferStateRoundTripsAuraCastCooldownAndThreat() throws {
        let a = World(), b = World()
        let ability = AbilityDefinition(name: "Meditate", gcdCategory: "none", channel: 6, ticks: 6, targeting: AbilityTargeting(type: .caster),
                                        castWhileMoving: true, effects: [.heal(1)])
        let buff = AbilityDefinition(name: "Inspire", cooldown: 120, gcdCategory: "none", targeting: AbilityTargeting(type: .caster),
                                     effects: [AbilityEffect(type: .applyAura, aura: "inspired")],
                                     auras: [AuraDefinition(id: "inspired", name: "Inspired", duration: 60, harmful: false)])
        for w in [a, b] {
            w.abilities.register(ability, as: Self.channel)
            w.abilities.register(buff, as: Self.buff)
        }
        let id = EntityID(high: 9, low: 9)
        let unit = a.spawn(Transform(), Health(max: 100, team: "players"), Caster(player: true))
        a.setEntityID(id, for: unit)
        #expect(a.cast(Self.buff, by: unit).succeeded)
        #expect(a.cast(Self.channel, by: unit).succeeded)
        for _ in 0..<25 { a.updateAbilities(dt: 0.1) }   // 2.5 s: two ticks of six
        let state = a.captureZoneTransfer(of: unit)
        #expect(state.cast?.ticksDone == 2)
        #expect(state.auras.count == 1 && state.cooldowns[Self.buff] != nil)
        let data = try JSONEncoder().encode(state)
        let restored = try JSONDecoder().decode(ZoneTransferState.self, from: data)
        #expect(restored == state)
        a.forgetUnitState(unit)
        #expect(a.castState(of: unit) == nil && a.auras(on: unit).isEmpty)
        let there = b.spawn(Transform(), Health(max: 100, team: "players"), Caster(player: true))
        b.setEntityID(id, for: there)
        #expect(b.applyZoneTransfer(restored, to: there).isEmpty)
        #expect(b.castState(of: there)?.ticksDone == 2)
        #expect(b.auras(on: there).first?.name == "Inspired")
        #expect(b.cooldownRemaining(Self.buff, of: there) > 100)
        let before = b.abilities.lastSequence
        for _ in 0..<40 { b.updateAbilities(dt: 0.1) }
        let log = b.abilities.entries(after: before)
        #expect(log.filter { $0.kind == .channelTick }.count == 4)
        #expect(log.contains { $0.kind == .castSuccess })
    }

    /// The done-when: a player walks across the border with a group member on the other side,
    /// sees them the whole time, and keeps its channel going; a whisper crosses servers.
    @Test func playerWalksAcrossTheBorderWithCastAndGroup() throws {
        let w = try World2()
        let alice = try w.addPlayer("Alice", id: 1, x: -10)
        let bob = try w.addPlayer("Bob", id: 2, x: 8)
        w.run(seconds: 1.5)
        #expect(w.presence(alice.owner)?.zone == "west")
        #expect(w.presence(bob.owner)?.zone == "east")
        #expect(alice.position.map { abs($0.x + 10) < 0.1 } == true)
        // Each sees the other across the border (mirrors).
        #expect(alice.entity(named: "Bob") != nil)
        #expect(bob.entity(named: "Alice") != nil)
        // Group across servers (the hub is shared): Alice invites Bob.
        alice.gameplay.social?.request(.groupInvite, target: "Bob")
        w.run(seconds: 0.3)
        bob.gameplay.social?.request(.groupAccept)
        w.run(seconds: 0.3)
        #expect(alice.gameplay.social?.group?.members.count == 2)
        // A buff, then a channel, then walk east at 4 m/s.
        alice.gameplay.abilities?.cast(Self.buff)
        w.run(seconds: 0.2)
        alice.gameplay.abilities?.cast(Self.channel)
        w.run(seconds: 0.2)
        alice.move = Vec2(4, 0)
        var bobMissing = 0
        var switchedAt: Double?
        var frame = 0
        w.run(seconds: 6) {
            frame += 1
            if ProcessInfo.processInfo.environment["ZONE_TEST_DUMP"] != nil, frame % 10 == 0 {
                let server = w.servers["west"]!.avatars.values.first.flatMap { w.servers["west"]!.world.get(Transform.self, for: $0)?.position }
                print("t", w.time, "client", alice.position.map { "\($0.x)" } ?? "-", "west avatar", server.map { "\($0.x)" } ?? "-", "inputs", alice.inputs)
            }
            if alice.entity(named: "Bob") == nil { bobMissing += 1 }
            if switchedAt == nil, alice.zone.zone == "east" { switchedAt = w.time }
        }
        alice.move = .zero
        w.run(seconds: 1)
        w.dump()
        if ProcessInfo.processInfo.environment["ZONE_TEST_DUMP"] != nil {
            for e in alice.world.abilities.log { print("alice log", e.kind, e.ability, e.reason) }
        }
        #expect(switchedAt != nil)
        #expect(bobMissing == 0)
        #expect(w.presence(alice.owner)?.state == .active && w.presence(alice.owner)?.zone == "east")
        #expect(alice.zone.stats.switches == 1 && alice.zone.stats.redirects == 0)
        // East has Alice as a player, west only as a mirror.
        let east = w.servers["east"]!, west = w.servers["west"]!
        #expect(east.zone?.activeOwners.contains(alice.owner) == true)
        #expect(west.zone?.activeOwners.contains(alice.owner) == false)
        var westMirrors = 0
        west.world.query(Name.self, ZoneMirror.self) { _, n, _ in if n.value == "Alice" { westMirrors += 1 } }
        #expect(westMirrors == 1)
        // The channel finished on east with all six ticks between both servers.
        let log = alice.world.abilities.log
        #expect(log.contains { $0.kind == .castSuccess && $0.ability == Self.channel })
        #expect(!log.contains { [.castCancelled, .castInterrupted, .castFailed].contains($0.kind) })
        let heals = w.lines("zone.handoff.arrived")
        #expect(heals.count == 1 && heals[0].contains("\"cast\":true") && heals[0].contains("\"auras\":1"))
        let eastAvatar = east.avatars.values.first { east.world.get(Name.self, for: $0)?.value == "Alice" }!
        #expect(east.world.auras(on: eastAvatar).first?.name == "Inspired")
        #expect(east.world.cooldownRemaining(Self.buff, of: eastAvatar) > 100)
        // Still grouped, and a whisper from Bob (east) to Alice (now east) and from Alice back.
        #expect(alice.gameplay.social?.group?.members.count == 2)
        bob.gameplay.social?.whisper("Alice", "still with you")
        w.run(seconds: 0.3)
        #expect(alice.gameplay.social?.chat.contains { $0.text == "still with you" } == true)
        // Alice walks back west: a second handoff, the other way.
        alice.move = Vec2(-4, 0)
        w.run(seconds: 7) { if alice.entity(named: "Bob") == nil { bobMissing += 1 } }
        alice.move = .zero
        w.run(seconds: 1)
        #expect(alice.zone.stats.switches == 2)
        #expect(w.presence(alice.owner)?.zone == "west")
        #expect(bobMissing == 0)
        // No character was ever active on two servers: each handoff committed once.
        #expect(w.lines("zone.handoff.committed").count == 2)
        #expect(w.lines("zone.handoff.aborted").isEmpty)
    }

    /// The target can't take the player: between the source's prepare and the target's commit the
    /// row was released (a world service that wrongly thought the target dead). The target refuses,
    /// the source claims it back and keeps the player, and the next attempt goes through.
    @Test func refusedHandoffIsReclaimedThenRetried() throws {
        let w = try World2()
        let alice = try w.addPlayer("Alice", id: 1, x: -3)
        w.run(seconds: 1.5)
        alice.gameplay.abilities?.cast(Self.channel)
        w.run(seconds: 0.2)
        alice.move = Vec2(4, 0)
        var released = false
        var holdersSeen: Set<Int> = []
        w.run(seconds: 8) {
            if !released, let row = w.presence(alice.owner), row.state == .transferring {
                released = !((try? w.store.releasePresences(zone: "east", reason: "test")) ?? []).isEmpty
            }
            holdersSeen.insert(w.servers.values.filter { $0.zone!.activeOwners.contains(alice.owner) }.count)
            if let p = alice.position, p.x > 12 { alice.move = .zero }
        }
        alice.move = .zero
        w.run(seconds: 2)
        #expect(released)
        let west = w.servers["west"]!, east = w.servers["east"]!
        #expect(west.zone!.stats.refused >= 1 && west.zone!.stats.aborted >= 1)
        // Never on two servers at once; at the end on east (the retry went through).
        #expect(!holdersSeen.contains(2))
        #expect(w.presence(alice.owner)?.state == .active && w.presence(alice.owner)?.zone == "east")
        #expect(east.zone!.activeOwners == [alice.owner] && west.zone!.activeOwners.isEmpty)
        #expect(alice.zone.zone == "east")
    }

    /// The target dies before committing: the source gets no answer, finds the row still
    /// transferring at its epoch, aborts and keeps the player (and its cast); when the target is
    /// back, the player crosses.
    @Test func targetCrashBeforeCommitAbortsThenCrossesLater() throws {
        let w = try World2()
        let alice = try w.addPlayer("Alice", id: 1, x: -3)
        w.run(seconds: 1.5)
        alice.move = Vec2(4, 0)
        var killed = false
        w.run(seconds: 8) {
            if !killed, w.presence(alice.owner)?.state == .transferring {
                w.servers["east"] = nil   // east stops before the prepare reaches it
                killed = true
            }
            if let p = alice.position, p.x > 6 { alice.move = .zero }
        }
        #expect(killed)
        w.dump()
        let west = w.servers["west"]!
        #expect(west.zone!.stats.aborted >= 1)
        #expect(w.presence(alice.owner)?.zone == "west" && w.presence(alice.owner)?.state == .active)
        #expect(west.zone!.activeOwners == [alice.owner])
        // East restarts (a new process: nothing in memory) and the player crosses.
        try w.startServer("east")
        w.run(seconds: 8)
        #expect(w.presence(alice.owner)?.zone == "east")
        #expect(w.servers["east"]!.zone!.activeOwners == [alice.owner])
        #expect(w.servers["west"]!.zone!.activeOwners.isEmpty)
    }

    /// The source dies mid-handoff (presence `transferring` with its in-flight state committed,
    /// no prepare sent): the target completes the handoff from the store alone when the player
    /// arrives with a fresh token (the world service's /v1/reconnect).
    @Test func sourceCrashMidHandoffCompletesOnArrival() throws {
        let w = try World2()
        let alice = try w.addPlayer("Alice", id: 1, x: -3)
        w.run(seconds: 1.5)
        alice.gameplay.abilities?.cast(Self.buff)
        w.run(seconds: 0.2)
        let west = w.servers["west"]!
        let avatar = try #require(west.avatars.values.first)
        // What west's prepare commits, then west is gone.
        let row = try #require(w.presence(alice.owner))
        let transfer = west.world.captureZoneTransfer(of: avatar)
        try w.store.commit(GameplayTransaction(presence: [ZonePresenceCommit(
            presence: row.next(state: .transferring, target: "east", transfer: try JSONEncoder().encode(transfer)), expectedEpoch: row.epoch, reason: "test")]))
        w.servers["west"] = nil
        let identity = NetTokenIdentity(accountID: 1, characterID: 1, realmID: 1, ownerKey: alice.owner, characterName: "Alice")
        let east = w.config.zone(id: "east")!
        let token = try NetConnectTokenIssuer(key: Self.key, protocolID: DedicatedServerOptions.defaultTokenProtocolID)
            .issue(clientID: 1, serverAddresses: east.addresses, userData: identity.encoded())
        try alice.zone.reconnect(zone: "east", addresses: east.addresses, token: token)
        w.run(seconds: 2)
        #expect(w.presence(alice.owner)?.state == .active && w.presence(alice.owner)?.zone == "east")
        let server = w.servers["east"]!
        #expect(server.zone!.activeOwners == [alice.owner])
        let arrived = try #require(server.avatars.values.first)
        #expect(server.world.auras(on: arrived).first?.name == "Inspired")
        #expect(server.world.cooldownRemaining(Self.buff, of: arrived) > 100)
        #expect(alice.gameplay.player != nil)
    }

    /// The world service's HTTP answers: a signed locate for the login service, a reconnect with an
    /// old token, dev tokens only when allowed.
    @Test func worldServiceLocatesAndReissues() throws {
        let w = try World2()
        try w.store.commit(CharacterRecord(owner: "character-9", revision: 1, position: [40, 0, 0]), expectedRevision: 0, reason: "seed")
        let service = try WorldService(configPath: w.configPath, tokenKey: Self.key, log: ServerLog(format: .json, write: { _ in }))
        service.use(store: w.store)
        service.markUp("west")
        service.markUp("east")
        let time = String(Int(Date().timeIntervalSince1970))
        let sig = NetServiceSignature.sign(key: Self.key, context: "acro-world-locate", message: "character-9|\(time)")
        #expect(service.response(method: "GET", path: "/v1/locate?owner=character-9&time=\(time)&sig=\(sig)").body.contains("\"zone\":\"east\""))
        #expect(service.response(method: "GET", path: "/v1/locate?owner=character-9&time=\(time)&sig=00").status == 401)
        #expect(service.response(method: "GET", path: "/v1/dev/token?owner=character-9").status == 404)
        // A reconnect with a token that expired a minute ago: a fresh one for the zone owning it.
        let identity = NetTokenIdentity(accountID: 9, characterID: 9, realmID: 1, ownerKey: "character-9", characterName: "Nine")
        let old = try NetConnectTokenIssuer(key: Self.key, protocolID: DedicatedServerOptions.defaultTokenProtocolID)
            .issue(clientID: 9, serverAddresses: ["x:1"], userData: identity.encoded(), validFor: 1, now: NetClock.unixTime() - 60)
        let answer = service.response(method: "GET", path: "/v1/reconnect?token=\(old.hex)")
        #expect(answer.status == 200 && answer.body.contains("\"zone\":\"east\""))
        let forged = try NetConnectTokenIssuer(key: .random(), protocolID: DedicatedServerOptions.defaultTokenProtocolID)
            .issue(clientID: 9, serverAddresses: ["x:1"], userData: identity.encoded())
        #expect(service.response(method: "GET", path: "/v1/reconnect?token=\(forged.hex)").status == 401)
        // While its zone is active elsewhere, presence wins over the saved position.
        try w.store.commit(GameplayTransaction(presence: [ZonePresenceCommit(presence: ZonePresence(owner: "character-9", zone: "west", state: .active, epoch: 1),
                                                                            expectedEpoch: 0, reason: "test")]))
        #expect(service.locate("character-9")?.id == "west")
    }
}
#endif
