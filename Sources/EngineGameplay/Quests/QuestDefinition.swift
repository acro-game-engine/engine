#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The `.quest` file format (ACRO_NEEDS 12): one quest. Who gives it and who takes it back (NPCs
// by name or tag, optionally with the `.dialogue` that offers it), what it asks (objectives),
// what a player needs before taking it (prerequisites), what comes after (a chain), whether it
// repeats, and what it pays. Every key is optional; files are written without the defaults.
//
// ```json
// {"id": "wolfCull", "title": "Wolf Cull", "giver": "Ranger Ilsa", "next": "peltsForIlsa",
//  "objectives": [{"type": "kill", "target": "Wolf", "count": 5, "text": "Wolves slain"}],
//  "rewards": {"xp": 250, "money": 40, "choices": [{"item": "copperSword"}, {"item": "buckler"}]}}
// ```
//
// Matching: a kill, interact, gather, deliver or escort `target` (and a `giver`, `turnIn` or
// `area`) names entities by their `Name` (any case), a `Tag`, or, for mobs a spawner made, the
// spawner's prefab path or file name ("Mobs/Wolf.prefab" or "Wolf"). The runtime is in
// QuestWorld.swift; per-player state and stores in QuestStore.swift.

/// What an objective asks for.
public enum QuestObjectiveType: String, Codable, CaseIterable, Sendable {
    /// Kill `count` of `target` (a creature: name, tag or spawner prefab). Group members near the kill get credit.
    case kill
    /// Have `count` of `item` in the bags (counted from the inventory; taken at turn-in unless `keep`).
    case collect
    /// Use `count` interactables matching `target` (herbs, ore); each use can also grant `item`.
    case gather
    /// Use (talk to, press, read) `count` entities matching `target`.
    case interact
    /// Bring `count` of `item` to the NPC `target` (taken when the player talks to it, or at turn-in when it is the turn-in NPC).
    case deliver
    /// Keep the NPC `target` alive until it reaches `area` (within `radius`), staying within `range` of it. Its death fails the quest.
    case escort
    /// Get within `radius` of `area` (an entity) or `position`.
    case reach
    /// Use `item` (`world.useItem`) `count` times, near `area` when one is given.
    case useItem
    /// A custom event named `event` fired `count` times by game code or a Visual Script (`world.questEvent`).
    case event
}

/// One thing a quest asks for.
public struct QuestObjective: Codable, Equatable, Sendable {
    public var type: QuestObjectiveType
    /// Shown in the quest log ("Wolves slain"); empty: made from the type and target.
    public var text: String
    /// The creature (kill), entity (gather, interact), NPC (deliver, escort): a name, a tag or a prefab.
    public var target: String
    /// The item (collect, deliver, useItem; gather: given per use).
    public var item: String
    /// How many (default 1).
    public var count: Int
    /// collect: leave the items in the bags at turn-in (default: they are taken).
    public var keep: Bool
    /// The place (reach, escort, useItem): an entity by name or tag.
    public var area: String
    /// reach: a point instead of an entity.
    public var position: Vec3?
    /// Meters around `area` / `position` that count (default 5).
    public var radius: Float
    /// escort: meters the player may stray from the NPC (default 30).
    public var range: Float
    /// event: the event name.
    public var event: String
    /// Not needed to complete the quest.
    public var optional: Bool
    /// kill / event: group members nearby also get credit (default true).
    public var groupCredit: Bool

    public init(type: QuestObjectiveType = .kill, text: String = "", target: String = "", item: String = "", count: Int = 1, keep: Bool = false,
                area: String = "", position: Vec3? = nil, radius: Float = 5, range: Float = 30, event: String = "", optional: Bool = false,
                groupCredit: Bool = true) {
        self.type = type
        self.text = text
        self.target = target
        self.item = item
        self.count = count
        self.keep = keep
        self.area = area
        self.position = position
        self.radius = radius
        self.range = range
        self.event = event
        self.optional = optional
        self.groupCredit = groupCredit
    }

    public static func kill(_ target: String, _ count: Int = 1, text: String = "") -> QuestObjective { QuestObjective(type: .kill, text: text, target: target, count: count) }
    public static func collect(_ item: String, _ count: Int = 1, keep: Bool = false, text: String = "") -> QuestObjective {
        QuestObjective(type: .collect, text: text, item: item, count: count, keep: keep)
    }
    public static func deliver(_ item: String, _ count: Int = 1, to npc: String, text: String = "") -> QuestObjective {
        QuestObjective(type: .deliver, text: text, target: npc, item: item, count: count)
    }

    private enum CodingKeys: String, CodingKey {
        case type, text, target, item, count, keep, area, position, radius, range, event, optional, groupCredit
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = QuestObjective()
        self.init(type: try c.value(.type, d.type), text: try c.value(.text, d.text), target: try c.value(.target, d.target), item: try c.value(.item, d.item),
                  count: try c.value(.count, d.count), keep: try c.value(.keep, d.keep), area: try c.value(.area, d.area),
                  position: try c.decodeIfPresent(Vec3.self, forKey: .position), radius: try c.value(.radius, d.radius), range: try c.value(.range, d.range),
                  event: try c.value(.event, d.event), optional: try c.value(.optional, d.optional), groupCredit: try c.value(.groupCredit, d.groupCredit))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let d = QuestObjective(), full = encoder.writesAbilityDefaults
        try c.encode(type, forKey: .type)
        try c.encode(text, forKey: .text, unless: d.text, full)
        try c.encode(target, forKey: .target, unless: d.target, full)
        try c.encode(item, forKey: .item, unless: d.item, full)
        try c.encode(count, forKey: .count, unless: d.count, full)
        try c.encode(keep, forKey: .keep, unless: d.keep, full)
        try c.encode(area, forKey: .area, unless: d.area, full)
        try c.encodeIfPresent(position, forKey: .position)
        try c.encode(radius, forKey: .radius, unless: d.radius, full)
        try c.encode(range, forKey: .range, unless: d.range, full)
        try c.encode(event, forKey: .event, unless: d.event, full)
        try c.encode(optional, forKey: .optional, unless: d.optional, full)
        try c.encode(groupCredit, forKey: .groupCredit, unless: d.groupCredit, full)
    }

    /// The log line without progress: "Wolves slain", else "Kill Wolf", "Collect wolfPelt".
    public var label: String {
        if !text.isEmpty { return text }
        switch type {
        case .kill: return "Kill \(target)"
        case .collect: return "Collect \(item)"
        case .gather: return "Gather \(target)"
        case .interact: return "Use \(target)"
        case .deliver: return "Bring \(item) to \(target)"
        case .escort: return "Escort \(target) to \(area)"
        case .reach: return area.isEmpty ? "Reach the place" : "Reach \(area)"
        case .useItem: return "Use \(item)" + (area.isEmpty ? "" : " at \(area)")
        case .event: return event
        }
    }

    /// "kill Wolf ×5", "collect wolfPelt ×8 (kept)".
    public var summary: String {
        var parts = [type.rawValue]
        switch type {
        case .kill, .gather, .interact: parts.append(target)
        case .collect, .useItem: parts.append(item)
        case .deliver: parts.append("\(item) to \(target)")
        case .escort: parts.append("\(target) to \(area)")
        case .reach: parts.append(area.isEmpty ? position.map { "(\($0.x), \($0.y), \($0.z))" } ?? "?" : area)
        case .event: parts.append(event)
        }
        if count != 1 { parts.append("×\(count)") }
        if keep { parts.append("(kept)") }
        if optional { parts.append("(optional)") }
        return parts.joined(separator: " ")
    }
}

/// What turning a quest in pays.
public struct QuestRewards: Codable, Equatable, Sendable {
    /// Experience: added to the `xp` pool when the player has one, else to the `xp` base stat (`world.quests.xpStat`).
    public var xp: Int
    /// Money (`Inventory.money`, the smallest coin).
    public var money: Int
    /// Items everyone gets.
    public var items: [ItemGrant]
    /// Items the player picks one of at turn-in.
    public var choices: [ItemGrant]
    /// Faction → reputation, added to the `reputation.<faction>` base stat (a placeholder until a reputation system exists).
    public var reputation: [String: Int]
    /// A `.loot` table rolled for the player at turn-in (random rewards).
    public var loot: String
    /// Game flags set for the player at turn-in (phasing, later quests).
    public var flags: [String]

    public init(xp: Int = 0, money: Int = 0, items: [ItemGrant] = [], choices: [ItemGrant] = [], reputation: [String: Int] = [:], loot: String = "",
                flags: [String] = []) {
        self.xp = xp
        self.money = money
        self.items = items
        self.choices = choices
        self.reputation = reputation
        self.loot = loot
        self.flags = flags
    }

    private enum CodingKeys: String, CodingKey { case xp, money, items, choices, reputation, loot, flags }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = QuestRewards()
        self.init(xp: try c.value(.xp, d.xp), money: try c.value(.money, d.money), items: try c.value(.items, d.items), choices: try c.value(.choices, d.choices),
                  reputation: try c.value(.reputation, d.reputation), loot: try c.value(.loot, d.loot), flags: try c.value(.flags, d.flags))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let d = QuestRewards(), full = encoder.writesAbilityDefaults
        try c.encode(xp, forKey: .xp, unless: d.xp, full)
        try c.encode(money, forKey: .money, unless: d.money, full)
        try c.encode(items, forKey: .items, unless: d.items, full)
        try c.encode(choices, forKey: .choices, unless: d.choices, full)
        try c.encode(reputation, forKey: .reputation, unless: d.reputation, full)
        try c.encode(loot, forKey: .loot, unless: d.loot, full)
        try c.encode(flags, forKey: .flags, unless: d.flags, full)
    }

    public var isEmpty: Bool { self == QuestRewards() }

    /// "250 xp, 40 money, copperSword, one of buckler / leatherCap, +100 rep guards".
    public var summary: String {
        var parts: [String] = []
        if xp != 0 { parts.append("\(xp) xp") }
        if money != 0 { parts.append("\(money) money") }
        for item in items { parts.append(item.item + (item.count == 1 ? "" : " ×\(item.count)")) }
        if !choices.isEmpty { parts.append("one of " + choices.map { $0.item + ($0.count == 1 ? "" : " ×\($0.count)") }.joined(separator: " / ")) }
        for (faction, amount) in reputation.sorted(by: { $0.key < $1.key }) { parts.append("\(amount >= 0 ? "+" : "")\(amount) rep \(faction)") }
        if !loot.isEmpty { parts.append("a roll on \(loot)") }
        for flag in flags { parts.append("flag \(flag)") }
        return parts.isEmpty ? "nothing" : parts.joined(separator: ", ")
    }
}

/// A `.quest` file.
public struct QuestDefinition: Codable, Equatable, Sendable {
    /// What loot tables, phases, dialogues and other quests call it (default: the file name).
    public var id: String
    public var title: String
    /// The text the giver says when offering it.
    public var description: String
    /// The log's short summary ("Kill 5 wolves for Ilsa").
    public var summary: String
    /// What the turn-in NPC says.
    public var completion: String
    /// The item table its item ids come from (only for warnings; players use their inventory's).
    public var itemTable: String
    /// The NPC who offers it (name or tag; empty: anyone, anywhere, e.g. a shared or scripted quest).
    public var giver: String
    /// The NPC it is turned in to (empty: the giver; both empty: anywhere).
    public var turnIn: String
    /// A `.dialogue` that offers and completes it (event nodes `quest.accept` / `quest.turnIn` with args {quest}); for warnings and tools.
    public var dialogue: String
    public var objectives: [QuestObjective]
    // Prerequisites (all must hold):
    /// Quests (ids) the player must have turned in.
    public var prerequisites: [String]
    /// The lowest `level` stat (0: any).
    public var level: Int
    /// Classes (`Inventory.characterClass`) that may take it; empty: any.
    public var classes: [String]
    /// Factions (`Health.team`) that may take it; empty: any.
    public var factions: [String]
    /// Game flags the player must have (`world.setQuestFlag`; "!name": must not have).
    public var flags: [String]
    /// A stat formula over the player's stats that must be non-zero ("reputation.guards >= 100").
    public var requires: String
    /// The quest offered after this one is turned in (a chain).
    public var next: String
    /// Accept `next` right away at turn-in (no second conversation).
    public var autoAcceptNext: Bool
    /// May be done again after turning it in.
    public var repeatable: Bool
    /// May be done once per day (UTC; implies repeatable).
    public var daily: Bool
    /// Group members can be offered it (`world.shareQuest`).
    public var shareable: Bool
    public var rewards: QuestRewards

    public init(id: String = "", title: String = "", description: String = "", summary: String = "", completion: String = "", itemTable: String = "",
                giver: String = "", turnIn: String = "", dialogue: String = "", objectives: [QuestObjective] = [], prerequisites: [String] = [], level: Int = 0,
                classes: [String] = [], factions: [String] = [], flags: [String] = [], requires: String = "", next: String = "", autoAcceptNext: Bool = false,
                repeatable: Bool = false, daily: Bool = false, shareable: Bool = true, rewards: QuestRewards = QuestRewards()) {
        self.id = id
        self.title = title
        self.description = description
        self.summary = summary
        self.completion = completion
        self.itemTable = itemTable
        self.giver = giver
        self.turnIn = turnIn
        self.dialogue = dialogue
        self.objectives = objectives
        self.prerequisites = prerequisites
        self.level = level
        self.classes = classes
        self.factions = factions
        self.flags = flags
        self.requires = requires
        self.next = next
        self.autoAcceptNext = autoAcceptNext
        self.repeatable = repeatable
        self.daily = daily
        self.shareable = shareable
        self.rewards = rewards
    }

    private enum CodingKeys: String, CodingKey {
        case id, title, description, summary, completion, itemTable, giver, turnIn, dialogue, objectives, prerequisites, level, classes, factions, flags,
             requires, next, autoAcceptNext, repeatable, daily, shareable, rewards
    }

    private static func list(_ c: KeyedDecodingContainer<CodingKeys>, _ key: CodingKeys) throws -> [String] {
        if let list = try? c.decodeIfPresent([String].self, forKey: key) { return list }
        if let text = try c.decodeIfPresent(String.self, forKey: key) {
            return text.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
        }
        return []
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = QuestDefinition()
        self.init(id: try c.value(.id, d.id), title: try c.value(.title, d.title), description: try c.value(.description, d.description),
                  summary: try c.value(.summary, d.summary), completion: try c.value(.completion, d.completion), itemTable: try c.value(.itemTable, d.itemTable),
                  giver: try c.value(.giver, d.giver), turnIn: try c.value(.turnIn, d.turnIn), dialogue: try c.value(.dialogue, d.dialogue),
                  objectives: try c.value(.objectives, d.objectives), prerequisites: try Self.list(c, .prerequisites), level: try c.value(.level, d.level),
                  classes: try Self.list(c, .classes), factions: try Self.list(c, .factions), flags: try Self.list(c, .flags),
                  requires: try c.value(.requires, d.requires), next: try c.value(.next, d.next), autoAcceptNext: try c.value(.autoAcceptNext, d.autoAcceptNext),
                  repeatable: try c.value(.repeatable, d.repeatable), daily: try c.value(.daily, d.daily), shareable: try c.value(.shareable, d.shareable),
                  rewards: try c.value(.rewards, d.rewards))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        let d = QuestDefinition(), full = encoder.writesAbilityDefaults
        try c.encode(id, forKey: .id, unless: d.id, full)
        try c.encode(title, forKey: .title, unless: d.title, full)
        try c.encode(description, forKey: .description, unless: d.description, full)
        try c.encode(summary, forKey: .summary, unless: d.summary, full)
        try c.encode(completion, forKey: .completion, unless: d.completion, full)
        try c.encode(itemTable, forKey: .itemTable, unless: d.itemTable, full)
        try c.encode(giver, forKey: .giver, unless: d.giver, full)
        try c.encode(turnIn, forKey: .turnIn, unless: d.turnIn, full)
        try c.encode(dialogue, forKey: .dialogue, unless: d.dialogue, full)
        try c.encode(objectives, forKey: .objectives)
        try c.encode(prerequisites, forKey: .prerequisites, unless: d.prerequisites, full)
        try c.encode(level, forKey: .level, unless: d.level, full)
        try c.encode(classes, forKey: .classes, unless: d.classes, full)
        try c.encode(factions, forKey: .factions, unless: d.factions, full)
        try c.encode(flags, forKey: .flags, unless: d.flags, full)
        try c.encode(requires, forKey: .requires, unless: d.requires, full)
        try c.encode(next, forKey: .next, unless: d.next, full)
        try c.encode(autoAcceptNext, forKey: .autoAcceptNext, unless: d.autoAcceptNext, full)
        try c.encode(repeatable, forKey: .repeatable, unless: d.repeatable, full)
        try c.encode(daily, forKey: .daily, unless: d.daily, full)
        try c.encode(shareable, forKey: .shareable, unless: d.shareable, full)
        try c.encode(rewards, forKey: .rewards, unless: d.rewards, full)
    }

    public static func decode(_ data: Data) throws -> QuestDefinition { try AssetJSON.decoder().decode(QuestDefinition.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    /// The NPC it is turned in to ("" when anywhere).
    public var turnInNPC: String { turnIn.isEmpty ? giver : turnIn }
    /// The title to show (the id when empty).
    public var displayTitle: String { title.isEmpty ? id : title }
    /// Whether it can be done again after turning it in.
    public var isRepeatable: Bool { repeatable || daily }

    /// The quest's id for a file at `path` ("Quests/Wolf Cull.quest" → "Wolf Cull") when `id` is empty.
    public static func id(forPath path: String) -> String {
        let name = path.split(separator: "/").last.map(String.init) ?? path
        return name.hasSuffix(".quest") ? String(name.dropLast(6)) : name
    }

    /// "Wolf Cull: 2 objectives, from Ranger Ilsa, rewards 250 xp, 40 money, then peltsForIlsa".
    public var summaryLine: String {
        var parts = ["\(objectives.count) objective\(objectives.count == 1 ? "" : "s")"]
        if !giver.isEmpty { parts.append("from \(giver)") }
        if !turnIn.isEmpty, turnIn != giver { parts.append("turn in to \(turnIn)") }
        if !prerequisites.isEmpty { parts.append("after \(prerequisites.joined(separator: ", "))") }
        if level > 0 { parts.append("level \(level)+") }
        parts.append("rewards \(rewards.summary)")
        if !next.isEmpty { parts.append("then \(next)") }
        if daily { parts.append("daily") } else if repeatable { parts.append("repeatable") }
        return (displayTitle.isEmpty ? "" : "\(displayTitle): ") + parts.joined(separator: ", ")
    }

    /// One line per objective ("0: kill Wolf ×5"), then requirements and rewards.
    public var outline: [String] {
        var out = objectives.enumerated().map { "\($0.offset): \($0.element.summary)" }
        var needs: [String] = prerequisites.map { "after \($0)" }
        if level > 0 { needs.append("level \(level)") }
        if !classes.isEmpty { needs.append(classes.joined(separator: "/")) }
        if !factions.isEmpty { needs.append("faction " + factions.joined(separator: "/")) }
        needs += flags.map { $0.hasPrefix("!") ? "without flag \($0.dropFirst())" : "flag \($0)" }
        if !requires.isEmpty { needs.append("if \(requires)") }
        if !needs.isEmpty { out.append("requires: " + needs.joined(separator: ", ")) }
        out.append("rewards: " + rewards.summary)
        return out
    }

    /// Every item id it names (objectives and rewards).
    public var itemIDs: [String] {
        var out: [String] = []
        func add(_ id: String) { if !id.isEmpty, !out.contains(id) { out.append(id) } }
        for o in objectives { add(o.item) }
        for g in rewards.items + rewards.choices { add(g.item) }
        return out
    }

    /// Every entity name or tag it refers to (giver, turn-in, objective targets and areas).
    public var entityReferences: [String] {
        var out: [String] = []
        func add(_ name: String) { if !name.isEmpty, !out.contains(name) { out.append(name) } }
        add(giver)
        add(turnIn)
        for o in objectives {
            if o.type != .collect, o.type != .useItem, o.type != .event { add(o.target) }
            add(o.area)
        }
        return out
    }

    // MARK: Problems

    /// Problems with the quest on its own: no objectives, impossible counts, objectives missing
    /// what they need, formulas that don't parse, a chain to itself. `exists` checks a path (loot
    /// table, dialogue, item table); `items` an item id; `quests` a quest id.
    public func problems(exists: ((String) -> Bool)? = nil, items: ((String) -> Bool)? = nil, quests: ((String) -> Bool)? = nil) -> [String] {
        var out: [String] = []
        if objectives.isEmpty { out.append("no objectives: the quest is ready to turn in at once") }
        for (i, o) in objectives.enumerated() {
            let key = "objectives.\(i)"
            if o.count < 1 { out.append("\(key): count \(o.count) is below 1") }
            switch o.type {
            case .kill, .gather, .interact:
                if o.target.isEmpty { out.append("\(key): \(o.type.rawValue) needs a target") }
            case .collect, .useItem:
                if o.item.isEmpty { out.append("\(key): \(o.type.rawValue) needs an item") }
            case .deliver:
                if o.item.isEmpty { out.append("\(key): deliver needs an item") }
                if o.target.isEmpty, turnInNPC.isEmpty { out.append("\(key): deliver needs a target NPC (or a turn-in NPC)") }
            case .escort:
                if o.target.isEmpty { out.append("\(key): escort needs a target NPC") }
                if o.area.isEmpty { out.append("\(key): escort needs an area to reach") }
            case .reach:
                if o.area.isEmpty, o.position == nil { out.append("\(key): reach needs an area or a position") }
            case .event:
                if o.event.isEmpty { out.append("\(key): event needs an event name") }
            }
            if o.radius <= 0 { out.append("\(key): radius must be above 0") }
            if !o.item.isEmpty, let items, !items(o.item) { out.append("\(key): no item '\(o.item)' in the item table") }
        }
        if !objectives.isEmpty, objectives.allSatisfy(\.optional) { out.append("every objective is optional: the quest is ready at once") }
        if level < 0 { out.append("level is negative") }
        if !requires.isEmpty {
            do { _ = try StatFormula(requires) } catch { out.append("requires '\(requires)' doesn't parse: \(error)") }
        }
        if !id.isEmpty, next == id { out.append("next is the quest itself") }
        if !id.isEmpty, prerequisites.contains(id) { out.append("the quest is its own prerequisite") }
        if let quests {
            if !next.isEmpty, !quests(next) { out.append("next quest '\(next)' isn't in the project") }
            for p in prerequisites where !quests(p) { out.append("prerequisite '\(p)' isn't in the project") }
        }
        if autoAcceptNext, next.isEmpty { out.append("autoAcceptNext without a next quest") }
        let r = rewards
        if r.xp < 0 { out.append("rewards.xp is negative") }
        if r.money < 0 { out.append("rewards.money is negative") }
        for (i, g) in (r.items + r.choices).enumerated() where g.count < 1 || g.item.isEmpty {
            out.append("rewards: item \(i) \(g.item.isEmpty ? "has no item" : "count \(g.count) is below 1")")
        }
        if r.choices.count == 1 { out.append("rewards.choices has one item: put it in rewards.items") }
        if let items {
            for g in r.items + r.choices where !g.item.isEmpty && !items(g.item) { out.append("rewards: no item '\(g.item)' in the item table") }
        }
        if let exists {
            if !itemTable.isEmpty, !exists(itemTable) { out.append("itemTable '\(itemTable)' isn't in the project") }
            if !r.loot.isEmpty, !exists(r.loot) { out.append("rewards.loot '\(r.loot)' isn't in the project") }
            if !dialogue.isEmpty, !exists(dialogue) { out.append("dialogue '\(dialogue)' isn't in the project") }
        }
        return out
    }
}
