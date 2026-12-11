#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked quests (ACRO_NEEDS 12). The server owns every quest record:
//
// - A client asks with a numbered `QuestRequest` (accept, abandon, turnIn with a reward choice,
//   share, interact). The server checks it with the World API (requirements, log limit, the
//   giver or turn-in NPC within `quests.npcRange` and in the player's phase, readiness, the
//   reward choice, bag room) and replies `QuestReply`. A replayed number is refused.
// - The owner alone gets `QuestLogUpdate` (its log, progress, what it turned in, its flags)
//   whenever its record changes; nobody else is ever sent another player's quests.
// - Sharing sends `QuestOffer` to each group member who could take the quest; they accept it
//   with an ordinary accept request (the offer skips the giver check).
// - `interact` credits an interact / gather / deliver objective on an entity the player is near
//   and can see (until interactions are networked on their own).

// MARK: Messages

/// What a `QuestRequest` asks for.
public enum QuestOp: UInt8, Codable, CaseIterable, Sendable {
    case accept, abandon, turnIn, share, interact
}

/// Client → server: a quest action.
public struct QuestRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var op: QuestOp
    public var quest: String
    /// The NPC it talks to (accept, turnIn) or the entity it uses (interact).
    public var npc: EntityID?
    /// turnIn: the reward choice (-1: none).
    public var choice: Int32

    public init(request: UInt32, op: QuestOp, quest: String = "", npc: EntityID? = nil, choice: Int32 = -1) {
        self.request = request
        self.op = op
        self.quest = quest
        self.npc = npc
        self.choice = choice
    }
}

/// Server → the requesting client: done or refused.
public struct QuestReply: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var accepted: Bool
    /// A `QuestFailure` raw value ("" when accepted).
    public var failure: String
    public var message: String
    public var quest: String
    /// turnIn: what was given.
    public var granted: [String]
}

/// Server → the owner only: its quest record.
public struct QuestLogUpdate: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var owner: String
    public var revision: UInt64
    public var log: [QuestProgress]
    public var completed: [String: Int]
    public var lastCompleted: [String: Double]
    public var flags: [String]

    public init(_ record: PlayerQuests) {
        owner = record.owner
        revision = record.revision
        log = record.log
        completed = record.completed
        lastCompleted = record.lastCompleted
        flags = record.flags
    }

    public var record: PlayerQuests {
        PlayerQuests(owner: owner, revision: revision, log: log, completed: completed, lastCompleted: lastCompleted, flags: flags)
    }
}

/// Server → a group member: `from` shared `quest`; accept it with a `QuestRequest`.
public struct QuestOffer: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var quest: String
    public var from: String
}

// MARK: Server

/// Runs quest requests on the server and keeps each client's quest log current. Call `update()`
/// after each `world.update` (and after `messages.update`).
@MainActor
public final class NetQuestServer {
    public let messages: NetServerMessages
    public let world: World
    /// Sends inventory changes (rewards, taken items) before replies.
    public weak var inventory: NetInventoryServer?
    /// The longest quest id a request may carry.
    public var maxQuestLength = 128

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        public var refused = 0
        public var duplicates = 0
        public var logUpdates = 0
        public var offers = 0
    }
    public private(set) var stats = Stats()
    public var onResult: ((NetClientID, QuestRequest, QuestResult) -> Void)?

    private var lastRequest: [NetClientID: UInt32] = [:]
    private var sent: [NetClientID: (owner: String, revision: UInt64)] = [:]
    private var lastEvent: Int

    public init(messages: NetServerMessages, world: World, inventory: NetInventoryServer? = nil,
                rateLimit: NetRateLimit = NetRateLimit(perSecond: 10, burst: 20)) {
        self.messages = messages
        self.world = world
        self.inventory = inventory
        lastEvent = world.quests.lastSequence
        messages.on(QuestRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            try handle(request, context)
        }
    }

    private func handle(_ request: QuestRequest, _ context: NetMessageContext) throws {
        guard let player = context.player, world.isAlive(player), world.questOwner(of: player) != nil else {
            throw NetMessageRejected("no player entity with a quest owner (Inventory.owner)")
        }
        guard request.quest.utf8.count <= maxQuestLength else { throw NetMessageRejected("quest id too long") }
        let result: QuestResult
        if let last = lastRequest[context.client], request.request <= last {
            stats.duplicates += 1
            result = .refused(.duplicateRequest, "request \(request.request) was already handled", quest: request.quest)
        } else {
            lastRequest[context.client] = request.request
            result = run(request, player)
        }
        if result.succeeded { stats.accepted += 1 } else if result.failure != .duplicateRequest { stats.refused += 1 }
        onResult?(context.client, request, result)
        inventory?.sendChanges(to: context.client)
        sendLog(to: context.client, player: player)
        sendOffers()
        context.reply(QuestReply(request: request.request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "", message: result.message,
                                 quest: result.quest, granted: result.granted))
    }

    private func run(_ request: QuestRequest, _ player: Entity) -> QuestResult {
        let npc = request.npc.flatMap { world.entity(for: $0) }
        if request.npc != nil, npc == nil, request.op != .abandon, request.op != .share {
            return .refused(.notNearNPC, "that isn't here", quest: request.quest)
        }
        switch request.op {
        case .accept:
            return world.acceptQuest(request.quest, by: player, from: npc)
        case .abandon:
            return world.abandonQuest(request.quest, by: player)
        case .turnIn:
            return world.turnInQuest(request.quest, choice: request.choice >= 0 ? Int(request.choice) : nil, by: player, at: npc)
        case .share:
            return world.shareQuest(request.quest, by: player)
        case .interact:
            guard let npc, world.isVisible(npc, toPlayer: player) else { return .refused(.notNearNPC, "nothing to use there") }
            let reach = max(world.quests.npcRange, (world.get(Interactable.self, for: npc)?.range ?? 0) + 1)
            guard length(position(npc) - position(player)) <= reach else { return .refused(.notNearNPC, "too far away") }
            world.creditInteraction(npc, by: player)
            return QuestResult()
        }
    }

    private func position(_ entity: Entity) -> Vec3 {
        let m = world.worldMatrix(of: entity)
        return Vec3(m.c3.x, m.c3.y, m.c3.z)
    }

    /// Sends `client` its record when it changed since the last one sent.
    private func sendLog(to client: NetClientID, player: Entity) {
        guard let owner = world.questOwner(of: player) else { return }
        let record = world.questRecord(owner)
        if let last = sent[client], last.owner == owner, last.revision == record.revision { return }
        if messages.send(QuestLogUpdate(record), to: client) {
            sent[client] = (owner, record.revision)
            stats.logUpdates += 1
        }
    }

    /// Sends offers made since the last call to the members they were made to.
    private func sendOffers() {
        let events = Array(world.quests.events(after: lastEvent))
        lastEvent = world.quests.lastSequence
        let offers = events.filter { $0.kind == .offered }
        guard !offers.isEmpty else { return }
        var clients: [String: NetClientID] = [:]
        for (client, entity) in messages.players where messages.isVerified(client) {
            if let owner = world.questOwner(of: entity) { clients[owner] = client }
        }
        for offer in offers {
            guard let client = clients[offer.owner] else { continue }
            if messages.send(QuestOffer(quest: offer.quest, from: offer.text), to: client) { stats.offers += 1 }
        }
    }

    /// Sends changed quest logs (progress from kills, loot, places) and offers.
    public func update() {
        let players = messages.players
        for client in Set(sent.keys).union(lastRequest.keys) where players[client] == nil || !messages.isVerified(client) {
            sent[client] = nil
            lastRequest[client] = nil
        }
        sendOffers()
        for (client, player) in players.sorted(by: { $0.key < $1.key }) where messages.isVerified(client) && world.isAlive(player) {
            sendLog(to: client, player: player)
        }
    }
}

// MARK: Client

/// The client side of quests: sends requests and keeps the player's quest record (also as
/// `world.quests`' mirror, so `questStatus` and dialogue variables work on the client).
@MainActor
public final class NetQuestClient {
    public let messages: NetClientMessages
    public let world: World
    /// The player's record as the server last sent it.
    public private(set) var record: PlayerQuests?
    /// Quests group members shared, not yet accepted.
    public private(set) var offers: [QuestOffer] = []
    public private(set) var replies: [UInt32: QuestReply] = [:]

    public var onUpdate: ((PlayerQuests) -> Void)?
    public var onReply: ((QuestReply, QuestRequest) -> Void)?
    public var onOffer: ((QuestOffer) -> Void)?

    private var pending: [UInt32: QuestRequest] = [:]
    private var nextRequest: UInt32 = 1

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        world.quests.isAuthority = false
        messages.on(QuestLogUpdate.self) { [unowned self] update in
            guard update.revision >= (record?.revision ?? 0) || update.owner != record?.owner else { return }
            let r = update.record
            record = r
            world.quests.setMirror(r)
            offers.removeAll { o in r.log.contains { $0.quest == o.quest } }
            onUpdate?(r)
        }
        messages.on(QuestReply.self) { [unowned self] reply in
            replies[reply.request] = reply
            guard let request = pending.removeValue(forKey: reply.request) else { return }
            onReply?(reply, request)
        }
        messages.on(QuestOffer.self) { [unowned self] offer in
            offers.removeAll { $0.quest == offer.quest }
            offers.append(offer)
            onOffer?(offer)
        }
    }

    public var pendingRequests: Int { pending.count }

    /// Sends a quest request (numbered for you). Returns its number.
    @discardableResult
    public func send(_ op: QuestOp, quest: String = "", npc: EntityID? = nil, choice: Int? = nil) -> UInt32 {
        let request = QuestRequest(request: nextRequest, op: op, quest: quest, npc: npc, choice: Int32(clamping: choice ?? -1))
        nextRequest &+= 1
        return send(request)
    }

    /// Sends `request` as it is (tests replay requests this way).
    @discardableResult
    public func send(_ request: QuestRequest) -> UInt32 {
        if messages.send(request) { pending[request.request] = request }
        return request.request
    }

    @discardableResult public func accept(_ quest: String, from npc: EntityID? = nil) -> UInt32 { send(.accept, quest: quest, npc: npc) }
    @discardableResult public func abandon(_ quest: String) -> UInt32 { send(.abandon, quest: quest) }
    @discardableResult public func turnIn(_ quest: String, at npc: EntityID? = nil, choice: Int? = nil) -> UInt32 { send(.turnIn, quest: quest, npc: npc, choice: choice) }
    @discardableResult public func share(_ quest: String) -> UInt32 { send(.share, quest: quest) }
    @discardableResult public func interact(with entity: EntityID) -> UInt32 { send(.interact, npc: entity) }

    /// The quest's progress in the mirror.
    public func progress(of quest: String) -> QuestProgress? { record?.progress(of: quest) }
}
