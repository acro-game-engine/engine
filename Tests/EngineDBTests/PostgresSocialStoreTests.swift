import Foundation
import Testing
@testable import Engine
@testable import EngineDB
import PostgresNIO

/// Social records in PostgreSQL (ACRO_NEEDS 18, migration 2): revisions, unique names, the
/// recipient index and expiry, items held by letters and banks in the item index, and a round trip
/// of friends, a guild with its bank, mail with an item and COD through a server restart. Needs
/// ACRO_TEST_DATABASE_URL (see PostgresGameStoreTests); skipped without it.
@MainActor @Suite(.serialized) struct PostgresSocialStoreTests {
    nonisolated static var available: Bool { PostgresGameStoreTests.available }

    init() { GameplayComponents.register() }

    func store() throws -> PostgresGameStore { try PostgresGameStore(db: GameDatabase(url: try GameDatabaseURL(PostgresGameStoreTests.url!))) }

    func unique(_ name: String) -> String { "\(name)\(UUID().uuidString.prefix(6).filter(\.isLetter))" }

    @Test(.enabled(if: available)) func recordsCheckRevisionsNamesAndHeldItems() throws {
        let store = try store()
        #expect(store.schemaVersion >= 2)
        let id = "g-\(UUID().uuidString)", name = unique("guild").lowercased()
        try store.commitSocial([try SocialRecordCommit(kind: SocialKind.guild, key: id, index: name, expectedRevision: 0,
                                                       value: Guild(id: id, name: name, leader: "x"))])
        #expect(try store.loadSocial(kind: SocialKind.guild, key: id)?.revision == 1)
        #expect(try store.findSocial(kind: SocialKind.guild, index: name).map(\.key) == [id])
        // A stale revision and a taken name are refused.
        #expect(throws: GameStoreError.self) {
            try store.commitSocial([try SocialRecordCommit(kind: SocialKind.guild, key: id, index: name, expectedRevision: 0,
                                                           value: Guild(id: id, name: name, leader: "y"))])
        }
        #expect(throws: GameStoreError.self) {
            try store.commitSocial([try SocialRecordCommit(kind: SocialKind.guild, key: "other-\(id)", index: name, expectedRevision: 0,
                                                           value: Guild(id: "other", name: name, leader: "y"))])
        }
        // A letter holding an item an inventory holds too: refused by the item index, all or nothing.
        let owner = "o-\(UUID().uuidString.prefix(8))"
        let itemID = try store.allocateInstanceIDs(1)
        var inventory = Inventory(owner: owner, backpackSize: 4, bagSlotCount: 0)
        inventory.containers[0].slots[0] = ItemInstance(id: itemID, item: "pelt", count: 2)
        inventory.revision = 1
        try store.commit([InventoryCommit(owner: owner, expectedRevision: 0, inventory: inventory, reason: "seed")])
        let mail = Mail(id: "m-\(UUID().uuidString)", from: owner, fromName: "A", to: "someone", toName: "B", items: [ItemInstance(id: itemID, item: "pelt", count: 2)],
                        expires: 100)
        #expect(throws: GameStoreError.self) {
            try store.commitSocial([try SocialRecordCommit(kind: SocialKind.mail, key: mail.id, index: mail.to, expectedRevision: 0, expires: 100,
                                                           value: mail, items: mail.items)])
        }
        #expect(try store.loadSocial(kind: SocialKind.mail, key: mail.id) == nil)
        // Moved in one transaction: fine.
        var emptied = inventory
        emptied.containers[0].slots[0] = nil
        emptied.revision = 2
        try store.commit(GameplayTransaction(inventories: [InventoryCommit(owner: owner, expectedRevision: 1, inventory: emptied, reason: "mail")],
                                             social: [try SocialRecordCommit(kind: SocialKind.mail, key: mail.id, index: mail.to, expectedRevision: 0,
                                                                             expires: 100, value: mail, items: mail.items)]))
        let holders = try store.db.query("SELECT holder FROM acro_item_instances WHERE id = \(Int64(itemID))").map { try $0.decode(String.self) }
        #expect(holders == ["\(SocialKind.mail)/\(mail.id)"])
        #expect(try store.expiredSocial(kind: SocialKind.mail, before: 101, limit: 1000).contains { $0.key == mail.id })
        // Deleting checks the revision too.
        #expect(throws: GameStoreError.self) { try store.commitSocial([.delete(kind: SocialKind.mail, key: mail.id, expectedRevision: 5)]) }
        try store.commitSocial([.delete(kind: SocialKind.mail, key: mail.id, expectedRevision: 1)])
        #expect(try store.loadSocial(kind: SocialKind.mail, key: mail.id) == nil)
    }

    @Test(.enabled(if: available)) func friendsGuildBankAndMailSurviveARestart() throws {
        let doug = unique("Doug"), ilsa = unique("Ilsa"), guildName = unique("Ember")
        let items = [ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20), ItemDefinition(id: "sword", name: "Sword", slot: .oneHand)]
        func server(_ store: PostgresGameStore) -> (World, [Entity]) {
            let world = World()
            world.items.register(items)
            world.items.store = store
            world.quests.store = store
            world.characters.store = store
            world.social.startLocalHub()
            let players = [doug, ilsa].map {
                world.spawn(Transform(), Name($0), Health(max: 100, team: "alliance"),
                            Inventory(owner: "owner-\($0)", backpackSize: 8, bagSlotCount: 0, money: 1000))
            }
            for p in players {
                _ = try? world.loadInventory(for: p)  // the stored inventory, after a restart
                #expect(world.social.login(p).succeeded)
            }
            return (world, players)
        }
        do {
            let (world, p) = server(try store())
            let node = world.social
            #expect(node.perform(.addFriend, as: "owner-\(doug)", target: ilsa, text: "tailor")?.succeeded == true)
            #expect(node.perform(.guildCreate, as: "owner-\(doug)", text: guildName)?.succeeded == true)
            #expect(node.perform(.guildInvite, as: "owner-\(doug)", target: ilsa)?.succeeded == true)
            #expect(node.perform(.guildAccept, as: "owner-\(ilsa)")?.succeeded == true)
            #expect(world.grantItems([ItemGrant("pelt", count: 6), ItemGrant("sword")], to: p[0]).succeeded)
            let inv = world.get(Inventory.self, for: p[0])!
            let pelt = inv.allItems.first { $0.item.item == "pelt" }!, sword = inv.allItems.first { $0.item.item == "sword" }!
            #expect(node.depositToGuildBank(from: pelt.location, tab: 0, by: p[0]).succeeded)
            #expect(node.sendMail(from: p[0], to: ilsa, subject: "Sword", items: [TradeItem(sword.location)], money: 5, cod: 100).succeeded)
            let store = world.items.store as! PostgresGameStore
            let bankHolder = "\(SocialKind.guildBank)/\(node.guilds["owner-\(doug)"]!.id)"
            #expect(try store.db.query("SELECT holder FROM acro_item_instances WHERE id = \(Int64(pelt.item.id))").map { try $0.decode(String.self) } == [bankHolder])
        }
        // A restart: a new hub, new worlds, the same database.
        let (world, p) = server(try store())
        let node = world.social
        #expect(node.friends["owner-\(doug)"]?.map(\.note) == ["tailor"])
        let guild = try #require(node.guilds["owner-\(ilsa)"])
        #expect(guild.name == guildName && guild.members.count == 2)
        #expect(node.perform(.guildCreate, as: "owner-\(doug)", text: guildName.uppercased())?.failure == .alreadyInGuild)
        #expect(node.guildBank(of: "owner-\(doug)")?.items.map(\.count) == [6])
        let letter = try #require(node.mailbox(of: "owner-\(ilsa)").first)
        #expect(letter.cod == 100 && letter.money == 5 && letter.items.map(\.item) == ["sword"])
        #expect(node.takeMailItem(letter.id, index: 0, by: p[1]).succeeded)
        #expect(world.get(Inventory.self, for: p[1])?.count(of: "sword") == 1 && world.get(Inventory.self, for: p[1])?.money == 900)
        #expect(node.mailbox(of: "owner-\(doug)").first?.money == 100, "the COD payment went to Doug")
        // Clean up the unique names for the next run's sake (the guild can't be disbanded with a full bank: empty it).
        #expect(node.withdrawFromGuildBank(tab: 0, slot: 0, by: p[0]).succeeded)
        #expect(node.perform(.guildDisband, as: "owner-\(doug)")?.succeeded == true)
    }
}
