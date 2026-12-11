#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

/// Imports a `.quest` file (EngineScene/Gameplay/Quests): checks that it decodes and warns about
/// problems on its own (no objectives, impossible counts, objectives missing what they need,
/// formulas that don't parse) and in the project (items missing from its `itemTable`, loot tables,
/// dialogues and item tables that aren't there, next and prerequisite quests no `.quest` file
/// defines, a dialogue without a `quest.accept` / `quest.turnIn` event for it). No objects: the
/// "quests" system reads the file again when it is reimported.
public struct QuestImporter: AssetImporter {
    public init() {}

    public var name: String { "quest" }
    public var fileExtensions: [String] { ["quest"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let quest: QuestDefinition
        do { quest = try QuestDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not a quest: \(AbilityDefinition.describe(error))")
        }
        let paths = context.assetsByPath
        for problem in quest.problems(exists: { DataTableImporter.exists($0, in: paths) }) { context.warn(problem) }
        return ImportedAsset()
    }
}

/// The project's quests by id (each `.quest` file's `id`, else its file name), rebuilt when a file changes.
@MainActor
final class QuestIndex {
    var signature: [AssetID: Int] = [:]
    var byID: [String: AssetID] = [:]
    var definitions: [AssetID: QuestDefinition] = [:]

    func refresh(_ database: AssetDatabase) {
        var now: [AssetID: Int] = [:]
        for record in database.allRecords where record.importer == QuestImporter().name { now[record.id] = database.revision(of: record.id) }
        guard now != signature else { return }
        signature = now
        byID = [:]
        var fresh: [AssetID: QuestDefinition] = [:]
        for (id, _) in now {
            guard let data = try? database.fileData(of: id), var quest = try? QuestDefinition.decode(data) else { continue }
            if quest.id.isEmpty { quest.id = QuestDefinition.id(forPath: database.path(of: id) ?? "") }
            fresh[id] = quest
        }
        definitions = fresh
        for (asset, quest) in fresh.sorted(by: { (database.path(of: $0.key) ?? "") < (database.path(of: $1.key) ?? "") }) where byID[quest.id] == nil {
            byID[quest.id] = asset
        }
    }

    private static var byDatabase: [ObjectIdentifier: (weak: WeakDatabase, index: QuestIndex)] = [:]

    final class WeakDatabase {
        weak var value: AssetDatabase?
        init(_ value: AssetDatabase) { self.value = value }
    }

    static func of(_ database: AssetDatabase) -> QuestIndex {
        let key = ObjectIdentifier(database)
        if let entry = byDatabase[key], entry.weak.value === database { return entry.index }
        byDatabase = byDatabase.filter { $0.value.weak.value != nil }
        let index = QuestIndex()
        byDatabase[key] = (WeakDatabase(database), index)
        return index
    }
}

extension AssetDatabase {
    public func isQuestFile(_ id: AssetID) -> Bool { record(id)?.importer == QuestImporter().name }

    /// The contents of the `.quest` asset `id` with its `id` filled in from the file name when
    /// empty (nil if it isn't one or can't be read).
    public func questContents(of id: AssetID) -> QuestDefinition? {
        guard isQuestFile(id), let data = try? fileData(of: id), var quest = try? QuestDefinition.decode(data) else { return nil }
        if quest.id.isEmpty { quest.id = QuestDefinition.id(forPath: path(of: id) ?? "") }
        return quest
    }

    /// The quest with id `questID` in the project (the first by path when two files share it).
    public func quest(id questID: String) -> QuestDefinition? {
        let index = QuestIndex.of(self)
        index.refresh(self)
        return index.byID[questID].flatMap { index.definitions[$0] }
    }

    /// The `.quest` file defining `questID`.
    public func questAsset(id questID: String) -> AssetID? {
        let index = QuestIndex.of(self)
        index.refresh(self)
        return index.byID[questID]
    }

    /// Every quest id in the project, sorted.
    public var questIDs: [String] {
        let index = QuestIndex.of(self)
        index.refresh(self)
        return index.byID.keys.sorted()
    }

    /// Quest ids defined by more than one file.
    public var duplicateQuestIDs: [String] {
        let index = QuestIndex.of(self)
        index.refresh(self)
        var seen: [String: Int] = [:]
        for quest in index.definitions.values { seen[quest.id, default: 0] += 1 }
        return seen.filter { $0.value > 1 }.map(\.key).sorted()
    }

    /// Writes `quest` to a new `.quest` file at `path` and imports it.
    @discardableResult
    public func createQuest(_ quest: QuestDefinition, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try quest.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Problems with `quest` as the project sees it: its own, items checked against its
    /// `itemTable`, referenced files, next and prerequisite quests, another file with its id, its
    /// dialogue's quest events, and `rewards.loot` / quest drops that aren't per-player.
    public func questProblems(_ quest: QuestDefinition, asset: AssetID? = nil) -> [String] {
        let catalog = quest.itemTable.isEmpty ? nil : itemCatalog(path: quest.itemTable)
        var out = quest.problems(exists: { [unowned self] in assetID(forTableValue: $0) != nil }, items: catalog.map { c in { c[$0] != nil } },
                                 quests: { [unowned self] in self.quest(id: $0) != nil })
        if let other = questAsset(id: quest.id), let asset, other != asset {
            out.append("another file (\(path(of: other) ?? "?")) has the quest id '\(quest.id)'")
        }
        if !quest.dialogue.isEmpty, let id = assetID(forTableValue: quest.dialogue), let dialogue = dialogueContents(of: id) {
            func names(_ event: String) -> Bool {
                dialogue.nodes.contains { $0.type == .event && $0.event == event && $0.args["quest"] == .string(quest.id) }
            }
            if !names(QuestDialogueBridge.acceptEvent) { out.append("dialogue '\(quest.dialogue)' has no \(QuestDialogueBridge.acceptEvent) event node for '\(quest.id)'") }
            if !names(QuestDialogueBridge.turnInEvent) { out.append("dialogue '\(quest.dialogue)' has no \(QuestDialogueBridge.turnInEvent) event node for '\(quest.id)'") }
        }
        return out
    }

    /// The `.loot` tables (path → per-player entries) that drop `item` for quest `questID`.
    public func questDropSources(quest questID: String, item: String) -> [String] {
        allRecords.filter { $0.importer == LootImporter().name }.compactMap { record in
            guard let table = lootTableContents(of: record.id) else { return nil }
            func has(_ entries: [LootEntry]) -> Bool { entries.contains { ($0.item == item && $0.quest == questID) || has($0.entries) } }
            return has(table.entries) ? record.path : nil
        }
    }
}

extension World {
    /// Points the world's quests at a project: `.quest` files by id, read again when they are
    /// reimported. `addGameplay` calls it.
    public func useQuests(from assets: @escaping () -> AssetDatabase?) {
        quests.definitionLoader = { id in assets()?.quest(id: id) }
        quests.allIDs = { assets()?.questIDs ?? [] }
    }
}

// MARK: Dialogue

/// What a dialogue's quest event asks for.
public struct QuestDialogueAction: Equatable, Sendable {
    public enum Op: String, Sendable { case accept, turnIn, abandon, share, event }
    public var op: Op
    public var quest: String
    /// turnIn: the reward choice.
    public var choice: Int?
    /// event: the event name.
    public var event: String
    /// The NPC whose dialogue sent it.
    public var npc: Entity
}

/// Links dialogues and quests for one player. `.dialogue` event nodes act on quests:
/// `quest.accept` {quest}, `quest.turnIn` {quest, choice}, `quest.abandon` {quest},
/// `quest.share` {quest} and `quest.event` {event} (a custom objective). The NPC is the entity
/// whose `DialoguePlayer` ran it, so the giver / turn-in checks apply. `update()` keeps the text
/// variables `quest.<id>` ("unavailable", "available", "active", "ready", "failed", "done") in
/// the dialogue system for conditions like `quest.wolfCull == "ready"` (declare them in the
/// dialogue so a conversation that loads later starts with them). On a client, `send` hands the
/// action to the network (`NetQuestClient`) instead of running it; the variables then come from
/// the client's mirror of the record.
@MainActor
public final class QuestDialogueBridge {
    public static let acceptEvent = "quest.accept"
    public static let turnInEvent = "quest.turnIn"
    public static let abandonEvent = "quest.abandon"
    public static let shareEvent = "quest.share"
    public static let customEvent = "quest.event"

    public let world: World
    public let player: Entity
    /// Runs actions elsewhere (a network client); nil runs them on this world.
    public var send: ((QuestDialogueAction) -> Void)?
    /// Every action seen and, when run here, its result.
    public private(set) var actions: [(QuestDialogueAction, QuestResult?)] = []
    private var listener: DialogueListener?
    private var shown: [String: DialogueValue] = [:]

    public init(world: World, player: Entity, send: ((QuestDialogueAction) -> Void)? = nil) {
        self.world = world
        self.player = player
        self.send = send
        listener = world.dialogues?.onEvent { [weak self] npc, event in self?.handle(npc, event) }
    }

    /// Stops listening.
    public func disconnect() {
        if let listener { world.dialogues?.removeListener(listener) }
        listener = nil
    }

    /// The action a dialogue event asks for (nil: not a quest event).
    public static func action(for event: DialogueEvent, npc: Entity) -> QuestDialogueAction? {
        func text(_ key: String) -> String {
            switch event.args[key] {
            case .string(let s): return s
            case .int(let n): return String(n)
            default: return ""
            }
        }
        var choice: Int?
        switch event.args["choice"] {
        case .int(let n): choice = Int(n)
        case .double(let d): choice = Int(d)
        case .string(let s): choice = Int(s)
        default: break
        }
        switch event.name {
        case acceptEvent: return QuestDialogueAction(op: .accept, quest: text("quest"), event: "", npc: npc)
        case turnInEvent: return QuestDialogueAction(op: .turnIn, quest: text("quest"), choice: choice, event: "", npc: npc)
        case abandonEvent: return QuestDialogueAction(op: .abandon, quest: text("quest"), event: "", npc: npc)
        case shareEvent: return QuestDialogueAction(op: .share, quest: text("quest"), event: "", npc: npc)
        case customEvent: return QuestDialogueAction(op: .event, quest: "", event: text("event"), npc: npc)
        default: return nil
        }
    }

    private func handle(_ npc: Entity, _ event: DialogueEvent) {
        guard let action = Self.action(for: event, npc: npc) else { return }
        if let send {
            send(action)
            actions.append((action, nil))
            return
        }
        actions.append((action, run(action)))
        update()
    }

    /// Runs `action` on this world as the player.
    @discardableResult
    public func run(_ action: QuestDialogueAction) -> QuestResult {
        switch action.op {
        case .accept: return world.acceptQuest(action.quest, by: player, from: action.npc)
        case .turnIn: return world.turnInQuest(action.quest, choice: action.choice, by: player, at: action.npc)
        case .abandon: return world.abandonQuest(action.quest, by: player)
        case .share: return world.shareQuest(action.quest, by: player)
        case .event:
            world.questEvent(action.event, by: player)
            return QuestResult()
        }
    }

    /// The `quest.<id>` variables as they stand.
    public func variables() -> [String: DialogueValue] {
        var out: [String: DialogueValue] = [:]
        for id in world.quests.ids { out["quest.\(id)"] = .text(world.questStatus(id, for: player).rawValue) }
        return out
    }

    /// Sets the `quest.<id>` variables that changed in the dialogue system. Call it each frame
    /// (or after quest changes); it runs after every action it runs itself.
    public func update() {
        guard let director = world.dialogues else { return }
        for (name, value) in variables() where shown[name] != value {
            shown[name] = value
            director.setVariable(name, value)
        }
    }
}

extension World {
    /// Links `player`'s quests to the dialogue system (see `QuestDialogueBridge`). Needs
    /// `addDialogueSystem` first; nil without it.
    @discardableResult
    public func connectQuestDialogues(player: Entity, send: ((QuestDialogueAction) -> Void)? = nil) -> QuestDialogueBridge? {
        guard dialogues != nil else { return nil }
        let bridge = QuestDialogueBridge(world: self, player: player, send: send)
        bridge.update()
        return bridge
    }
}
