import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

/// Networked social services (ACRO_NEEDS 18) through the default gameplay wiring: clients chat,
/// group (invite, ready check, loot mode), see far group members through interest management's
/// `relevantTo` and on the HUD's party frames, mail items and use a guild bank; then two zone
/// servers in one process share a hub over an in-process `SocialBus` and a whisper crosses from one
/// to the other (the latency is measured). EngineNet/Net/SocialNet.swift, EngineScene/Gameplay/Social.
@MainActor @Suite(.serialized) struct SocialNetTests {
    init() { GameplayComponents.register() }

    static let items = [ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20), ItemDefinition(id: "sword", name: "Sword", slot: .oneHand)]

    @MainActor final class Peer {
        let world = World()
        let client: NetClient
        let messages: NetClientMessages
        let gameplay: NetGameplayClient
        var social: NetSocialClient { gameplay.social! }
        var received: [(time: Double, message: ChatMessage)] = []

        init(endpoint: LoopbackTransport, server: PeerID, salt: UInt64, clock: @escaping () -> Double) {
            world.items.register(SocialNetTests.items)
            client = NetClient(world: world, transport: endpoint, server: server, security: .insecureDevelopment, salt: salt)
            messages = NetClientMessages(client: client, protocolVersion: 1)
            var configuration = NetGameplayClient.Configuration()
            configuration.services = [.inventory, .loot, .social]
            gameplay = NetGameplayClient(messages: messages, world: world, configuration: configuration)
            gameplay.social!.onChat = { [unowned self] message in received.append((clock(), message)) }
        }
    }

    /// A zone server: a world, a NetServer and the default gameplay bundle.
    @MainActor final class Zone {
        let world = World()
        let server: NetServer
        let messages: NetServerMessages
        let gameplay: NetGameplayServer
        let endpoint: LoopbackTransport
        var peers: [Peer] = []
        var players: [Entity] = []
        private var waiting: [Entity] = []

        init(network: LoopbackNetwork, node: String, bus: (any SocialBus)?, store: MemoryGameStore, clock: @escaping () -> Double,
             relevance: Float? = nil) {
            world.items.register(SocialNetTests.items)
            world.social.clock = clock
            endpoint = network.makeEndpoint()
            server = NetServer(world: world, transport: endpoint, security: .insecureDevelopment, secret: 9)
            if let relevance { server.relevance = NetRelevanceSettings(radius: relevance) }
            messages = NetServerMessages(server: server, protocolVersion: 1)
            var configuration = NetGameplayServer.Configuration()
            configuration.services = [.inventory, .loot, .social]
            configuration.rateLimits = .unlimited
            configuration.socialBus = bus
            configuration.socialNode = node
            gameplay = NetGameplayServer(messages: messages, world: world, stores: NetGameplayStores(inventory: store, quests: store, social: store),
                                         configuration: configuration)
            world.social.hub?.clock = clock
        }

        func add(_ name: String, at x: Float, network: LoopbackNetwork, salt: UInt64, clock: @escaping () -> Double, money: Int = 500) -> Peer {
            let player = world.spawn(Transform(position: Vec3(x, 0, 0)), Name(name), Health(max: 100, team: "alliance"),
                                     Inventory(owner: name.lowercased(), backpackSize: 8, bagSlotCount: 0, money: money),
                                     Replicated(components: [Transform.componentName, Name.componentName, Health.componentName]))
            players.append(player)
            waiting.append(player)
            let peer = Peer(endpoint: network.makeEndpoint(), server: endpoint.id, salt: salt, clock: clock)
            peers.append(peer)
            return peer
        }

        /// A server tick, in `DedicatedServer.step`'s order.
        func serverStep(time: Double, dt: Double) {
            world.update(dt: dt)
            server.update(time: time)
            for event in messages.update(time: time) {
                if case .connected(let id) = event, !waiting.isEmpty { messages.players[id] = waiting.removeFirst() }
            }
            gameplay.update()
        }

        /// A client frame of each peer.
        func clientStep(dt: Double) {
            for peer in peers {
                peer.client.update(dt: dt)
                _ = peer.messages.update()
                peer.gameplay.update()
                peer.world.update(dt: dt)
            }
        }
    }

    /// Clients run 60 frames a second, servers tick at `tickRate` (20 like a dedicated server's
    /// default), and a shared social bus delivers in 1 ms steps between them (the hub is its own
    /// process in item 16, not tied to a zone server's tick).
    @MainActor final class Session {
        let network: LoopbackNetwork
        var time = 0.0
        let frame = 1.0 / 60
        let framesPerTick: Int
        var frameIndex = 0
        var zones: [Zone] = []
        var bus: InProcessSocialBus?
        var extra: [() -> Void] = []

        init(latency: Double, tickRate: Double = 20) {
            network = LoopbackNetwork(conditions: LinkConditions(latency: latency), seed: 18)
            framesPerTick = max(1, Int((60 / tickRate).rounded()))
        }

        var clock: () -> Double { { [unowned self] in time } }

        func step() {
            if let bus {
                var t = time - frame
                while t < time {
                    t = min(time, t + 0.001)
                    bus.update(time: t)
                }
            }
            network.now = time
            for f in extra { f() }
            if frameIndex % framesPerTick == 0 {
                for zone in zones { zone.serverStep(time: time, dt: frame * Double(framesPerTick)) }
            }
            for zone in zones { zone.clientStep(dt: frame) }
            frameIndex += 1
            time += frame
        }

        @discardableResult
        func run(until condition: () -> Bool, max seconds: Double = 10) -> Bool {
            let start = time
            while !condition(), time - start < seconds { step() }
            return condition()
        }

        func run(_ seconds: Double) {
            let end = time + seconds
            while time < end { step() }
        }

        func reply(_ peer: Peer, _ request: UInt32) -> SocialReply? {
            run(until: { peer.social.replies[request] != nil }, max: 5)
            return peer.social.replies[request]
        }
    }

    static func items(_ value: JSONValue?) -> [JSONValue] { if case .array(let a) = value { return a } else { return [] } }
    static func field(_ value: JSONValue, _ key: String) -> JSONValue? { if case .object(let o) = value { return o[key] } else { return nil } }
    static func text(_ value: JSONValue, _ key: String) -> String? { if case .string(let s) = field(value, key) { return s } else { return nil } }
    static func number(_ value: JSONValue, _ key: String) -> Double? {
        switch field(value, key) {
        case .double(let d): return d
        case .int(let i): return Double(i)
        default: return nil
        }
    }

    @Test func clientsChatGroupMailAndBankThroughTheDefaultWiring() throws {
        let s = Session(latency: 0.05)
        let store = MemoryGameStore()
        let zone = Zone(network: s.network, node: "zone", bus: nil, store: store, clock: s.clock, relevance: 50)
        s.zones = [zone]
        let doug = zone.add("Doug", at: 0, network: s.network, salt: 1, clock: s.clock)
        let ilsa = zone.add("Ilsa", at: 10, network: s.network, salt: 2, clock: s.clock)
        let brann = zone.add("Brann", at: 200, network: s.network, salt: 3, clock: s.clock)
        #expect(s.run(until: { zone.world.social.characters.count == 3 && [doug, ilsa, brann].allSatisfy { !$0.social.owner.isEmpty } }))
        #expect(doug.social.owner == "doug" && doug.social.node == "zone")

        // Say reaches Ilsa (10 m), not Brann (200 m); a whisper reaches Brann.
        let say = doug.social.say("Well met!")
        #expect(s.reply(doug, say)?.accepted == true)
        s.run(0.3)
        #expect(ilsa.social.chat.last?.text == "Well met!" && ilsa.social.chat.last?.sender == "Doug")
        #expect(brann.social.chat.isEmpty)
        let whisper = doug.social.whisper("brann", "meet me at the inn")
        #expect(s.reply(doug, whisper)?.accepted == true)
        #expect(s.run(until: { brann.social.chat.last?.text == "meet me at the inn" }))
        #expect(doug.social.chat.last?.echo == true)
        let missing = doug.social.whisper("Nobody", "hi")
        #expect(s.reply(doug, missing)?.failure == SocialFailure.notFound.rawValue)
        // A replayed request number is refused.
        #expect(doug.social.sendRaw(ChatSend(request: say, channel: .say, text: "again")))
        s.run(0.3)
        #expect(zone.gameplay.social?.stats.duplicates == 1)

        // A group: invite, accept, ready check, loot mode. Brann is 200 m away, outside the 50 m relevance radius.
        let brannID = try #require(zone.world.ensureID(of: zone.players[2]))
        #expect(doug.world.entity(for: brannID) == nil, "not relevant yet")
        #expect(s.reply(doug, doug.social.request(.groupInvite, target: "Brann"))?.accepted == true)
        #expect(s.run(until: { brann.social.groupInvite?.from == "Doug" }))
        #expect(s.reply(brann, brann.social.request(.groupAccept))?.accepted == true)
        #expect(s.reply(doug, doug.social.request(.groupInvite, target: "Ilsa"))?.accepted == true)
        #expect(s.run(until: { ilsa.social.groupInvite != nil }))
        #expect(s.reply(ilsa, ilsa.social.request(.groupAccept))?.accepted == true)
        #expect(s.run(until: { [doug, ilsa, brann].allSatisfy { $0.social.group?.members.count == 3 } }))
        #expect(doug.social.group?.leader == "doug")
        #expect(zone.server.relevantTo.values.contains { $0.contains(zone.players[2]) }, "group members fed to relevantTo")
        #expect(s.run(until: { doug.world.entity(for: brannID) != nil }), "Brann is replicated to Doug at 200 m")
        #expect(s.reply(doug, doug.social.request(.groupLootMode, text: "roundRobin"))?.accepted == true)
        #expect(zone.world.loot.groups[doug.social.group!.id]?.mode == .roundRobin, "the server's loot uses the group's mode")
        #expect(s.reply(doug, doug.social.request(.groupReadyCheck))?.accepted == true)
        #expect(s.run(until: { ilsa.social.group?.readyCheck != nil }))
        _ = ilsa.social.request(.groupReadyAnswer, flag: true)
        _ = brann.social.request(.groupReadyAnswer, flag: true)
        #expect(s.run(until: { doug.social.chat.contains { $0.text == "Everyone is ready." } }))

        // Party frames: the HUD on Doug's client shows Ilsa and Brann with their health.
        zone.world.applyDamage(25, to: zone.players[2])
        #expect(s.run(until: { doug.social.statuses["brann"]?.health == 75 }))
        s.run(0.5)  // the replicated Health follows with the next snapshots
        let hud = GameplayHUD(world: doug.world)
        hud.player = doug.gameplay.player
        let values = hud.compute(wanted: ["party", "raid"])
        let party = Self.items(values["party"])
        #expect(party.compactMap { Self.text($0, "name") } == ["Brann", "Ilsa"], "in joining order")
        #expect(party.first.flatMap { Self.number($0, "health") } == 75)
        #expect(values["inParty"] == .bool(true))

        // Mail: Doug sends Ilsa a pelt and money; Ilsa takes them.
        zone.world.grantItems([ItemGrant("pelt", count: 5)], to: zone.players[0])
        s.run(0.3)
        let pelt = try #require(zone.world.get(Inventory.self, for: zone.players[0])?.allItems.first)
        let sent = doug.social.sendMail(to: "Ilsa", subject: "Pelts", items: [MailAttachment(pelt.location, expect: pelt.item.id)], money: 40)
        #expect(s.reply(doug, sent)?.accepted == true)
        #expect(s.run(until: { ilsa.social.newMail == 1 }))
        let list = ilsa.social.mail(MailRequest(request: 0, op: .list))
        #expect(s.reply(ilsa, list)?.accepted == true)
        let letter = try #require(ilsa.social.mailbox.first)
        #expect(letter.items.first?.id == pelt.item.id && letter.money == 40)
        #expect(s.reply(ilsa, ilsa.social.mail(MailRequest(request: 0, op: .takeItem, mail: letter.id, index: 0)))?.accepted == true)
        #expect(s.reply(ilsa, ilsa.social.mail(MailRequest(request: 0, op: .takeMoney, mail: letter.id)))?.accepted == true)
        #expect(s.run(until: { ilsa.gameplay.inventory?.inventory?.count(of: "pelt") == 5 && ilsa.gameplay.inventory?.inventory?.money == 540 }),
                "the inventory mirror got the pelts and money")

        // A guild with a bank: Doug creates it, Ilsa joins, deposits the pelts, Doug can't overdraw.
        #expect(s.reply(doug, doug.social.request(.guildCreate, text: "Ember Knights"))?.accepted == true)
        #expect(s.reply(doug, doug.social.request(.guildInvite, target: "Ilsa"))?.accepted == true)
        #expect(s.run(until: { ilsa.social.guildInvite?.guild == "Ember Knights" }))
        #expect(s.reply(ilsa, ilsa.social.request(.guildAccept))?.accepted == true)
        #expect(s.run(until: { doug.social.guild?.members.count == 2 && ilsa.social.guild != nil }))
        _ = ilsa.social.say("hello guild", on: .guild)
        #expect(s.run(until: { doug.social.chat.last?.channel == .guild && doug.social.chat.last?.text == "hello guild" }))
        #expect(s.reply(doug, doug.social.bank(GuildBankRequest(request: 0, op: .open)))?.accepted == true)
        let ilsaPelt = try #require(zone.world.get(Inventory.self, for: zone.players[1])?.allItems.first { $0.item.item == "pelt" })
        #expect(s.reply(ilsa, ilsa.social.bank(GuildBankRequest(request: 0, op: .deposit, tab: 0, location: ilsaPelt.location)))?.accepted == true)
        #expect(s.run(until: { doug.social.bank?.items.map(\.count) == [5] }), "Doug's open bank window refreshed")
        #expect(s.reply(doug, doug.social.bank(GuildBankRequest(request: 0, op: .money, money: -10)))?.failure == SocialFailure.notEnoughMoney.rawValue)
        #expect(s.reply(doug, doug.social.bank(GuildBankRequest(request: 0, op: .withdraw, tab: 0, slot: 0)))?.accepted == true)
        #expect(s.run(until: { doug.gameplay.inventory?.inventory?.count(of: "pelt") == 5 }))

        // Logging out: friends and the group see it, relevance is cleared.
        #expect(s.reply(ilsa, ilsa.social.request(.addFriend, target: "Brann"))?.accepted == true)
        zone.messages.players[zone.messages.players.first { $0.value == zone.players[2] }!.key] = nil
        #expect(s.run(until: { ilsa.social.friends.first?.online == false }))
        #expect(s.run(until: { doug.social.group?.member("brann")?.online == false }))
    }

    /// Two zone servers in one process, one hub, an in-process bus with 5 ms of latency: a whisper
    /// from a player on zone A reaches a player on zone B (and a guild line, a group, mail).
    @Test func aWhisperCrossesToAnotherZoneServerInUnder200ms() throws {
        let s = Session(latency: 0.03, tickRate: 20)
        let store = MemoryGameStore()
        let bus = InProcessSocialBus(latency: 0.005)
        let hub = SocialHub(bus: bus, store: store)
        hub.clock = s.clock
        let zoneA = Zone(network: s.network, node: "zone-a", bus: bus, store: store, clock: s.clock)
        let zoneB = Zone(network: s.network, node: "zone-b", bus: bus, store: store, clock: s.clock)
        #expect(zoneA.gameplay.socialHub == nil && zoneB.gameplay.socialHub == nil, "both joined the shared hub")
        s.zones = [zoneA, zoneB]
        s.bus = bus
        s.extra = [{ hub.update() }]
        let doug = zoneA.add("Doug", at: 0, network: s.network, salt: 1, clock: s.clock)
        let ilsa = zoneB.add("Ilsa", at: 0, network: s.network, salt: 2, clock: s.clock)
        #expect(s.run(until: { hub.online.count == 2 && !doug.social.owner.isEmpty && !ilsa.social.owner.isEmpty }))
        #expect(hub.online["doug"]?.node == "zone-a" && hub.online["ilsa"]?.node == "zone-b")

        // Whispers both ways, measured from the client's send to the other client's receipt.
        var latencies: [Double] = []
        for i in 0..<20 {
            let from = i % 2 == 0 ? doug : ilsa, to = i % 2 == 0 ? ilsa : doug
            s.run(Double(i % 3) * 0.017 + 0.1)  // land at different points of the tick
            let sentAt = s.time
            let text = "whisper \(i)"
            _ = from.social.whisper(to === ilsa ? "Ilsa" : "Doug", text)
            #expect(s.run(until: { to.received.contains { $0.message.text == text } }, max: 2))
            if let got = to.received.first(where: { $0.message.text == text }) { latencies.append(got.time - sentAt) }
        }
        let mean = latencies.reduce(0, +) / Double(max(1, latencies.count))
        let worst = latencies.max() ?? .infinity
        print("cross-server whisper latency (simulated: 30 ms links each way, 5 ms per bus hop, 20 Hz servers, 60 Hz clients): mean \(Int(mean * 1000)) ms, max \(Int(worst * 1000)) ms over \(latencies.count)")
        #expect(latencies.count == 20 && worst < 0.2, "every whisper arrived in under 200 ms (max \(worst))")

        // The routing itself, without network or ticks: node A → hub → node B, in wall-clock time.
        bus.latency = 0
        var routed: [Double] = []
        zoneB.world.social.onEvent = { _, event in
            if case .chat(let m) = event, m.text.hasPrefix("timed"), let sent = Double(m.text.dropFirst(6)) {
                routed.append(Date().timeIntervalSince1970 - sent)
            }
        }
        for _ in 0..<200 {
            s.time += 1  // past the chat rate limit
            zoneA.world.social.chat(.whisper, "timed \(Date().timeIntervalSince1970)", from: "doug", to: "Ilsa")
        }
        zoneB.world.social.onEvent = nil
        let routeMean = routed.reduce(0, +) / Double(max(1, routed.count)) * 1e6
        print("in-process routing (JSON round trips through the bus, the hub's checks): mean \(Int(routeMean)) µs over \(routed.count)")
        #expect(routed.count == 200 && routeMean < 5000)
        bus.latency = 0.005

        // Across servers: a group (frames from the other server), a guild line and mail.
        _ = doug.social.request(.groupInvite, target: "Ilsa")
        #expect(s.run(until: { ilsa.social.groupInvite != nil }))
        _ = ilsa.social.request(.groupAccept)
        zoneB.world.applyDamage(40, to: zoneB.players[0])
        #expect(s.run(until: { doug.social.statuses["ilsa"]?.health == 60 && doug.social.statuses["ilsa"]?.node == "zone-b" }))
        let hud = GameplayHUD(world: doug.world)
        hud.player = doug.gameplay.player
        let party = Self.items(hud.compute(wanted: ["party"])["party"])
        #expect(party.count == 1 && Self.text(party[0], "name") == "Ilsa" && Self.number(party[0], "health") == 60 && Self.text(party[0], "zone") == "zone-b",
                "a member on another server shows from its frames")
        _ = doug.social.request(.guildCreate, text: "Far Friends")
        _ = doug.social.request(.guildInvite, target: "Ilsa")
        #expect(s.run(until: { ilsa.social.guildInvite != nil }))
        _ = ilsa.social.request(.guildAccept)
        #expect(s.run(until: { doug.social.guild?.members.count == 2 }))
        _ = ilsa.social.say("for the guild", on: .guild)
        #expect(s.run(until: { doug.social.chat.last?.text == "for the guild" }))
        zoneA.world.grantItems([ItemGrant("sword")], to: zoneA.players[0])
        s.run(0.2)
        let sword = try #require(zoneA.world.get(Inventory.self, for: zoneA.players[0])?.allItems.first)
        #expect(s.reply(doug, doug.social.sendMail(to: "Ilsa", items: [MailAttachment(sword.location)]))?.accepted == true)
        #expect(s.run(until: { ilsa.social.newMail == 1 }), "zone B's player hears of mail sent on zone A")
        let letter = try #require(zoneB.world.social.mailbox(of: "ilsa").first)
        #expect(s.reply(ilsa, ilsa.social.mail(MailRequest(request: 0, op: .takeItem, mail: letter.id)))?.accepted == true)
        #expect(zoneB.world.get(Inventory.self, for: zoneB.players[0])?.allItems.first?.item.id == sword.item.id, "the same sword, now on zone B")
        #expect(zoneA.world.get(Inventory.self, for: zoneA.players[0])?.count(of: "sword") == 0)
    }
}
