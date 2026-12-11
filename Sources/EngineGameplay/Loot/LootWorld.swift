#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Corpse loot and group loot (ACRO_NEEDS 11). A mob with a `LootDropper` is tagged by the first
// player (or a player's pet) that hits it; when it dies, the "loot" system rolls its `.loot`
// table into its `Loot`: shared items and money for the tagger's group, and per-player items
// (quest drops) only each player sees. The group's `LootMode` decides who may take what and
// which items are rolled for (need / greed / pass) or wait for the master looter. Rolls time
// out (a missing choice passes). Everything runs through the item World API, so money and items
// move in atomic, stored edits. `NetLootServer` (EngineNet) sends the roll events to the group.

/// Makes a mob drop loot from a `.loot` table when it dies.
public struct LootDropper: Component, Equatable, Sendable {
    public static let componentName = "LootDropper"
    public static var fieldHints: [String: FieldHints] {
        ["table": FieldHints(tooltip: "The .loot table its corpse rolls on death"),
         "tagger": FieldHints(readOnly: true, tooltip: "The owner (Inventory.owner) who tagged it first: they or their group may loot it"),
         "rolled": FieldHints(readOnly: true, tooltip: "Its loot has been rolled (once per death)")]
    }

    public var table: String
    public var tagger: String
    public var rolled: Bool

    public init(table: String = "", tagger: String = "", rolled: Bool = false) {
        self.table = table
        self.tagger = tagger
        self.rolled = rolled
    }

    private enum CodingKeys: String, CodingKey { case table, tagger, rolled }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(table: try c.value(.table, ""), tagger: try c.value(.tagger, ""), rolled: try c.value(.rolled, false))
    }
}

/// How a group shares loot.
public enum LootMode: String, Codable, CaseIterable, Sendable {
    /// Anyone in the group takes anything.
    case freeForAll
    /// Each corpse's items go to the next member in turn; items at or above the threshold are rolled for.
    case roundRobin
    /// Items at or above the threshold wait for the master looter to give them out; the rest are free for all.
    case masterLooter
    /// Items at or above the threshold are rolled for (need beats greed); the rest are free for all.
    case needBeforeGreed
}

/// A choice in a loot roll.
public enum LootChoice: String, Codable, CaseIterable, Sendable {
    case need, greed, pass
}

/// A group as loot sees it: members (inventory owners), mode and quality threshold. Groups and
/// raids proper (invites, leader, ready checks) are ACRO_NEEDS 18, which will own this; until
/// then a game or test sets them with `World.setLootGroup`.
public struct LootGroup: Codable, Equatable, Sendable {
    public var id: String
    public var members: [String]
    public var mode: LootMode
    /// The lowest quality that is rolled for (or held for the master looter).
    public var threshold: ItemQuality
    /// The master looter (empty: the first member).
    public var masterLooter: String
    /// Whose turn it is in round robin (an index into `members`).
    public var nextRoundRobin: Int

    public init(id: String, members: [String], mode: LootMode = .needBeforeGreed, threshold: ItemQuality = .uncommon, masterLooter: String = "",
                nextRoundRobin: Int = 0) {
        self.id = id
        self.members = members
        self.mode = mode
        self.threshold = threshold
        self.masterLooter = masterLooter
        self.nextRoundRobin = nextRoundRobin
    }

    public var master: String { masterLooter.isEmpty ? members.first ?? "" : masterLooter }
}

/// A roll in progress.
public struct LootRollState: Equatable, Sendable {
    public var id: UInt32
    public var corpse: Entity
    public var instance: UInt64
    public var item: String
    public var count: Int
    public var quality: ItemQuality
    /// Who may roll (owners), in group order.
    public var eligible: [String]
    public var choices: [String: LootChoice]
    public var started: Double
    public var expires: Double
}

/// One thing that happened in group loot (`World.loot.events`; `NetLootServer` sends them on).
public struct LootEvent: Equatable, Sendable {
    public enum Kind: String, Codable, Sendable {
        /// A corpse's loot was rolled from its table.
        case filled
        /// A need / greed / pass roll began (`members` may choose until `timeout`).
        case rollStarted
        /// `player` chose `choice` (`timedOut`: they didn't choose in time and passed).
        case choice
        /// `player` rolled `value` (1-100) for `choice`.
        case rolled
        /// `player` won the item (`value`, `choice`).
        case won
        /// Everyone passed: the item is free for the looters.
        case allPassed
        /// The master looter gave the item to `player`.
        case assigned
        /// `player` got `value` money from the corpse.
        case money
    }
    public var sequence: Int
    public var kind: Kind
    public var roll: UInt32
    public var corpse: Entity
    public var item: String
    public var count: Int
    public var instance: UInt64
    public var quality: ItemQuality
    public var player: String
    public var choice: LootChoice?
    public var value: Int
    /// Who should hear of it (owners): the group.
    public var members: [String]
    /// Seconds the roll lasts (rollStarted).
    public var timeout: Double
    public var timedOut: Bool
}

/// Counters (`World.loot.stats`).
public struct LootStats: Equatable, Sendable {
    public var corpsesFilled = 0
    public var itemsDropped = 0
    public var personalItemsDropped = 0
    public var rollsStarted = 0
    public var rollsWon = 0
    public var rollsPassed = 0
    public var rollsTimedOut = 0
    public var assigned = 0
    public var moneyDropped = 0
    public var moneyLooted = 0
}

/// The world's loot tables, groups, rolls and hooks (`World.loot`).
@MainActor
public final class LootState {
    /// Reads a `.loot` table by path (EngineAssets sets it: `World.useLootTables(from:)`).
    public var tableLoader: ((String) -> LootTable?)?
    var registered: [String: LootTable] = [:]
    /// Whether `entity` has a quest (loot entries with `quest`). Item 12 (quests) sets it; until
    /// then nobody has a quest unless a game sets it.
    public var hasQuest: ((World, Entity, String) -> Bool)?
    /// Whether `entity` has a game flag (loot entries with `flag`).
    public var hasFlag: ((World, Entity, String) -> Bool)?
    public internal(set) var groups: [String: LootGroup] = [:]
    /// Seconds a need / greed roll waits for choices; then the missing ones pass.
    public var rollTimeout: Double = 60
    /// Whether this world rolls loot (a server or single player; a client mirror sets it false).
    public var isAuthority = true
    public var random = LootRandom(seed: 0x10_07_7A_B1E5)
    public internal(set) var time: Double = 0
    public internal(set) var rolls: [UInt32: LootRollState] = [:]
    var nextRoll: UInt32 = 1
    public private(set) var events: [LootEvent] = []
    public var eventCapacity = 1024
    var nextSequence = 1
    var lastHit = 0
    var mobHookInstalled = false
    public internal(set) var stats = LootStats()

    public init() {}

    /// Makes `table` known at `path` without a file (code, tests); it wins over files.
    public func register(_ table: LootTable, as path: String) { registered[path] = table }
    public func unregisterAll() { registered.removeAll() }

    /// The table at `path` (registered, else the loader's).
    public func table(_ path: String) -> LootTable? { registered[path] ?? tableLoader?(path) }

    /// Events after `sequence`.
    public func events(after sequence: Int) -> ArraySlice<LootEvent> {
        guard let i = events.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return events[i...]
    }

    public var lastSequence: Int { nextSequence - 1 }

    @discardableResult
    func record(_ kind: LootEvent.Kind, roll: UInt32 = 0, corpse: Entity, item: String = "", count: Int = 0, instance: UInt64 = 0,
                quality: ItemQuality = .common, player: String = "", choice: LootChoice? = nil, value: Int = 0, members: [String] = [],
                timeout: Double = 0, timedOut: Bool = false) -> LootEvent {
        let event = LootEvent(sequence: nextSequence, kind: kind, roll: roll, corpse: corpse, item: item, count: count, instance: instance, quality: quality,
                              player: player, choice: choice, value: value, members: members, timeout: timeout, timedOut: timedOut)
        nextSequence += 1
        events.append(event)
        if events.count > eventCapacity { events.removeFirst(events.count - eventCapacity) }
        return event
    }
}

@MainActor
enum LootAttachment {
    private struct Entry {
        weak var world: World?
        let state: LootState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> LootState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = LootState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's loot tables, groups, rolls and events.
    public var loot: LootState { LootAttachment.state(for: self) }

    // MARK: Groups

    /// Adds or replaces a loot group (by id). A member is in one group: it leaves any other.
    public func setLootGroup(_ group: LootGroup) {
        for (id, var other) in loot.groups where id != group.id {
            other.members.removeAll { group.members.contains($0) }
            loot.groups[id] = other.members.isEmpty ? nil : other
        }
        loot.groups[group.id] = group
    }

    public func removeLootGroup(_ id: String) { loot.groups[id] = nil }

    /// The group `owner` is in.
    public func lootGroup(of owner: String) -> LootGroup? {
        guard !owner.isEmpty else { return nil }
        return loot.groups.values.first { $0.members.contains(owner) }
    }

    /// The entity whose `Inventory.owner` is `owner` (a player's character).
    public func entity(ofOwner owner: String) -> Entity? {
        guard !owner.isEmpty else { return nil }
        var found: Entity?
        query(Inventory.self) { entity, inventory in
            if found == nil, inventory.owner == owner { found = entity }
        }
        return found
    }

    /// What loot conditions see of `entity`: its `level` stat, class, stats, quests and flags.
    public func lootLooter(for entity: Entity) -> LootLooter {
        let values = get(Attributes.self, for: entity)?.values ?? [:]
        let state = loot
        return LootLooter(level: values["level"], characterClass: get(Inventory.self, for: entity)?.characterClass ?? "", stats: values,
                          hasQuest: { [unowned self] in state.hasQuest?(self, entity, $0) ?? false },
                          hasFlag: { [unowned self] in state.hasFlag?(self, entity, $0) ?? false })
    }

    // MARK: Rolling tables

    /// Rolls the `.loot` table at `path` once for `looter` (nil: conditions all pass). Use it for
    /// quest rewards and chests; corpses roll on their own.
    public func rollLootTable(_ path: String, for looter: Entity? = nil, pass: LootPass = .all) -> LootDrop? {
        guard let table = loot.table(path) else { return nil }
        return rollLootTable(table, for: looter, pass: pass)
    }

    public func rollLootTable(_ table: LootTable, for looter: Entity? = nil, pass: LootPass = .all) -> LootDrop {
        let state = loot
        return table.roll(for: looter.map { lootLooter(for: $0) } ?? .anyone, pass: pass, random: &state.random, resolve: { state.table($0) })
    }

    /// Marks `mob` as tagged by `player` (or the player owning that pet) if nobody tagged it yet.
    /// The "loot" system does it from hits; call it for other first contacts (a taunt, a debuff).
    public func tagForLoot(_ mob: Entity, by player: Entity) {
        guard var dropper = get(LootDropper.self, for: mob), dropper.tagger.isEmpty, !dropper.rolled else { return }
        let source = petOwner(player) ?? damageable(player) ?? player
        guard let owner = get(Inventory.self, for: source)?.owner, !owner.isEmpty else { return }
        dropper.tagger = owner
        add(dropper, to: mob)
    }

    /// Who may loot `corpse` when `tagger` tagged it: the tagger's group, or the tagger alone.
    public func lootEligible(tagger: String) -> [String] {
        guard !tagger.isEmpty else { return [] }
        return lootGroup(of: tagger)?.members ?? [tagger]
    }

    // MARK: The "loot" system

    /// Tags mobs, fills the loot of `LootDropper`s that died, and ends rolls that timed out.
    /// `World.addGameplay` runs it every frame (with `updateVendors`).
    ///
    /// Mobs run by the "mobs" system (`MobBehavior`, ACRO_NEEDS 13) take their tagger from its
    /// tapper (the first unit on their threat table, cleared when they evade and reset) and roll
    /// their loot from its `mobs.onDeath` hook, which this installs. Any other unit with
    /// `LootDropper` and `Health` is tagged by the first player (or pet) that hits it and rolls
    /// when its `Health` dies.
    public func updateLoot(dt: Float? = nil) {
        let state = loot
        state.time += Double(Swift.max(dt ?? time.delta, 0))
        guard state.isAuthority else { return }
        installMobLootHook()
        let hits = Array(combat.events(after: state.lastHit))
        state.lastHit = combat.lastSequence
        for hit in hits {
            guard let attacker = hit.attacker, isAlive(attacker), let victim = damageable(hit.victim), has(LootDropper.self, for: victim),
                  mobs.units[victim] == nil else { continue }
            tagForLoot(victim, by: attacker)
        }
        var dead: [Entity] = []
        var tracked: [(Entity, String)] = []
        query(LootDropper.self) { [unowned self] entity, dropper in
            guard !dropper.rolled else { return }
            if let unit = mobs.units[entity] {
                if get(Health.self, for: entity)?.dead != true { tracked.append((entity, lootOwner(of: unit.tapper) ?? "")) }
            } else if get(Health.self, for: entity)?.dead == true {
                dead.append(entity)
            }
        }
        for (mob, owner) in tracked where get(LootDropper.self, for: mob)?.tagger != owner {
            modify(LootDropper.self, for: mob) { $0.tagger = owner }
        }
        for corpse in dead { fillCorpseLoot(corpse) }
        for roll in state.rolls.values.sorted(by: { $0.id < $1.id }) where state.time >= roll.expires || !isAlive(roll.corpse) {
            resolveLootRoll(roll.id, timedOut: true)
        }
    }

    /// The inventory owner behind `unit` (a player, or the player owning a pet), or nil.
    func lootOwner(of unit: Entity?) -> String? {
        guard let unit, isAlive(unit) else { return nil }
        let source = petOwner(unit) ?? damageable(unit) ?? unit
        guard let owner = get(Inventory.self, for: source)?.owner, !owner.isEmpty else { return nil }
        return owner
    }

    /// Makes `mobs.onDeath` (the "mobs" system's death hook) roll the dead mob's loot with its
    /// tapper, keeping any hook a game set before. Once per world; `updateLoot` calls it.
    public func installMobLootHook() {
        let state = loot
        guard !state.mobHookInstalled else { return }
        state.mobHookInstalled = true
        let previous = mobs.onDeath
        mobs.onDeath = { world, mob, tapper in
            previous?(world, mob, tapper)
            world.fillCorpseLoot(mob, tapper: tapper)
        }
    }

    /// Rolls `corpse`'s `LootDropper` table into its `Loot` now (the "loot" system does it at
    /// death): shared items and money for the tagger's group, per-player items for each member
    /// whose conditions (quests) pass, then the group mode's rights, rolls and locks. `tapper`
    /// (the mobs system's) decides the tagger when it is a player or a player's pet.
    public func fillCorpseLoot(_ corpse: Entity, tapper: Entity? = nil) {
        guard var dropper = get(LootDropper.self, for: corpse), !dropper.rolled else { return }
        if let owner = lootOwner(of: tapper) { dropper.tagger = owner }
        dropper.rolled = true
        add(dropper, to: corpse)
        let state = loot
        guard let table = state.table(dropper.table) else { return }
        let tagger = dropper.tagger
        let taggerEntity = entity(ofOwner: tagger)
        let group = lootGroup(of: tagger)
        let eligible = lootEligible(tagger: tagger)
        let resolve: (String) -> LootTable? = { state.table($0) }
        let shared = table.roll(for: taggerEntity.map { lootLooter(for: $0) } ?? .anyone, pass: .shared, random: &state.random, resolve: resolve)
        var loot = get(Loot.self, for: corpse) ?? Loot()
        func instances(_ grants: [ItemGrant], for entity: Entity?) -> [ItemInstance] {
            grants.map { grant in
                let durability = itemDefinition(grant.item, for: entity)?.durability ?? 0
                return ItemInstance(id: items.newInstanceID() ?? 0, item: grant.item, count: grant.count, durability: durability, properties: grant.properties)
            }
        }
        let newShared = instances(shared.items, for: taggerEntity)
        loot.items += newShared
        loot.money += shared.money
        state.stats.itemsDropped += newShared.count
        state.stats.moneyDropped += shared.money
        for owner in eligible {
            guard let member = entity(ofOwner: owner) else { continue }
            let own = table.roll(for: lootLooter(for: member), pass: .personal, random: &state.random, resolve: resolve)
            guard !own.items.isEmpty else { continue }
            loot.personal[owner, default: []] += instances(own.items, for: member)
            state.stats.personalItemsDropped += own.items.count
        }
        loot.looter = ""
        loot.looters = eligible
        state.stats.corpsesFilled += 1
        state.record(.filled, corpse: corpse, count: newShared.count, value: shared.money, members: eligible)
        guard var group else {
            add(loot, to: corpse)
            return
        }
        func quality(_ item: ItemInstance) -> ItemQuality { itemDefinition(item.item, for: taggerEntity)?.quality ?? .common }
        var rolled: [ItemInstance] = []
        switch group.mode {
        case .freeForAll:
            break
        case .roundRobin:
            if !group.members.isEmpty {
                let next = group.members[group.nextRoundRobin % group.members.count]
                group.nextRoundRobin = (group.nextRoundRobin + 1) % group.members.count
                loot.looters = [next]
                setLootGroup(group)
            }
            rolled = newShared.filter { quality($0) >= group.threshold }
        case .masterLooter:
            loot.locked += newShared.filter { quality($0) >= group.threshold }.map(\.id)
        case .needBeforeGreed:
            rolled = newShared.filter { quality($0) >= group.threshold }
        }
        loot.locked += rolled.map(\.id)
        add(loot, to: corpse)
        let present = group.members.filter { entity(ofOwner: $0) != nil }
        for item in rolled {
            let id = state.nextRoll
            state.nextRoll &+= 1
            let roll = LootRollState(id: id, corpse: corpse, instance: item.id, item: item.item, count: item.count, quality: quality(item),
                                     eligible: present, choices: [:], started: state.time, expires: state.time + state.rollTimeout)
            state.rolls[id] = roll
            state.stats.rollsStarted += 1
            state.record(.rollStarted, roll: id, corpse: corpse, item: item.item, count: item.count, instance: item.id, quality: roll.quality,
                         members: present, timeout: state.rollTimeout)
            if present.isEmpty { resolveLootRoll(id, timedOut: true) }
        }
    }

    // MARK: Rolls

    /// `player`'s choice in roll `roll`. Need is refused when the item's classes don't include
    /// the player's; a second choice is refused. The roll ends once everyone chose.
    @discardableResult
    public func chooseLoot(roll id: UInt32, _ choice: LootChoice, by player: Entity) -> ItemResult {
        let state = loot
        let owner = get(Inventory.self, for: player)?.owner ?? ""
        guard var roll = state.rolls[id], roll.eligible.contains(owner) else {
            return ItemResult(failure: .noRoll, message: "no roll \(id) for you")
        }
        guard roll.choices[owner] == nil else { return ItemResult(failure: .cannotRoll, message: "you already chose") }
        if choice == .need, let d = itemDefinition(roll.item, for: player), !d.classes.isEmpty {
            let mine = get(Inventory.self, for: player)?.characterClass.lowercased() ?? ""
            if !d.classes.contains(where: { $0.lowercased() == mine }) {
                return ItemResult(failure: .cannotRoll, message: "you can't need \(d.displayName) (\(d.classes.joined(separator: ", ")) only)")
            }
        }
        roll.choices[owner] = choice
        state.rolls[id] = roll
        state.record(.choice, roll: id, corpse: roll.corpse, item: roll.item, count: roll.count, instance: roll.instance, quality: roll.quality,
                     player: owner, choice: choice, members: roll.eligible)
        if roll.eligible.allSatisfy({ roll.choices[$0] != nil }) { resolveLootRoll(id, timedOut: false) }
        return ItemResult(instance: roll.instance, item: roll.item)
    }

    /// Ends roll `id`: missing choices pass, need beats greed, the highest 1-100 roll wins (ties
    /// roll again). The winner gets the item in their bags, or as their personal loot on the
    /// corpse when the bags are full. If everyone passed the item is unlocked for the looters.
    public func resolveLootRoll(_ id: UInt32, timedOut: Bool) {
        let state = loot
        guard var roll = state.rolls.removeValue(forKey: id) else { return }
        func event(_ kind: LootEvent.Kind, player: String = "", choice: LootChoice? = nil, value: Int = 0, timedOut: Bool = false) {
            state.record(kind, roll: id, corpse: roll.corpse, item: roll.item, count: roll.count, instance: roll.instance, quality: roll.quality,
                         player: player, choice: choice, value: value, members: roll.eligible, timedOut: timedOut)
        }
        for owner in roll.eligible where roll.choices[owner] == nil {
            roll.choices[owner] = .pass
            event(.choice, player: owner, choice: .pass, timedOut: true)
        }
        if timedOut { state.stats.rollsTimedOut += 1 }
        guard isAlive(roll.corpse), var corpseLoot = get(Loot.self, for: roll.corpse),
              let index = corpseLoot.items.firstIndex(where: { $0.id == roll.instance }) else { return }
        let needers = roll.eligible.filter { roll.choices[$0] == .need }
        let greeders = roll.eligible.filter { roll.choices[$0] == .greed }
        let (contenders, kind): ([String], LootChoice) = needers.isEmpty ? (greeders, .greed) : (needers, .need)
        guard !contenders.isEmpty else {
            corpseLoot.locked.removeAll { $0 == roll.instance }
            add(corpseLoot, to: roll.corpse)
            state.stats.rollsPassed += 1
            event(.allPassed)
            return
        }
        var standing = contenders
        var best = 0
        while true {
            var values: [(String, Int)] = []
            for owner in standing {
                let value = 1 + Int(state.random.next() % 100)
                values.append((owner, value))
                event(.rolled, player: owner, choice: kind, value: value)
            }
            best = values.map(\.1).max() ?? 0
            standing = values.filter { $0.1 == best }.map(\.0)
            if standing.count == 1 { break }
        }
        let winner = standing[0]
        let item = corpseLoot.items.remove(at: index)
        corpseLoot.locked.removeAll { $0 == item.id }
        add(corpseLoot, to: roll.corpse)
        giveLoot(item, to: winner, from: roll.corpse)
        state.stats.rollsWon += 1
        event(.won, player: winner, choice: kind, value: best)
    }

    /// Puts a won or assigned item in `owner`'s bags, or (no room, not in the world) in their
    /// personal loot on `corpse` to take later.
    func giveLoot(_ item: ItemInstance, to owner: String, from corpse: Entity) {
        if let entity = entity(ofOwner: owner) {
            let result = run(entity, "loot", item: item.item, count: item.count) { edit in
                ItemResult(placed: try edit.add(item), instance: item.id, item: item.item)
            }
            if result.succeeded {
                items.stats.looted += item.count
                return
            }
        }
        guard isAlive(corpse) else { return }
        var corpseLoot = get(Loot.self, for: corpse) ?? Loot()
        corpseLoot.personal[owner, default: []].append(item)
        add(corpseLoot, to: corpse)
    }

    /// The master looter gives item `index` of `corpse`'s shared loot to `owner` (a member of
    /// the group that may loot it). Only in master looter mode, only by the master.
    @discardableResult
    public func assignLoot(from corpse: Entity, index: Int, to owner: String, expect: UInt64? = nil, by master: Entity) -> ItemResult {
        let me = get(Inventory.self, for: master)?.owner ?? ""
        if let problem = lootProblem(corpse, for: master) { return refuse(master, "assign", problem) }
        guard let group = lootGroup(of: me), group.mode == .masterLooter, group.master == me else {
            return refuse(master, "assign", ItemError(.cannotRoll, "only the master looter can give loot out"))
        }
        var corpseLoot = get(Loot.self, for: corpse)!
        guard corpseLoot.items.indices.contains(index) else { return refuse(master, "assign", ItemError(.noItem, "no loot item \(index)")) }
        let item = corpseLoot.items[index]
        if let expect, expect != 0, item.id != expect { return refuse(master, "assign", ItemError(.staleItem, "that item is gone")) }
        guard corpseLoot.looters.contains(owner) || corpseLoot.looter == owner, let target = entity(ofOwner: owner) else {
            return refuse(master, "assign", ItemError(.cannotLoot, "\(owner) may not loot it"))
        }
        let result = run(target, "loot", item: item.item, count: item.count) { edit in
            ItemResult(placed: try edit.add(item), instance: item.id, item: item.item)
        }
        guard result.succeeded else { return result }
        items.stats.looted += item.count
        corpseLoot.items.remove(at: index)
        corpseLoot.locked.removeAll { $0 == item.id }
        add(corpseLoot, to: corpse)
        loot.stats.assigned += 1
        loot.record(.assigned, corpse: corpse, item: item.item, count: item.count, instance: item.id, player: owner, members: group.members)
        return result
    }

    // MARK: Money

    /// Takes `corpse`'s money, split evenly among the looter's group members in the world (the
    /// looter alone without a group; the looter gets the remainder). Each share is its own
    /// stored edit; money whose edit fails stays on the corpse.
    @discardableResult
    public func lootMoney(from corpse: Entity, by entity: Entity) -> ItemResult {
        if let problem = lootProblem(corpse, for: entity) { return refuse(entity, "money", problem) }
        var corpseLoot = get(Loot.self, for: corpse)!
        let owner = get(Inventory.self, for: entity)?.owner ?? ""
        guard corpseLoot.mayTakeShared(owner) else { return refuse(entity, "money", ItemError(.cannotLoot, "not yours to loot")) }
        guard corpseLoot.money > 0 else { return refuse(entity, "money", ItemError(.noItem, "no money there")) }
        var recipients: [(String, Entity)] = [(owner, entity)]
        if let group = lootGroup(of: owner) {
            for member in group.members where member != owner {
                if let e = self.entity(ofOwner: member), corpseLoot.looters.isEmpty || corpseLoot.looters.contains(member) || group.mode == .roundRobin {
                    recipients.append((member, e))
                }
            }
        }
        let total = corpseLoot.money
        let share = total / recipients.count
        var paid = 0, mine = 0
        var result = ItemResult()
        for (i, (member, e)) in recipients.enumerated() {
            let amount = share + (i == 0 ? total - share * recipients.count : 0)
            guard amount > 0 else { continue }
            let r = grantMoney(amount, to: e)
            guard r.succeeded else {
                if i == 0 { result = r }
                continue
            }
            paid += amount
            if i == 0 {
                mine = amount
                result = r
            }
            loot.record(.money, corpse: corpse, player: member, value: amount, members: recipients.map(\.0))
        }
        corpseLoot.money -= paid
        loot.stats.moneyLooted += paid
        if corpseLoot.isEmpty, corpseLoot.despawnWhenEmpty { despawn(corpse) } else { add(corpseLoot, to: corpse) }
        if paid == 0 { return result }
        result.money = mine
        result.entity = corpse
        return result
    }

    /// Adds `amount` money to `entity`'s inventory (one stored edit).
    @discardableResult
    public func grantMoney(_ amount: Int, to entity: Entity) -> ItemResult {
        run(entity, "money", count: amount) { edit in
            guard amount >= 0 else { throw ItemError(.badCount, "a negative grant") }
            let (sum, overflow) = edit.inventory.money.addingReportingOverflow(amount)
            guard !overflow else { throw ItemError(.badCount, "too much money") }
            edit.inventory.money = sum
            return ItemResult(money: amount)
        }
    }

    /// Takes `amount` money from `entity` (refused, changing nothing, when it has less).
    @discardableResult
    public func takeMoney(_ amount: Int, from entity: Entity) -> ItemResult {
        run(entity, "money", count: -amount) { edit in
            guard amount >= 0 else { throw ItemError(.badCount, "a negative amount") }
            guard edit.inventory.money >= amount else { throw ItemError(.notEnoughMoney, "needs \(amount), has \(edit.inventory.money)") }
            edit.inventory.money -= amount
            return ItemResult(money: -amount)
        }
    }
}
