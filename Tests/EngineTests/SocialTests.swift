import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineNet

/// Social services on one world (ACRO_NEEDS 18): chat routing, ranges, faction scrambling, ignore,
/// rate limits and mutes; friends; groups from invite to ready check with the loot mode loot rolls
/// use; guild ranks and permissions with a bank conservation fuzz; mail with items, money, COD and
/// expiry; persistence round trips through the memory and save game stores.
/// EngineScene/Gameplay/Social.
@MainActor @Suite struct SocialTests {
    init() { GameplayComponents.register() }

    static let items: [ItemDefinition] = [
        ItemDefinition(id: "pelt", name: "Pelt", stackSize: 20, sellPrice: 3),
        ItemDefinition(id: "ore", name: "Ore", stackSize: 20),
        ItemDefinition(id: "sword", name: "Sword", quality: .uncommon, slot: .oneHand),
        ItemDefinition(id: "axe", name: "Axe", quality: .epic, slot: .twoHand),
        ItemDefinition(id: "ring", name: "Ring", quality: .rare, slot: .finger, bind: .pickup),
    ]

    @MainActor final class Harness {
        let world = World()
        let store: MemoryGameStore
        var now: Double = 1_000_000
        var players: [String: Entity] = [:]
        var hub: SocialHub!
        var node: SocialNode { world.social }

        init(store: MemoryGameStore = MemoryGameStore(), settings: SocialSettings = SocialSettings()) {
            self.store = store
            world.items.register(SocialTests.items)
            world.items.store = store
            world.quests.store = store
            world.characters.store = store
            world.targeting.factions = FactionTable([FactionDefinition(id: "alliance", reaction: .hostile),
                                                     FactionDefinition(id: "horde", reaction: .hostile)])
            world.social.settings = settings
            world.social.clock = { [unowned self] in now }
            hub = world.social.startLocalHub(id: "zone-a")
            hub.understands = NetGameplayServer.languageRule(world)
        }

        @discardableResult
        func spawn(_ name: String, at x: Float = 0, faction: String = "alliance", money: Int = 1000, login: Bool = true) -> Entity {
            let e = world.spawn(Transform(position: Vec3(x, 0, 0)), Name(name), Health(max: 100, team: faction),
                                Attributes(stats: [StatDefinition(name: "level", base: 10)]),
                                Inventory(owner: name.lowercased(), backpackSize: 12, bagSlotCount: 0, money: money))
            players[name] = e
            world.updateAttributes()
            if login { #expect(world.social.login(e).succeeded) }
            return e
        }

        func owner(_ name: String) -> String { name.lowercased() }
        func chat(_ name: String) -> [ChatMessage] { node.chatLog[owner(name)] ?? [] }
        func lastLine(_ name: String) -> ChatMessage? { chat(name).last }

        @discardableResult
        func say(_ name: String, _ channel: ChatChannel, _ text: String, to target: String = "") -> SocialResult {
            node.result(of: node.chat(channel, text, from: owner(name), to: target)) ?? .refused(.badRequest, "no answer")
        }

        @discardableResult
        func op(_ name: String, _ op: SocialOp, _ target: String = "", text: String = "", value: Int = 0, flag: Bool = false,
                rank: GuildRank? = nil) -> SocialResult {
            node.perform(op, as: owner(name), target: target, text: text, value: value, flag: flag, rank: rank) ?? .refused(.badRequest, "no answer")
        }

        func give(_ name: String, _ item: String, _ count: Int = 1) {
            #expect(world.grantItems([ItemGrant(item, count: count)], to: players[name]!).succeeded)
        }

        func inventory(_ name: String) -> Inventory { world.get(Inventory.self, for: players[name]!)! }
        func count(_ name: String, _ item: String) -> Int { inventory(name).count(of: item) }
    }

    // MARK: Chat

    @Test func sayYellAndEmoteCarryByRangeAndTheOtherFactionHearsGibberish() {
        let h = Harness()
        h.spawn("Doug", at: 0)
        h.spawn("Ilsa", at: 10)
        h.spawn("Far", at: 100)
        h.spawn("Distant", at: 400)
        h.spawn("Grok", at: 5, faction: "horde")

        #expect(h.say("Doug", .say, "Hello there, friend!").succeeded)
        #expect(h.lastLine("Doug")?.text == "Hello there, friend!", "the speaker hears itself")
        #expect(h.lastLine("Ilsa")?.text == "Hello there, friend!" && h.lastLine("Ilsa")?.sender == "Doug" && h.lastLine("Ilsa")?.channel == .say)
        #expect(h.chat("Far").isEmpty && h.chat("Distant").isEmpty, "a say carries 30 m")
        let heard = h.lastLine("Grok")
        #expect(heard?.scrambled == true && heard?.text != "Hello there, friend!", "the horde hears gibberish")
        #expect(heard?.text.split(separator: " ").map(\.count) == [5, 6, 7], "of the same shape (words, punctuation)")
        #expect(heard?.text.hasSuffix("!") == true && heard?.text.contains(",") == true)

        // Deterministic: the same words scramble the same way.
        h.now += 10
        h.say("Doug", .say, "Hello there, friend!")
        #expect(h.chat("Grok").suffix(2).map(\.text).allSatisfy { $0 == heard?.text })

        h.now += 10
        #expect(h.say("Doug", .yell, "To arms!").succeeded)
        #expect(h.lastLine("Far")?.text == "To arms!", "a yell carries 150 m")
        #expect(h.chat("Distant").isEmpty)
        #expect(h.lastLine("Grok")?.scrambled == true)

        h.now += 10
        h.say("Doug", .emote, "waves.")
        #expect(h.lastLine("Ilsa")?.plainText == "Doug waves.")
        #expect(h.lastLine("Grok")?.text == "makes some strange gestures.")

        // Zone chat reaches everyone in the zone, both factions, unscrambled.
        h.now += 10
        h.say("Distant", .zone, "lfg")
        #expect(["Doug", "Ilsa", "Far", "Grok"].allSatisfy { h.lastLine($0)?.text == "lfg" && h.lastLine($0)?.channelName == "zone-a" })

        // Whispers by name, any distance; not across factions.
        h.now += 10
        #expect(h.say("Doug", .whisper, "psst", to: "distant").succeeded)
        #expect(h.lastLine("Distant")?.channel == .whisper && h.lastLine("Distant")?.text == "psst")
        #expect(h.lastLine("Doug")?.echo == true && h.lastLine("Doug")?.plainText == "To Distant: psst")
        #expect(h.say("Doug", .whisper, "hi", to: "Grok").failure == .notAllowed)
        #expect(h.say("Doug", .whisper, "hi", to: "Nobody").failure == .notFound)
        #expect(h.say("Doug", .system, "fake").failure == .notAllowed)
    }

    @Test func ignoreIsAppliedOnTheServer() {
        let h = Harness()
        h.spawn("Doug", at: 0)
        h.spawn("Ilsa", at: 5)
        h.spawn("Troll", at: 6)
        #expect(h.op("Ilsa", .addIgnore, "troll").succeeded)
        #expect(h.node.ignores["ilsa"]?.map(\.name) == ["Troll"])
        h.say("Troll", .say, "spam spam")
        #expect(h.chat("Ilsa").isEmpty, "never sent to Ilsa")
        #expect(h.lastLine("Doug")?.text == "spam spam")
        #expect(h.say("Troll", .whisper, "hey", to: "Ilsa").failure == .ignored)
        #expect(h.op("Troll", .groupInvite, "Ilsa").failure == .ignored)
        #expect(h.op("Ilsa", .removeIgnore, "Troll").succeeded)
        h.now += 10
        h.say("Troll", .say, "hello")
        #expect(h.lastLine("Ilsa")?.text == "hello")
    }

    @Test func rateLimitsSpamFilterLengthAndMutes() {
        var settings = SocialSettings()
        settings.chatBurst = 4
        settings.chatPerSecond = 1
        settings.autoMuteAfter = 6
        let h = Harness(settings: settings)
        h.spawn("Doug")
        h.spawn("Gm")
        h.hub.isGameMaster = { $0 == "gm" }
        for i in 0..<4 { #expect(h.say("Doug", .say, "line \(i)").succeeded) }
        #expect(h.say("Doug", .say, "one more").failure == .rateLimited, "the burst is spent")
        h.now += 1
        #expect(h.say("Doug", .say, "refilled").succeeded)
        h.now += 1
        #expect(h.say("Doug", .say, "refilled").failure == .spam, "the same line again within 3 s")
        h.now += 5
        #expect(h.say("Doug", .say, String(repeating: "a", count: 256)).failure == .tooLong)
        #expect(h.say("Doug", .say, "   \n\t ").failure == .empty)
        #expect(h.say("Doug", .say, "two\nlines").succeeded)
        #expect(h.lastLine("Doug")?.text == "two lines", "control characters become spaces")
        // Keep hammering: the spam filter mutes.
        for _ in 0..<10 { h.say("Doug", .say, "flood") }
        #expect(h.node.mutedUntil["doug"] ?? 0 > h.now, "auto-muted")
        #expect(h.say("Doug", .party, "x").failure == .muted)
        h.now += 61
        #expect(h.say("Doug", .say, "back").succeeded)
        // A game master mutes and unmutes; others can't.
        #expect(h.op("Doug", .mute, "Gm", value: 60).failure == .noPermission)
        #expect(h.op("Gm", .mute, "Doug", text: "language", value: 120).succeeded)
        #expect(h.say("Doug", .say, "hmm").failure == .muted)
        #expect(h.lastLine("Doug")?.text.contains("language") == true)
        // Game masters skip the rate limit.
        for i in 0..<20 { #expect(h.say("Gm", .say, "announcement \(i)").succeeded) }
        h.node.mute("Doug", seconds: 0, unmute: true)
        #expect(h.say("Doug", .say, "free").succeeded, "unmuted by the server")
    }

    // MARK: Friends

    @Test func friendsSeeEachOtherComeAndGo() {
        let h = Harness()
        h.spawn("Doug")
        h.spawn("Ilsa")
        #expect(h.op("Doug", .addFriend, "ilsa", text: "tailor").succeeded)
        #expect(h.node.friends["doug"]?.first == FriendView(owner: "ilsa", name: "Ilsa", note: "tailor", online: true, level: 10, zone: "zone-a"))
        #expect(h.op("Doug", .addFriend, "Ilsa").failure == .badRequest)
        #expect(h.op("Doug", .addFriend, "Doug").failure == .badRequest)
        #expect(h.op("Doug", .addFriend, "Nobody").failure == .notFound)
        h.world.social.logout("ilsa")
        #expect(h.node.friends["doug"]?.first?.online == false)
        #expect(h.lastLine("Doug")?.text == "Ilsa has gone offline.")
        // Offline characters can be befriended by name (the stored directory).
        h.spawn("Brann")
        h.world.social.logout("brann")
        #expect(h.op("Doug", .addFriend, "brann").succeeded)
        h.world.social.login(h.players["Ilsa"]!)
        #expect(h.lastLine("Doug")?.text == "Ilsa has come online.")
        #expect(h.node.friends["doug"]?.map(\.online) == [true, false])
        #expect(h.op("Doug", .friendNote, "Ilsa", text: "best tailor").succeeded)
        #expect(h.op("Doug", .removeFriend, "Brann").succeeded)
        #expect(h.node.friends["doug"]?.map(\.note) == ["best tailor"])
    }

    // MARK: Groups

    @Test func groupFromInviteToReadyCheckWithLootModeAndRaidSubgroups() throws {
        let h = Harness()
        for (i, n) in ["Tank", "Mage", "Fury", "Priest", "Rogue", "Hunter"].enumerated() { h.spawn(n, at: Float(i)) }
        #expect(h.op("Tank", .groupInvite, "Mage").succeeded)
        #expect(h.node.groupInvites["mage"]?.from == "Tank")
        #expect(h.op("Mage", .groupAccept).succeeded)
        let group = try #require(h.node.groups["tank"])
        #expect(group.leader == "tank" && group.owners == ["tank", "mage"] && !group.raid)
        #expect(h.world.loot.groups[group.id]?.members == ["tank", "mage"], "loot sees the group")
        #expect(h.op("Mage", .groupInvite, "Fury").failure == .notLeader)
        for n in ["Fury", "Priest", "Rogue"] {
            #expect(h.op("Tank", .groupInvite, n).succeeded)
            #expect(h.op(n, .groupAccept).succeeded)
        }
        #expect(h.op("Tank", .groupInvite, "Hunter").failure == .groupFull, "a party holds 5")
        #expect(h.op("Hunter", .groupAccept).failure == .noInvite)
        #expect(h.op("Tank", .groupInvite, "Fury").failure == .alreadyInGroup)
        // Decline.
        #expect(h.op("Tank", .groupLootMode, text: "freeForAll").succeeded)

        // Party chat reaches the party only.
        h.say("Mage", .party, "pull?")
        #expect(["Tank", "Fury", "Priest", "Rogue"].allSatisfy { h.lastLine($0)?.text == "pull?" })
        #expect(h.chat("Hunter").isEmpty)

        // Loot mode and threshold: the leader's; loot rolls follow them.
        #expect(h.op("Mage", .groupLootMode, text: "needBeforeGreed").failure == .notLeader)
        #expect(h.op("Tank", .groupLootMode, text: "needBeforeGreed", value: ItemQuality.rare.rank + 1).succeeded)
        let loot = try #require(h.world.loot.groups[group.id])
        #expect(loot.mode == .needBeforeGreed && loot.threshold == .rare && loot.members.count == 5)
        h.world.loot.register(LootTable(entries: [.item("axe"), .item("pelt")]), as: "Loot/Boss.loot")
        h.world.addSystem("loot") { $0.updateLoot() }
        let boss = h.world.spawn(Transform(position: Vec3(0, 0, 2)), Name("Boss"), Health(max: 50, team: "mobs"), LootDropper(table: "Loot/Boss.loot"))
        h.world.applyDamage(60, to: boss, from: h.players["Rogue"]!)
        h.world.update(dt: 1.0 / 60)
        #expect(h.world.loot.rolls.values.map(\.item) == ["axe"], "the epic axe is rolled for, the pelt isn't")
        #expect(Set(h.world.loot.rolls.values.first?.eligible ?? []) == Set(["tank", "mage", "fury", "priest", "rogue"]))
        #expect(h.op("Tank", .groupLootMode, "Priest", text: "masterLooter").failure == nil)
        #expect(h.world.loot.groups[group.id]?.mode == .masterLooter && h.world.loot.groups[group.id]?.master == "priest")

        // Ready check: everyone answers.
        #expect(h.op("Mage", .groupReadyCheck).failure == .notLeader)
        #expect(h.op("Tank", .groupReadyCheck).succeeded)
        #expect(h.node.groups["rogue"]?.readyCheck?.answers == ["tank": true])
        for n in ["Mage", "Fury", "Priest"] { #expect(h.op(n, .groupReadyAnswer, flag: true).succeeded) }
        #expect(h.op("Rogue", .groupReadyAnswer, flag: true).succeeded)
        #expect(h.lastLine("Mage")?.text == "Everyone is ready.")
        #expect(h.node.groups["mage"]?.readyCheck?.finished == true, "the last update shows the result")
        // A ready check that times out lists who didn't answer.
        #expect(h.op("Tank", .groupReadyCheck).succeeded)
        #expect(h.op("Mage", .groupReadyAnswer, flag: false).succeeded)
        h.now += 31
        h.node.update()
        #expect(h.lastLine("Tank")?.text == "Not ready: Mage, Fury, Priest, Rogue.")

        // Promote, kick, leave.
        #expect(h.op("Tank", .groupPromote, "Priest").succeeded)
        #expect(h.node.groups["tank"]?.leader == "priest")
        #expect(h.op("Tank", .groupKick, "Rogue").failure == .notLeader)
        #expect(h.op("Priest", .groupKick, "Rogue").succeeded)
        #expect(h.node.groups["rogue"] == nil && h.world.loot.groups[group.id]?.members.contains("rogue") == false)
        #expect(h.lastLine("Rogue")?.text == "You have been removed from the group.")
        #expect(h.op("Fury", .groupLeave).succeeded)
        #expect(h.node.groups["priest"]?.owners == ["tank", "mage", "priest"])

        // A raid: subgroups of 5, 8 of them.
        #expect(h.op("Priest", .groupConvertToRaid).succeeded)
        for i in 0..<38 { h.spawn("Raider\(i)", at: Float(i)) }
        for i in 0..<37 {
            #expect(h.op("Priest", .groupInvite, "Raider\(i)").succeeded)
            #expect(h.op("Raider\(i)", .groupAccept).succeeded)
        }
        let raid = try #require(h.node.groups["priest"])
        #expect(raid.raid && raid.members.count == 40)
        #expect(Dictionary(grouping: raid.members, by: \.subgroup).mapValues(\.count) == Dictionary(uniqueKeysWithValues: (1...8).map { ($0, 5) }))
        #expect(h.op("Priest", .groupInvite, "Raider37").failure == .groupFull, "40 is the most")
        // Moving into a full subgroup swaps.
        let before = raid.member("raider0")!.subgroup
        #expect(h.op("Priest", .groupMove, "Raider0", value: 8).succeeded)
        let after = try #require(h.node.groups["priest"])
        #expect(after.member("raider0")?.subgroup == 8 && after.members.filter { $0.subgroup == before }.count == 5)
        #expect(h.op("Priest", .groupAssistant, "Raider1", flag: true).succeeded)
        #expect(h.op("Raider1", .groupMove, "Raider2", value: 3).succeeded, "assistants move members")
        h.say("Raider5", .raid, "go")
        #expect(h.lastLine("Tank")?.channel == .raid)
        #expect(h.world.loot.groups[raid.id]?.members.count == 40)
        // Leader logs out: the next online member leads; the group survives.
        h.world.social.logout("priest")
        #expect(h.node.groups["tank"]?.leader != "priest" && h.node.groups["tank"]?.member("priest")?.online == false)
    }

    @Test func groupFramesAndRelevance() {
        let h = Harness()
        let tank = h.spawn("Tank")
        let mage = h.spawn("Mage", at: 300)
        h.op("Tank", .groupInvite, "Mage")
        h.op("Mage", .groupAccept)
        h.world.applyDamage(30, to: mage)
        _ = tank
        h.now += 1
        h.node.update()
        let frames = h.node.groupView(for: "tank")?.statuses
        #expect(frames?.first { $0.owner == "mage" }?.health == 70 && frames?.first { $0.owner == "mage" }?.position[0] == 300)
        #expect(h.node.groupEntities(of: "tank") == [mage], "what interest management's relevantTo gets")
    }

    // MARK: Guilds

    @Test func guildRanksPermissionsRosterAndMotd() throws {
        let h = Harness()
        for n in ["Doug", "Ilsa", "Brann", "Tobin", "Sly"] { h.spawn(n) }
        #expect(h.op("Doug", .guildCreate, text: "x").failure == .badName)
        #expect(h.op("Doug", .guildCreate, text: "Knights of the Ember").succeeded)
        #expect(h.op("Ilsa", .guildCreate, text: "knights OF the ember").failure == .nameTaken, "names are unique, case-insensitive")
        let guild = try #require(h.node.guilds["doug"])
        #expect(guild.rank == 0 && guild.permissions == .all && guild.ranks.map(\.name) == GuildRank.defaults.map(\.name))
        for n in ["Ilsa", "Brann", "Tobin"] {
            #expect(h.op("Doug", .guildInvite, n).succeeded)
            #expect(h.op(n, .guildAccept).succeeded)
        }
        #expect(h.node.guilds["ilsa"]?.rank == 4, "joiners start at the lowest rank")
        #expect(h.op("Ilsa", .guildInvite, "Sly").failure == .noPermission, "initiates can't invite")
        #expect(h.op("Doug", .guildPromote, "Ilsa").succeeded && h.op("Doug", .guildPromote, "Ilsa").succeeded && h.op("Doug", .guildPromote, "Ilsa").succeeded)
        #expect(h.node.guilds["ilsa"]?.rank == 1 && h.node.guilds["ilsa"]?.permissions.contains(.invite) == true, "an officer")
        #expect(h.op("Doug", .guildPromote, "Ilsa").failure == .rankTooHigh, "one guild master")
        #expect(h.op("Ilsa", .guildPromote, "Brann").succeeded)
        #expect(h.node.guilds["brann"]?.rank == 3)
        #expect(h.op("Ilsa", .guildPromote, "Brann").succeeded && h.op("Ilsa", .guildPromote, "Brann").failure == .rankTooHigh,
                "officers promote to below their own rank")
        #expect(h.op("Brann", .guildKick, "Tobin").failure == .noPermission)
        #expect(h.op("Ilsa", .guildDemote, "Doug").failure == .rankTooHigh)
        #expect(h.op("Ilsa", .guildDemote, "Brann").succeeded)
        #expect(h.op("Ilsa", .guildMotd, text: "Raid at 8").succeeded)
        #expect(h.node.guilds["tobin"]?.motd == "Raid at 8")
        #expect(h.op("Ilsa", .guildOfficerNote, "Brann", text: "alt of Tobin").succeeded)
        #expect(h.node.guilds["doug"]?.members.first { $0.name == "Brann" }?.officerNote == "alt of Tobin")
        #expect(h.node.guilds["tobin"]?.members.first { $0.name == "Brann" }?.officerNote == "", "only officers see officer notes")
        #expect(h.op("Tobin", .guildNote, text: "fishing").succeeded, "everyone writes its own note")
        #expect(h.op("Tobin", .guildNote, "Brann", text: "x").failure == .noPermission)
        // Roster: online state, rank, level, zone.
        h.world.social.logout("brann")
        let roster = try #require(h.node.guilds["doug"]?.members)
        #expect(roster.map(\.name) == ["Doug", "Ilsa", "Brann", "Tobin"])
        #expect(roster.map(\.online) == [true, true, false, true] && roster.allSatisfy { $0.level == 10 && $0.zone == "zone-a" })
        // Guild and officer chat.
        h.say("Tobin", .guild, "hi guild")
        #expect(h.lastLine("Doug")?.text == "hi guild" && h.lastLine("Doug")?.channelName == "Knights of the Ember")
        #expect(h.chat("Sly").isEmpty)
        #expect(h.say("Tobin", .officer, "x").failure == .noPermission)
        h.say("Ilsa", .officer, "promote Brann?")
        #expect(h.lastLine("Doug")?.text == "promote Brann?" && h.lastLine("Tobin")?.text != "promote Brann?")
        // Ranks: the guild master edits them.
        var member = GuildRank.defaults[3]
        member.permissions.insert(.invite)
        #expect(h.op("Ilsa", .guildSetRank, value: 3, rank: member).failure == .noPermission)
        #expect(h.op("Doug", .guildSetRank, value: 3, rank: member).succeeded)
        #expect(h.op("Doug", .guildAddRank, text: "Alt").succeeded && h.node.guilds["doug"]?.ranks.count == 6)
        #expect(h.op("Doug", .guildRemoveRank).succeeded && h.node.guilds["doug"]?.ranks.count == 5)
        // Kick, leave, leader rules, disband.
        #expect(h.op("Ilsa", .guildKick, "Tobin").succeeded)
        #expect(h.node.guilds["tobin"] == nil)
        #expect(h.op("Doug", .guildLeave).failure == .noPermission)
        #expect(h.op("Doug", .guildSetLeader, "Ilsa").succeeded)
        #expect(h.node.guilds["ilsa"]?.rank == 0 && h.node.guilds["doug"]?.rank == 1)
        #expect(h.op("Doug", .guildLeave).succeeded)
        #expect(h.op("Ilsa", .guildDisband).succeeded)
        #expect(h.node.guilds["ilsa"] == nil)
        #expect(h.op("Sly", .guildCreate, text: "Knights of the Ember").succeeded, "the name is free again")
    }

    /// Deposits and withdrawals by members of every rank, with daily limits and store outages:
    /// no item or coin is ever made or lost.
    @Test func guildBankConservationFuzz() throws {
        let h = Harness()
        let names = ["Master", "Officer", "Veteran", "Member", "Initiate"]
        for n in names { h.spawn(n, money: 5000) }
        #expect(h.op("Master", .guildCreate, text: "Bankers").succeeded)
        for (rank, n) in names.enumerated().dropFirst() {
            h.op("Master", .guildInvite, n)
            h.op(n, .guildAccept)
            for _ in 0..<(4 - rank) { h.op("Master", .guildPromote, n) }
            #expect(h.node.guilds[h.owner(n)]?.rank == rank)
        }
        for n in names {
            h.give(n, "pelt", 40)
            h.give(n, "ore", 15)
            h.give(n, "sword")
        }
        h.give("Member", "ring")
        func totals() -> (items: [String: Int], money: Int) {
            var items: [String: Int] = [:]
            var money = 0
            for n in names {
                for (_, item) in h.inventory(n).allItems { items[item.item, default: 0] += item.count }
                money += h.inventory(n).money
            }
            let bank = h.node.guildBank(of: "master")!
            for item in bank.items { items[item.item, default: 0] += item.count }
            return (items, money + bank.money)
        }
        let start = totals()
        var random = LootRandom(seed: 18)
        var accepted = 0, refused = 0, limited = 0, outages = 0
        for step in 0..<3000 {
            let n = names[Int(random.next() % 5)]
            let e = h.players[n]!
            if random.next() % 40 == 0 {
                h.store.failNextCommits = 1
                outages += 1
            }
            if step % 700 == 699 { h.now += 86400 }  // a new day
            let result: SocialResult
            switch random.next() % 4 {
            case 0:
                let bag = h.inventory(n).allItems.filter { !$0.location.isEquipment }
                guard !bag.isEmpty else { continue }
                let pick = bag[Int(random.next() % UInt64(bag.count))]
                result = h.node.depositToGuildBank(from: pick.location, expect: random.next() % 10 == 0 ? 999 : pick.item.id, tab: Int(random.next() % 3),
                                                   slot: random.next() % 3 == 0 ? Int(random.next() % 30) : nil, by: e)
            case 1:
                let tab = Int(random.next() % 2)
                let slot = Int(random.next() % 28)
                let count = random.next() % 3 == 0 ? Int(random.next() % 5) + 1 : nil
                result = h.node.withdrawFromGuildBank(tab: tab, slot: slot, count: count, by: e)
            default:
                let amount = Int(random.next() % 400) - 200
                result = h.node.moveGuildMoney(amount, by: e)
            }
            if result.succeeded { accepted += 1 } else {
                refused += 1
                if result.failure == .limitReached { limited += 1 }
            }
            let now = totals()
            #expect(now.items == start.items && now.money == start.money, "step \(step): \(result)")
            if now.items != start.items || now.money != start.money { break }
        }
        let bank = try #require(h.node.guildBank(of: "master"))
        #expect(bank.items.allSatisfy { $0.boundTo.isEmpty }, "soulbound items stay out")
        let ids = bank.items.map(\.id) + names.flatMap { h.inventory($0).allItems.map(\.item.id) }
        #expect(Set(ids).count == ids.count, "instance ids stay unique")
        #expect(accepted > 300 && limited > 0 && outages > 30, "accepted \(accepted), refused \(refused), limited \(limited), outages \(outages)")
        // The initiate never withdrew; the member's limit is 3 a day from tab 0, none from tab 1.
        #expect(h.node.withdrawFromGuildBank(tab: 0, slot: 0, by: h.players["Initiate"]!).failure == .noPermission)
        #expect(h.store.social.records["\(SocialKind.guildBank)/\(bank.guild)"] != nil, "stored")
    }

    // MARK: Mail

    @Test func mailWithItemsMoneyCODAndExpiry() throws {
        let h = Harness()
        let doug = h.spawn("Doug", money: 1000)
        let ilsa = h.spawn("Ilsa", money: 50)
        h.give("Doug", "pelt", 10)
        h.give("Doug", "sword")
        h.give("Doug", "ring")
        let inv = h.inventory("Doug")
        let pelt = inv.allItems.first { $0.item.item == "pelt" }!
        let sword = inv.allItems.first { $0.item.item == "sword" }!
        let ring = inv.allItems.first { $0.item.item == "ring" }!
        #expect(h.node.sendMail(from: doug, to: "Ilsa", items: [TradeItem(ring.location)]).failure == .inventory, "soulbound items can't be mailed")
        #expect(h.node.sendMail(from: doug, to: "Nobody", body: "hi").failure == .notFound)
        #expect(h.node.sendMail(from: doug, to: "Ilsa", money: 2000).failure == .notEnoughMoney)
        #expect(h.inventory("Doug").money == 1000 && h.count("Doug", "pelt") == 10, "refusals change nothing")

        // Items and money, with postage (30 + 30 per item).
        let sent = h.node.sendMail(from: doug, to: "ilsa", subject: "Pelts", body: "As promised.", items: [TradeItem(pelt.location, expect: pelt.item.id)],
                                   money: 200)
        #expect(sent.succeeded, "\(sent)")
        #expect(h.inventory("Doug").money == 1000 - 200 - 60 && h.count("Doug", "pelt") == 0)
        var box = h.node.mailbox(of: "ilsa")
        #expect(box.count == 1 && box[0].items.map(\.id) == [pelt.item.id] && box[0].money == 200 && box[0].fromName == "Doug" && !box[0].read)
        let letter = box[0].id
        #expect(h.node.takeMailMoney(letter, by: doug).failure == .noMail, "only the recipient")
        #expect(h.node.takeMailItem(letter, index: 0, by: ilsa).succeeded)
        #expect(h.count("Ilsa", "pelt") == 10 && h.inventory("Ilsa").allItems.first { $0.item.item == "pelt" }?.item.id == pelt.item.id, "same instance")
        #expect(h.node.takeMailMoney(letter, by: ilsa).succeeded && h.inventory("Ilsa").money == 250)
        #expect(h.node.takeMailMoney(letter, by: ilsa).failure == .badRequest)
        #expect(h.node.deleteMail(letter, by: "ilsa").succeeded && h.node.mailbox(of: "ilsa").isEmpty)

        // Cash on delivery: Ilsa can't pay 300 with 250; with more money she pays and Doug gets a letter with it.
        #expect(h.node.sendMail(from: doug, to: "Ilsa", subject: "Sword", items: [TradeItem(sword.location)], cod: 300).succeeded)
        let cod = h.node.mailbox(of: "ilsa")[0]
        #expect(h.node.deleteMail(cod.id, by: "ilsa").failure == .badRequest, "a letter with items isn't deleted")
        #expect(h.node.takeMailItem(cod.id, index: 0, by: ilsa).failure == .notEnoughMoney)
        #expect(h.count("Ilsa", "sword") == 0 && h.node.mailbox(of: "ilsa")[0].items.count == 1)
        _ = h.world.grantMoney(100, to: ilsa)
        #expect(h.node.takeMailItem(cod.id, index: 0, by: ilsa).succeeded)
        #expect(h.count("Ilsa", "sword") == 1 && h.inventory("Ilsa").money == 50)
        let payment = try #require(h.node.mailbox(of: "doug").first)
        #expect(payment.kind == "codPayment" && payment.money == 300 && payment.fromName == "Ilsa")
        #expect(h.node.takeMailMoney(payment.id, by: doug).succeeded && h.inventory("Doug").money == 740 - 60 + 300)

        // Expiry: an unread letter goes back to its sender after 30 days; a returned one is deleted after 30 more.
        h.give("Doug", "ore", 5)
        let ore = h.inventory("Doug").allItems.first { $0.item.item == "ore" }!
        #expect(h.node.sendMail(from: doug, to: "Ilsa", items: [TradeItem(ore.location)]).succeeded)
        h.now += 31 * 86400
        h.hub.update()
        box = h.node.mailbox(of: "doug").filter { !$0.items.isEmpty }
        #expect(box.count == 1 && box[0].returned && box[0].items.first?.id == ore.item.id && h.node.mailbox(of: "ilsa").allSatisfy { $0.items.isEmpty })
        #expect(h.hub.stats.mailReturned == 1)
        #expect(h.node.returnMail(box[0].id, by: "doug").failure == .badRequest, "a returned letter can't be returned again")
        h.now += 31 * 86400
        h.hub.update()
        #expect(h.node.mailbox(of: "doug").isEmpty, "expired twice: deleted")
        #expect(h.hub.stats.mailDeleted >= 1 && h.hub.stats.mailItemsDestroyed == 1)

        // Return to sender by hand; a full mailbox refuses.
        #expect(h.node.sendMail(from: ilsa, to: "Doug", body: "thanks").succeeded)
        let thanks = h.node.mailbox(of: "doug")[0]
        #expect(h.node.readMail(thanks.id, by: "doug").succeeded && h.node.mailbox(of: "doug")[0].read)
        #expect(h.node.returnMail(thanks.id, by: "doug").succeeded && h.node.mailbox(of: "ilsa").first?.returned == true)
        h.node.settings.maxMailbox = 1
        #expect(h.node.sendMail(from: doug, to: "Ilsa", body: "again").failure == .mailboxFull)
    }

    @Test func mailWithSeparateStoresUndoesTheInventoryWhenTheLetterFails() {
        // Save game style: inventories in one store, social records in another.
        let world = World()
        world.items.register(Self.items)
        let inventories = MemoryInventoryStore()
        let social = MemorySocialStore()
        world.items.store = inventories
        world.social.store = social
        world.social.startLocalHub()
        let a = world.spawn(Transform(), Name("A"), Inventory(owner: "a", backpackSize: 8, bagSlotCount: 0, money: 500))
        let b = world.spawn(Transform(), Name("B"), Inventory(owner: "b", backpackSize: 8, bagSlotCount: 0))
        world.social.login(a)
        world.social.login(b)
        world.grantItems([ItemGrant("pelt", count: 4)], to: a)
        let loc = world.get(Inventory.self, for: a)!.allItems[0].location
        social.failNextCommits = 1
        #expect(world.social.sendMail(from: a, to: "B", items: [TradeItem(loc)], money: 10).failure == .storeFailed)
        #expect(world.get(Inventory.self, for: a)!.count(of: "pelt") == 4 && world.get(Inventory.self, for: a)!.money == 500, "put back")
        #expect(try! inventories.load(owner: "a")?.count(of: "pelt") == 4)
        #expect(world.social.sendMail(from: a, to: "B", items: [TradeItem(loc)], money: 10).succeeded)
        let letter = world.social.mailbox(of: "b")[0]
        // The inventory store fails after the letter gave up its item: the letter is put back.
        world.grantItems([ItemGrant("ore", count: 20)], to: b)
        for _ in 0..<7 { world.grantItems([ItemGrant("sword")], to: b) }
        #expect(world.social.takeMailItem(letter.id, index: 0, by: b).failure == .inventory, "bags full")
        #expect(world.social.mailbox(of: "b")[0].items.count == 1, "the letter keeps it")
    }

    // MARK: Channels

    @Test func customChannelsWithPasswordsAndModerators() {
        let h = Harness()
        for n in ["Doug", "Ilsa", "Brann", "Troll"] { h.spawn(n) }
        #expect(h.op("Doug", .channelJoin, "Say").failure == .notAllowed)
        #expect(h.op("Doug", .channelJoin, "x").failure == .badName)
        #expect(h.op("Doug", .channelJoin, "Crafters", text: "anvil").succeeded)
        #expect(h.op("Ilsa", .channelJoin, "crafters", text: "wrong").failure == .wrongPassword)
        #expect(h.op("Ilsa", .channelJoin, "crafters", text: "anvil").succeeded)
        #expect(h.op("Troll", .channelJoin, "Crafters", text: "anvil").succeeded)
        #expect(h.node.channels["ilsa"]?.first?.online == ["Doug", "Ilsa", "Troll"] && h.node.channels["ilsa"]?.first?.hasPassword == true)
        h.say("Ilsa", .custom, "selling ore", to: "crafters")
        #expect(h.lastLine("Doug")?.channelName == "Crafters" && h.lastLine("Troll")?.text == "selling ore")
        #expect(h.chat("Brann").isEmpty)
        #expect(h.say("Brann", .custom, "hi", to: "Crafters").failure == .notInChannel)
        #expect(h.op("Ilsa", .channelBan, "Crafters", text: "Troll").failure == .noPermission)
        #expect(h.op("Doug", .channelModerator, "Crafters", text: "Ilsa").succeeded)
        #expect(h.op("Ilsa", .channelBan, "Crafters", text: "Troll").succeeded)
        #expect(h.node.channels["troll"]?.isEmpty == true)
        #expect(h.op("Troll", .channelJoin, "Crafters", text: "anvil").failure == .banned)
        #expect(h.op("Doug", .channelPassword, "Crafters").succeeded)
        #expect(h.op("Brann", .channelJoin, "Crafters").succeeded, "no password now")
        // Owner leaves: a moderator owns it.
        #expect(h.op("Doug", .channelLeave, "Crafters").succeeded)
        #expect(h.node.channels["brann"]?.first?.owner == "Ilsa")
        // Rejoined at the next login.
        h.world.social.logout("brann")
        h.world.social.login(h.players["Brann"]!)
        #expect(h.node.channels["brann"]?.map(\.name) == ["Crafters"])
    }

    // MARK: Persistence

    @Test func socialStateSurvivesAHubRestartOnTheSameStore() throws {
        let store = MemoryGameStore()
        do {
            let h = Harness(store: store)
            for n in ["Doug", "Ilsa", "Brann"] { h.spawn(n) }
            h.op("Doug", .addFriend, "Ilsa", text: "tailor")
            h.op("Doug", .addIgnore, "Brann")
            h.op("Doug", .guildCreate, text: "Ember")
            h.op("Doug", .guildInvite, "Ilsa")
            h.op("Ilsa", .guildAccept)
            h.op("Doug", .guildMotd, text: "Hello")
            h.op("Doug", .channelJoin, "Traders", text: "pw")
            h.give("Doug", "ore", 3)
            #expect(h.node.depositToGuildBank(from: h.inventory("Doug").allItems[0].location, tab: 0, by: h.players["Doug"]!).succeeded)
            #expect(h.node.moveGuildMoney(100, by: h.players["Doug"]!).succeeded)
            #expect(h.node.sendMail(from: h.players["Doug"]!, to: "Brann", body: "hi", money: 7).succeeded)
            #expect(h.op("Ilsa", .mute, "Brann", value: 999).failure == .noPermission)
            h.node.mute("Brann", seconds: 3600, reason: "test")
        }
        // A new world and hub on the same store (a restart).
        let h = Harness(store: store)
        for n in ["Doug", "Ilsa", "Brann"] { h.spawn(n) }
        #expect(h.node.friends["doug"]?.map(\.note) == ["tailor"] && h.node.ignores["doug"]?.map(\.name) == ["Brann"])
        let guild = try #require(h.node.guilds["ilsa"])
        #expect(guild.name == "Ember" && guild.motd == "Hello" && guild.members.count == 2)
        #expect(h.lastLine("Ilsa")?.text == "Guild Message of the Day: Hello")
        #expect(h.node.guildBank(of: "doug")?.items.map(\.count) == [3] && h.node.guildBank(of: "doug")?.money == 100)
        #expect(h.node.mailbox(of: "brann").first?.money == 7)
        #expect(h.node.channels["doug"]?.map(\.name) == ["Traders"])
        #expect(h.say("Brann", .say, "hi").failure == .muted)
        #expect(h.op("Ilsa", .guildCreate, text: "ember").failure == .alreadyInGuild)
        #expect(h.op("Brann", .guildCreate, text: "EMBER").failure == .nameTaken, "the stored name is still taken")
    }

    @Test func saveGameSocialStoreRoundTrips() throws {
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent("social-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: folder) }
        let saves = SaveGames(app: "SocialTests", directory: folder)
        let store = try SaveGameSocialStore(saves: saves, slot: "test.social")
        try store.commitSocial([SocialRecordCommit(kind: SocialKind.guild, key: "g1", index: "ember", expectedRevision: 0,
                                                   value: Guild(id: "g1", name: "Ember", leader: "doug"))])
        #expect(throws: GameStoreError.self) {
            try store.commitSocial([SocialRecordCommit(kind: SocialKind.guild, key: "g2", index: "ember", expectedRevision: 0,
                                                       value: Guild(id: "g2", name: "Ember", leader: "x"))])
        }
        #expect(throws: GameStoreError.self) {
            try store.commitSocial([SocialRecordCommit(kind: SocialKind.guild, key: "g1", index: "ember", expectedRevision: 0,
                                                       value: Guild(id: "g1", name: "Ember", leader: "x"))])
        }
        let reopened = try SaveGameSocialStore(saves: saves, slot: "test.social")
        let record = try #require(try reopened.loadSocial(kind: SocialKind.guild, key: "g1"))
        let decoded = try record.decode(Guild.self)
        #expect(record.revision == 1 && decoded.leader == "doug")
        #expect(try reopened.findSocial(kind: SocialKind.guild, index: "ember").count == 1)
    }
}
