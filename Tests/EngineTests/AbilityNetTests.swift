import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

/// Server-authoritative abilities with client-side prediction (ACRO_NEEDS 8, "done when"): a mage
/// casts Frost Bolt on a mob over a link with 150 ms latency each way; the GCD and cast bar start
/// on the client at once, the server casts, the bolt flies, hits and slows, an interrupt stops the
/// next cast, and a refused prediction rolls back. EngineNet/Net/AbilityNet.swift.
@MainActor @Suite struct AbilityNetTests {
    init() { GameplayComponents.register() }

    static let frostBolt = AbilityDefinition(
        name: "Frost Bolt", school: "frost", cost: [AbilityCost(pool: "mana", amount: 20)], castTime: 1.5, range: 30,
        projectile: AbilityProjectile(speed: 20),
        effects: [.damage(30), .applyAura("chilled")],
        auras: [AuraDefinition(id: "chilled", name: "Chilled", duration: 8, dispelType: "magic",
                               modifiers: [AuraModifier(stat: "moveSpeed", kind: .percent, value: -50)], crowdControl: .slow)])
    static let counterspell = AbilityDefinition(name: "Counterspell", school: "arcane", cooldown: 24, gcdCategory: "none", range: 40,
                                                effects: [AbilityEffect(type: .interrupt, lockout: 4)])

    @Test func frostBoltWith150msLatencyPredictsTheGCDAndAnInterruptCancelsIt() throws {
        let latency = 0.15
        let network = LoopbackNetwork(conditions: LinkConditions(latency: latency), seed: 11)
        let serverWorld = World(), clientWorld = World()
        for world in [serverWorld, clientWorld] {
            // Both sides read the same ability files (here registered in code).
            world.abilities.register(Self.frostBolt, as: "Spells/FrostBolt.ability")
            world.abilities.register(Self.counterspell, as: "Spells/Counterspell.ability")
            world.addSystem("attributes") { $0.updateAttributes() }
            world.addSystem("abilities") { $0.updateAbilities() }
        }
        let serverEnd = network.makeEndpoint(), clientEnd = network.makeEndpoint()
        let server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 9)
        let client = NetClient(world: clientWorld, transport: clientEnd, server: serverEnd.id, security: .insecureDevelopment, salt: 3)
        let serverMessages = NetServerMessages(server: server, protocolVersion: 1)
        let clientMessages = NetClientMessages(client: client, protocolVersion: 1)
        let abilityServer = NetAbilityServer(messages: serverMessages, world: serverWorld)
        let abilityClient = NetAbilityClient(messages: clientMessages, world: clientWorld)

        let replicated = Replicated(components: [Transform.componentName, Health.componentName, Attributes.componentName,
                                                 VisibleStats.componentName, Caster.componentName, Name.componentName])
        let mage = serverWorld.spawn(Transform(), Name("Mage"), Health(max: 100, team: "players"), Caster(player: true),
                                     Attributes(stats: [StatDefinition(name: "moveSpeed", base: 7)],
                                                pools: [ResourcePool(name: "mana", current: 100, max: 100)]), replicated)
        let mob = serverWorld.spawn(Transform(position: Vec3(0, 0, 10)), Name("Mob"), Health(max: 200, team: "mobs"), Caster(),
                                    Attributes(stats: [StatDefinition(name: "moveSpeed", base: 7)]), replicated)
        let mageID = try #require(serverWorld.ensureID(of: mage)), mobID = try #require(serverWorld.ensureID(of: mob))

        var time = 0.0
        let dt = 1.0 / 60.0
        func step() {
            network.now = time
            serverWorld.update(dt: dt)
            server.update(time: time)
            for event in serverMessages.update(time: time) {
                if case .connected(let id) = event { serverMessages.players[id] = mage }
            }
            abilityServer.update()
            client.update(dt: dt)
            _ = clientMessages.update()
            clientWorld.update(dt: dt)
            time += dt
        }
        func run(_ seconds: Double) { for _ in 0..<Int((seconds / dt).rounded()) { step() } }
        func run(until condition: () -> Bool, max seconds: Double = 5) -> Double {
            let start = time
            while !condition(), time - start < seconds { step() }
            return time - start
        }
        func clientEntity(_ id: EntityID) -> Entity? { clientWorld.entity(for: id) }

        run(1.5)
        let clientMage = try #require(clientEntity(mageID), "the mage replicated")
        let clientMob = try #require(clientEntity(mobID), "the mob replicated")
        abilityClient.player = clientMage
        var replies: [(CastReply, Double)] = []
        abilityClient.onReply = { reply, _ in replies.append((reply, time)) }

        // 1. Press Frost Bolt: the GCD and the cast bar start on the client in the same frame.
        let pressed = time
        let result = abilityClient.cast("Spells/FrostBolt.ability", target: clientMob)
        #expect(result.succeeded, "\(result.message)")
        #expect(clientWorld.globalCooldownRemaining(of: clientMage) == 1.5, "the GCD starts locally at once (0 ms)")
        #expect(clientWorld.castState(of: clientMage)?.predicted == true, "the cast bar starts locally at once")
        #expect(serverWorld.castState(of: mage) == nil, "the server hasn't heard yet")
        #expect(abilityClient.pendingRequests == 1)

        let serverStart = run(until: { serverWorld.castState(of: mage) != nil })
        let confirm = run(until: { !replies.isEmpty }) + serverStart
        #expect(replies.first?.0.accepted == true)
        #expect(serverStart >= latency && serverStart < latency + 0.05, "the server starts the cast one-way latency later: \(serverStart)")
        #expect(confirm >= 2 * latency && confirm < 2 * latency + 0.07, "confirmed after a round trip: \(confirm)")
        #expect(abilityClient.stats.predicted == 1 && abilityClient.stats.confirmed == 1 && abilityClient.stats.rolledBack == 0)
        // While waiting for the server the client's GCD was already counting down.
        #expect(abs(clientWorld.globalCooldownRemaining(of: clientMage) - Float(1.5 - (time - pressed))) < 0.02)

        // 2. The cast finishes on the server, the bolt flies 10 m at 20 m/s, hits and slows.
        _ = run(until: { serverWorld.get(Health.self, for: mob)!.current < 200 })
        let landed = time - pressed
        #expect(serverWorld.get(Health.self, for: mob)?.current == 170)
        #expect(serverWorld.auras(on: mob).first?.name == "Chilled")
        _ = run(until: { clientWorld.auras(on: clientMob).first?.name == "Chilled" }, max: 1)
        let clientAura = try #require(clientWorld.auras(on: clientMob).first)
        #expect(clientAura.crowdControl == .slow && clientAura.harmful && clientAura.remaining > 7.5)
        run(0.3)
        #expect(clientWorld.get(Health.self, for: clientMob)?.current == 170, "health replicated")
        // The mob's Attributes are owner-only (ACRO_NEEDS 2): the slow shows through the aura mirror, not its stat sheet.
        #expect(clientWorld.get(Attributes.self, for: clientMob) == nil, "another unit's Attributes aren't sent")
        #expect(clientWorld.get(Attributes.self, for: clientMage)?.pool("mana")?.current == 80, "mana paid on the server")
        #expect(clientWorld.castState(of: clientMage) == nil, "the bar ended with the server's word")
        let clientLog = clientWorld.abilities.log
        for kind: CombatLogKind in [.castStart, .castSuccess, .projectileLaunched, .damage, .auraApplied] {
            #expect(clientLog.contains { $0.kind == kind }, "the client's combat log has \(kind)")
        }
        let damageLine = try #require(clientLog.first { $0.kind == .damage })
        #expect(damageLine.source == clientMage && damageLine.target == clientMob && damageLine.amount == 30 && damageLine.school == "frost")

        // 3. The next Frost Bolt: the mob interrupts it 0.8 s in. Frost is locked out for 4 s.
        run(1.5)
        #expect(abilityClient.cast("Spells/FrostBolt.ability", target: clientMob).succeeded)
        run(0.8)
        #expect(serverWorld.castState(of: mage) != nil)
        #expect(serverWorld.cast("Spells/Counterspell.ability", by: mob, target: mage).succeeded)
        #expect(serverWorld.castState(of: mage) == nil)
        let interruptSeen = run(until: { clientWorld.castState(of: clientMage) == nil }, max: 1)
        #expect(interruptSeen >= latency && interruptSeen < latency + 0.05, "the client's cast bar stopped \(interruptSeen) s after the interrupt")
        #expect(clientWorld.lockoutRemaining(of: clientMage, school: "frost") > 3.5)
        run(0.1)
        #expect(clientWorld.abilities.log.contains { $0.kind == .castInterrupted && $0.source == clientMage })
        #expect(clientWorld.abilities.log.contains { $0.kind == .interrupt && $0.source == clientMob && $0.target == clientMage })
        #expect(serverWorld.get(Health.self, for: mob)?.current == 170, "the interrupted bolt did nothing")
        // Locked out: refused locally, without a round trip.
        let sentBefore = clientMessages.stats.sent
        #expect(abilityClient.cast("Spells/FrostBolt.ability", target: clientMob).failure == .lockedOut)
        #expect(clientMessages.stats.sent == sentBefore)

        // 4. A prediction the server refuses rolls back: the server drained the mana a moment ago,
        //    which the client can't know yet.
        run(4.2)
        serverWorld.modifyAttributes(mage) { $0.pools[0].current = 5 }
        let replyCount = replies.count
        #expect(abilityClient.cast("Spells/FrostBolt.ability", target: clientMob).succeeded, "predicted from the stale mana")
        #expect(clientWorld.globalCooldownRemaining(of: clientMage) == 1.5)
        let rollback = run(until: { replies.count > replyCount })
        #expect(replies.last?.0.accepted == false && replies.last?.0.failure == "notEnoughResource")
        #expect(clientWorld.globalCooldownRemaining(of: clientMage) == 0 && clientWorld.castState(of: clientMage) == nil, "rolled back")
        #expect(abilityClient.stats.rolledBack == 1)
        #expect(rollback >= 2 * latency - 0.02 && rollback < 2 * latency + 0.07)
        #expect(abilityServer.accepted == 2 && abilityServer.refused == 1)
        print("Abilities over 150 ms latency: GCD and cast bar start on the client at the press (0 ms); server cast start +\(Int(serverStart * 1000)) ms; "
              + "confirmation +\(Int(confirm * 1000)) ms; interrupt shown on the client +\(Int(interruptSeen * 1000)) ms; rollback +\(Int(rollback * 1000)) ms; "
              + "bolt landed \(landed) s after the press")
        _ = abilityClient.stats
    }
}
