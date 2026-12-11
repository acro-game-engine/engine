import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

/// Networked targeting and threat (ACRO_NEEDS 9): the server decides threat and targets, clients
/// see them. A tank (run on the server) and a mage (the client's player) fight an ogre over a link
/// with 100 ms latency each way. EngineNet/Net/TargetNet.swift.
@MainActor @Suite struct TargetNetTests {
    init() { GameplayComponents.register() }

    static let strike = AbilityDefinition(name: "Strike", gcdCategory: "none", range: 5, effects: [.damage(100)])
    static let nuke = AbilityDefinition(name: "Pyroblast", school: "fire", gcdCategory: "none", range: 40, effects: [.damage(1000)])

    @Test func theServersThreatAndTargetDecisionsReachTheClient() throws {
        let latency = 0.1
        let network = LoopbackNetwork(conditions: LinkConditions(latency: latency), seed: 5)
        let serverWorld = World(), clientWorld = World()
        for world in [serverWorld, clientWorld] {
            world.abilities.register(Self.strike, as: "Strike")
            world.abilities.register(Self.nuke, as: "Pyroblast")
            world.addSystem("attributes") { $0.updateAttributes() }
            world.addSystem("abilities") { $0.updateAbilities() }
            world.addSystem("targeting") { $0.updateTargeting() }
        }
        let serverEnd = network.makeEndpoint(), clientEnd = network.makeEndpoint()
        let server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 4)
        let client = NetClient(world: clientWorld, transport: clientEnd, server: serverEnd.id, security: .insecureDevelopment, salt: 8)
        let serverMessages = NetServerMessages(server: server, protocolVersion: 1)
        let clientMessages = NetClientMessages(client: client, protocolVersion: 1)
        let abilityServer = NetAbilityServer(messages: serverMessages, world: serverWorld)
        let abilityClient = NetAbilityClient(messages: clientMessages, world: clientWorld)
        let targetServer = NetTargetServer(messages: serverMessages, world: serverWorld)
        let targetClient = NetTargetClient(messages: clientMessages, world: clientWorld)
        #expect(!clientWorld.targeting.isAuthority, "the client mirrors threat and combat")

        let replicated = Replicated(components: [Transform.componentName, Health.componentName, Name.componentName, Target.componentName,
                                                 Attributes.componentName])
        let tank = serverWorld.spawn(Transform(position: Vec3(0, 0, 8)), Name("Tank"), Health(max: 1000, team: "players"), Attributes(), replicated)
        let mage = serverWorld.spawn(Transform(position: Vec3(0, 0, -10)), Name("Mage"), Health(max: 500, team: "players"), Attributes(), replicated)
        let ogre = serverWorld.spawn(Transform(position: Vec3(0, 0, 10)), Name("Ogre"), Health(max: 100_000, team: "mobs"), Threat(), Target(), replicated)
        let far = serverWorld.spawn(Transform(position: Vec3(0, 0, 400)), Name("Far Ogre"), Health(max: 10, team: "mobs"), replicated)
        let tankID = try #require(serverWorld.ensureID(of: tank)), mageID = try #require(serverWorld.ensureID(of: mage))
        let ogreID = try #require(serverWorld.ensureID(of: ogre)), farID = try #require(serverWorld.ensureID(of: far))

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
            targetServer.update()
            client.update(dt: dt)
            _ = clientMessages.update()
            targetClient.update()
            clientWorld.update(dt: dt)
            time += dt
        }
        func run(_ seconds: Double) { for _ in 0..<Int((seconds / dt).rounded()) { step() } }
        func run(until condition: () -> Bool, max seconds: Double = 3) -> Double {
            let start = time
            while !condition(), time - start < seconds { step() }
            return time - start
        }

        run(1.5)
        let clientMage = try #require(clientWorld.entity(for: mageID))
        let clientTank = try #require(clientWorld.entity(for: tankID))
        let clientOgre = try #require(clientWorld.entity(for: ogreID))
        let clientFar = try #require(clientWorld.entity(for: farID))
        abilityClient.player = clientMage
        targetClient.player = clientMage

        // 1. The player clicks the ogre: selected at once on the client, then on the server.
        #expect(targetClient.setTarget(clientOgre) == nil)
        #expect(clientWorld.target(of: clientMage) == clientOgre, "selected locally in the same frame")
        let serverSaw = run(until: { serverWorld.target(of: mage) == ogre })
        #expect(serverSaw >= latency && serverSaw < latency + 0.05, "the server selected it a one-way latency later: \(serverSaw)")
        run(0.4)
        #expect(clientWorld.target(of: clientMage) == clientOgre, "snapshots from before the request didn't undo the selection")
        #expect(targetClient.pendingRequests == 0)

        // 2. The tank (on the server) engages: the server's threat makes the ogre target it, and
        //    the client sees the ogre's target (target of target) and the threat table.
        #expect(serverWorld.cast("Strike", by: tank, target: ogre).succeeded)
        let seen = run(until: { clientWorld.target(of: clientOgre) == clientTank })
        #expect(serverWorld.target(of: ogre) == tank)
        #expect(clientWorld.target(of: clientOgre) == clientTank, "the ogre's target replicated (\(seen) s)")
        #expect(clientWorld.targetOfTarget(of: clientMage) == clientTank, "target of target on the client")
        _ = run(until: { clientWorld.threatVictim(of: clientOgre) == clientTank })
        #expect(clientWorld.threatList(of: clientOgre).map(\.unit) == [clientTank])
        #expect(clientWorld.threatList(of: clientOgre).first?.threat == 100)
        #expect(clientWorld.isInCombat(clientTank) && !clientWorld.isInCombat(clientMage), "combat state mirrored")

        // 3. The mage nukes (through the ability client): 1000 threat from 20 m away is over 130%
        //    of the tank's 100, so the ogre turns on the mage, on the server and then on the client.
        #expect(abilityClient.cast("Pyroblast", target: clientOgre).succeeded)
        _ = run(until: { serverWorld.threatVictim(of: ogre) == mage })
        #expect(serverWorld.target(of: ogre) == mage, "the server pulled the ogre to the mage")
        let turned = run(until: { clientWorld.target(of: clientOgre) == clientMage })
        #expect(clientWorld.target(of: clientOgre) == clientMage, "the client sees the ogre turn (\(turned) s)")
        _ = run(until: { clientWorld.threatList(of: clientOgre).first?.unit == clientMage })
        #expect(clientWorld.threatList(of: clientOgre).map(\.unit) == [clientMage, clientTank])
        #expect(clientWorld.threatList(of: clientOgre).first?.threat == 1000)
        _ = run(until: { clientWorld.isInCombat(clientMage) })
        #expect(clientWorld.isInCombat(clientMage))
        run(0.3)
        #expect(clientWorld.get(Attributes.self, for: clientMage)?.inCombat == true, "Attributes.inCombat replicated from the server")

        // 4. A target the server refuses (out of reach) isn't sent, and one the mirror can't
        //    check is rolled back to the server's.
        #expect(targetClient.setTarget(clientFar) == .tooFar, "refused locally: nothing sent")
        #expect(clientWorld.target(of: clientMage) == clientOgre)
        var replies: [TargetReply] = []
        targetClient.onReply = { replies.append($0) }
        serverWorld.targeting.maxTargetDistance = 5   // the server is stricter than the client knows
        #expect(targetClient.setTarget(clientTank) == nil)
        #expect(clientWorld.target(of: clientMage) == clientTank, "predicted")
        _ = run(until: { !replies.isEmpty })
        #expect(replies.first?.accepted == false && replies.first?.failure == TargetFailure.tooFar.rawValue)
        run(0.2)
        #expect(clientWorld.target(of: clientMage) == clientOgre, "rolled back to the server's target")
        #expect(serverWorld.target(of: mage) == ogre)

        // 5. The ogre dies: its table goes, everyone leaves combat, on the client too.
        serverWorld.applyDamage(1_000_000, to: ogre, from: tank)
        _ = run(until: { !clientWorld.isInCombat(clientMage) && clientWorld.threatTable(of: clientOgre) == nil })
        #expect(clientWorld.threatTable(of: clientOgre) == nil)
        #expect(!clientWorld.isInCombat(clientMage) && !clientWorld.isInCombat(clientTank))
        #expect(serverMessages.stats.problems == 0)
    }
}
