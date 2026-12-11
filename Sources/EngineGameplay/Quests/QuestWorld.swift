#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Quests at runtime (ACRO_NEEDS 12): `world.quests` holds the definitions (registered or read
// from `.quest` files by EngineAssets' `useQuests(from:)`), each player's record (loaded from the
// `QuestStore`), settings and an event log. The World API below accepts, abandons, shares and
// turns in quests, credits objectives, and answers loot's `hasQuest` / `hasFlag` hooks. The
// "quests" system (`updateQuests`, added by Engine's `addGameplay`) credits kills (the mobs
// system's `onDeath` hook, or a `Health` death for units it doesn't run), item uses, collected
// items, places reached and escorts. Interactions are credited by Engine's interaction system or
// a server's `QuestRequest` op `interact` (`creditInteraction`). Everything changes a player's
// record through one store commit, so a request is all or nothing.

/// Why a quest request was refused.
public enum QuestFailure: String, Codable, CaseIterable, Sendable, Error {
    case unknownQuest
    /// The entity has no quest owner (`Inventory.owner`).
    case noPlayer
    /// Prerequisites, level, class, faction, flags or a stat condition aren't met.
    case requirementsNotMet
    case alreadyInLog
    /// Turned in already and not repeatable (or a daily done today).
    case alreadyDone
    /// The log holds `logLimit` quests.
    case logFull
    case notInLog
    /// Objectives remain (or it failed).
    case notReady
    /// Not near the NPC that gives or takes it (or that NPC is out of the player's phase).
    case notNearNPC
    /// A reward choice is needed or out of range.
    case badChoice
    /// The rewards don't fit, or quest items can't be taken (an `ItemFailure` in the message).
    case inventory
    case notShareable
    /// The store refused or failed.
    case storeFailed
    /// A replayed request (network).
    case duplicateRequest
    /// Not the authority (a client mirror).
    case notAuthority
}

/// What a quest operation did.
public struct QuestResult: Equatable, Sendable {
    public var failure: QuestFailure?
    public var message: String
    public var quest: String
    /// Turn-in: what was given ("250 xp", "copperSword").
    public var granted: [String]
    /// Share: the owners it was offered to.
    public var offered: [String]

    public init(failure: QuestFailure? = nil, message: String = "", quest: String = "", granted: [String] = [], offered: [String] = []) {
        self.failure = failure
        self.message = message
        self.quest = quest
        self.granted = granted
        self.offered = offered
    }

    public static func refused(_ failure: QuestFailure, _ message: String = "", quest: String = "") -> QuestResult {
        QuestResult(failure: failure, message: message, quest: quest)
    }

    public var succeeded: Bool { failure == nil }
}

/// Where a quest stands for a player (dialogue variables `quest.<id>`, tools, quest markers).
public enum QuestPlayerStatus: String, Codable, CaseIterable, Sendable {
    /// Requirements not met (or no such quest).
    case unavailable
    /// The player could take it now.
    case available
    case active
    case ready
    case failed
    /// Turned in and not available again.
    case done
}

/// Something that happened to a player's quests (`world.quests.events`).
public struct QuestEvent: Equatable, Sendable {
    public enum Kind: String, Codable, Sendable {
        case accepted, abandoned, progress, ready, failed, turnedIn, offered, flag, refused
    }
    public var sequence: Int
    public var kind: Kind
    public var owner: String
    public var quest: String
    /// progress: the objective index and its new count.
    public var objective: Int
    public var count: Int
    /// offered: who shared it; flag: the flag; refused: why.
    public var text: String
}

/// Counters (`world.quests.stats`).
public struct QuestStats: Equatable, Sendable {
    public var accepted = 0
    public var abandoned = 0
    public var turnedIn = 0
    public var refused = 0
    public var killCredits = 0
    public var storeFailures = 0
}

/// The world's quests: definitions, player records, settings and events (`World.quests`).
@MainActor
public final class QuestState {
    /// Reads a quest by id (EngineAssets sets it: `World.useQuests(from:)`).
    public var definitionLoader: ((String) -> QuestDefinition?)?
    /// Every quest id the loader knows (tools, dialogue variables).
    public var allIDs: (() -> [String])?
    var registered: [String: QuestDefinition] = [:]
    /// Where records persist (nil: memory only, lost when the world goes).
    public var store: (any QuestStore)?
    /// Loaded records by owner.
    public internal(set) var players: [String: PlayerQuests] = [:]
    /// The most quests a log holds.
    public var logLimit = 25
    /// Meters a player must be within of the giver or turn-in NPC (and of what it interacts with over the network).
    public var npcRange: Float = 6
    /// Meters from a kill within which group members get credit.
    public var groupCreditRange: Float = 100
    /// Meters within which group members are offered a shared quest.
    public var shareRange: Float = 40
    /// The pool, else base stat, experience goes to.
    public var xpStat = "xp"
    /// Whether this world runs quests (a server or single player; a client mirror sets it false).
    public var isAuthority = true
    /// The time for dailies and logs (seconds; Unix time by default).
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    /// Extra visibility rules `world.isVisible` applies after phases (all must allow).
    public var visibilityRules: [@MainActor (World, Entity, Entity) -> Bool] = []
    /// Quests offered to an owner by a group member (accepting one skips the giver check).
    public internal(set) var offers: [String: Set<String>] = [:]
    public private(set) var events: [QuestEvent] = []
    public var eventCapacity = 1024
    var nextSequence = 1
    var lastHit = 0
    var lastItemLog = 0
    var mobHookInstalled = false
    var hooksInstalled = false
    /// Owners whose record changed since `takeChanged()` (the net server sends them).
    var changed: Set<String> = []
    public internal(set) var stats = QuestStats()

    public init() {}

    /// Makes `quest` known without a file (code, tests); it wins over files. Its `id` must be set.
    public func register(_ quest: QuestDefinition) { registered[quest.id] = quest }
    public func register(_ quests: [QuestDefinition]) { for q in quests { register(q) } }
    public func unregisterAll() { registered.removeAll() }

    /// The quest `id` (registered, else the loader's).
    public func definition(_ id: String) -> QuestDefinition? {
        guard !id.isEmpty else { return nil }
        return registered[id] ?? definitionLoader?(id)
    }

    /// Every known quest id, sorted.
    public var ids: [String] { Array(Set(registered.keys).union(allIDs?() ?? [])).sorted() }

    /// Events after `sequence`.
    public func events(after sequence: Int) -> ArraySlice<QuestEvent> {
        guard let i = events.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return events[i...]
    }

    public var lastSequence: Int { nextSequence - 1 }

    func record(_ kind: QuestEvent.Kind, _ owner: String, _ quest: String, objective: Int = -1, count: Int = 0, text: String = "") {
        events.append(QuestEvent(sequence: nextSequence, kind: kind, owner: owner, quest: quest, objective: objective, count: count, text: text))
        nextSequence += 1
        if events.count > eventCapacity { events.removeFirst(events.count - eventCapacity) }
    }

    /// Owners whose records changed since the last call.
    public func takeChanged() -> Set<String> {
        defer { changed.removeAll() }
        return changed
    }

    /// A client: replaces `owner`'s record with the server's.
    public func setMirror(_ record: PlayerQuests) {
        players[record.owner] = record
        changed.insert(record.owner)
    }

    /// Forgets loaded records (a player logged out: the next access reloads from the store).
    public func unload(_ owner: String) { players[owner] = nil }
}

@MainActor
enum QuestAttachment {
    private struct Entry {
        weak var world: World?
        let state: QuestState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> QuestState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = QuestState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// The world's quests, players' quest records and quest events.
    public var quests: QuestState { QuestAttachment.state(for: self) }

    // MARK: Players

    /// The unit that holds `entity`'s quests: the player behind a pet or a body part.
    func entityForQuests(_ entity: Entity) -> Entity? {
        guard isAlive(entity) else { return nil }
        let source = petOwner(entity) ?? damageable(entity) ?? entity
        return has(Inventory.self, for: source) ? source : (has(Inventory.self, for: entity) ? entity : nil)
    }

    /// The quest owner (`Inventory.owner`) behind `entity` (a player, its pet, a body part), or nil.
    public func questOwner(of entity: Entity) -> String? {
        guard let unit = entityForQuests(entity), let owner = get(Inventory.self, for: unit)?.owner, !owner.isEmpty else { return nil }
        return owner
    }

    /// `owner`'s record: loaded, else from the store, else empty.
    public func questRecord(_ owner: String) -> PlayerQuests {
        let state = quests
        if let loaded = state.players[owner] { return loaded }
        let stored = (try? state.store?.load(owner: owner)) ?? nil
        let record = stored ?? PlayerQuests(owner: owner)
        state.players[owner] = record
        return record
    }

    /// The record of `player`'s owner (empty without one).
    public func questLog(of player: Entity) -> PlayerQuests {
        guard let owner = questOwner(of: player) else { return PlayerQuests() }
        return questRecord(owner)
    }

    /// Changes `owner`'s record in one store commit. `body` returns false to change nothing.
    @discardableResult
    func commitQuests(_ owner: String, reason: String, _ body: (inout PlayerQuests) throws -> Bool) -> QuestResult? {
        let state = quests
        let old = questRecord(owner)
        var new = old
        do {
            guard try body(&new) else { return nil }
        } catch let failure as QuestFailure {
            return .refused(failure)
        } catch {
            return .refused(.storeFailed, "\(error)")
        }
        guard new != old else { return nil }
        new.revision = old.revision + 1
        if let store = state.store {
            do { try store.commit(new, expectedRevision: old.revision, reason: reason) } catch {
                state.stats.storeFailures += 1
                return .refused(.storeFailed, "the quest store refused the change: \(error)")
            }
        }
        state.players[owner] = new
        state.changed.insert(owner)
        return nil
    }

    /// Sets or clears a game flag of `player` (phasing, prerequisites, loot's `flag` entries).
    @discardableResult
    public func setQuestFlag(_ flag: String, _ on: Bool = true, for player: Entity) -> QuestResult {
        guard let owner = questOwner(of: player) else { return .refused(.noPlayer) }
        if let failure = commitQuests(owner, reason: "flag", { record in
            if on, !record.flags.contains(flag) { record.flags.append(flag) } else if !on { record.flags.removeAll { $0 == flag } }
            return true
        }) { return failure }
        quests.record(.flag, owner, "", count: on ? 1 : 0, text: flag)
        return QuestResult()
    }

    public func hasQuestFlag(_ flag: String, _ player: Entity) -> Bool { questLog(of: player).hasFlag(flag) }

    // MARK: Matching entities

    /// Whether `entity` is what a quest calls `name`: its `Name` (any case), a `Tag`, or (a mob a
    /// spawner made) the spawner's prefab path or file name.
    public func questMatches(_ entity: Entity, _ name: String) -> Bool {
        guard !name.isEmpty, isAlive(entity) else { return false }
        if let n = get(Name.self, for: entity)?.value, n.lowercased() == name.lowercased() { return true }
        if get(Tags.self, for: entity)?.contains(name) == true { return true }
        if let spawner = mobs.units[entity]?.spawner, let def = spawnerDefinition(spawner) {
            for prefab in [def.prefab, def.rare?.prefab ?? ""] where !prefab.isEmpty {
                if prefab.lowercased() == name.lowercased() { return true }
                let file = prefab.split(separator: "/").last.map(String.init) ?? prefab
                let stem = file.split(separator: ".").first.map(String.init) ?? file
                if stem.lowercased() == name.lowercased() { return true }
            }
        }
        return false
    }

    /// Entities a quest calls `name`.
    public func questEntities(_ name: String) -> [Entity] {
        guard !name.isEmpty else { return [] }
        var found: Set<Entity> = []
        query(Name.self) { entity, n in if n.value.lowercased() == name.lowercased() { found.insert(entity) } }
        query(Tags.self) { entity, tags in if tags.contains(name) { found.insert(entity) } }
        return found.sorted { $0.index < $1.index }
    }

    func questPosition(_ entity: Entity) -> Vec3 { abilityPosition(entity) }

    /// Why `player` isn't at the NPC `name` (nil: it is, or `name` is empty). `npc`: the one it
    /// says it talks to (else any matching NPC). The NPC must be alive, in the player's phase and
    /// within `quests.npcRange`.
    func questNPCProblem(_ name: String, npc: Entity?, player: Entity) -> QuestResult? {
        guard !name.isEmpty else { return nil }
        let range = quests.npcRange
        let here = questPosition(player)
        let candidates = npc.map { [$0] } ?? questEntities(name)
        for c in candidates where questMatches(c, name) && isVisible(c, toPlayer: player) {
            if get(Health.self, for: c)?.dead == true { continue }
            if length(questPosition(c) - here) <= range { return nil }
        }
        if let npc, !questMatches(npc, name) { return .refused(.notNearNPC, "that isn't \(name)") }
        return .refused(.notNearNPC, "go to \(name)")
    }

    // MARK: Availability

    /// Why `player` can't take `quest` (prerequisites, level, class, faction, flags, a stat
    /// condition, done already, in the log), or nil. The log limit and the giver aren't checked here.
    public func questRequirementProblem(_ quest: QuestDefinition, for player: Entity) -> QuestResult? {
        guard let owner = questOwner(of: player), let unit = entityForQuests(player) else { return .refused(.noPlayer, "no quest owner") }
        let record = questRecord(owner)
        if record.progress(of: quest.id) != nil { return .refused(.alreadyInLog, "\(quest.displayTitle) is in the log", quest: quest.id) }
        if record.hasTurnedIn(quest.id) {
            if !quest.isRepeatable { return .refused(.alreadyDone, "\(quest.displayTitle) was done", quest: quest.id) }
            if quest.daily, let last = record.lastCompleted[quest.id], floor(last / 86_400) == floor(quests.clock() / 86_400) {
                return .refused(.alreadyDone, "\(quest.displayTitle) was done today", quest: quest.id)
            }
        }
        for p in quest.prerequisites where !record.hasTurnedIn(p) {
            return .refused(.requirementsNotMet, "needs \(quests.definition(p)?.displayTitle ?? p) done first", quest: quest.id)
        }
        let values = get(Attributes.self, for: unit)?.values ?? [:]
        if quest.level > 0, (values["level"] ?? 1) < Float(quest.level) {
            return .refused(.requirementsNotMet, "needs level \(quest.level)", quest: quest.id)
        }
        if !quest.classes.isEmpty {
            let mine = get(Inventory.self, for: unit)?.characterClass.lowercased() ?? ""
            if !quest.classes.contains(where: { $0.lowercased() == mine }) {
                return .refused(.requirementsNotMet, "\(quest.classes.joined(separator: " or ")) only", quest: quest.id)
            }
        }
        if !quest.factions.isEmpty {
            let team = get(Health.self, for: unit)?.team.lowercased() ?? ""
            if !quest.factions.contains(where: { $0.lowercased() == team }) {
                return .refused(.requirementsNotMet, "for \(quest.factions.joined(separator: " or "))", quest: quest.id)
            }
        }
        for flag in quest.flags {
            let negated = flag.hasPrefix("!")
            let name = negated ? String(flag.dropFirst()) : flag
            if record.hasFlag(name) == negated { return .refused(.requirementsNotMet, negated ? "not after \(name)" : "needs \(name)", quest: quest.id) }
        }
        if !quest.requires.isEmpty {
            guard let formula = try? StatFormula(quest.requires), formula.evaluate({ values[$0] ?? 0 }) != 0 else {
                return .refused(.requirementsNotMet, "needs \(quest.requires)", quest: quest.id)
            }
        }
        return nil
    }

    /// Where quest `id` stands for `player`.
    public func questStatus(_ id: String, for player: Entity) -> QuestPlayerStatus {
        guard let quest = quests.definition(id), let owner = questOwner(of: player) else { return .unavailable }
        let record = questRecord(owner)
        if let entry = record.progress(of: id) {
            switch entry.status {
            case .active: return .active
            case .ready: return .ready
            case .failed: return .failed
            }
        }
        if questRequirementProblem(quest, for: player) == nil { return .available }
        return record.hasTurnedIn(id) ? .done : .unavailable
    }

    /// Quests `player` could take now from the NPC `npc` (its giver name or tag matches), or from anyone.
    public func availableQuests(for player: Entity, from npc: Entity? = nil) -> [String] {
        quests.ids.filter { id in
            guard let q = quests.definition(id), questRequirementProblem(q, for: player) == nil else { return false }
            guard let npc else { return true }
            return !q.giver.isEmpty && questMatches(npc, q.giver)
        }
    }

    // MARK: Accept, abandon, share

    /// `player` takes quest `id`: requirements met, room in the log, and at the giver (`npc`, else
    /// any matching NPC within `npcRange` in the player's phase) unless a group member offered it.
    @discardableResult
    public func acceptQuest(_ id: String, by player: Entity, from npc: Entity? = nil) -> QuestResult {
        let state = quests
        guard state.isAuthority else { return refuseQuest(player, .refused(.notAuthority, quest: id)) }
        guard let quest = state.definition(id) else { return refuseQuest(player, .refused(.unknownQuest, "no quest '\(id)'", quest: id)) }
        guard let owner = questOwner(of: player) else { return refuseQuest(player, .refused(.noPlayer, quest: id)) }
        if let problem = questRequirementProblem(quest, for: player) { return refuseQuest(player, problem) }
        if questRecord(owner).log.count >= state.logLimit { return refuseQuest(player, .refused(.logFull, "the quest log is full (\(state.logLimit))", quest: id)) }
        let offered = state.offers[owner]?.contains(id) == true
        if !offered, let problem = questNPCProblem(quest.giver, npc: npc, player: player) { return refuseQuest(player, withQuest(problem, id)) }
        installQuestHooks()
        let now = state.clock()
        if let failure = commitQuests(owner, reason: "accept \(id)", { record in
            var entry = QuestProgress(quest: id, counts: Array(repeating: 0, count: quest.objectives.count), accepted: now)
            refreshProgress(&entry, quest, player: player)
            record.log.append(entry)
            return true
        }) { return refuseQuest(player, withQuest(failure, id)) }
        state.offers[owner]?.remove(id)
        state.stats.accepted += 1
        state.record(.accepted, owner, id)
        if questRecord(owner).progress(of: id)?.status == .ready { state.record(.ready, owner, id) }
        return QuestResult(quest: id)
    }

    /// `player` drops quest `id` (progress is lost; quest items stay in the bags).
    @discardableResult
    public func abandonQuest(_ id: String, by player: Entity) -> QuestResult {
        let state = quests
        guard state.isAuthority else { return .refused(.notAuthority, quest: id) }
        guard let owner = questOwner(of: player) else { return refuseQuest(player, .refused(.noPlayer, quest: id)) }
        guard questRecord(owner).progress(of: id) != nil else { return refuseQuest(player, .refused(.notInLog, "\(id) isn't in the log", quest: id)) }
        if let failure = commitQuests(owner, reason: "abandon \(id)", { record in
            record.log.removeAll { $0.quest == id }
            return true
        }) { return refuseQuest(player, withQuest(failure, id)) }
        state.stats.abandoned += 1
        state.record(.abandoned, owner, id)
        return QuestResult(quest: id)
    }

    /// Offers quest `id` (in `player`'s log, `shareable`) to `player`'s group members within
    /// `shareRange` who could take it. They accept it with `acceptQuest` without going to the giver.
    @discardableResult
    public func shareQuest(_ id: String, by player: Entity) -> QuestResult {
        let state = quests
        guard state.isAuthority else { return .refused(.notAuthority, quest: id) }
        guard let quest = state.definition(id) else { return refuseQuest(player, .refused(.unknownQuest, quest: id)) }
        guard let owner = questOwner(of: player) else { return refuseQuest(player, .refused(.noPlayer, quest: id)) }
        guard questRecord(owner).progress(of: id) != nil else { return refuseQuest(player, .refused(.notInLog, quest: id)) }
        guard quest.shareable else { return refuseQuest(player, .refused(.notShareable, "\(quest.displayTitle) can't be shared", quest: id)) }
        let here = questPosition(player)
        var offered: [String] = []
        for member in lootGroup(of: owner)?.members ?? [] where member != owner {
            guard let other = entity(ofOwner: member), length(questPosition(other) - here) <= state.shareRange,
                  questRequirementProblem(quest, for: other) == nil else { continue }
            state.offers[member, default: []].insert(id)
            state.record(.offered, member, id, text: owner)
            offered.append(member)
        }
        return QuestResult(quest: id, offered: offered)
    }

    // MARK: Turn in

    /// `player` turns in quest `id` (ready, at the turn-in NPC) choosing reward `choice` (an
    /// index into `rewards.choices`; needed when there are choices). Collected items (unless
    /// `keep`) and undelivered deliveries are taken and the rewards given in one inventory edit,
    /// checked before the quest record is committed; experience and reputation go to `Attributes`.
    @discardableResult
    public func turnInQuest(_ id: String, choice: Int? = nil, by player: Entity, at npc: Entity? = nil) -> QuestResult {
        let state = quests
        guard state.isAuthority else { return .refused(.notAuthority, quest: id) }
        guard let quest = state.definition(id) else { return refuseQuest(player, .refused(.unknownQuest, "no quest '\(id)'", quest: id)) }
        guard let owner = questOwner(of: player), let unit = entityForQuests(player) else { return refuseQuest(player, .refused(.noPlayer, quest: id)) }
        refreshQuests(owner, player: unit)
        let old = questRecord(owner)
        guard let entry = old.progress(of: id) else { return refuseQuest(player, .refused(.notInLog, "\(id) isn't in the log", quest: id)) }
        guard entry.status == .ready else { return refuseQuest(player, .refused(.notReady, "\(quest.displayTitle) isn't done", quest: id)) }
        if let problem = questNPCProblem(quest.turnInNPC, npc: npc, player: player) { return refuseQuest(player, withQuest(problem, id)) }
        var grants = quest.rewards.items
        if !quest.rewards.choices.isEmpty {
            guard let choice, quest.rewards.choices.indices.contains(choice) else {
                return refuseQuest(player, .refused(.badChoice, "choose one of \(quest.rewards.choices.count) rewards", quest: id))
            }
            grants.append(quest.rewards.choices[choice])
        } else if let choice, choice != 0, choice != -1 {
            return refuseQuest(player, .refused(.badChoice, "there are no reward choices", quest: id))
        }
        var money = quest.rewards.money
        if !quest.rewards.loot.isEmpty, let drop = rollLootTable(quest.rewards.loot, for: unit) {
            grants += drop.items
            money += drop.money
        }
        // Items to take: collect objectives (unless kept) and deliveries to the turn-in NPC not yet made.
        var takes: [(String, Int)] = []
        for (i, o) in quest.objectives.enumerated() {
            if o.type == .collect, !o.keep, !o.optional || entry.count(i) >= o.count { takes.append((o.item, o.count)) }
            if o.type == .deliver, !entry.delivered.contains(i) { takes.append((o.item, o.count)) }
        }
        let needsInventory = !takes.isEmpty || !grants.isEmpty || money != 0
        func editInventory(_ edit: inout InventoryEdit) throws {
            for (item, count) in takes { try takeItems(item, count, from: &edit) }
            for grant in grants {
                let d = try edit.require(grant.item)
                var left = grant.count
                while left > 0 {
                    let n = Swift.min(left, d.maxStack)
                    try edit.add(ItemInstance(item: grant.item, count: n, properties: grant.properties))
                    left -= n
                }
            }
            let (sum, overflow) = edit.inventory.money.addingReportingOverflow(money)
            guard !overflow, sum >= 0 else { throw ItemError(.badCount, "too much money") }
            edit.inventory.money = sum
        }
        if needsInventory {
            // A dry run: nothing is committed if the rewards don't fit.
            guard let inventory = get(Inventory.self, for: unit) else { return refuseQuest(player, .refused(.inventory, "no Inventory", quest: id)) }
            var dry = InventoryEdit(inventory, definition: { [unowned self] in items.definition($0, table: inventory.table) }, newID: { 1 })
            do { try editInventory(&dry) } catch {
                return refuseQuest(player, .refused(.inventory, "\(error)", quest: id))
            }
        }
        let now = state.clock()
        func finish(_ record: inout PlayerQuests) {
            record.log.removeAll { $0.quest == id }
            record.completed[id, default: 0] += 1
            record.lastCompleted[id] = now
            for flag in quest.rewards.flags where !record.flags.contains(flag) { record.flags.append(flag) }
        }
        let reputation = quest.rewards.reputation.sorted(by: { $0.key < $1.key }).filter { $0.value != 0 }
        func giveExperienceAndReputation() {
            if quest.rewards.xp != 0 { grantQuestXP(quest.rewards.xp, to: unit) }
            for (faction, amount) in reputation { addBaseStat("reputation.\(faction)", Float(amount), to: unit) }
        }
        if state.store != nil, let transactional = gameplayTransactionStore {
            // One transaction (a database store): the quest record, the inventory edit (items taken,
            // rewards given) and the character with its experience and reputation, all or nothing.
            var record = old
            finish(&record)
            record.revision = old.revision + 1
            let attributesBefore = get(Attributes.self, for: unit)
            giveExperienceAndReputation()
            var transaction = GameplayTransaction(quests: [QuestCommit(record: record, expectedRevision: old.revision, reason: "turnIn \(id)")])
            let character = characterCommit(for: unit, reason: "turnIn \(id)")
            if let character { transaction.characters = [character] }
            var failure: QuestResult?
            if needsInventory {
                let result = run(unit, "quest", item: grants.first?.item ?? "", count: grants.reduce(0) { $0 + $1.count }, also: { transaction }) { edit in
                    try editInventory(&edit)
                    return ItemResult(money: money)
                }
                if !result.succeeded {
                    failure = .refused(result.failure == .storeFailed ? .storeFailed : .inventory, result.message, quest: id)
                } else if !grants.isEmpty {
                    items.stats.granted += grants.reduce(0) { $0 + $1.count }
                }
            } else {
                do { try transactional.commit(transaction) } catch {
                    failure = .refused(.storeFailed, "the store refused the turn-in: \(error)", quest: id)
                }
            }
            if let failure {
                if failure.failure == .storeFailed { state.stats.storeFailures += 1 }
                if let attributesBefore { add(attributesBefore, to: unit) } else { remove(Attributes.self, from: unit) }
                return refuseQuest(player, failure)
            }
            if let character { characterCommitted(character, entity: unit) }
            state.players[owner] = record
            state.changed.insert(owner)
            return finishTurnIn(quest, owner: owner, unit: unit, choice: choice, grants: grants, money: money)
        }
        if let failure = commitQuests(owner, reason: "turnIn \(id)", { record in
            finish(&record)
            return true
        }) { return refuseQuest(player, withQuest(failure, id)) }
        if needsInventory {
            let result = run(unit, "quest", item: grants.first?.item ?? "", count: grants.reduce(0) { $0 + $1.count }) { edit in
                try editInventory(&edit)
                return ItemResult(money: money)
            }
            if !result.succeeded {
                // Put the quest back as it was (the store moved on by one revision).
                let current = questRecord(owner)
                _ = commitQuests(owner, reason: "turnIn \(id) rolled back", { record in
                    record = old
                    record.revision = current.revision
                    return true
                })
                return refuseQuest(player, .refused(.inventory, result.message, quest: id))
            }
            if !grants.isEmpty { items.stats.granted += grants.reduce(0) { $0 + $1.count } }
        }
        giveExperienceAndReputation()
        // The character's experience and reputation are saved with its next character save.
        if characters.tracked[unit] != nil { saveCharacter(unit, now: false) }
        return finishTurnIn(quest, owner: owner, unit: unit, choice: choice, grants: grants, money: money)
    }

    /// After a turn-in was committed: what was granted, events, the next quest.
    private func finishTurnIn(_ quest: QuestDefinition, owner: String, unit: Entity, choice: Int?, grants: [ItemGrant], money: Int) -> QuestResult {
        let state = quests
        let id = quest.id
        var granted: [String] = []
        if quest.rewards.xp != 0 { granted.append("\(quest.rewards.xp) xp") }
        if money != 0 { granted.append("\(money) money") }
        granted += grants.map { $0.item + ($0.count == 1 ? "" : " ×\($0.count)") }
        for (faction, amount) in quest.rewards.reputation.sorted(by: { $0.key < $1.key }) where amount != 0 {
            granted.append("\(amount) reputation \(faction)")
        }
        state.stats.turnedIn += 1
        state.record(.turnedIn, owner, id, count: choice ?? -1)
        for flag in quest.rewards.flags { state.record(.flag, owner, "", count: 1, text: flag) }
        if quest.autoAcceptNext, !quest.next.isEmpty {
            state.offers[owner, default: []].insert(quest.next)
            _ = acceptQuest(quest.next, by: unit)
            state.offers[owner]?.remove(quest.next)
        }
        return QuestResult(quest: id, granted: granted)
    }

    /// Takes `count` of `item` out of the bags (any stacks), or throws.
    func takeItems(_ item: String, _ count: Int, from edit: inout InventoryEdit) throws {
        var left = count
        for (location, stack) in edit.inventory.bagItems where stack.item == item && left > 0 {
            let n = Swift.min(left, stack.count)
            _ = try edit.remove(at: location, count: n, retire: true)
            left -= n
        }
        if left > 0 { throw ItemError(.noItem, "needs \(count) \(item)") }
    }

    /// Experience: into the `xpStat` pool when `entity` has one, else onto its `xpStat` base stat.
    public func grantQuestXP(_ amount: Int, to entity: Entity) {
        let name = quests.xpStat
        if get(Attributes.self, for: entity)?.pools.contains(where: { $0.name == name }) == true {
            gain(Float(amount), of: name, to: entity)
        } else {
            addBaseStat(name, Float(amount), to: entity)
        }
    }

    func addBaseStat(_ stat: String, _ amount: Float, to entity: Entity) {
        if !has(Attributes.self, for: entity) { add(Attributes(), to: entity) }
        let a = get(Attributes.self, for: entity)
        let current = a?.base[stat] ?? a?.values[stat] ?? 0
        setBaseStat(stat, to: current + amount, on: entity)
    }

    func refuseQuest(_ player: Entity, _ result: QuestResult) -> QuestResult {
        quests.stats.refused += 1
        quests.record(.refused, questOwner(of: player) ?? "", result.quest, text: "\(result.failure?.rawValue ?? ""): \(result.message)")
        return result
    }

    private func withQuest(_ r: QuestResult, _ id: String) -> QuestResult {
        var r = r
        r.quest = id
        return r
    }

    // MARK: Credit

    /// Kill credit for `victim` killed by `killer` (a player, its pet, or nil): the killer and
    /// their loot group's members within `groupCreditRange` of the corpse each count it once for
    /// every active kill objective it matches (members only for `groupCredit` objectives).
    public func creditKill(_ victim: Entity, by killer: Entity?) {
        guard quests.isAuthority, let killer, let owner = questOwner(of: killer) else { return }
        let at = questPosition(victim)
        var credited: [(String, Entity, Bool)] = []
        if let me = entity(ofOwner: owner) { credited.append((owner, me, true)) }
        for member in lootGroup(of: owner)?.members ?? [] where member != owner {
            guard let e = entity(ofOwner: member), length(questPosition(e) - at) <= quests.groupCreditRange else { continue }
            credited.append((member, e, false))
        }
        for (member, entity, isKiller) in credited {
            advance(member, player: entity) { quest, o, _ in
                o.type == .kill && (isKiller || o.groupCredit) && questMatches(victim, o.target) ? 1 : 0
            }
        }
        quests.stats.killCredits += 1
    }

    /// `player` used `target` (Engine's interaction system calls it; a server's quest request op
    /// `interact` too): interact and gather objectives matching it count one (a gather objective
    /// with an `item` also grants one), and deliveries to it are handed over when carried.
    /// Out-of-phase targets count nothing.
    public func creditInteraction(_ target: Entity, by player: Entity) {
        guard quests.isAuthority, let owner = questOwner(of: player), let unit = entityForQuests(player), isVisible(target, toPlayer: player) else { return }
        // Gather items first (all or nothing per objective).
        let record = questRecord(owner)
        var gathered: Set<String> = []
        for entry in record.log where entry.status != .failed {
            guard let quest = quests.definition(entry.quest) else { continue }
            for (i, o) in quest.objectives.enumerated() where o.type == .gather && entry.count(i) < o.count && questMatches(target, o.target) {
                if !o.item.isEmpty, !grantItems([ItemGrant(o.item)], to: unit).succeeded { continue }
                gathered.insert("\(entry.quest)#\(i)")
            }
        }
        advance(owner, player: unit) { quest, o, i in
            if o.type == .interact, questMatches(target, o.target) { return 1 }
            if o.type == .gather, gathered.contains("\(quest.id)#\(i)") { return 1 }
            return 0
        }
        deliverQuestItems(to: target, by: unit)
    }

    /// Hands over deliveries for `npc` that `player` carries (each delivery all at once).
    public func deliverQuestItems(to npc: Entity, by player: Entity) {
        guard let owner = questOwner(of: player), isVisible(npc, toPlayer: player) else { return }
        let record = questRecord(owner)
        for entry in record.log where entry.status != .failed {
            guard let quest = quests.definition(entry.quest) else { continue }
            for (i, o) in quest.objectives.enumerated() where o.type == .deliver && !entry.delivered.contains(i) {
                let target = o.target.isEmpty ? quest.turnInNPC : o.target
                // Deliveries to the turn-in NPC are taken at turn-in.
                guard !target.isEmpty, target != quest.turnInNPC, questMatches(npc, target) else { continue }
                let taken = run(player, "deliver", item: o.item, count: o.count) { edit in
                    try takeItems(o.item, o.count, from: &edit)
                    return ItemResult(removed: o.count, item: o.item)
                }
                guard taken.succeeded else { continue }
                _ = commitQuests(owner, reason: "deliver \(quest.id)", { record in
                    guard let k = record.index(of: quest.id) else { return false }
                    record.log[k].delivered.append(i)
                    refreshProgress(&record.log[k], quest, player: player)
                    return true
                })
                quests.record(.progress, owner, quest.id, objective: i, count: o.count)
            }
        }
        refreshQuests(owner, player: player)
    }

    /// A custom event objective: `player` (and, for `groupCredit` objectives, nearby group
    /// members when `group`) count `count` toward objectives waiting for `name`. Visual Scripts
    /// and game code call it on the server.
    public func questEvent(_ name: String, by player: Entity, count: Int = 1, group: Bool = false) {
        guard quests.isAuthority, let owner = questOwner(of: player) else { return }
        var who: [(String, Entity, Bool)] = [(owner, entityForQuests(player) ?? player, true)]
        if group {
            let at = questPosition(player)
            for member in lootGroup(of: owner)?.members ?? [] where member != owner {
                if let e = entity(ofOwner: member), length(questPosition(e) - at) <= quests.groupCreditRange { who.append((member, e, false)) }
            }
        }
        for (member, entity, isSelf) in who {
            advance(member, player: entity) { _, o, _ in o.type == .event && o.event == name && (isSelf || o.groupCredit) ? count : 0 }
        }
    }

    /// Adds `amount(quest, objective, index)` to each active objective of `owner`'s quests, then
    /// recomputes and commits once.
    func advance(_ owner: String, player: Entity, _ amount: (QuestDefinition, QuestObjective, Int) -> Int) {
        let record = questRecord(owner)
        var bumps: [(String, Int, Int)] = []
        var next = record
        for (k, entry) in record.log.enumerated() where entry.status == .active {
            guard let quest = quests.definition(entry.quest) else { continue }
            var e = entry
            if e.counts.count < quest.objectives.count { e.counts += Array(repeating: 0, count: quest.objectives.count - e.counts.count) }
            for (i, o) in quest.objectives.enumerated() where e.counts[i] < o.count {
                let n = amount(quest, o, i)
                guard n > 0 else { continue }
                e.counts[i] = Swift.min(o.count, e.counts[i] + n)
                bumps.append((quest.id, i, e.counts[i]))
            }
            refreshProgress(&e, quest, player: player)
            next.log[k] = e
        }
        guard !bumps.isEmpty else { return }
        let before = Dictionary(record.log.map { ($0.quest, $0.status) }, uniquingKeysWith: { a, _ in a })
        if commitQuests(owner, reason: "progress", { record in
            record.log = next.log
            return true
        }) != nil { return }
        for (quest, i, count) in bumps { quests.record(.progress, owner, quest, objective: i, count: count) }
        for entry in questRecord(owner).log where before[entry.quest] != entry.status {
            quests.record(entry.status == .ready ? .ready : entry.status == .failed ? .failed : .progress, owner, entry.quest)
        }
    }

    /// Recomputes `entry`'s inventory-based counts (collect, deliver), places (reach, escort) and status.
    func refreshProgress(_ entry: inout QuestProgress, _ quest: QuestDefinition, player: Entity) {
        if entry.counts.count < quest.objectives.count { entry.counts += Array(repeating: 0, count: quest.objectives.count - entry.counts.count) }
        guard entry.status != .failed else { return }
        let inventory = get(Inventory.self, for: player)
        func carried(_ item: String) -> Int { inventory?.bagItems.reduce(0) { $0 + ($1.item.item == item ? $1.item.count : 0) } ?? 0 }
        let here = questPosition(player)
        var failed = false
        for (i, o) in quest.objectives.enumerated() {
            switch o.type {
            case .collect:
                entry.counts[i] = Swift.min(o.count, carried(o.item))
            case .deliver:
                entry.counts[i] = entry.delivered.contains(i) ? o.count : Swift.min(o.count, carried(o.item))
            case .reach:
                guard entry.counts[i] < o.count else { continue }
                if questPlaceReached(o, from: here) { entry.counts[i] = o.count }
            case .escort:
                guard entry.counts[i] < o.count else { continue }
                let npcs = questEntities(o.target).filter { isVisible($0, toPlayer: player) }
                guard !npcs.isEmpty else { continue }
                if npcs.allSatisfy({ get(Health.self, for: $0)?.dead == true }) {
                    failed = true
                    continue
                }
                for npc in npcs where get(Health.self, for: npc)?.dead != true {
                    let p = questPosition(npc)
                    if length(p - here) <= o.range, questPlaceReached(o, from: p) { entry.counts[i] = o.count }
                }
            default:
                break
            }
        }
        if failed {
            entry.status = .failed
            return
        }
        let done = quest.objectives.enumerated().allSatisfy { i, o in
            if o.optional { return true }
            guard entry.count(i) >= o.count else { return false }
            // A delivery to another NPC must be handed over first.
            if o.type == .deliver, !entry.delivered.contains(i) {
                let target = o.target.isEmpty ? quest.turnInNPC : o.target
                return target == quest.turnInNPC
            }
            return true
        }
        entry.status = done ? .ready : .active
    }

    func questPlaceReached(_ o: QuestObjective, from point: Vec3) -> Bool {
        if !o.area.isEmpty {
            return questEntities(o.area).contains { length(questPosition($0) - point) <= o.radius }
        }
        if let p = o.position { return length(p - point) <= o.radius }
        return false
    }

    /// Recomputes `owner`'s quests (collected items, places, escorts) and commits if anything changed.
    func refreshQuests(_ owner: String, player: Entity) {
        let record = questRecord(owner)
        guard !record.log.isEmpty else { return }
        var next = record.log
        for k in next.indices {
            guard let quest = quests.definition(next[k].quest) else { continue }
            refreshProgress(&next[k], quest, player: player)
        }
        guard next != record.log else { return }
        if commitQuests(owner, reason: "progress", { r in
            r.log = next
            return true
        }) != nil { return }
        for (old, new) in zip(record.log, next) where old != new {
            for i in new.counts.indices where new.count(i) != old.count(i) { quests.record(.progress, owner, new.quest, objective: i, count: new.count(i)) }
            if old.status != new.status { quests.record(new.status == .ready ? .ready : new.status == .failed ? .failed : .progress, owner, new.quest) }
        }
    }

    /// Whether `player` still needs drops for quest `id` (loot's `hasQuest`): it is in the log,
    /// not failed, and a collect objective isn't full yet (or it has none).
    public func questNeedsDrops(_ id: String, for player: Entity) -> Bool {
        guard let owner = questOwner(of: player), let entry = questRecord(owner).progress(of: id), entry.status != .failed else { return false }
        guard let quest = quests.definition(id) else { return true }
        let collects = quest.objectives.enumerated().filter { $0.element.type == .collect || $0.element.type == .deliver }
        return collects.isEmpty || collects.contains { entry.count($0.offset) < $0.element.count }
    }

    // MARK: The "quests" system

    /// Points loot's `hasQuest` / `hasFlag` hooks at quests (unless a game set its own) and
    /// credits kills from the mobs system's `onDeath` hook (keeping any hook set before).
    public func installQuestHooks() {
        let state = quests
        if !state.hooksInstalled {
            state.hooksInstalled = true
            if loot.hasQuest == nil { loot.hasQuest = { world, entity, quest in world.questNeedsDrops(quest, for: entity) } }
            if loot.hasFlag == nil { loot.hasFlag = { world, entity, flag in world.hasQuestFlag(flag, entity) } }
        }
        if !state.mobHookInstalled {
            state.mobHookInstalled = true
            let previous = mobs.onDeath
            mobs.onDeath = { world, mob, tapper in
                previous?(world, mob, tapper)
                world.creditKill(mob, by: tapper)
            }
        }
    }

    /// Credits kills of units the mobs system doesn't run (their killing `Health` hit), item uses
    /// (the item log) and refreshes loaded players' collected items, places and escorts.
    /// `World.addGameplay` runs it every frame after "loot".
    public func updateQuests() {
        let state = quests
        guard state.isAuthority else { return }
        installQuestHooks()
        let hits = Array(combat.events(after: state.lastHit))
        state.lastHit = combat.lastSequence
        for hit in hits where hit.killed && mobs.units[hit.victim] == nil {
            creditKill(hit.victim, by: hit.attacker)
        }
        let uses = items.log.filter { $0.sequence > state.lastItemLog && $0.action == "use" }
        if let last = items.log.last?.sequence { state.lastItemLog = Swift.max(state.lastItemLog, last) }
        for use in uses {
            guard let owner = questOwner(of: use.entity) else { continue }
            let here = questPosition(use.entity)
            advance(owner, player: use.entity) { _, o, _ in
                o.type == .useItem && o.item == use.item && (o.area.isEmpty && o.position == nil || questPlaceReached(o, from: here)) ? 1 : 0
            }
        }
        guard !state.players.isEmpty else { return }
        var byOwner: [String: Entity] = [:]
        query(Inventory.self) { entity, inventory in
            if !inventory.owner.isEmpty, byOwner[inventory.owner] == nil, state.players[inventory.owner] != nil { byOwner[inventory.owner] = entity }
        }
        for owner in byOwner.keys.sorted() {
            refreshQuests(owner, player: byOwner[owner]!)
        }
    }
}
