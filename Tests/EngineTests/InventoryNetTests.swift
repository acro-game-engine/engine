import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

/// Server-authoritative inventories (ACRO_NEEDS 10, "done when"): a player loots, equips, swaps
/// and drops items with 150 ms latency, then a fuzzed sequence of 10,000 requests (moves,
/// splits, merges, equips, drops, loots, destroys, uses, sorts, invalid and duplicated ones)
/// neither duplicates nor loses an item. EngineNet/Net/InventoryNet.swift.
@MainActor @Suite struct InventoryNetTests {
    init() { GameplayComponents.register() }

    static let definitions: [ItemDefinition] = [
        ItemDefinition(id: "sword", name: "Sword", slot: .oneHand, stats: [ItemStat("strength", 10)], bind: .equip, durability: 30, visual: "Models/Sword.meshbuild"),
        ItemDefinition(id: "mace", name: "Mace", slot: .oneHand, stats: [ItemStat("strength", 6)], visual: "Models/Mace.meshbuild"),
        ItemDefinition(id: "axe", name: "Axe", slot: .twoHand, stats: [ItemStat("strength", 18)]),
        ItemDefinition(id: "shield", name: "Shield", slot: .offHand, stats: [ItemStat("armor", 30)]),
        ItemDefinition(id: "helm", name: "Helm", slot: .head, stats: [ItemStat("armor", 10)]),
        ItemDefinition(id: "ring", name: "Ring", slot: .finger, stats: [ItemStat("strength", 2)]),
        ItemDefinition(id: "potion", name: "Potion", stackSize: 20, useAbility: "heal"),
        ItemDefinition(id: "cloth", name: "Cloth", stackSize: 10),
        ItemDefinition(id: "ore", name: "Ore", stackSize: 5),
        ItemDefinition(id: "bag", name: "Bag", slot: .bag, bagSlots: 4),
        ItemDefinition(id: "pack", name: "Pack", slot: .bag, bagSlots: 6),
        ItemDefinition(id: "relic", name: "Relic", bind: .pickup),
    ]

    @MainActor final class Harness {
        let network: LoopbackNetwork
        let serverWorld = World(), clientWorld = World()
        let server: NetServer, client: NetClient
        let serverMessages: NetServerMessages, clientMessages: NetClientMessages
        let inventoryServer: NetInventoryServer, inventoryClient: NetInventoryClient
        let store = MemoryInventoryStore()
        var player: Entity!
        var time = 0.0
        let dt = 1.0 / 60.0

        init(conditions: LinkConditions, seed: UInt64) {
            network = LoopbackNetwork(conditions: conditions, seed: seed)
            for world in [serverWorld, clientWorld] {
                world.items.register(InventoryNetTests.definitions)
                world.abilities.register(AbilityDefinition(name: "Heal", gcdCategory: "none", targeting: AbilityTargeting(type: .caster),
                                                           effects: [.heal(5)]), as: "heal")
                world.addSystem("attributes") { $0.updateAttributes() }
                world.addSystem("abilities") { $0.updateAbilities() }
                world.addSystem("items") { $0.updateItems() }
            }
            serverWorld.items.store = store
            let serverEnd = network.makeEndpoint(), clientEnd = network.makeEndpoint()
            server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 5)
            client = NetClient(world: clientWorld, transport: clientEnd, server: serverEnd.id, security: .insecureDevelopment, salt: 8)
            serverMessages = NetServerMessages(server: server, protocolVersion: 1)
            clientMessages = NetClientMessages(client: client, protocolVersion: 1)
            inventoryServer = NetInventoryServer(messages: serverMessages, world: serverWorld, rateLimit: .unlimited)
            inventoryClient = NetInventoryClient(messages: clientMessages, world: clientWorld)
            player = serverWorld.spawn(Transform(), Name("Player"), Health(max: 100, team: "players"),
                                       Attributes(stats: [StatDefinition(name: "strength", base: 10), StatDefinition(name: "armor", base: 0)]),
                                       Inventory(owner: "player-1", backpackSize: 8, bagSlotCount: 2),
                                       Replicated(components: [Transform.componentName, Name.componentName, Health.componentName,
                                                               EquipmentVisuals.componentName, VisibleStats.componentName]))
        }

        func step() {
            network.now = time
            serverWorld.update(dt: dt)
            server.update(time: time)
            for event in serverMessages.update(time: time) {
                if case .connected(let id) = event { serverMessages.players[id] = player }
            }
            inventoryServer.update()
            client.update(dt: dt)
            _ = clientMessages.update()
            clientWorld.update(dt: dt)
            time += dt
        }

        func run(_ seconds: Double) { for _ in 0..<Int((seconds / dt).rounded()) { step() } }

        @discardableResult
        func run(until condition: () -> Bool, max seconds: Double = 10) -> Double {
            let start = time
            while !condition(), time - start < seconds { step() }
            return time - start
        }

        var serverInventory: Inventory { serverWorld.get(Inventory.self, for: player)! }

        /// Every item the server knows: the player's inventory and every Loot in the world.
        func allItems() -> [ItemInstance] {
            var items = serverInventory.allItems.map(\.item)
            serverWorld.query(Loot.self) { _, loot in items += loot.items }
            return items
        }

        func totals() -> [String: Int] { allItems().reduce(into: [:]) { $0[$1.item, default: 0] += $1.count } }
    }

    @Test func lootEquipSwapAndDropWith150msLatency() throws {
        let h = Harness(conditions: LinkConditions(latency: 0.15), seed: 21)
        let mob = h.serverWorld.spawn(Transform(position: Vec3(0, 0, 2)), Name("Wolf"), Health(max: 20, team: "mobs"),
                                      Replicated(components: [Transform.componentName, Name.componentName, Health.componentName]))
        h.serverWorld.addLoot([ItemGrant("sword"), ItemGrant("mace"), ItemGrant("cloth", count: 7)], to: mob)
        let mobID = try #require(h.serverWorld.ensureID(of: mob)), playerID = try #require(h.serverWorld.ensureID(of: h.player))
        h.run(1.5)
        let clientPlayer = try #require(h.clientWorld.entity(for: playerID))
        h.inventoryClient.player = clientPlayer
        #expect(h.inventoryClient.inventory?.containers[0].slots.count == 8, "the owner got its inventory")

        var replies: [UInt32: InventoryReply] = [:]
        h.inventoryClient.onReply = { reply, _ in replies[reply.request] = reply }
        func await_(_ request: UInt32) -> InventoryReply? {
            h.run(until: { replies[request] != nil }, max: 3)
            return replies[request]
        }

        // Looting a living mob is refused; once it dies, the loot comes over.
        let early = await_(h.inventoryClient.loot(from: mobID, index: 0))
        #expect(early?.accepted == false && early?.failure == ItemFailure.cannotLoot.rawValue)
        h.serverWorld.modify(Health.self, for: mob) { $0.current = 0; $0.dead = true }
        let pressed = h.time
        let lootSword = h.inventoryClient.loot(from: mobID, index: 0)
        #expect(await_(lootSword)?.accepted == true)
        let roundTrip = h.time - pressed
        #expect(roundTrip >= 0.3 && roundTrip < 0.4, "a round trip at 150 ms each way: \(roundTrip)")
        #expect(await_(h.inventoryClient.loot(from: mobID, index: 0))?.accepted == true)
        #expect(await_(h.inventoryClient.loot(from: mobID, index: 0))?.accepted == true)
        let mirror = try #require(h.clientWorld.get(Inventory.self, for: clientPlayer))
        #expect(mirror.count(of: "sword") == 1 && mirror.count(of: "mace") == 1 && mirror.count(of: "cloth") == 7)
        #expect(mirror == h.serverInventory, "the reply arrives after the update: the mirror is already current")

        // Equip the sword: +10 strength on the server; others see it through EquipmentVisuals.
        let swordAt = try #require(mirror.allItems.first { $0.item.item == "sword" }?.location)
        #expect(await_(h.inventoryClient.equip(from: swordAt))?.accepted == true)
        #expect(h.serverWorld.stat("strength", of: h.player) == 20)
        #expect(h.serverInventory.equipment["mainHand"]?.boundTo == "player-1")
        h.run(until: { h.clientWorld.get(EquipmentVisuals.self, for: clientPlayer)?.item(in: "mainHand")?.item == "sword" }, max: 1)
        #expect(h.clientWorld.get(EquipmentVisuals.self, for: clientPlayer)?.item(in: "mainHand")?.visual == "Models/Sword.meshbuild")
        #expect(h.clientWorld.get(Attributes.self, for: clientPlayer) == nil, "Attributes (owner-only) weren't replicated here")

        // Swap: the mace into the main hand puts the sword where the mace was.
        let maceAt = try #require(h.inventoryClient.inventory?.allItems.first { $0.item.item == "mace" }?.location)
        #expect(await_(h.inventoryClient.move(from: maceAt, to: .equipped("mainHand")))?.accepted == true)
        #expect(h.serverInventory.item(at: maceAt)?.item == "sword" && h.serverInventory.equipment["mainHand"]?.item == "mace")
        #expect(h.serverWorld.stat("strength", of: h.player) == 16)

        // The sword is soulbound now: dropping it is refused; drop the cloth instead.
        #expect(await_(h.inventoryClient.drop(at: maceAt))?.failure == ItemFailure.soulbound.rawValue)
        let clothAt = try #require(h.inventoryClient.inventory?.allItems.first { $0.item.item == "cloth" }?.location)
        let drop = await_(h.inventoryClient.drop(at: clothAt, count: 3))
        #expect(drop?.accepted == true && drop?.removed == 3)
        var ground: [(Entity, Loot)] = []
        h.serverWorld.query(Loot.self) { e, loot in if !loot.items.isEmpty, e != mob { ground.append((e, loot)) } }
        #expect(ground.count == 1 && ground.first?.1.items.first?.count == 3)
        #expect(h.totals() == ["sword": 1, "mace": 1, "cloth": 7])
        // A replayed request number is refused, not run twice.
        let replay = InventoryRequest(request: 1, op: .drop, from: clothAt, count: 1)  // number 1 was the first loot
        h.inventoryClient.send(replay)
        h.run(0.5)
        #expect(h.inventoryServer.stats.duplicates == 1 && h.totals()["cloth"] == 7)
    }

    /// A seeded generator (the same sequence every run).
    /// Crafting through the inventory's net path (Roadmap 5B): the client asks, the server checks
    /// the station and materials, runs the job and sends `CraftingUpdate`s; currencies arrive in deltas.
    @Test func craftingRequestsRunOnTheServerWith150msLatency() throws {
        let h = Harness(conditions: LinkConditions(latency: 0.15), seed: 55)
        for world in [h.serverWorld, h.clientWorld] {
            world.crafting.register(CraftingRecipe(id: "ringItems5B", inputs: [ItemGrant("ore", count: 2)], outputs: [ItemGrant("ring")], time: 1,
                                                   station: "anvilItems5B", currencies: ["tokens5B": 1]))
        }
        let anvil = h.serverWorld.spawn(Transform(position: Vec3(1, 0, 0)), CraftingStation(kind: "anvilItems5B"))
        let anvilID = try #require(h.serverWorld.ensureID(of: anvil)), playerID = try #require(h.serverWorld.ensureID(of: h.player))
        h.serverWorld.grantItems([ItemGrant("ore", count: 6)], money: 0, currencies: ["tokens5B": 2], to: h.player)
        h.run(1.5)
        h.inventoryClient.player = try #require(h.clientWorld.entity(for: playerID))
        #expect(h.inventoryClient.inventory?.currencies == ["tokens5B": 2])
        var replies: [UInt32: InventoryReply] = [:]
        h.inventoryClient.onReply = { reply, _ in replies[reply.request] = reply }
        func await_(_ request: UInt32) -> InventoryReply? {
            h.run(until: { replies[request] != nil }, max: 3)
            return replies[request]
        }
        #expect(await_(h.inventoryClient.craft("nothing5B"))?.failure == ItemFailure.unknownRecipe.rawValue)
        #expect(await_(h.inventoryClient.craft("ringItems5B", station: playerID))?.failure == ItemFailure.noStation.rawValue)
        let started = try #require(await_(h.inventoryClient.craft("ringItems5B", quantity: 3, station: anvilID)))
        #expect(started.accepted, "\(started.message)")
        h.run(until: { h.inventoryClient.crafting.crafting })
        #expect(h.inventoryClient.crafting.recipe == "ringItems5B" && h.inventoryClient.crafting.left == 3)
        // Two crafts, then the tokens run out: the job fails and the client hears how.
        h.run(until: { !h.inventoryClient.crafting.crafting && !h.inventoryClient.crafting.ended.isEmpty }, max: 6)
        #expect(h.inventoryClient.crafting.ended == "failed" && h.inventoryClient.crafting.failure == ItemFailure.notEnoughCurrency.rawValue)
        #expect(h.inventoryClient.crafting.done == 2)
        h.run(0.5)
        #expect(h.serverInventory.count(of: "ring") == 2 && h.serverInventory.count(of: "ore") == 2 && h.serverInventory.currencies.isEmpty)
        #expect(h.inventoryClient.inventory == h.serverInventory, "the mirror follows, currencies included")
        // Cancel over the wire.
        h.serverWorld.grantItems([ItemGrant("ore", count: 2)], money: 0, currencies: ["tokens5B": 1], to: h.player)
        #expect(await_(h.inventoryClient.craft("ringItems5B", station: anvilID))?.accepted == true)
        #expect(await_(h.inventoryClient.cancelCraft())?.accepted == true)
        h.run(until: { h.inventoryClient.crafting.ended == "cancelled" })
        #expect(h.serverWorld.craftingJob(of: h.player) == nil && h.serverInventory.count(of: "ore") == 4)
    }

    struct Random: RandomNumberGenerator {
        var state: UInt64
        mutating func next() -> UInt64 {
            state = state &* 6364136223846793005 &+ 1442695040888963407
            var z = state
            z = (z ^ (z >> 33)) &* 0xff51afd7ed558ccd
            return z ^ (z >> 33)
        }
        mutating func int(_ n: Int) -> Int { Int(next() % UInt64(max(1, n))) }
        mutating func chance(_ p: Double) -> Bool { Double(next() % 10_000) / 10_000 < p }
    }

    @Test func fuzzedRequestsNeverDuplicateOrLoseItems() throws {
        let requests = 10_000
        let h = Harness(conditions: LinkConditions(latency: 0.15, jitter: 0.02, loss: 0.05, duplicate: 0.05), seed: 77)
        var random = Random(state: 0xACE0_0010)
        // What the player starts with (granted by the server, as loot code would).
        var expected: [String: Int] = [:]
        func grant(_ item: String, _ count: Int) {
            if h.serverWorld.giveItem(item, count: count, to: h.player).succeeded { expected[item, default: 0] += count }
        }
        for (item, count) in [("sword", 1), ("mace", 1), ("axe", 1), ("shield", 1), ("helm", 1), ("bag", 1), ("pack", 1), ("potion", 15)] {
            grant(item, count)
        }
        // Crafting (Roadmap 5B) turns ore into rings over half a second, anywhere.
        h.serverWorld.crafting.register(CraftingRecipe(id: "fuzzRing", inputs: [ItemGrant("ore", count: 2)], outputs: [ItemGrant("ring")], time: 0.5))
        // The server's own record of what left for good (destroyed, used up).
        var removedByServer: [String: Int] = [:]
        var opCounts: [InventoryOp: (accepted: Int, refused: Int)] = [:]
        var failures: [String: Int] = [:]
        h.inventoryServer.onResult = { _, request, result in
            if result.succeeded {
                opCounts[request.op, default: (0, 0)].accepted += 1
                if request.op == .destroy || request.op == .use { removedByServer[result.item, default: 0] += result.removed }
            } else {
                opCounts[request.op, default: (0, 0)].refused += 1
                failures[result.failure?.rawValue ?? "?", default: 0] += 1
            }
        }
        var removedByReplies = 0
        h.inventoryClient.onReply = { reply, request in
            if reply.accepted, request.op == .destroy || request.op == .use { removedByReplies += Int(reply.removed) }
        }
        let playerID = try #require(h.serverWorld.ensureID(of: h.player))
        h.run(1.5)
        h.inventoryClient.player = h.clientWorld.entity(for: playerID)
        #expect(h.inventoryClient.inventory != nil)

        let equipment = Inventory().allEquipmentSlots + ["nose", ""]
        func randomLocation() -> ItemLocation {
            let mirror = h.inventoryClient.inventory ?? Inventory()
            switch random.int(10) {
            case 0..<5:  // an occupied slot, as a player would click
                let items = mirror.allItems
                if !items.isEmpty { return items[random.int(items.count)].location }
                return .bag(0, 0)
            case 5..<8:
                let c = random.int(mirror.containers.count)
                return .bag(c, random.int(max(1, mirror.containers[c].slots.count)))
            case 8: return .equipped(equipment[random.int(equipment.count)])
            default: return .bag(random.int(6) - 1, random.int(80) - 5)  // out of range, negative
            }
        }
        func randomCount() -> Int { random.chance(0.5) ? 0 : random.int(25) - 2 }
        var groundSources: [EntityID] {
            var ids: [EntityID] = []
            h.serverWorld.query(Loot.self) { e, _ in if let id = h.serverWorld.ensureID(of: e) { ids.append(id) } }
            return ids
        }

        var sent = 0, duplicatesSent = 0, malformedSent = 0, granted = 0
        var lastRequests: [InventoryRequest] = []
        let started = Date()
        while sent < requests {
            // Keep a window of requests in flight, as a player clicking fast would.
            while sent < requests, h.inventoryClient.pendingRequests < 24 {
                let roll = random.int(100)
                if roll < 3, let old = lastRequests.randomElement(using: &random) {
                    h.inventoryClient.send(old)  // a replayed (duplicate) request number
                    duplicatesSent += 1
                } else if roll < 5 {
                    // Garbage values: an expect that matches nothing, huge counts, odd ops.
                    h.inventoryClient.send(InventoryOp.allCases[random.int(InventoryOp.allCases.count)], from: randomLocation(), to: randomLocation(),
                                           slot: equipment[random.int(equipment.count)], count: Int.max, expect: random.next() | 1, index: random.int(9))
                    malformedSent += 1
                } else {
                    let from = randomLocation()
                    switch roll {
                    case 5..<35: h.inventoryClient.move(from: from, to: randomLocation(), count: randomCount())
                    case 35..<50: h.inventoryClient.split(from: from, count: max(1, randomCount()), to: random.chance(0.5) ? randomLocation() : nil)
                    case 50..<62: h.inventoryClient.equip(from: from, slot: random.chance(0.7) ? "" : equipment[random.int(equipment.count)])
                    case 62..<70: h.inventoryClient.unequip(equipment[random.int(equipment.count)], to: random.chance(0.6) ? nil : randomLocation())
                    case 70..<77: h.inventoryClient.drop(at: from, count: randomCount())
                    case 77..<88:
                        let sources = groundSources
                        let source = sources.isEmpty ? EntityID(high: random.next(), low: random.next()) : sources[random.int(sources.count)]
                        h.inventoryClient.loot(from: source, index: random.int(3))
                    case 88..<92: h.inventoryClient.destroy(at: from, count: random.chance(0.7) ? 1 : randomCount())
                    case 92..<95: h.inventoryClient.use(at: from)
                    case 95..<97: h.inventoryClient.sort()
                    case 97..<99: h.inventoryClient.craft(random.chance(0.9) ? "fuzzRing" : "noRecipe", quantity: random.int(4))
                    default: h.inventoryClient.cancelCraft()
                    }
                }
                sent += 1
                if lastRequests.count > 32 { lastRequests.removeFirst() }
            }
            h.step()
            // Now and then the server grants loot (item 11's hook) while requests are in flight.
            if random.chance(0.05) {
                let pool = ["cloth", "ore", "potion", "ring", "relic", "sword", "mace", "axe", "shield", "helm", "bag"]
                let item = pool[random.int(pool.count)]
                let before = expected[item, default: 0]
                grant(item, (h.serverWorld.items.definition(item)?.maxStack ?? 1) > 1 ? 1 + random.int(6) : 1)
                if expected[item, default: 0] != before { granted += 1 }
            }
            // Remember what was sent for replays.
            if let last = h.inventoryClient.lastSentRequest { lastRequests.append(last) }
        }
        h.run(until: { h.inventoryClient.pendingRequests == 0 }, max: 30)
        h.run(1)
        let elapsed = Date().timeIntervalSince(started)

        // Conservation: what exists = what was granted − what was destroyed or used − what crafting took + what it made.
        var expectedNow = expected
        for (item, n) in removedByServer { expectedNow[item, default: 0] -= n }
        for (item, n) in h.serverWorld.crafting.stats.consumed { expectedNow[item, default: 0] -= n }
        for (item, n) in h.serverWorld.crafting.stats.made { expectedNow[item, default: 0] += n }
        expectedNow = expectedNow.filter { $0.value != 0 }
        #expect(h.totals() == expectedNow, "items are conserved")
        #expect(removedByReplies == removedByServer.values.reduce(0, +), "the client was told about every removal")
        // Unique ids, no empty or overfull stacks, equipment in fitting slots, bags sized right.
        let all = h.allItems()
        #expect(Set(all.map(\.id)).count == all.count && !all.contains { $0.id == 0 }, "instance ids are unique")
        let inventory = h.serverInventory
        for (location, item) in inventory.allItems {
            let d = try #require(h.serverWorld.items.definition(item.item))
            #expect(item.count >= 1 && item.count <= d.maxStack, "\(item) at \(location)")
            if location.isEquipment { #expect(d.slot.equipmentSlots(bagSlots: 2).contains(location.equipment), "\(item.item) in \(location)") }
        }
        for slot in ["bag1", "bag2"] {
            let size = inventory.equipment[slot].flatMap { h.serverWorld.items.definition($0.item)?.bagSlots } ?? 0
            #expect(inventory.containers[inventory.container(forBagSlot: slot)!].slots.count == size)
        }
        if let main = inventory.equipment["mainHand"], main.item == "axe" { #expect(inventory.equipment["offHand"] == nil) }
        // The equipment's modifiers, the store and the client's mirror all agree with the server.
        #expect(h.serverWorld.get(Attributes.self, for: h.player)!.modifiers == h.serverWorld.equipmentModifiers(inventory))
        #expect(try h.store.load(owner: "player-1") == inventory)
        #expect(h.inventoryClient.inventory == inventory, "the client's mirror matches the server")

        let accepted = h.inventoryServer.stats.accepted, refused = h.inventoryServer.stats.refused
        print("Inventory fuzz: \(requests) requests (\(duplicatesSent) replayed, \(malformedSent) garbage) + \(granted) server grants in \(String(format: "%.1f", h.time)) s simulated, \(String(format: "%.1f", elapsed)) s real; accepted \(accepted), refused \(refused), duplicates \(h.inventoryServer.stats.duplicates), \(h.inventoryServer.stats.updatesSent) updates (\(h.inventoryServer.stats.fullUpdatesSent) full), \(h.store.commits) store commits, max reply \(Int(h.inventoryClient.stats.maxReplyDelay * 1000)) ms")
        print("  by op: " + InventoryOp.allCases.map { "\($0) \(opCounts[$0]?.accepted ?? 0)/\(opCounts[$0]?.refused ?? 0)" }.joined(separator: ", "))
        print("  refusals: " + failures.sorted { $0.value > $1.value }.map { "\($0.key) \($0.value)" }.joined(separator: ", "))
        print("  final: \(h.totals().sorted { $0.key < $1.key }.map { "\($0.key) \($0.value)" }.joined(separator: ", ")); \(all.count) instances")
        #expect(accepted > 1000, "a good share of the requests did something")
        #expect(h.inventoryServer.stats.duplicates >= duplicatesSent, "every replay was refused as a duplicate")
        for op in InventoryOp.allCases { #expect((opCounts[op]?.accepted ?? 0) > 0, "\(op) succeeded at least once") }
    }
}
