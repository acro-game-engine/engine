import Foundation
import Testing
@testable import EngineCore
@testable import EngineScene
@testable import EngineGameplay
@testable import EngineNet
import NetZoneKit

/// A typed event about one entity (NetRelevanceTests).
struct RelevanceTestEvent: NetMessage, Equatable {
    var entity: EntityID
}

/// Interest management (ACRO_NEEDS item 2, EngineNet/Net/NetRelevance.swift): a spatial grid and
/// relevance radius per client, distance bands, the priority accumulator under a budget,
/// owner-only components, spawns and despawns under loss, typed events scoped to the clients an
/// entity is relevant to, and the 300-client / 2,000-NPC benchmark (a small one here; the full
/// one with ACRO_NET_BENCH_FULL=1 or `NetZone relevance`).
@MainActor @Suite struct NetRelevanceTests {
    init() { GameplayComponents.register() }

    /// A server and `count` clients on one loopback network.
    @MainActor final class Zone {
        let network: LoopbackNetwork
        let world = World()
        let server: NetServer
        let messages: NetServerMessages
        var clients: [(net: NetClient, world: World, messages: NetClientMessages)] = []
        var time = 0.0
        let dt = 1.0 / 60.0
        var onStep: () -> Void = {}

        init(clients count: Int, conditions: LinkConditions = .perfect, relevance: NetRelevanceSettings? = NetRelevanceSettings()) {
            network = LoopbackNetwork(conditions: conditions, seed: 42)
            let serverEnd = network.makeEndpoint()
            server = NetServer(world: world, transport: serverEnd, security: .insecureDevelopment, secret: 5)
            server.sendInterval = 1.0 / 20.0
            server.relevance = relevance
            messages = NetServerMessages(server: server, protocolVersion: 1)
            for i in 0..<count {
                let end = network.makeEndpoint()
                let clientWorld = World()
                let net = NetClient(world: clientWorld, transport: end, server: serverEnd.id, security: .insecureDevelopment, salt: UInt64(i + 1))
                clients.append((net, clientWorld, NetClientMessages(client: net, protocolVersion: 1)))
            }
        }

        func step() {
            network.now = time
            onStep()
            world.update(dt: dt)
            server.update(time: time)
            _ = messages.update(time: time)
            for client in clients {
                client.net.update(dt: dt)
                _ = client.messages.update()
            }
            time += dt
        }

        func run(_ seconds: Double) { for _ in 0..<Int((seconds / dt).rounded()) { step() } }

        func id(_ index: Int) -> NetClientID { clients[index].net.clientID! }

        func has(_ client: Int, _ entity: Entity) -> Bool {
            guard let id = world.id(of: entity) else { return false }
            return clients[client].world.entity(for: id) != nil
        }

        func move(_ entity: Entity, to position: Vec3) {
            var transform = world.get(Transform.self, for: entity)!
            transform.position = position
            world.add(transform, to: entity)
        }
    }

    static let components = [Transform.componentName, Name.componentName]

    @Test func entitiesSpawnAndDespawnAsTheyEnterAndLeaveTheRadiusUnderLoss() throws {
        let zone = Zone(clients: 1, conditions: LinkConditions(latency: 0.05, jitter: 0.02, loss: 0.1, duplicate: 0.02),
                        relevance: NetRelevanceSettings(cellSize: 16, radius: 50))
        let player = zone.world.spawn(Transform(), Name("Player"), Replicated(components: Self.components))
        let near = zone.world.spawn(Transform(position: Vec3(10, 0, 0)), Name("Near"), Replicated(components: Self.components))
        let far = zone.world.spawn(Transform(position: Vec3(200, 0, 0)), Name("Far"), Replicated(components: Self.components))
        let walker = zone.world.spawn(Transform(position: Vec3(0, 0, 150)), Name("Walker"), Replicated(components: Self.components))
        zone.run(0.5)
        zone.server.players[zone.id(0)] = player
        zone.run(1.5)
        #expect(zone.has(0, player) && zone.has(0, near))
        #expect(!zone.has(0, far) && !zone.has(0, walker), "outside the 50 m radius")

        // The walker comes in: spawned on the client.
        zone.move(walker, to: Vec3(0, 0, 40))
        zone.run(1.5)
        #expect(zone.has(0, walker))
        let view = try #require(zone.server.relevantEntities(of: zone.id(0)))
        #expect(view.first?.reason == "own" && view.first?.distance == 0)
        #expect(view.contains { $0.id == zone.world.id(of: near) && $0.reason == "radius" && $0.acknowledged })
        #expect(!view.contains { $0.id == zone.world.id(of: far) })

        // Just past the radius it stays (hysteresis), well past it the client despawns it.
        zone.move(walker, to: Vec3(0, 0, 53))
        zone.run(1)
        #expect(zone.has(0, walker), "within radius x 1.1")
        zone.move(walker, to: Vec3(0, 0, 120))
        zone.run(1.5)
        #expect(!zone.has(0, walker), "left relevance: despawned on the client")
        // The player walks to the far entity: it arrives and the near one goes.
        zone.move(player, to: Vec3(190, 0, 0))
        zone.run(2)
        #expect(zone.has(0, far) && !zone.has(0, near))
        let stats = try #require(zone.server.relevanceStats(for: zone.id(0)))
        #expect(stats.entered >= 4 && stats.left >= 2, "\(stats)")
        #expect(zone.network.stats.dropped > 0)
    }

    @Test func ownerOnlyComponentsGoOnlyToTheOwnerWithOrWithoutRelevance() throws {
        for relevance in [nil, NetRelevanceSettings()] as [NetRelevanceSettings?] {
            let zone = Zone(clients: 2, relevance: relevance)
            let components = [Transform.componentName, Name.componentName, Attributes.componentName, VisibleStats.componentName,
                              Inventory.componentName]
            var players: [Entity] = []
            for i in 0..<2 {
                players.append(zone.world.spawn(Transform(position: Vec3(Float(i) * 5, 0, 0)), Name("P\(i)"),
                                                Attributes(stats: [StatDefinition(name: "strength", base: Float(10 + i))]),
                                                VisibleStats(values: ["level": Float(i + 1)]),
                                                Inventory(owner: "p\(i)", backpackSize: 4), Replicated(components: components)))
            }
            // A pet of client 0 (an entity it owns that isn't its player) and a bag child of the pet.
            let pet = zone.world.spawn(Transform(position: Vec3(2, 0, 0)), Name("Pet"), Attributes(stats: [StatDefinition(name: "bite", base: 3)]),
                                       Replicated(components: components))
            zone.run(0.3)
            zone.server.players[zone.id(0)] = players[0]
            zone.server.players[zone.id(1)] = players[1]
            zone.server.owners[pet] = zone.id(0)
            zone.run(1.5)
            for (index, own) in players.enumerated() {
                let other = players[1 - index]
                let clientWorld = zone.clients[index].world
                let mine = try #require(clientWorld.entity(for: zone.world.id(of: own)!))
                let theirs = try #require(clientWorld.entity(for: zone.world.id(of: other)!))
                #expect(clientWorld.get(Attributes.self, for: mine) != nil, "own Attributes")
                #expect(clientWorld.get(Inventory.self, for: mine)?.owner == "p\(index)", "own Inventory")
                #expect(clientWorld.get(Attributes.self, for: theirs) == nil, "never another player's Attributes")
                #expect(clientWorld.get(Inventory.self, for: theirs) == nil, "never another player's Inventory")
                #expect(clientWorld.get(VisibleStats.self, for: theirs)?.values["level"] == Float(2 - index), "the public subset")
                let petReplica = try #require(clientWorld.entity(for: zone.world.id(of: pet)!))
                #expect((clientWorld.get(Attributes.self, for: petReplica) != nil) == (index == 0), "the pet's sheet goes to its owner")
            }
            // Ownership moves: the pet's Attributes go to client 1 now, and leave client 0.
            zone.server.owners[pet] = zone.id(1)
            zone.run(1)
            let pet0 = zone.clients[0].world.entity(for: zone.world.id(of: pet)!)!
            let pet1 = zone.clients[1].world.entity(for: zone.world.id(of: pet)!)!
            #expect(zone.clients[0].world.get(Attributes.self, for: pet0) == nil)
            #expect(zone.clients[1].world.get(Attributes.self, for: pet1) != nil)
            #expect(zone.server.relevantEntities(of: zone.id(0))?.first { $0.id == zone.world.id(of: players[1]) }?.components
                    == [Name.componentName, Transform.componentName, VisibleStats.componentName])
        }
    }

    @Test func alwaysRelevantBigRadiiGroupMembersOwnEntitiesAndPhasing() throws {
        let zone = Zone(clients: 1, relevance: NetRelevanceSettings(radius: 100))
        let player = zone.world.spawn(Transform(), Replicated(components: Self.components))
        let zoneEvent = zone.world.spawn(Name("Zone event"), Replicated(components: [Name.componentName]))  // no Transform: everyone
        let beacon = zone.world.spawn(Transform(position: Vec3(2000, 0, 0)), Replicated(components: Self.components, alwaysRelevant: true))
        let boss = zone.world.spawn(Transform(position: Vec3(250, 0, 0)), Replicated(components: Self.components, relevanceRadius: 300))
        let mob = zone.world.spawn(Transform(position: Vec3(250, 0, 10)), Replicated(components: Self.components))
        let groupmate = zone.world.spawn(Transform(position: Vec3(900, 0, 900)), Replicated(components: Self.components))
        let pet = zone.world.spawn(Transform(position: Vec3(-600, 0, 0)), Replicated(components: Self.components))
        let ghost = zone.world.spawn(Transform(position: Vec3(5, 0, 0)), Name("phase 2"), Replicated(components: Self.components))
        let sword = zone.world.spawn(Transform(position: Vec3(0, 1, 0)), Replicated(components: Self.components))
        zone.world.setParent(sword, to: boss)
        var phase = 1
        zone.server.isVisible = { _, entity in zone.world.get(Name.self, for: entity)?.value != "phase 2" || phase >= 2 }
        zone.run(0.3)
        let client = zone.id(0)
        zone.server.players[client] = player
        zone.server.relevantTo[client] = [groupmate]
        zone.server.owners[pet] = client
        zone.run(1.5)
        #expect(zone.has(0, zoneEvent) && zone.has(0, beacon), "always relevant")
        #expect(zone.has(0, boss) && !zone.has(0, mob), "the boss's 300 m radius reaches 250 m, a mob's 100 m doesn't")
        #expect(zone.has(0, sword), "a child of a relevant entity")
        #expect(zone.has(0, groupmate) && zone.has(0, pet), "group members and own entities wherever they are")
        #expect(!zone.has(0, ghost), "phased out")
        let reasons = Dictionary(uniqueKeysWithValues: (zone.server.relevantEntities(of: client) ?? []).map { ($0.id, $0.reason) })
        #expect(reasons[zone.world.id(of: groupmate)!] == "relevantTo" && reasons[zone.world.id(of: pet)!] == "own")
        #expect(reasons[zone.world.id(of: beacon)!] == "always" && reasons[zone.world.id(of: boss)!] == "radius")
        phase = 2
        zone.server.relevantTo[client] = nil
        zone.run(1.5)
        #expect(zone.has(0, ghost), "phased in")
        #expect(!zone.has(0, groupmate), "left the group: out of relevance")
    }

    /// Per-player phasing (item 12): `World.isVisible(_:toPlayer:)` filters each client's view,
    /// with or without distance relevance; a child goes with its phased parent.
    @Test func phasedEntitiesGoOnlyToClientsInPhase() throws {
        for relevance in [NetRelevanceSettings(), nil] as [NetRelevanceSettings?] {
            let zone = Zone(clients: 2, relevance: relevance)
            var players: [Entity] = []
            for (i, owner) in ["a", "b"].enumerated() {
                players.append(zone.world.spawn(Transform(position: Vec3(Float(i), 0, 0)), Inventory(owner: owner, backpackSize: 4),
                                                Replicated(components: Self.components)))
            }
            let ghost = zone.world.spawn(Transform(position: Vec3(0, 0, 5)), Name("Ghost"), Phase(flag: "blessed"),
                                         Replicated(components: Self.components))
            let lantern = zone.world.spawn(Transform(position: Vec3(0, 1, 0)), Replicated(components: Self.components))
            zone.world.setParent(lantern, to: ghost)
            zone.run(0.3)
            for i in 0..<2 { zone.server.players[zone.id(i)] = players[i] }
            zone.run(1.5)
            #expect(!zone.has(0, ghost) && !zone.has(1, ghost) && !zone.has(0, lantern), "out of phase for both")
            _ = zone.world.setQuestFlag("blessed", for: players[0])
            zone.run(1.5)
            #expect(zone.has(0, ghost) && zone.has(0, lantern), "a is in phase")
            #expect(!zone.has(1, ghost) && !zone.has(1, lantern), "b isn't")
            if relevance != nil { #expect(zone.server.clientsRelevant(to: zone.world.id(of: ghost)!) == [zone.id(0)]) }
            _ = zone.world.setQuestFlag("blessed", false, for: players[0])
            zone.run(1.5)
            #expect(!zone.has(0, ghost), "phased out again: despawned")
        }
    }

    @Test func farEntitiesUpdateAtTheirBandRate() throws {
        let zone = Zone(clients: 1)
        let player = zone.world.spawn(Transform(), Replicated(components: Self.components))
        let near = zone.world.spawn(Transform(position: Vec3(10, 0, 0)), Replicated(components: Self.components))
        let middle = zone.world.spawn(Transform(position: Vec3(45, 0, 0)), Replicated(components: Self.components))
        let far = zone.world.spawn(Transform(position: Vec3(80, 0, 0)), Replicated(components: Self.components))
        zone.run(0.3)
        zone.server.players[zone.id(0)] = player
        zone.run(1)
        var phase: Float = 0
        zone.onStep = {
            phase += 0.05
            for entity in [near, middle, far] {
                var t = zone.world.get(Transform.self, for: entity)!
                t.position.z = sin(phase) * 3
                zone.world.add(t, to: entity)
            }
        }
        var updates: [Entity: Int] = [:]
        var last: [Entity: [UInt8]] = [:]
        for _ in 0..<180 {   // 3 s
            zone.step()
            for entity in [near, middle, far] {
                let bytes = zone.clients[0].net.newestState(of: zone.world.id(of: entity)!)?.components[Transform.componentName]
                if let bytes, bytes != last[entity] {
                    updates[entity, default: 0] += 1
                    last[entity] = bytes
                }
            }
        }
        // 20 Hz snapshots: near every one (~60), middle at 10 Hz (~30), far at 5 Hz (~15).
        #expect((50...62).contains(updates[near] ?? 0), "\(updates[near] ?? 0)")
        #expect((24...34).contains(updates[middle] ?? 0), "\(updates[middle] ?? 0)")
        #expect((12...18).contains(updates[far] ?? 0), "\(updates[far] ?? 0)")
        #expect((zone.server.relevanceStats(for: zone.id(0))?.heldByRate ?? 0) > 50)
    }

    @Test func priorityAccumulatorReachesEveryEntityUnderATightBudget() throws {
        let zone = Zone(clients: 1, relevance: NetRelevanceSettings(bands: []))
        zone.server.bandwidthLimit = 1_500
        let player = zone.world.spawn(Transform(), Replicated(components: Self.components))
        var movers: [Entity] = []
        for i in 0..<80 {
            let angle = Float(i) / 80 * 2 * .pi
            movers.append(zone.world.spawn(Transform(position: Vec3(cos(angle) * 40, 0, sin(angle) * 40)), Replicated(components: [Transform.componentName])))
        }
        zone.run(0.3)
        zone.server.players[zone.id(0)] = player
        zone.run(6)   // join backlog drains
        #expect(movers.allSatisfy { zone.has(0, $0) })
        var phase: Float = 0
        zone.onStep = {
            phase += 0.02
            for entity in movers {
                var t = zone.world.get(Transform.self, for: entity)!
                t.position.y = sin(phase) * 2
                zone.world.add(t, to: entity)
            }
        }
        var lastChange: [Entity: Double] = [:]
        var last: [Entity: [UInt8]] = [:]
        var longestGap = 0.0
        let start = zone.time
        let sentBefore = zone.server.connectionStats(of: zone.id(0))!.bytesSent
        for _ in 0..<300 {   // 5 s
            zone.step()
            for entity in movers {
                let bytes = zone.clients[0].net.newestState(of: zone.world.id(of: entity)!)?.components[Transform.componentName]
                if bytes != last[entity] {
                    longestGap = max(longestGap, zone.time - (lastChange[entity] ?? start))
                    lastChange[entity] = zone.time
                    last[entity] = bytes
                }
            }
        }
        for entity in movers { longestGap = max(longestGap, zone.time - (lastChange[entity] ?? start)) }
        let bytesPerSecond = Double(zone.server.connectionStats(of: zone.id(0))!.bytesSent - sentBefore) / 5
        // ~1,500 B/s carries ~10 of 80 movers per snapshot: each gets its turn about every 0.4-1 s (none starves).
        #expect(longestGap < 1.5, "an entity starved for \(longestGap) s")
        #expect(bytesPerSecond < 2_200, "\(bytesPerSecond) B/s for a 1,500 B/s budget (headers on top)")
        let stats = try #require(zone.server.relevanceStats(for: zone.id(0)))
        #expect(stats.droppedByBudget > 0 && (stats.bytesPerSecondByComponent[Transform.componentName] ?? 0) > 500, "\(stats)")
    }

    @Test func bandwidthByEntityFindsTheBusiestEntities() throws {
        // Roadmap 4B: the network debugger's bytes per entity. One fast mover with a big name,
        // one slow mover, idle props; the far one leaves the view and is forgotten.
        let zone = Zone(clients: 1, relevance: NetRelevanceSettings(cellSize: 16, radius: 60))
        let player = zone.world.spawn(Transform(), Name("Player"), Replicated(components: Self.components))
        let busy = zone.world.spawn(Transform(position: Vec3(5, 0, 0)), Name(String(repeating: "busy ", count: 20)), Replicated(components: Self.components))
        let slow = zone.world.spawn(Transform(position: Vec3(0, 0, 5)), Name("Slow"), Replicated(components: Self.components))
        var props: [Entity] = []
        for i in 0..<5 { props.append(zone.world.spawn(Transform(position: Vec3(-5, 0, Float(i))), Name("Prop \(i)"), Replicated(components: Self.components))) }
        zone.run(0.3)
        zone.server.players[zone.id(0)] = player
        var frame = 0
        zone.onStep = {
            frame += 1
            zone.move(busy, to: Vec3(5 + Float(frame % 120) * 0.1, Float(frame % 7), 0))
            var name = zone.world.get(Name.self, for: busy)!
            name.value = String(repeating: "busy ", count: 20) + "\(frame)"
            zone.world.add(name, to: busy)
            if frame % 20 == 0 { zone.move(slow, to: Vec3(0, 0, 5 + Float(frame) * 0.01)) }
        }
        zone.run(2)
        let all = try #require(zone.server.entityBandwidth(for: zone.id(0)))
        let busyID = zone.world.id(of: busy)!, slowID = zone.world.id(of: slow)!
        #expect(all.first?.id == busyID && all.first!.bytesPerSecond > 1000, "\(all)")
        let slowRate = all.first { $0.id == slowID }?.bytesPerSecond ?? 0
        #expect(slowRate > 0 && slowRate < all.first!.bytesPerSecond / 10, "\(all)")
        #expect(props.allSatisfy { prop in (all.first { $0.id == zone.world.id(of: prop) }?.bytesPerSecond ?? 0) < 20 }, "idle props: only their join, fading: \(all)")
        #expect(all.allSatisfy { $0.bytes > 0 })
        let busyTotal = all.first!.bytes
        #expect(zone.server.entityBandwidth(for: zone.id(0), limit: 2)?.count == 2)
        // The stats, the report and the per-entity view carry it.
        let stats = try #require(zone.server.relevanceStats(for: zone.id(0)))
        #expect(stats.topEntities?.first?.id == busyID && (stats.topEntities?.count ?? 0) <= 10)
        let report = try #require(zone.server.statsReport(for: zone.id(0)))
        #expect(report.topEntities?.first?.id == busyID && (report.topEntities?.count ?? 0) <= 5)
        #expect(report.overlayLines.contains { $0.hasPrefix("top \(busyID.description.prefix(6))") }, "\(report.overlayLines)")
        let view = try #require(zone.server.relevantEntities(of: zone.id(0)))
        #expect((view.first { $0.id == busyID }?.bytesPerSecond ?? 0) > 1000)
        // Leaving the view forgets it; coming back starts from zero.
        zone.onStep = {}
        zone.move(busy, to: Vec3(500, 0, 0))
        zone.run(1)
        #expect(zone.server.entityBandwidth(for: zone.id(0))?.contains { $0.id == busyID } == false)
        zone.move(busy, to: Vec3(5, 0, 0))
        zone.run(1)
        let back = try #require(zone.server.entityBandwidth(for: zone.id(0))?.first { $0.id == busyID })
        #expect(back.bytes < busyTotal, "\(back.bytes) vs \(busyTotal)")
    }

    @Test func typedEventsGoToTheClientsAnEntityIsRelevantTo() throws {
        let zone = Zone(clients: 2)
        let players = [zone.world.spawn(Transform(), Replicated(components: Self.components)),
                       zone.world.spawn(Transform(position: Vec3(500, 0, 0)), Replicated(components: Self.components))]
        let mob = zone.world.spawn(Transform(position: Vec3(20, 0, 0)), Replicated(components: Self.components))
        var received = [0, 0]
        for i in 0..<2 { zone.clients[i].messages.on(RelevanceTestEvent.self) { _ in received[i] += 1 } }
        var changes: [NetRelevanceChange] = []
        zone.server.addRelevanceObserver { changes.append($0) }
        zone.run(0.3)
        for i in 0..<2 { zone.server.players[zone.id(i)] = players[i] }
        zone.run(1.5)
        let mobID = zone.world.id(of: mob)!
        #expect(zone.server.clientsRelevant(to: mobID) == [zone.id(0)])
        #expect(changes.contains { $0.client == zone.id(0) && $0.entered.contains(mobID) })
        zone.messages.send(RelevanceTestEvent(entity: mobID), toClientsRelevantTo: mobID)
        zone.run(0.3)
        #expect(received == [1, 0])
        // Owners always get events about their own entity.
        let player1ID = zone.world.id(of: players[1])!
        zone.messages.send(RelevanceTestEvent(entity: player1ID), toClientsRelevantTo: player1ID)
        zone.run(0.3)
        #expect(received == [1, 1])
        // Client 1 walks to the mob: once it has had the mob for a moment, it is told.
        zone.move(players[1], to: Vec3(30, 0, 0))
        zone.run(1.5)
        #expect(zone.server.clientsRelevant(to: mobID) == [zone.id(0), zone.id(1)])
        #expect(changes.contains { $0.client == zone.id(1) && $0.entered.contains(mobID) })
        zone.move(players[1], to: Vec3(500, 0, 0))
        zone.run(1)
        #expect(changes.contains { $0.client == zone.id(1) && $0.left.contains(mobID) })
        // Without interest management everything is relevant to everyone.
        zone.server.relevance = nil
        zone.run(0.5)
        zone.messages.send(RelevanceTestEvent(entity: mobID), toClientsRelevantTo: mobID)
        zone.run(0.3)
        #expect(received == [2, 2])
    }

    @Test func auraAndCastEventsReachNearbyClientsAndCatchUpLateOnes() throws {
        let zone = Zone(clients: 2)
        zone.world.addSystem("abilities") { $0.updateAbilities() }
        let abilities = NetAbilityServer(messages: zone.messages, world: zone.world)
        let abilityClients = zone.clients.map { NetAbilityClient(messages: $0.messages, world: $0.world) }
        let replicated = Replicated(components: [Transform.componentName, Health.componentName])
        let players = [zone.world.spawn(Transform(), Health(max: 100, team: "players"), replicated),
                       zone.world.spawn(Transform(position: Vec3(600, 0, 0)), Health(max: 100, team: "players"), replicated)]
        let mob = zone.world.spawn(Transform(position: Vec3(15, 0, 0)), Health(max: 100, team: "mobs"), Caster(), replicated)
        zone.onStep = { abilities.update() }
        zone.run(0.3)
        for i in 0..<2 { zone.server.players[zone.id(i)] = players[i] }
        zone.run(1.5)
        let chill = AuraDefinition(id: "chilled", name: "Chilled", duration: 30, harmful: true)
        #expect(zone.world.applyAura(chill, key: "chilled", from: players[0], to: mob) != nil)
        zone.run(0.5)
        let mobID = zone.world.id(of: mob)!
        let near = try #require(zone.clients[0].world.entity(for: mobID))
        #expect(zone.clients[0].world.auras(on: near).first?.name == "Chilled", "the nearby client sees the aura")
        #expect(zone.clients[1].world.entity(for: mobID) == nil)
        #expect(zone.messages.statsByClient[zone.id(1)]?.sent ?? 0 == 0, "nothing about the mob went to the far client")
        // The far client arrives: it gets the mob, then the aura it missed.
        zone.move(players[1], to: Vec3(20, 0, 0))
        zone.run(2)
        let late = try #require(zone.clients[1].world.entity(for: mobID))
        let aura = try #require(zone.clients[1].world.auras(on: late).first)
        #expect(aura.name == "Chilled" && aura.remaining > 25, "caught up with the aura's remaining time")
        withExtendedLifetime(abilityClients) {}
    }

    @Test func healthHasACompactEncoding() throws {
        var full = Health(max: 300, current: 120, resistances: ["fire": 0.5, "frost": 2], team: "mobs", invulnerableTime: 0.5,
                          ragdollOnDeath: false, hitReactions: true, removeAfter: 30)
        full.invulnerableRemaining = 0.2
        let plain = Health(max: 120, team: "mobs")
        for health in [full, plain, Health()] {
            let bytes = try NetComponentCoder.encode(health)
            #expect(try NetComponentCoder.decode(bytes, as: Health.componentName) as? Health == health)
        }
        #expect(try NetComponentCoder.encode(plain).count == 14, "flags, max, current, team")
        var truncated = try NetComponentCoder.encode(full)
        truncated.removeLast()
        #expect(throws: (any Error).self) { try NetComponentCoder.decode(truncated, as: Health.componentName) }
    }

    // MARK: The benchmark

    @Test func smallBenchmarkStaysUnderTheBudget() {
        var options = NetRelevanceBenchmark.Options()
        options.clients = 24
        options.npcs = 240
        options.mapSize = 350
        options.warmup = 2
        options.seconds = 3
        let result = NetRelevanceBenchmark.run(options)
        print("NetRelevanceBenchmark (small):\n" + result.summary)
        #expect(result.connected == 24)
        #expect(result.ownerOnlyLeaks == 0)
        #expect(result.kbitMax < 64, "\(result.kbitMax) kbit/s")
        #expect(result.relevantMean > 5 && result.relevantMean < Double(options.npcs), "\(result.relevantMean)")
        #expect(result.enteredMean > 0)
    }

    /// The ACRO_NEEDS item 2 "done when" (300 clients, 2,000 NPCs). Slow in debug builds:
    /// `ACRO_NET_BENCH_FULL=1 swift test -c release --filter NetRelevanceTests/fullBenchmark`, or
    /// `swift run -c release NetZone relevance`.
    @Test(.enabled(if: ProcessInfo.processInfo.environment["ACRO_NET_BENCH_FULL"] != nil))
    func fullBenchmark() {
        let result = NetRelevanceBenchmark.run(NetRelevanceBenchmark.Options())
        print("NetRelevanceBenchmark (300 clients, 2,000 NPCs):\n" + result.summary)
        #expect(result.connected == 300)
        #expect(result.ownerOnlyLeaks == 0)
        #expect(result.kbitMax < 64, "\(result.kbitMax) kbit/s")
    }
}
