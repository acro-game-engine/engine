#if canImport(Darwin) || canImport(Glibc)
import Foundation
import Testing
@testable import AcroBotKit
@testable import Engine

// Instances (ACRO_NEEDS 17): the bots' instance proof in one process: a zone server with the
// load-test world and the proof's portals, an instance host with the code-made maps, the hub and
// the instance director on one in-process bus, a shared memory store, 38 bots on a loopback
// network, all on one simulated clock. The multi-process run with PostgreSQL is
// Scripts/instance-proof.sh.

@MainActor @Suite(.serialized) struct InstanceProofTests {
    @MainActor final class Realm {
        let network = LoopbackNetwork(conditions: LinkConditions(latency: 0.005), seed: 17)
        let store = MemoryGameStore()
        let bus = InProcessSocialBus()
        let key = NetKey.random()
        let hub: SocialHub
        let director: InstanceDirector
        let config: ZoneWorldConfig
        let zone: DedicatedServer
        let host: InstanceHost
        let swarm: BotSwarm
        var peers: [UInt16: PeerID] = [:]
        var time = 0.0
        let base = 1_900_000_000.0
        var lines: [String] = []

        init() throws {
            bus.encodes = true
            var instances = InstanceProofContent.worldConfig(hostPorts: [7900, 7960], hostHealthPort: nil, dedicatedPorts: nil)
            for i in instances.maps.indices where instances.maps[i].kind == .raid { instances.maps[i].emptyTimeout = 3 }
            config = ZoneWorldConfig(realm: "Proof", zones: [ZoneDefinition(id: "overworld", rects: [ZoneRect(minX: -1000, minZ: -1000, maxX: 1000, maxZ: 1000)],
                                                                             port: 7811, healthPort: 8811)], instances: instances)
            let path = NSTemporaryDirectory() + "instance-proof-\(UUID().uuidString).json"
            try JSONEncoder().encode(config).write(to: URL(fileURLWithPath: path))
            hub = SocialHub(bus: bus, store: store)
            director = InstanceDirector(hub: hub, bus: bus, config: instances, store: store)
            let stores = GameplayStores(backend: "memory", inventory: store, quests: store, characters: store, records: store, social: store)
            // The open world: the load-test world without wolves, with the proof's portals.
            var worldOptions = LoadTestWorldOptions()
            worldOptions.camps = 0
            let world = LoadTestWorld.make(worldOptions)
            InstanceProofContent.addPortals(to: world, instances: instances)
            var options = DedicatedServerOptions()
            options.healthPort = nil
            options.avatars = true
            options.tokenKey = key
            options.worldConfigPath = path
            options.zoneID = "overworld"
            options.characterSaveInterval = 0
            options.maxClients = 64
            var gameplay = NetGameplayServer.Configuration()
            gameplay.socialBus = bus
            zone = DedicatedServer(world: world, transport: network.makeEndpoint(), options: options, name: "overworld",
                                   log: ServerLog(format: .json, write: { _ in }), gameplay: gameplay, stores: stores)
            #expect(zone.zone?.problem == nil)
            zone.zone?.start()
            var hostOptions = DedicatedServerOptions()
            hostOptions.tokenKey = key
            hostOptions.characterSaveInterval = 0
            hostOptions.healthPort = nil
            host = try InstanceHost(id: "shared1", config: config, configPath: path, dedicated: false, port: nil, options: hostOptions, bus: bus, stores: stores,
                                    log: ServerLog(format: .json, write: { _ in }), worldFactory: { InstanceProofContent.makeWorld($0)! })
            var swarmOptions = SwarmOptions()
            swarmOptions.indices = Array(0..<InstanceProof.botsNeeded)
            swarmOptions.total = InstanceProof.botsNeeded
            var profile = BotProfile()
            profile.weights = ["idle": 1]
            profile.speed = 7
            var resolve: (UInt16) -> PeerID? = { _ in nil }
            let network = self.network
            swarm = BotSwarm(options: swarmOptions, profiles: BotProfileMix(single: profile), authority: DirectAuthority(addresses: ["127.0.0.1:7811"], key: key),
                             makeTransport: { address in
                                 guard case .udp(_, let port) = address, let peer = resolve(port) else { throw NetServerAddress.Failure.unparsable("\(address)") }
                                 return (network.makeEndpoint(), peer)
                             })
            peers[7811] = (zone.net.transport as! LoopbackTransport).id
            resolve = { [unowned self] port in peers[port] }
            host.makeTransport = { [unowned self] port in
                let transport = network.makeEndpoint()
                peers[port] = transport.id
                return transport
            }
            let clock: () -> Double = { [unowned self] in base + time }
            hub.clock = clock
            director.clock = clock
            host.clock = clock
            director.log = { [unowned self] event, fields in lines.append("\(event) \(fields.sorted { $0.key < $1.key })") }
        }

        func step(_ dt: Double = 0.05) {
            time += dt
            network.now = time
            zone.step()
            host.step()
            director.update()
            hub.update()
            swarm.step(dt: dt, now: time)
        }
    }

    /// The done-when: four groups into one dungeon get four copies, isolated; a raid kill saves
    /// its players and the save keeps one of them out of another copy, and its own copy is made
    /// again with the boss dead; a dungeon-finder pop with roles; a 2v2 arena moves ratings.
    @Test func botsProveInstancesLockoutsFinderAndArena() throws {
        let realm = try Realm()
        let proof = InstanceProof(bots: realm.swarm.bots, raidCloseWait: 8)
        var log: [String] = []
        proof.log = { log.append(String(format: "%.1f ", realm.time) + $0) }
        var steps = 0
        while !proof.finished, steps < 20 * 900 {
            realm.step()
            proof.step(now: realm.time)
            steps += 1
        }
        let r = proof.report
        if !r.passed || ProcessInfo.processInfo.environment["INSTANCE_TEST_DUMP"] != nil {
            print(log.joined(separator: "\n"))
            print(realm.director.status())
            print(realm.lines.suffix(80).joined(separator: "\n"))
        }
        #expect(proof.finished)
        #expect(r.failures.isEmpty, "\(r.failures)")
        #expect(r.dungeonInstances == 4)
        #expect(r.dungeonGroups.allSatisfy { $0.isolated == true })
        #expect(r.dungeonKillOnlyInOne == true)
        #expect(r.raidSaved.count == 5)
        #expect(r.raidLockedRefused == true)
        #expect(r.raidSecondGroupInstance != nil && r.raidSecondGroupInstance != r.raidInstance)
        #expect(r.raidReentryInstance == r.raidInstance && r.raidBossOnReentry == 0)
        #expect(r.finderRoles.values.sorted() == ["dps", "dps", "dps", "healer", "tank"])
        #expect(r.arenaWinner == 1)
        #expect(Set(r.arenaRatings.values) == [1516, 1484], "\(r.arenaRatings)")
        // The store has the saves and the ratings.
        let saves = try realm.store.loadRecord(kind: InstanceRecordKind.lockouts, key: realm.swarm.bots[20].identity.owner)
            .flatMap { try JSONDecoder().decode(PlayerLockouts.self, from: $0) }
        #expect(saves?.lockouts.first?.killed == ["raidBoss"])
        let rating = try realm.store.loadRecord(kind: InstanceRecordKind.rating, key: InstanceRecordKind.ratingKey(bracket: 2, owner: realm.swarm.bots[34].identity.owner))
            .flatMap { try JSONDecoder().decode(PvPRating.self, from: $0) }
        #expect(rating?.games == 1)
        // Everyone is back in the open world and its presence says so.
        for bot in realm.swarm.bots { #expect(try realm.store.loadPresence(owner: bot.identity.owner)?.zone == "overworld") }
        #expect(realm.director.stats.lockoutRefusals >= 1)
    }
}
#endif
