import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

/// Networked group loot and vendors (ACRO_NEEDS 11, "done when"): a 5-player group rolls
/// need / greed / pass on a boss drop at 150 ms latency, one player times out, and exactly one
/// player receives it; per-player quest drops reach only their players; then fuzzed vendor
/// buy / sell / buyback / repair requests over a lossy, duplicating link conserve items and money.
/// EngineNet/Net/LootNet.swift, VendorNet.swift.
@MainActor @Suite struct LootNetTests {
    init() { GameplayComponents.register() }

    static let definitions: [ItemDefinition] = [
        ItemDefinition(id: "axe", name: "Axe of Kings", quality: .epic, slot: .twoHand, sellPrice: 500, classes: ["warrior"]),
        ItemDefinition(id: "ring", name: "Ring of the Ogre", quality: .rare, slot: .finger, sellPrice: 80),
        ItemDefinition(id: "pelt", name: "Pelt", quality: .poor, stackSize: 20, sellPrice: 3),
        ItemDefinition(id: "tusk", name: "Ogre Tusk", stackSize: 10),
        ItemDefinition(id: "sword", name: "Sword", quality: .uncommon, slot: .oneHand, durability: 40, sellPrice: 25),
        ItemDefinition(id: "helm", name: "Helm", slot: .head, durability: 30, sellPrice: 12),
        ItemDefinition(id: "potion", name: "Potion", stackSize: 20, sellPrice: 2),
        ItemDefinition(id: "token", name: "Badge", stackSize: 50),
    ]

    @MainActor final class Peer {
        let owner: String
        let world = World()
        let client: NetClient
        let messages: NetClientMessages
        let inventory: NetInventoryClient
        let loot: NetLootClient
        let vendor: NetVendorClient
        var lootReplies: [UInt32: LootReply] = [:]
        var vendorReplies: [UInt32: VendorReply] = [:]

        init(owner: String, endpoint: LoopbackTransport, server: PeerID, salt: UInt64) {
            self.owner = owner
            world.items.register(LootNetTests.definitions)
            client = NetClient(world: world, transport: endpoint, server: server, security: .insecureDevelopment, salt: salt)
            messages = NetClientMessages(client: client, protocolVersion: 1)
            inventory = NetInventoryClient(messages: messages, world: world)
            loot = NetLootClient(messages: messages, world: world)
            vendor = NetVendorClient(messages: messages, world: world)
            loot.onReply = { [unowned self] reply, _ in lootReplies[reply.request] = reply }
            vendor.onReply = { [unowned self] reply, _ in vendorReplies[reply.request] = reply }
        }
    }

    @MainActor final class Harness {
        let network: LoopbackNetwork
        let serverWorld = World()
        let server: NetServer
        let serverMessages: NetServerMessages
        let inventoryServer: NetInventoryServer
        let lootServer: NetLootServer
        let vendorServer: NetVendorServer
        var peers: [Peer] = []
        var players: [Entity] = []
        private var waiting: [Entity] = []
        var time = 0.0
        let dt = 1.0 / 60.0

        init(conditions: LinkConditions, seed: UInt64, players roster: [(owner: String, characterClass: String)], money: Int = 0) {
            network = LoopbackNetwork(conditions: conditions, seed: seed)
            serverWorld.items.register(LootNetTests.definitions)
            serverWorld.items.lootRange = 0
            serverWorld.addSystem("attributes") { $0.updateAttributes() }
            serverWorld.addSystem("items") { $0.updateItems() }
            serverWorld.addSystem("loot") { world in
                world.updateLoot()
                world.updateVendors()
            }
            let serverEnd = network.makeEndpoint()
            server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 5)
            serverMessages = NetServerMessages(server: server, protocolVersion: 1)
            inventoryServer = NetInventoryServer(messages: serverMessages, world: serverWorld, rateLimit: .unlimited)
            lootServer = NetLootServer(messages: serverMessages, world: serverWorld, inventory: inventoryServer, rateLimit: .unlimited)
            vendorServer = NetVendorServer(messages: serverMessages, world: serverWorld, inventory: inventoryServer, rateLimit: .unlimited)
            for (i, p) in roster.enumerated() {
                let player = serverWorld.spawn(Transform(position: Vec3(Float(i), 0, 0)), Name(p.owner), Health(max: 100, team: "players"),
                                               Attributes(stats: [StatDefinition(name: "level", base: 20)]),
                                               Inventory(owner: p.owner, backpackSize: 12, bagSlotCount: 0, characterClass: p.characterClass, money: money))
                players.append(player)
                waiting.append(player)
                // One client at a time, so each connection gets the next player.
                peers.append(Peer(owner: p.owner, endpoint: network.makeEndpoint(), server: serverEnd.id, salt: UInt64(8 + i)))
                run(until: { self.serverMessages.players.count == i + 1 }, max: 5)
            }
        }

        func step() {
            network.now = time
            serverWorld.update(dt: dt)
            server.update(time: time)
            for event in serverMessages.update(time: time) {
                if case .connected(let id) = event, !waiting.isEmpty { serverMessages.players[id] = waiting.removeFirst() }
            }
            inventoryServer.update()
            lootServer.update()
            vendorServer.update()
            for peer in peers {
                peer.client.update(dt: dt)
                _ = peer.messages.update()
                peer.world.update(dt: dt)
            }
            time += dt
        }

        func run(_ seconds: Double) { for _ in 0..<Int((seconds / dt).rounded()) { step() } }

        @discardableResult
        func run(until condition: () -> Bool, max seconds: Double = 10) -> Double {
            let start = time
            while !condition(), time - start < seconds { step() }
            return time - start
        }

        func inventory(_ i: Int) -> Inventory { serverWorld.get(Inventory.self, for: players[i])! }
    }

    @Test func fivePlayerGroupRollsOnABossDropAndExactlyOnePlayerGetsIt() throws {
        let roster = [("tank", "warrior"), ("mage", "mage"), ("fury", "warrior"), ("priest", "priest"), ("rogue", "rogue")]
        let h = Harness(conditions: LinkConditions(latency: 0.15), seed: 11, players: roster.map { (owner: $0.0, characterClass: $0.1) })
        let world = h.serverWorld
        world.loot.rollTimeout = 10
        world.loot.register(LootTable(entries: [.item("axe"), .item("ring"), .item("pelt", count: LootRange(3)), LootEntry(item: "tusk", quest: "tusks")],
                                      money: LootRange(1000)), as: "Loot/Ogre.loot")
        world.loot.hasQuest = { world, entity, quest in
            quest == "tusks" && ["mage", "priest"].contains(world.get(Inventory.self, for: entity)?.owner ?? "")
        }
        world.setLootGroup(LootGroup(id: "party", members: roster.map(\.0), mode: .needBeforeGreed, threshold: .rare))
        let boss = world.spawn(Transform(position: Vec3(0, 0, 3)), Name("Ogre Lord"), Health(max: 500, team: "mobs"), LootDropper(table: "Loot/Ogre.loot"))
        let bossID = try #require(world.ensureID(of: boss))
        h.run(1)
        #expect(h.peers.allSatisfy { $0.inventory.inventory != nil }, "every member got its inventory")

        // The rogue pulls (tags it), the group kills it.
        world.applyDamage(50, to: boss, from: h.players[4])
        h.step()
        world.applyDamage(1000, to: boss, from: h.players[0])
        let killedAt = h.time
        h.run(until: { h.peers.allSatisfy { $0.loot.rolls.count == 2 } }, max: 2)
        let startDelay = h.time - killedAt
        #expect(startDelay >= 0.15 && startDelay < 0.25, "the rolls reach everyone one way later: \(startDelay)")
        #expect(world.get(LootDropper.self, for: boss)?.tagger == "rogue")
        let rolls = try #require(h.peers.first?.loot.rolls.values.sorted { $0.roll < $1.roll })
        #expect(rolls.map(\.item) == ["axe", "ring"], "the pelt is below the threshold")
        #expect(rolls[0].members == roster.map(\.0) && rolls[0].timeout == 10 && rolls[0].quality == .epic)
        let axe = rolls[0].roll, ring = rolls[1].roll
        #expect(h.peers.allSatisfy { $0.loot.rolls[axe]?.instance == rolls[0].instance })

        // Nobody can take a rolled item meanwhile.
        let early = h.peers[0].inventory.loot(from: bossID, index: 0)
        var refusal: InventoryReply?
        h.peers[0].inventory.onReply = { reply, _ in if reply.request == early { refusal = reply } }
        h.run(until: { refusal != nil }, max: 2)
        #expect(refusal?.accepted == false && refusal?.failure == ItemFailure.cannotLoot.rawValue)

        // Choices: the tank and fury need, the mage tries to need (a warrior axe: refused) then
        // greeds, the priest passes, the rogue never answers. On the ring everyone but the rogue passes.
        func choose(_ i: Int, _ roll: UInt32, _ choice: LootChoice) -> LootReply? {
            let peer = h.peers[i]
            let request = peer.loot.choose(roll, choice)
            h.run(until: { peer.lootReplies[request] != nil }, max: 2)
            return peer.lootReplies[request]
        }
        #expect(choose(0, axe, .need)?.accepted == true)
        let refusedNeed = choose(1, axe, .need)
        #expect(refusedNeed?.accepted == false && refusedNeed?.failure == ItemFailure.cannotRoll.rawValue)
        #expect(choose(1, axe, .greed)?.accepted == true)
        #expect(choose(2, axe, .need)?.accepted == true)
        #expect(choose(3, axe, .pass)?.accepted == true)
        #expect(choose(3, axe, .greed)?.accepted == false, "one choice each")
        for i in 0..<4 { #expect(choose(i, ring, .pass)?.accepted == true) }
        #expect(world.loot.rolls.count == 2, "the rogue hasn't chosen: both rolls wait")
        #expect(h.peers.allSatisfy { $0.loot.choices[axe]?.count == 4 }, "everyone sees each choice")

        // The timeout passes for the rogue; need beats greed.
        h.run(until: { h.peers.allSatisfy { $0.loot.finished.count == 2 } }, max: 12)
        #expect(h.time - killedAt >= 10 && h.time - killedAt < 10.5, "ended by the 10 s timeout: \(h.time - killedAt)")
        let ends = h.peers.map { $0.loot.finished[axe] }
        let winner = try #require(ends[0]?.winner)
        #expect(["tank", "fury"].contains(winner), "a needer wins: \(winner)")
        #expect(ends.allSatisfy { $0?.winner == winner && $0?.choice == .need }, "everyone hears the same winner")
        #expect(h.peers.allSatisfy { $0.loot.choices[axe]?.contains { $0.player == "rogue" && $0.timedOut && $0.choice == .pass } == true })
        let values = h.peers[3].loot.values[axe] ?? []
        #expect(Set(values.map(\.player)).isSubset(of: ["tank", "fury"]) && values.count >= 2, "only the needers roll")
        #expect(values.allSatisfy { $0.value >= 1 && $0.value <= 100 })
        #expect(values.last { $0.player == winner }?.value == ends[0]?.value)

        // Exactly one player has the axe: on the server, in the store of record and in the mirrors.
        h.run(0.5)
        let holders = (0..<5).filter { h.inventory($0).count(of: "axe") > 0 }
        #expect(holders.count == 1 && h.inventory(holders[0]).count(of: "axe") == 1 && roster[holders[0]].0 == winner)
        #expect(h.peers.filter { ($0.inventory.inventory?.count(of: "axe") ?? 0) > 0 }.map(\.owner) == [winner])
        var axesOnCorpses = 0
        world.query(Loot.self) { _, loot in axesOnCorpses += loot.items.filter { $0.item == "axe" }.count }
        #expect(axesOnCorpses == 0)

        // Everyone passed on the ring: it is free for the group.
        #expect(h.peers.allSatisfy { $0.loot.finished[ring]?.winner == "" })

        // Loot windows: the priest sees the tusk (quest), the fury doesn't; the ring is unlocked.
        func open(_ i: Int) -> LootWindow? {
            let peer = h.peers[i]
            let request = peer.loot.open(bossID)
            h.run(until: { peer.lootReplies[request] != nil }, max: 2)
            return peer.loot.window
        }
        let priestWindow = try #require(open(3))
        #expect(priestWindow.items.map(\.item.item) == ["ring", "pelt", "tusk"] && priestWindow.items[2].personal)
        #expect(!priestWindow.items[0].locked && priestWindow.money == 1000)
        let furyWindow = try #require(open(2))
        #expect(furyWindow.items.map(\.item.item) == ["ring", "pelt"], "no tusk for a player without the quest")
        var furyReplies: [UInt32: InventoryReply] = [:]
        h.peers[2].inventory.onReply = { reply, _ in furyReplies[reply.request] = reply }
        let steal = h.peers[2].inventory.loot(from: bossID, index: 2)
        h.run(until: { furyReplies[steal] != nil }, max: 2)
        #expect(furyReplies[steal]?.accepted == false, "the priest's tusk isn't the fury's")
        let ringLoot = h.peers[2].inventory.loot(from: bossID, index: 0)
        h.run(until: { furyReplies[ringLoot] != nil }, max: 2)
        #expect(furyReplies[ringLoot]?.accepted == true && h.inventory(2).count(of: "ring") == 1)
        h.run(until: { h.peers[3].loot.window?.items.count == 2 }, max: 2)
        #expect(h.peers[3].loot.window?.items.map(\.item.item) == ["pelt", "tusk"], "the open window follows the corpse")

        // Money: split five ways.
        let money = h.peers[4].loot.takeMoney(bossID)
        h.run(until: { h.peers[4].lootReplies[money] != nil }, max: 2)
        #expect(h.peers[4].lootReplies[money]?.money == 200)
        h.run(0.5)
        #expect((0..<5).allSatisfy { h.inventory($0).money == 200 })
        #expect(h.peers.allSatisfy { $0.inventory.inventory?.money == 200 }, "mirrors carry money")
        #expect(h.peers[0].loot.notices.filter { $0.kind == "money" }.count == 5)
        #expect(h.lootServer.stats.duplicates == 0)
    }

    struct Random: RandomNumberGenerator {
        var state: UInt64
        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var z = state
            z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
            z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
            return z ^ (z >> 31)
        }
        mutating func int(_ n: Int) -> Int { Int(next() % UInt64(max(1, n))) }
    }

    @Test func fuzzedVendorRequestsOverALossyLinkConserveItemsAndMoney() throws {
        let start = 3_000
        let h = Harness(conditions: LinkConditions(latency: 0.15, jitter: 0.02, loss: 0.05, duplicate: 0.05), seed: 99,
                        players: [(owner: "buyer", characterClass: "warrior")], money: start)
        let world = h.serverWorld
        world.vendors.register(VendorDefinition(name: "Smith", items: [
            VendorItem(item: "sword", price: 100),
            VendorItem(item: "potion", price: 5, count: 5),
            VendorItem(item: "helm", price: 40, stock: 3, restock: 20),
            VendorItem(item: "ring", price: 10, cost: [ItemGrant("token", count: 3)]),
        ], buyback: 6, repairs: true, repairCost: 2), as: "smith.vendor")
        let vendor = world.spawn(Transform(position: Vec3(1, 0, 0)), Name("Smith"), Vendor(file: "smith.vendor"))
        let vendorID = try #require(world.ensureID(of: vendor))
        world.giveItem("token", count: 40, to: h.players[0])
        let peer = h.peers[0]
        h.run(1)
        let opened = peer.vendor.open(vendorID)
        h.run(until: { peer.vendorReplies[opened] != nil }, max: 3)
        #expect(peer.vendor.window?.offers.count == 4 && peer.vendor.window?.repairCost == 0)

        var random = Random(state: 0x5E11)
        var sent = 0, replays = 0
        var lastRequests: [VendorRequest] = []
        while sent < 3_000 {
            while sent < 3_000, peer.vendor.pendingRequests < 12 {
                let roll = random.int(100)
                let mirror = peer.inventory.inventory ?? Inventory()
                let items = mirror.bagItems
                if roll < 4, let old = lastRequests.randomElement(using: &random) {
                    peer.vendor.send(old)
                    replays += 1
                } else if roll < 40 {
                    peer.vendor.buy(random.int(5) - (random.int(20) == 0 ? 1 : 0), quantity: 1 + random.int(3))
                } else if roll < 75 {
                    let location = items.isEmpty || random.int(10) == 0 ? ItemLocation.bag(random.int(3), random.int(14)) : items[random.int(items.count)].location
                    peer.vendor.sell(at: location, count: random.int(3) == 0 ? 1 : 0, expect: mirror.item(at: location)?.id ?? 0)
                } else if roll < 92 {
                    peer.vendor.buyBack(random.int((peer.vendor.window?.buyback.count ?? 0) + 1))
                } else {
                    if random.int(2) == 0 { world.damageEquipment(4, of: h.players[0]) }
                    if let helm = world.get(Inventory.self, for: h.players[0])?.bagItems.first(where: { $0.item.item == "helm" }) {
                        world.equipItem(from: helm.location, in: h.players[0])
                    }
                    peer.vendor.repair()
                }
                if let request = peer.vendor.lastSentRequest, lastRequests.last != request { lastRequests.append(request) }
                if lastRequests.count > 40 { lastRequests.removeFirst() }
                sent += 1
            }
            h.step()
        }
        h.run(until: { peer.vendor.pendingRequests == 0 }, max: 10)
        h.run(1)

        // Conservation: what the player holds (bags, equipment, buyback) equals what it started
        // with plus purchases minus costs and buyback overflow; money equals start - paid + earned.
        let s = world.vendors.stats
        let inventory = h.inventory(0)
        let buyback = world.vendorBuyback(for: h.players[0])
        #expect(inventory.money == start - s.moneyIn + s.moneyOut && inventory.money >= 0)
        for item in ["sword", "potion", "helm", "ring", "token"] {
            let held = inventory.count(of: item) + buyback.filter { $0.item.item == item }.reduce(0) { $0 + $1.item.count }
            let expected = (item == "token" ? 40 : 0) + (s.bought[item] ?? 0) - (s.costTaken[item] ?? 0) - (s.discarded[item] ?? 0)
            #expect(held == expected, "\(item): \(held) vs \(expected)")
        }
        print("Vendor fuzz: \(s.purchases) purchases, \(s.sales) sales, \(s.buybacks) buybacks, \(s.repairs) repairs, \(s.refused) refused, "
              + "\(h.vendorServer.stats.duplicates) duplicates (\(replays) replays sent), money \(inventory.money), \(String(format: "%.0f", h.time)) s simulated")
        let ids = inventory.allItems.map(\.item.id) + buyback.map(\.item.id)
        #expect(Set(ids).count == ids.count, "instance ids unique")
        // The client's mirror (money included) and window match the server.
        #expect(peer.inventory.inventory == inventory)
        #expect(peer.vendor.window?.buyback == buyback)
        #expect(h.vendorServer.stats.duplicates >= replays / 2, "replayed request numbers are refused: \(h.vendorServer.stats.duplicates)")
        #expect(s.purchases > 150 && s.sales > 150 && s.buybacks > 30, "\(s)")
        #expect(h.vendorServer.stats.accepted + h.vendorServer.stats.refused + h.vendorServer.stats.duplicates >= 3_000)
    }
}
