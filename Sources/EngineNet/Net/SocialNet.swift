#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Networked social services (ACRO_NEEDS 18): chat, friends and ignores, groups and raids, guilds,
// custom channels, mail and the guild bank, server-authoritative over typed messages. The server
// side is a thin adapter over the world's `SocialNode` (EngineScene/Gameplay/Social), which talks
// to the social hub over a `SocialBus`:
//
// - A client's player entity (with an `Inventory.owner`) is logged in to the hub when it is
//   assigned, and out when it leaves.
// - Requests: `ChatSend` (a line on a channel), `SocialRequest` (friends, ignores, groups, guilds,
//   channels: a `SocialOp` with a target, text, value, flag and a guild rank), `MailRequest`
//   (send, list, read, take an item or the money, delete, return) and `GuildBankRequest` (open,
//   close, deposit, withdraw, money). Numbered per client: a replayed number is refused. Each gets
//   a `SocialReply` once the hub (or the node, for mail and bank) answered.
// - Everything the hub sends a character (chat lines, its friend list, group, member frames,
//   guild roster, channels, invitations, mute, new mail) goes to its client as a `SocialUpdate`,
//   in order; mail and the bank as `MailboxUpdate` and `GuildBankWindow`.
// - Interest management: each client's group members on this server are put in
//   `NetServer.relevantTo[client]`, so party frames and group members stay replicated at any distance.

// MARK: Messages

/// Client → server: a chat line.
public struct ChatSend: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var channel: ChatChannel
    /// A whisper's character name or a custom channel's name.
    public var target: String
    public var text: String
    public var links: [ChatLink]

    public init(request: UInt32, channel: ChatChannel, target: String = "", text: String, links: [ChatLink] = []) {
        self.request = request
        self.channel = channel
        self.target = target
        self.text = text
        self.links = links
    }
}

/// Client → server: a friends, ignore, group, guild or channel request.
public struct SocialRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var op: SocialOp
    public var target: String
    public var text: String
    public var value: Int
    public var flag: Bool
    public var rank: GuildRank?

    public init(request: UInt32, op: SocialOp, target: String = "", text: String = "", value: Int = 0, flag: Bool = false, rank: GuildRank? = nil) {
        self.request = request
        self.op = op
        self.target = target
        self.text = text
        self.value = value
        self.flag = flag
        self.rank = rank
    }
}

/// What a `MailRequest` asks for.
public enum MailOp: String, Codable, CaseIterable, Sendable {
    case list, send, read, takeItem, takeMoney, delete, returnToSender
}

/// An attachment: the whole stack at a bag slot, checked against the instance id the client saw.
public struct MailAttachment: Codable, Equatable, Sendable {
    public var location: ItemLocation
    public var expect: UInt64
    public init(_ location: ItemLocation, expect: UInt64 = 0) {
        self.location = location
        self.expect = expect
    }
}

/// Client → server: a mail action.
public struct MailRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var op: MailOp
    /// The letter (read, take, delete, return).
    public var mail: String
    /// send: the recipient's character name, subject, text, attachments, money and COD price.
    public var to: String
    public var subject: String
    public var body: String
    public var items: [MailAttachment]
    public var money: Int
    public var cod: Int
    /// takeItem: the attachment's index.
    public var index: Int

    public init(request: UInt32, op: MailOp, mail: String = "", to: String = "", subject: String = "", body: String = "", items: [MailAttachment] = [],
                money: Int = 0, cod: Int = 0, index: Int = 0) {
        self.request = request
        self.op = op
        self.mail = mail
        self.to = to
        self.subject = subject
        self.body = body
        self.items = items
        self.money = money
        self.cod = cod
        self.index = index
    }
}

/// What a `GuildBankRequest` asks for.
public enum GuildBankOp: String, Codable, CaseIterable, Sendable {
    case open, close, deposit, withdraw, money
}

/// Client → server: a guild bank action.
public struct GuildBankRequest: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var op: GuildBankOp
    public var tab: Int
    /// deposit: the bank slot (-1: the first free); withdraw: the slot to take from.
    public var slot: Int
    /// deposit: the bag slot.
    public var location: ItemLocation?
    /// The instance id the client saw (0: don't check).
    public var expect: UInt64
    /// withdraw: how many (0: the whole stack).
    public var count: Int
    /// money: deposit (positive) or withdraw (negative).
    public var money: Int

    public init(request: UInt32, op: GuildBankOp, tab: Int = 0, slot: Int = -1, location: ItemLocation? = nil, expect: UInt64 = 0, count: Int = 0,
                money: Int = 0) {
        self.request = request
        self.op = op
        self.tab = tab
        self.slot = slot
        self.location = location
        self.expect = expect
        self.count = count
        self.money = money
    }
}

/// Server → the requesting client: done or refused.
public struct SocialReply: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var request: UInt32
    public var accepted: Bool
    /// A `SocialFailure` raw value ("" when accepted).
    public var failure: String
    public var message: String
}

/// Server → one client: what the hub sent its character, in order (chat lines, lists, group,
/// member frames, guild, channels, invitations, mute, new mail).
public struct SocialUpdate: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    /// The character (its owner key) and the zone node it is on.
    public var owner: String
    public var node: String
    public var events: [SocialEvent]
}

/// Server → one client: its letters (after `list`, a mail action, or new mail while it looks).
public struct MailboxUpdate: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var mails: [Mail]
    public var unread: Int
}

/// Server → one client with the bank open: its guild's bank (nil: closed, or no guild).
public struct GuildBankWindow: NetMessage, Equatable {
    public static var netEncoding: NetMessageEncoding { .keyed }
    public var bank: GuildBank?
}

// MARK: Server

/// Social requests from clients, through the world's `SocialNode`. Call `update()` once per tick
/// after `messages.update` (and after `world.update`).
@MainActor
public final class NetSocialServer {
    public let messages: NetServerMessages
    public let world: World
    public var node: SocialNode { world.social }
    /// Sends inventory changes (mail, bank) before replies.
    public weak var inventory: NetInventoryServer?
    /// A connection's character name (a connect token's), else the player's `Name`.
    public var characterName: (NetClientID) -> String? = { _ in nil }
    /// The hard cap on any text a request carries (the hub's own limits are lower).
    public var maxTextLength = 4096
    /// Feed `NetServer.relevantTo` with group members.
    public var feedsRelevance = true

    public struct Stats: Equatable, Sendable {
        public var accepted = 0
        public var refused = 0
        public var duplicates = 0
        public var updates = 0
        public var events = 0
    }
    public private(set) var stats = Stats()
    public var onResult: ((NetClientID, SocialResult) -> Void)?
    /// Sees every chat line before it goes to the hub (GM slash commands, docs/LiveOps.md): a result
    /// answers the sender instead and the line isn't sent; nil lets it through.
    public var commandInterceptor: ((NetClientID, Entity, ChatChannel, String) -> SocialResult?)?
    /// Chat lines clients sent, per channel (metrics: chat volume).
    public private(set) var chatLines: [String: Int] = [:]

    private var owners: [NetClientID: String] = [:]
    private var clients: [String: NetClientID] = [:]
    private var lastRequest: [NetClientID: UInt32] = [:]
    private var pending: [UInt32: (client: NetClientID, request: UInt32)] = [:]
    private var bankOpen: Set<NetClientID> = []
    private var mailOpen: Set<NetClientID> = []
    private var relevance: [NetClientID: Set<Entity>] = [:]

    public init(messages: NetServerMessages, world: World, inventory: NetInventoryServer? = nil,
                rateLimit: NetRateLimit = NetRateLimit(perSecond: 10, burst: 20)) {
        self.messages = messages
        self.world = world
        self.inventory = inventory
        // Send what the hub delivers as soon as it arrives (it goes out with the server's next
        // network update), not at this server's next tick.
        world.social.onReceive = { [weak self] in self?.flushEvents() }
        messages.on(ChatSend.self, rateLimit: rateLimit) { [unowned self] request, context in
            let owner = try begin(request.request, context)
            guard request.text.utf8.count <= maxTextLength, request.target.utf8.count <= 128 else { throw NetMessageRejected("text too long") }
            guard let owner else { return }
            if let intercept = commandInterceptor, let player = context.player,
               let result = intercept(context.client, player, request.channel, request.text) {
                finish(context.client, request.request, result)
                return
            }
            chatLines[request.channel.rawValue, default: 0] += 1
            let nodeRequest = node.chat(request.channel, request.text, from: owner, to: request.target, links: request.links)
            answer(nodeRequest, request.request, context.client)
        }
        messages.on(SocialRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            let owner = try begin(request.request, context)
            guard request.text.utf8.count <= maxTextLength, request.target.utf8.count <= 128 else { throw NetMessageRejected("text too long") }
            guard let owner else { return }
            guard !SocialOp.nodeOnly.contains(request.op) else {
                finish(context.client, request.request, .refused(.notAllowed, "not a client request"))
                return
            }
            if request.op == .roll {
                // The node adds who is in range (the hub doesn't know positions).
                let parts = request.text.split(separator: "-").compactMap { Int($0) }
                let low = parts.count == 2 ? parts[0] : 1, high = parts.count == 2 ? parts[1] : parts.first ?? (request.value > 0 ? request.value : 100)
                answer(node.roll(as: owner, low: low, high: high), request.request, context.client)
                return
            }
            let nodeRequest = node.request(request.op, as: owner, target: request.target, text: request.text, value: request.value, flag: request.flag,
                                           rank: request.rank)
            answer(nodeRequest, request.request, context.client)
        }
        messages.on(MailRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            let owner = try begin(request.request, context)
            guard request.body.utf8.count <= maxTextLength, request.items.count <= 64 else { throw NetMessageRejected("letter too big") }
            guard let owner, let player = context.player else { return }
            let result: SocialResult
            switch request.op {
            case .list: result = SocialResult()
            case .send:
                result = node.sendMail(from: player, to: request.to, subject: request.subject, body: request.body,
                                       items: request.items.map { TradeItem($0.location, expect: $0.expect) }, money: request.money, cod: request.cod)
            case .read: result = node.readMail(request.mail, by: owner)
            case .takeItem: result = node.takeMailItem(request.mail, index: request.index, by: player)
            case .takeMoney: result = node.takeMailMoney(request.mail, by: player)
            case .delete: result = node.deleteMail(request.mail, by: owner)
            case .returnToSender: result = node.returnMail(request.mail, by: owner)
            }
            mailOpen.insert(context.client)
            inventory?.sendChanges(to: context.client)
            sendMailbox(to: context.client, owner: owner)
            finish(context.client, request.request, result)
        }
        messages.on(GuildBankRequest.self, rateLimit: rateLimit) { [unowned self] request, context in
            let owner = try begin(request.request, context)
            guard let owner, let player = context.player else { return }
            let result: SocialResult
            switch request.op {
            case .open:
                result = node.guilds[owner] == nil ? .refused(.notInGuild, "you aren't in a guild") : SocialResult()
                if result.succeeded { bankOpen.insert(context.client) }
            case .close:
                bankOpen.remove(context.client)
                result = SocialResult()
            case .deposit:
                guard let location = request.location else { throw NetMessageRejected("deposit needs a location") }
                result = node.depositToGuildBank(from: location, expect: request.expect, tab: request.tab, slot: request.slot >= 0 ? request.slot : nil,
                                                 by: player)
            case .withdraw:
                result = node.withdrawFromGuildBank(tab: request.tab, slot: request.slot, count: request.count > 0 ? request.count : nil,
                                                    expect: request.expect, by: player)
            case .money:
                result = node.moveGuildMoney(request.money, by: player)
            }
            inventory?.sendChanges(to: context.client)
            sendBank(to: context.client, owner: owner)
            finish(context.client, request.request, result)
        }
    }

    /// Checks the sender and its request number. Returns its character, or nil after replying
    /// `duplicateRequest` / `notLoggedIn`.
    private func begin(_ request: UInt32, _ context: NetMessageContext) throws -> String? {
        guard let player = context.player, world.isAlive(player) else { throw NetMessageRejected("no player entity") }
        if let last = lastRequest[context.client], request <= last {
            stats.duplicates += 1
            context.reply(SocialReply(request: request, accepted: false, failure: SocialFailure.duplicateRequest.rawValue,
                                      message: "request \(request) was already handled"))
            return nil
        }
        lastRequest[context.client] = request
        login(context.client, player)
        guard let owner = owners[context.client] else {
            finish(context.client, request, .refused(.notLoggedIn, "the player has no Inventory.owner"))
            return nil
        }
        return owner
    }

    /// Replies now when the hub already answered (in process), else when its answer arrives.
    private func answer(_ nodeRequest: UInt32, _ request: UInt32, _ client: NetClientID) {
        if let result = node.result(of: nodeRequest) {
            finish(client, request, result)
        } else {
            pending[nodeRequest] = (client, request)
        }
        flushEvents()
    }

    private func finish(_ client: NetClientID, _ request: UInt32, _ result: SocialResult) {
        if result.succeeded { stats.accepted += 1 } else { stats.refused += 1 }
        onResult?(client, result)
        flushEvents()
        messages.send(SocialReply(request: request, accepted: result.succeeded, failure: result.failure?.rawValue ?? "", message: result.message), to: client)
    }

    private func login(_ client: NetClientID, _ player: Entity) {
        guard let owner = node.owner(of: player) else { return }
        if owners[client] == owner, node.isOnline(owner) { return }
        if let old = owners[client], old != owner {
            node.logout(old)
            clients[old] = nil
        }
        owners[client] = owner
        clients[owner] = client
        node.login(player, name: characterName(client))
    }

    private func logout(_ client: NetClientID) {
        guard let owner = owners.removeValue(forKey: client) else { return }
        if clients[owner] == client { clients[owner] = nil }
        node.logout(owner)
        lastRequest[client] = nil
        bankOpen.remove(client)
        mailOpen.remove(client)
        if relevance.removeValue(forKey: client) != nil { messages.server.relevantTo[client] = nil }
    }

    /// `client`'s character moved to another zone server (ACRO_NEEDS 16): forget it here without
    /// logging it out at the hub (the next server's node logs it in).
    public func handOff(_ client: NetClientID) {
        guard let owner = owners.removeValue(forKey: client) else { return }
        if clients[owner] == client { clients[owner] = nil }
        node.forget(owner)
        lastRequest[client] = nil
        bankOpen.remove(client)
        mailOpen.remove(client)
        if relevance.removeValue(forKey: client) != nil { messages.server.relevantTo[client] = nil }
    }

    /// Logs players in and out, runs the node, sends what the hub sent and feeds interest
    /// management with group members. Call once per tick.
    public func update() {
        let players = messages.players
        for client in Array(owners.keys) where players[client] == nil || !messages.isVerified(client) || !world.isAlive(players[client]!) {
            logout(client)
        }
        for (client, player) in players.sorted(by: { $0.key < $1.key }) where messages.isVerified(client) && world.isAlive(player) {
            login(client, player)
        }
        node.update()
        flushEvents()
        if feedsRelevance {
            for (client, owner) in owners {
                let members = node.groupEntities(of: owner)
                guard relevance[client] != members else { continue }
                relevance[client] = members
                messages.server.relevantTo[client] = members.isEmpty ? nil : members
            }
        }
    }

    /// Sends each client the events its character got.
    private func flushEvents() {
        for owner in node.ownersWithEvents {
            let events = node.takeEvents(for: owner)
            guard let client = clients[owner] else { continue }
            var forward: [SocialEvent] = []
            var refreshBank = false
            var refreshMail = false
            for event in events {
                switch event {
                case .reply(let request, let failure, let message):
                    if let waiting = pending.removeValue(forKey: request) {
                        finish(waiting.client, waiting.request, SocialResult(failure: failure, message: message))
                    }
                case .guildBankChanged:
                    refreshBank = true
                case .mailArrived:
                    refreshMail = mailOpen.contains(client)
                    forward.append(event)
                case .guild(nil):
                    bankOpen.remove(client)
                    forward.append(event)
                default:
                    forward.append(event)
                }
            }
            if !forward.isEmpty, messages.send(SocialUpdate(owner: owner, node: node.id, events: forward), to: client) {
                stats.updates += 1
                stats.events += forward.count
            }
            if refreshBank, bankOpen.contains(client) { sendBank(to: client, owner: owner) }
            if refreshMail { sendMailbox(to: client, owner: owner) }
        }
    }

    private func sendMailbox(to client: NetClientID, owner: String) {
        let mails = node.mailbox(of: owner)
        messages.send(MailboxUpdate(mails: mails, unread: mails.filter { !$0.read }.count), to: client)
    }

    private func sendBank(to client: NetClientID, owner: String) {
        messages.send(GuildBankWindow(bank: bankOpen.contains(client) ? node.guildBank(of: owner) : nil), to: client)
    }

    /// The character a client plays (its owner key), once logged in.
    public func owner(of client: NetClientID) -> String? { owners[client] }
}

// MARK: Client

/// The client side of the social services: sends requests and mirrors what the server sends
/// (also into the client world's `world.social`, so the HUD's party and raid frames work).
@MainActor
public final class NetSocialClient {
    public let messages: NetClientMessages
    public let world: World
    /// The player's character and its zone node (from the server).
    public private(set) var owner = ""
    public private(set) var node = ""
    /// Chat lines, oldest first (the last `chatCapacity`).
    public private(set) var chat: [ChatMessage] = []
    public var chatCapacity = 500
    public private(set) var friends: [FriendView] = []
    public private(set) var ignores: [FriendView] = []
    public private(set) var group: SocialGroup?
    public private(set) var statuses: [String: GroupMemberStatus] = [:]
    public private(set) var guild: GuildView?
    public private(set) var channels: [ChannelView] = []
    public private(set) var groupInvite: (from: String, group: String)?
    public private(set) var guildInvite: (from: String, guild: String)?
    public private(set) var mutedUntil: Double = 0
    public private(set) var mailbox: [Mail] = []
    public private(set) var unreadMail = 0
    public private(set) var newMail = 0
    public private(set) var bank: GuildBank?
    public private(set) var replies: [UInt32: SocialReply] = [:]
    /// Queues, a pending queue pop, the instance it is in, raid saves, arena ratings (ACRO_NEEDS 17).
    public private(set) var instance = InstancePlayerState()

    public var onChat: ((ChatMessage) -> Void)?
    public var onEvent: ((SocialEvent) -> Void)?
    public var onReply: ((SocialReply) -> Void)?

    private var nextRequest: UInt32 = 1
    private var pending: Set<UInt32> = []

    public init(messages: NetClientMessages, world: World) {
        self.messages = messages
        self.world = world
        messages.on(SocialUpdate.self) { [unowned self] update in
            owner = update.owner
            node = update.node
            world.social.mirrorNode = update.node
            for event in update.events { apply(event) }
        }
        messages.on(SocialReply.self) { [unowned self] reply in
            replies[reply.request] = reply
            pending.remove(reply.request)
            onReply?(reply)
        }
        messages.on(MailboxUpdate.self) { [unowned self] update in
            mailbox = update.mails
            unreadMail = update.unread
        }
        messages.on(GuildBankWindow.self) { [unowned self] window in bank = window.bank }
    }

    private func apply(_ event: SocialEvent) {
        switch event {
        case .chat(let message):
            chat.append(message)
            if chat.count > chatCapacity { chat.removeFirst(chat.count - chatCapacity) }
            onChat?(message)
        case .friends(let f, let i):
            friends = f
            ignores = i
        case .group(let g):
            group = g
            groupInvite = nil
            if g == nil { statuses.removeAll() }
        case .groupInvite(let from, let g): groupInvite = (from, g)
        case .memberStatus(let list): for s in list { statuses[s.owner] = s }
        case .guild(let g):
            guild = g
            guildInvite = nil
            if g == nil { bank = nil }
        case .guildInvite(let from, let g): guildInvite = (from, g)
        case .channels(let list): channels = list
        case .mailArrived: newMail += 1
        case .muted(let until, _): mutedUntil = until
        case .instance(let e): instance.apply(e)
        case .reply, .guildBankChanged: break
        }
        if !owner.isEmpty { world.social.apply(event, for: owner) }
        onEvent?(event)
    }

    public var pendingRequests: Int { pending.count }

    private func number() -> UInt32 {
        defer { nextRequest &+= 1 }
        return nextRequest
    }

    @discardableResult
    private func send<M: NetMessage>(_ message: M, _ request: UInt32) -> UInt32 {
        if messages.send(message) { pending.insert(request) }
        return request
    }

    /// Says `text` on `channel` (`target`: a whisper's name or a custom channel). Returns the request number.
    @discardableResult
    public func say(_ text: String, on channel: ChatChannel = .say, to target: String = "", links: [ChatLink] = []) -> UInt32 {
        let n = number()
        return send(ChatSend(request: n, channel: channel, target: target, text: text, links: links), n)
    }

    @discardableResult
    public func whisper(_ name: String, _ text: String) -> UInt32 { say(text, on: .whisper, to: name) }

    /// A friends, ignore, group, guild or channel request.
    @discardableResult
    public func request(_ op: SocialOp, target: String = "", text: String = "", value: Int = 0, flag: Bool = false, rank: GuildRank? = nil) -> UInt32 {
        let n = number()
        return send(SocialRequest(request: n, op: op, target: target, text: text, value: value, flag: flag, rank: rank), n)
    }

    // Instances and queues (ACRO_NEEDS 17): the replies come as `SocialReply`, the state in `instance`.

    /// Joins a queue: "dungeon", "dungeon:<map>", "battleground:<map>", "arena:2". `roles`: this
    /// character's; `memberRoles`: "Name=tank,Name=healer" for its group (dps when missing).
    @discardableResult
    public func joinQueue(_ queue: String, roles: InstanceRole = .dps, memberRoles: String = "") -> UInt32 {
        request(.queueJoin, target: memberRoles, text: queue, value: roles.rawValue)
    }

    /// Leaves `queue` (empty: every queue).
    @discardableResult
    public func leaveQueue(_ queue: String = "") -> UInt32 { request(.queueLeave, text: queue) }

    /// Answers the group's ready check (a queue pop's too).
    @discardableResult
    public func readyCheck(ready: Bool) -> UInt32 { request(.groupReadyAnswer, flag: ready) }

    /// Back out of the instance the character is in (to where it came from).
    @discardableResult
    public func leaveInstance() -> UInt32 { request(.instanceLeave) }

    /// Resets the group's dungeons (the leader, with nobody inside).
    @discardableResult
    public func resetInstances() -> UInt32 { request(.instanceReset) }

    /// Extends (or stops extending) the raid save for `map`.
    @discardableResult
    public func extendLockout(_ map: String, extend: Bool = true) -> UInt32 { request(.lockoutExtend, text: map, flag: extend) }

    /// Asks for the current instance, raid saves, queues and deserter state (they arrive in `instance`).
    @discardableResult
    public func instanceInfo() -> UInt32 { request(.instanceInfo) }

    /// A mail request (`request.request` is replaced by the next number).
    @discardableResult
    public func mail(_ request: MailRequest) -> UInt32 {
        var r = request
        r.request = number()
        return send(r, r.request)
    }

    @discardableResult
    public func sendMail(to name: String, subject: String = "", body: String = "", items: [MailAttachment] = [], money: Int = 0, cod: Int = 0) -> UInt32 {
        mail(MailRequest(request: 0, op: .send, to: name, subject: subject, body: body, items: items, money: money, cod: cod))
    }

    /// A guild bank request (`request.request` is replaced by the next number).
    @discardableResult
    public func bank(_ request: GuildBankRequest) -> UInt32 {
        var r = request
        r.request = number()
        return send(r, r.request)
    }

    /// Sends a request as it is (tests replay numbers this way).
    @discardableResult
    public func sendRaw<M: NetMessage>(_ message: M) -> Bool { messages.send(message) }
}
