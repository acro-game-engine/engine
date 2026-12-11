#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The seam between zone servers and the social hub (ACRO_NEEDS 18, ready for 16).
//
// A zone server's `SocialNode` (`world.social`) hosts the characters playing on it. It never
// changes groups, guild rosters, friends or channels itself: it sends a `SocialCommand` to the
// hub ("Doug whispers Ilsa: hi", "Doug invites Ilsa") and the hub, the single owner of that state,
// answers with `SocialDelivery`s addressed to characters, which the bus carries to the node
// hosting each of them. Everything on the bus is Codable and addressed by node id, so:
//
// - in one process (now): `InProcessSocialBus` hands envelopes over directly (optionally through
//   JSON, as a process boundary would, and with a simulated latency); a server makes its own hub,
//   or several servers in one process share one hub and bus;
// - across processes (item 16): a bus over Postgres LISTEN/NOTIFY or a small broker implements the
//   same three calls; the hub runs in the world service (or one elected zone server) and the
//   nodes in the zone servers. Nothing else changes: a whisper from zone A to a character on
//   zone B is command → hub → delivery to B's node either way.
//
// Item-moving operations (mail attachments, guild bank) don't go through the hub: the zone node
// hosting the character commits them itself, inventory and social record in one store
// transaction with revision checks, then tells the hub so it can notify the others.

/// What a node asks the hub to do.
public enum SocialOp: String, Codable, CaseIterable, Sendable {
    // Presence (nodes only)
    case login, logout, presence, memberStatus
    // Chat
    case chat, mute, unmute, leaveTrade, joinTrade, roll
    // A system line to everyone online (game masters and the server, `SocialNode.announce`; never a client)
    case announce
    // Friends and ignores
    case addFriend, removeFriend, friendNote, addIgnore, removeIgnore
    // Groups
    case groupInvite, groupAccept, groupDecline, groupLeave, groupKick, groupPromote, groupAssistant, groupConvertToRaid, groupMove, groupLootMode
    case groupReadyCheck, groupReadyAnswer
    // Guilds
    case guildCreate, guildInvite, guildAccept, guildDecline, guildLeave, guildKick, guildPromote, guildDemote, guildSetLeader, guildMotd, guildInfo
    case guildNote, guildOfficerNote, guildSetRank, guildAddRank, guildRemoveRank, guildDisband
    // Custom channels
    case channelJoin, channelLeave, channelPassword, channelModerator, channelUnmoderator, channelKick, channelBan, channelUnban, channelOwner
    // Notifications from a node after it committed something itself (nodes only)
    case mailSent, guildBankChanged
    // Instances and queues (ACRO_NEEDS 17), answered by the `InstanceDirector` beside the hub.
    // `instanceEnter` (text: the map) is sent by a zone server when the character walks into an
    // `InstancePortal`. `queueJoin`: text "dungeon", "dungeon:<map>", "battleground:<map>",
    // "arena:2"; value the roles (InstanceRole bits); target "Name=roles,…" for group members.
    // `lockoutExtend`: text the map, flag extend (false: undo). `queueLeave`: text the queue (empty: all).
    case instanceEnter, instanceLeave, instanceReset, instanceInfo, lockoutList, lockoutExtend, queueJoin, queueLeave, queueStatus

    /// Ops a node sends on its own, never on a client's behalf.
    public static let nodeOnly: Set<SocialOp> = [.login, .logout, .presence, .memberStatus, .mailSent, .guildBankChanged, .announce, .instanceEnter]

    /// The instance and queue ops (the hub hands them to its `instanceHandler`).
    public static let instanceOps: Set<SocialOp> = [.instanceEnter, .instanceLeave, .instanceReset, .instanceInfo, .lockoutList, .lockoutExtend,
                                                    .queueJoin, .queueLeave, .queueStatus]
}

/// A request from a node to the hub, about one character (`owner`).
public struct SocialCommand: Codable, Equatable, Sendable {
    public var op: SocialOp
    /// The node's request number; the hub answers it with `SocialEvent.reply` (0: no answer wanted).
    public var request: UInt32
    public var owner: String
    /// A character name, a channel or guild name, a group member's name.
    public var target: String
    public var text: String
    public var value: Int
    public var flag: Bool
    public var presence: SocialPresence?
    public var chat: ChatMessage?
    /// say / yell / emote: the owners in range, which only the speaker's node knows.
    public var audience: [String]?
    public var statuses: [GroupMemberStatus]?
    public var rank: GuildRank?

    public init(op: SocialOp, request: UInt32 = 0, owner: String, target: String = "", text: String = "", value: Int = 0, flag: Bool = false,
                presence: SocialPresence? = nil, chat: ChatMessage? = nil, audience: [String]? = nil, statuses: [GroupMemberStatus]? = nil,
                rank: GuildRank? = nil) {
        self.op = op
        self.request = request
        self.owner = owner
        self.target = target
        self.text = text
        self.value = value
        self.flag = flag
        self.presence = presence
        self.chat = chat
        self.audience = audience
        self.statuses = statuses
        self.rank = rank
    }
}

/// Something a character should hear about.
public enum SocialEvent: Codable, Equatable, Sendable {
    /// The answer to the character's request `request` (its node's number).
    case reply(request: UInt32, failure: SocialFailure?, message: String)
    case chat(ChatMessage)
    /// The character's friend and ignore lists (whole).
    case friends(friends: [FriendView], ignores: [FriendView])
    /// The character's group (nil: none).
    case group(SocialGroup?)
    case groupInvite(from: String, group: String)
    /// Group members' frames (changed ones).
    case memberStatus([GroupMemberStatus])
    /// The character's guild (nil: none).
    case guild(GuildView?)
    case guildInvite(from: String, guild: String)
    /// The custom channels the character is in.
    case channels([ChannelView])
    /// A letter arrived.
    case mailArrived(from: String)
    /// The guild bank changed (open bank windows refresh).
    case guildBankChanged(guild: String)
    /// Muted until (wall clock; 0: unmuted).
    case muted(until: Double, reason: String)
    /// Instances and queues (ACRO_NEEDS 17).
    case instance(InstanceEvent)
}

/// Events for characters, as the hub sends them to a node.
public struct SocialDelivery: Codable, Equatable, Sendable {
    public var owner: String
    public var events: [SocialEvent]
    public init(owner: String, events: [SocialEvent]) {
        self.owner = owner
        self.events = events
    }
}

/// What crosses the bus: commands to the hub, or deliveries to a node.
public struct SocialEnvelope: Codable, Equatable, Sendable {
    public var from: String
    public var to: String
    /// Wall-clock time it was sent (latency measurements).
    public var sent: Double
    public var commands: [SocialCommand]
    public var deliveries: [SocialDelivery]
    /// Between the instance director and the instance hosts (ACRO_NEEDS 17).
    public var instance: [InstanceBusMessage]?

    public init(from: String, to: String, sent: Double = 0, commands: [SocialCommand] = [], deliveries: [SocialDelivery] = [],
                instance: [InstanceBusMessage]? = nil) {
        self.from = from
        self.to = to
        self.sent = sent
        self.commands = commands
        self.deliveries = deliveries
        self.instance = instance
    }
}

/// The hub's address on a bus.
public let socialHubAddress = "hub"

/// Carries envelopes between the hub and zone nodes. In process now; a cross-process
/// implementation (item 16: Postgres LISTEN/NOTIFY or a broker) has the same three calls and
/// delivers on the main actor, in order per sender.
@MainActor
public protocol SocialBus: AnyObject {
    /// Delivers envelopes addressed to `node` to `receive`.
    func attach(_ node: String, receive: @escaping @MainActor (SocialEnvelope) -> Void)
    func detach(_ node: String)
    /// Sends `envelope` to `envelope.to` (dropped when nobody is attached there).
    func send(_ envelope: SocialEnvelope)
    /// Delivers what arrived from other processes (a cross-process bus queues it off the main
    /// actor). `SocialNode.update` calls it every tick; a hub process calls it in its loop.
    func poll()
}

extension SocialBus {
    public func poll() {}
}

/// The in-process bus: hands envelopes over on the main actor, in order. With `latency` 0 an
/// envelope is delivered at once (after the one being delivered, if any); with a latency it waits
/// for `update(time:)` past its due time, like a broker between processes would.
@MainActor
public final class InProcessSocialBus: SocialBus {
    /// Seconds each envelope takes (0: immediate).
    public var latency: Double = 0
    /// Round trip every envelope through JSON, as crossing a process would (proves it is Codable).
    public var encodes = true
    public struct Stats: Equatable, Sendable {
        public var envelopes = 0
        public var bytes = 0
        public var dropped = 0
    }
    public private(set) var stats = Stats()

    private var receivers: [String: @MainActor (SocialEnvelope) -> Void] = [:]
    private var queue: [(due: Double, envelope: SocialEnvelope)] = []
    private var delivering = false
    private var now: Double = 0

    public init(latency: Double = 0) { self.latency = latency }

    public var nodes: [String] { receivers.keys.sorted() }

    public func attach(_ node: String, receive: @escaping @MainActor (SocialEnvelope) -> Void) { receivers[node] = receive }
    public func detach(_ node: String) { receivers[node] = nil }

    public func send(_ envelope: SocialEnvelope) {
        var envelope = envelope
        if encodes {
            do {
                let data = try JSONEncoder().encode(envelope)
                stats.bytes += data.count
                envelope = try JSONDecoder().decode(SocialEnvelope.self, from: data)
            } catch {
                stats.dropped += 1
                return
            }
        }
        queue.append((now + latency, envelope))
        if latency <= 0 { drain() }
    }

    /// Delivers envelopes due by `time` (with a latency). Call once per tick.
    public func update(time: Double) {
        now = time
        drain()
    }

    private func drain() {
        guard !delivering else { return }
        delivering = true
        defer { delivering = false }
        while let i = queue.firstIndex(where: { $0.due <= now || latency <= 0 }) {
            let (_, envelope) = queue.remove(at: i)
            guard let receive = receivers[envelope.to] else {
                stats.dropped += 1
                continue
            }
            stats.envelopes += 1
            receive(envelope)
        }
    }

    /// Envelopes waiting for their due time.
    public var pending: Int { queue.count }
}
