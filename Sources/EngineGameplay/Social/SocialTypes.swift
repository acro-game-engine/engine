#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Social services (ACRO_NEEDS 18): the data the social hub, the zone nodes and the clients share.
// Characters are named by their owner key (`Inventory.owner`, "character-42") and shown by their
// character name. Everything here is Codable: it crosses the `SocialBus` (in process now, between
// processes with item 16) and the network (EngineNet/Net/SocialNet.swift).

// MARK: Chat

/// A chat channel.
public enum ChatChannel: String, Codable, CaseIterable, Sendable {
    /// Characters within `SocialSettings.sayRange` of the speaker (on its zone server).
    case say
    /// Within `yellRange`.
    case yell
    /// Within `sayRange`: "Doug waves."
    case emote
    /// One character, by name, on any zone server.
    case whisper
    /// The speaker's group (a raid's whole raid).
    case party
    /// The speaker's raid.
    case raid
    /// Guild members who may listen (`GuildPermissions.guildChatListen`).
    case guild
    /// Guild officers (`officerChatListen`).
    case officer
    /// Everyone online in the speaker's zone.
    case zone
    /// Everyone online in the speaker's zone who hasn't left trade.
    case trade
    /// A custom channel the speaker joined (`ChatMessage.channelName`).
    case custom
    /// Notices from the server ("Ilsa has come online.").
    case system
}

/// A link in a chat line (an item, a player, a quest). Opaque to the server: it checks sizes only;
/// the chat UI (ACRO_NEEDS 28) gives them meaning.
public struct ChatLink: Codable, Equatable, Sendable {
    /// "item", "player", "quest", "achievement"…
    public var kind: String
    public var id: String
    /// The text shown ("[Axe of Kings]").
    public var text: String
    /// Anything else the UI needs (an item's properties as JSON…).
    public var data: String

    public init(kind: String, id: String, text: String = "", data: String = "") {
        self.kind = kind
        self.id = id
        self.text = text
        self.data = data
    }
}

/// One chat line as a client shows it: what the chat UI (item 28) renders.
public struct ChatMessage: Codable, Equatable, Sendable {
    /// The hub's sequence number (unique per hub).
    public var id: UInt64
    public var channel: ChatChannel
    /// A custom channel's name, the zone of zone / trade chat, else "".
    public var channelName: String
    /// The speaker's character name ("" for system notices).
    public var sender: String
    public var senderOwner: String
    public var senderFaction: String
    /// A whisper's recipient (on the speaker's own copy, `echo`).
    public var target: String
    public var text: String
    /// Server wall-clock time (seconds since 1970).
    public var time: Double
    public var links: [ChatLink]
    /// The listener doesn't speak the speaker's language: `text` is gibberish.
    public var scrambled: Bool
    /// The speaker's own copy of its whisper ("To Ilsa: …").
    public var echo: Bool
    /// The speaker is a game master.
    public var gameMaster: Bool

    public init(id: UInt64 = 0, channel: ChatChannel, channelName: String = "", sender: String = "", senderOwner: String = "", senderFaction: String = "",
                target: String = "", text: String, time: Double = 0, links: [ChatLink] = [], scrambled: Bool = false, echo: Bool = false,
                gameMaster: Bool = false) {
        self.id = id
        self.channel = channel
        self.channelName = channelName
        self.sender = sender
        self.senderOwner = senderOwner
        self.senderFaction = senderFaction
        self.target = target
        self.text = text
        self.time = time
        self.links = links
        self.scrambled = scrambled
        self.echo = echo
        self.gameMaster = gameMaster
    }

    /// One line of plain text ("[Party] Doug: hi", "Doug waves.", "To Ilsa: hi").
    public var plainText: String {
        switch channel {
        case .emote: return "\(sender) \(text)"
        case .system: return text
        case .whisper: return echo ? "To \(target): \(text)" : "\(sender) whispers: \(text)"
        case .say: return "\(sender) says: \(text)"
        case .yell: return "\(sender) yells: \(text)"
        case .custom, .zone, .trade: return "[\(channelName.isEmpty ? channel.rawValue : channelName)] \(sender): \(text)"
        default: return "[\(channel.rawValue.capitalized)] \(sender): \(text)"
        }
    }
}

// MARK: Results

/// Why a social request was refused.
public enum SocialFailure: String, Codable, CaseIterable, Sendable, Error {
    case badRequest, duplicateRequest, notLoggedIn
    /// No character by that name (or not online, for things that need them online).
    case notFound, offline
    /// The other character ignores the requester.
    case ignored
    case muted, rateLimited, spam, tooLong, empty
    /// Not allowed between factions, or a reserved name.
    case notAllowed
    case notInGroup, notLeader, groupFull, alreadyInGroup, noInvite
    case notInGuild, alreadyInGuild, noPermission, nameTaken, badName, rankTooHigh
    case notInChannel, wrongPassword, banned
    /// Instances and queues: a raid save elsewhere, the deserter debuff, the wrong level, (not)
    /// queued, no such instance, nothing to host it.
    case locked, deserter, levelRange, queued, notQueued, noInstance, unavailable
    case listFull
    case noMail, mailboxFull, codUnpaid
    case notEnoughMoney, inventory, bankFull, limitReached, bankBusy
    case storeFailed
}

/// What a social request did.
public struct SocialResult: Equatable, Sendable {
    public var failure: SocialFailure?
    public var message: String
    public init(failure: SocialFailure? = nil, message: String = "") {
        self.failure = failure
        self.message = message
    }
    public static func refused(_ failure: SocialFailure, _ message: String) -> SocialResult { SocialResult(failure: failure, message: message) }
    public var succeeded: Bool { failure == nil }
}

// MARK: Presence and friends

/// Who is online where: what a zone node tells the hub about a character it hosts.
public struct SocialPresence: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    /// The zone node (server) hosting the character.
    public var node: String
    public var zone: String
    /// Faction (`Health.team`): language and cross-faction rules.
    public var faction: String
    public var level: Int
    public var characterClass: String
    public var gameMaster: Bool

    public init(owner: String, name: String, node: String = "", zone: String = "", faction: String = "", level: Int = 1, characterClass: String = "",
                gameMaster: Bool = false) {
        self.owner = owner
        self.name = name
        self.node = node
        self.zone = zone
        self.faction = faction
        self.level = level
        self.characterClass = characterClass
        self.gameMaster = gameMaster
    }
}

/// A friend or ignored character as its list shows it.
public struct FriendView: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    public var note: String
    public var online: Bool
    public var level: Int
    public var characterClass: String
    public var zone: String
    public init(owner: String, name: String, note: String = "", online: Bool = false, level: Int = 0, characterClass: String = "", zone: String = "") {
        self.owner = owner
        self.name = name
        self.note = note
        self.online = online
        self.level = level
        self.characterClass = characterClass
        self.zone = zone
    }
}

/// An entry of a friend or ignore list (stored).
public struct SocialListEntry: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    public var note: String
    public init(owner: String, name: String, note: String = "") {
        self.owner = owner
        self.name = name
        self.note = note
    }
}

/// A character's stored social state: name, friends, ignores, joined channels, mute, guild.
public struct SocialCharacterRecord: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    public var friends: [SocialListEntry] = []
    public var ignores: [SocialListEntry] = []
    /// Custom channels joined (their keys), rejoined at login.
    public var channels: [String] = []
    /// Left the trade channel.
    public var leftTrade = false
    /// Muted until this wall-clock time (a game master's mute or the spam filter's).
    public var mutedUntil: Double = 0
    public var mutedReason = ""
    /// The guild id ("" none).
    public var guild = ""
    public var level = 1
    public var characterClass = ""
    public var faction = ""
    public var zone = ""
    public var lastOnline: Double = 0
    public var revision: UInt64 = 0

    public init(owner: String, name: String) {
        self.owner = owner
        self.name = name
    }
}

// MARK: Groups

/// A member of a group or raid.
public struct SocialGroupMember: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    /// The raid subgroup, 1…`raidGroups` (1 in a party).
    public var subgroup: Int
    /// A raid assistant (may invite, kick non-leaders, move members, start ready checks).
    public var assistant: Bool
    public var online: Bool
    public init(owner: String, name: String, subgroup: Int = 1, assistant: Bool = false, online: Bool = true) {
        self.owner = owner
        self.name = name
        self.subgroup = subgroup
        self.assistant = assistant
        self.online = online
    }
}

/// A ready check in progress.
public struct ReadyCheckState: Codable, Equatable, Sendable {
    public var id: UInt32
    /// Who started it (owner).
    public var by: String
    public var started: Double
    public var expires: Double
    /// Answers so far (owner → ready); missing ones are waiting (and count as not ready at the end).
    public var answers: [String: Bool]
    public var finished: Bool
}

/// A group or raid: members, leader, loot rules, ready check. The hub owns it; zone nodes derive
/// their worlds' `LootGroup` from it.
public struct SocialGroup: Codable, Equatable, Sendable {
    public var id: String
    public var leader: String
    public var members: [SocialGroupMember]
    public var raid: Bool
    public var lootMode: LootMode
    public var threshold: ItemQuality
    public var masterLooter: String
    public var readyCheck: ReadyCheckState?

    public init(id: String, leader: String, members: [SocialGroupMember], raid: Bool = false, lootMode: LootMode = .needBeforeGreed,
                threshold: ItemQuality = .uncommon, masterLooter: String = "", readyCheck: ReadyCheckState? = nil) {
        self.id = id
        self.leader = leader
        self.members = members
        self.raid = raid
        self.lootMode = lootMode
        self.threshold = threshold
        self.masterLooter = masterLooter
        self.readyCheck = readyCheck
    }

    public func member(_ owner: String) -> SocialGroupMember? { members.first { $0.owner == owner } }
    public var owners: [String] { members.map(\.owner) }

    /// The loot group loot rolls use (`World.setLootGroup`), keeping `nextRoundRobin`.
    public func lootGroup(nextRoundRobin: Int = 0) -> LootGroup {
        LootGroup(id: id, members: owners, mode: lootMode, threshold: threshold, masterLooter: masterLooter, nextRoundRobin: nextRoundRobin)
    }
}

/// A group member's state for party and raid frames (sent by the zone node hosting the member).
public struct GroupMemberStatus: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    /// The zone node hosting it and its entity there (a client on the same node maps it to its replica).
    public var node: String
    public var entity: EntityID?
    public var zone: String
    public var online: Bool
    public var dead: Bool
    public var health: Float
    public var healthMax: Float
    public var power: Float
    public var powerMax: Float
    public var powerType: String
    public var level: Int
    public var position: [Float]

    public init(owner: String, name: String, node: String = "", entity: EntityID? = nil, zone: String = "", online: Bool = true, dead: Bool = false,
                health: Float = 0, healthMax: Float = 0, power: Float = 0, powerMax: Float = 0, powerType: String = "", level: Int = 0,
                position: [Float] = [0, 0, 0]) {
        self.owner = owner
        self.name = name
        self.node = node
        self.entity = entity
        self.zone = zone
        self.online = online
        self.dead = dead
        self.health = health
        self.healthMax = healthMax
        self.power = power
        self.powerMax = powerMax
        self.powerType = powerType
        self.level = level
        self.position = position
    }

    /// Equal apart from small health and position changes (what's worth sending again).
    func isClose(to other: GroupMemberStatus) -> Bool {
        guard owner == other.owner, node == other.node, entity == other.entity, zone == other.zone, online == other.online, dead == other.dead,
              healthMax == other.healthMax, powerMax == other.powerMax, level == other.level, powerType == other.powerType else { return false }
        guard health == other.health, power == other.power else { return false }
        let d = zip(position, other.position).map { ($0 - $1) * ($0 - $1) }.reduce(0, +)
        return d < 1
    }
}

// MARK: Guilds

/// What a guild rank may do.
public struct GuildPermissions: OptionSet, Codable, Hashable, Sendable {
    public let rawValue: UInt32
    public init(rawValue: UInt32) { self.rawValue = rawValue }

    public static let guildChatListen = GuildPermissions(rawValue: 1 << 0)
    public static let guildChatSpeak = GuildPermissions(rawValue: 1 << 1)
    public static let officerChatListen = GuildPermissions(rawValue: 1 << 2)
    public static let officerChatSpeak = GuildPermissions(rawValue: 1 << 3)
    public static let invite = GuildPermissions(rawValue: 1 << 4)
    public static let remove = GuildPermissions(rawValue: 1 << 5)
    public static let promote = GuildPermissions(rawValue: 1 << 6)
    public static let demote = GuildPermissions(rawValue: 1 << 7)
    public static let setMotd = GuildPermissions(rawValue: 1 << 8)
    public static let editPublicNote = GuildPermissions(rawValue: 1 << 9)
    public static let viewOfficerNote = GuildPermissions(rawValue: 1 << 10)
    public static let editOfficerNote = GuildPermissions(rawValue: 1 << 11)
    public static let bankDeposit = GuildPermissions(rawValue: 1 << 12)
    public static let bankWithdrawItems = GuildPermissions(rawValue: 1 << 13)
    public static let bankWithdrawMoney = GuildPermissions(rawValue: 1 << 14)
    public static let editRanks = GuildPermissions(rawValue: 1 << 15)

    public static let all = GuildPermissions(rawValue: (1 << 16) - 1)
    public static let member: GuildPermissions = [.guildChatListen, .guildChatSpeak, .bankDeposit]

    /// The permissions by name ("guildChatListen", "invite", …).
    public static let names: [(String, GuildPermissions)] = [
        ("guildChatListen", .guildChatListen), ("guildChatSpeak", .guildChatSpeak), ("officerChatListen", .officerChatListen),
        ("officerChatSpeak", .officerChatSpeak), ("invite", .invite), ("remove", .remove), ("promote", .promote), ("demote", .demote),
        ("setMotd", .setMotd), ("editPublicNote", .editPublicNote), ("viewOfficerNote", .viewOfficerNote), ("editOfficerNote", .editOfficerNote),
        ("bankDeposit", .bankDeposit), ("bankWithdrawItems", .bankWithdrawItems), ("bankWithdrawMoney", .bankWithdrawMoney), ("editRanks", .editRanks),
    ]

    public var permissionNames: [String] { Self.names.filter { contains($0.1) }.map(\.0) }

    /// Permissions from names (unknown names are ignored).
    public init(names: [String]) {
        var set = GuildPermissions()
        for name in names { if let p = Self.names.first(where: { $0.0 == name })?.1 { set.insert(p) } }
        self = set
    }
}

/// A guild rank: index 0 is the guild master's.
public struct GuildRank: Codable, Equatable, Sendable {
    public var name: String
    public var permissions: GuildPermissions
    /// Item stacks a member of this rank may withdraw per day from each bank tab (by tab index;
    /// -1 unlimited, missing: 0).
    public var tabWithdrawalsPerDay: [Int]
    /// Money per day (-1 unlimited).
    public var moneyPerDay: Int

    public init(name: String, permissions: GuildPermissions, tabWithdrawalsPerDay: [Int] = [], moneyPerDay: Int = 0) {
        self.name = name
        self.permissions = permissions
        self.tabWithdrawalsPerDay = tabWithdrawalsPerDay
        self.moneyPerDay = moneyPerDay
    }

    public func withdrawalsPerDay(tab: Int) -> Int { tab >= 0 && tab < tabWithdrawalsPerDay.count ? tabWithdrawalsPerDay[tab] : 0 }

    /// Guild Master, Officer, Veteran, Member, Initiate.
    public static let defaults: [GuildRank] = [
        GuildRank(name: "Guild Master", permissions: .all, tabWithdrawalsPerDay: [-1, -1], moneyPerDay: -1),
        GuildRank(name: "Officer", permissions: GuildPermissions.all.subtracting(.editRanks), tabWithdrawalsPerDay: [-1, 20], moneyPerDay: 10000),
        GuildRank(name: "Veteran", permissions: [.guildChatListen, .guildChatSpeak, .invite, .bankDeposit, .bankWithdrawItems, .bankWithdrawMoney],
                  tabWithdrawalsPerDay: [10, 5], moneyPerDay: 1000),
        GuildRank(name: "Member", permissions: [.guildChatListen, .guildChatSpeak, .bankDeposit, .bankWithdrawItems], tabWithdrawalsPerDay: [3, 0]),
        GuildRank(name: "Initiate", permissions: [.guildChatListen, .guildChatSpeak, .bankDeposit]),
    ]
}

/// A guild member (stored with the guild).
public struct GuildMember: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    public var rank: Int
    public var note: String
    public var officerNote: String
    public var joined: Double
    public var level: Int
    public var characterClass: String
    public var zone: String
    public var lastOnline: Double

    public init(owner: String, name: String, rank: Int, note: String = "", officerNote: String = "", joined: Double = 0, level: Int = 1,
                characterClass: String = "", zone: String = "", lastOnline: Double = 0) {
        self.owner = owner
        self.name = name
        self.rank = rank
        self.note = note
        self.officerNote = officerNote
        self.joined = joined
        self.level = level
        self.characterClass = characterClass
        self.zone = zone
        self.lastOnline = lastOnline
    }
}

/// A guild (stored as one record; its bank is another, `GuildBank`).
public struct Guild: Codable, Equatable, Sendable {
    public var id: String
    public var name: String
    public var leader: String
    public var ranks: [GuildRank]
    public var members: [GuildMember]
    public var motd: String
    public var info: String
    public var created: Double
    public var revision: UInt64

    public init(id: String, name: String, leader: String, ranks: [GuildRank] = GuildRank.defaults, members: [GuildMember] = [], motd: String = "",
                info: String = "", created: Double = 0, revision: UInt64 = 0) {
        self.id = id
        self.name = name
        self.leader = leader
        self.ranks = ranks
        self.members = members
        self.motd = motd
        self.info = info
        self.created = created
        self.revision = revision
    }

    public func member(_ owner: String) -> GuildMember? { members.first { $0.owner == owner } }
    public func rank(of owner: String) -> GuildRank? { member(owner).flatMap { $0.rank < ranks.count ? ranks[$0.rank] : nil } }
    public func permissions(of owner: String) -> GuildPermissions { owner == leader ? .all : rank(of: owner)?.permissions ?? [] }
}

/// A guild as one member sees it: the roster with online state, officer notes only with
/// `viewOfficerNote`, the member's rank and permissions.
public struct GuildView: Codable, Equatable, Sendable {
    public struct Member: Codable, Equatable, Sendable {
        public var owner: String
        public var name: String
        public var rank: Int
        public var rankName: String
        public var online: Bool
        public var level: Int
        public var characterClass: String
        public var zone: String
        public var note: String
        public var officerNote: String
        public var lastOnline: Double
    }
    public var id: String
    public var name: String
    public var leader: String
    public var motd: String
    public var info: String
    public var ranks: [GuildRank]
    public var members: [Member]
    /// The viewer's rank index and permissions.
    public var rank: Int
    public var permissions: GuildPermissions

    public var online: [Member] { members.filter(\.online) }
}

/// One bank tab.
public struct GuildBankTab: Codable, Equatable, Sendable {
    public var name: String
    public var slots: [ItemInstance?]
    public init(name: String, size: Int = 28) {
        self.name = name
        slots = Array(repeating: nil, count: size)
    }
}

/// A member's withdrawals on one day.
public struct GuildWithdrawals: Codable, Equatable, Sendable {
    public var day: Int
    public var tabs: [Int]
    public var money: Int
    public init(day: Int, tabs: [Int] = [], money: Int = 0) {
        self.day = day
        self.tabs = tabs
        self.money = money
    }
    public func count(tab: Int) -> Int { tab < tabs.count ? tabs[tab] : 0 }
}

/// A line of the bank log.
public struct GuildBankLogEntry: Codable, Equatable, Sendable {
    public var time: Double
    public var owner: String
    public var name: String
    /// deposit, withdraw, depositMoney, withdrawMoney.
    public var action: String
    public var item: String
    public var count: Int
    public var money: Int
    public var tab: Int
}

/// A guild's bank (its own record, so deposits on one zone server and roster edits on the hub
/// don't conflict): tabs of item slots, money, each member's withdrawals today, a log.
public struct GuildBank: Codable, Equatable, Sendable {
    public var guild: String
    public var tabs: [GuildBankTab]
    public var money: Int
    public var withdrawals: [String: GuildWithdrawals]
    public var log: [GuildBankLogEntry]
    public var revision: UInt64

    public init(guild: String, tabs: [GuildBankTab] = [GuildBankTab(name: "Tab 1"), GuildBankTab(name: "Tab 2")], money: Int = 0) {
        self.guild = guild
        self.tabs = tabs
        self.money = money
        withdrawals = [:]
        log = []
        revision = 0
    }

    public var items: [ItemInstance] { tabs.flatMap { $0.slots.compactMap { $0 } } }
    public var isEmpty: Bool { money == 0 && items.isEmpty }
}

// MARK: Channels

/// A custom chat channel (stored). Members are stored too, so joined channels survive logouts;
/// it is deleted when its last member leaves.
public struct ChatChannelRecord: Codable, Equatable, Sendable {
    /// The lowercased name.
    public var key: String
    public var name: String
    public var owner: String
    public var moderators: [String]
    public var members: [String]
    public var banned: [String]
    /// Salted hash of the password ("" none). Not a password-grade hash: channel passwords
    /// keep strangers out of a chat room, they aren't account secrets.
    public var passwordHash: String
    public var salt: UInt64
    public var created: Double
    public var revision: UInt64

    public init(key: String, name: String, owner: String, created: Double = 0) {
        self.key = key
        self.name = name
        self.owner = owner
        moderators = []
        members = []
        banned = []
        passwordHash = ""
        salt = 0
        self.created = created
        revision = 0
    }

    public var hasPassword: Bool { !passwordHash.isEmpty }
}

/// A custom channel as a member sees it.
public struct ChannelView: Codable, Equatable, Sendable {
    public var name: String
    public var owner: String
    public var moderators: [String]
    /// Online members' names.
    public var online: [String]
    public var members: Int
    public var hasPassword: Bool
}

// MARK: Mail

/// A letter: text, items, money and an optional cash-on-delivery price. Stored per letter
/// (`SocialKind.mail`, indexed by recipient), so its items are held by "mail/<id>" in the item index.
public struct Mail: Codable, Equatable, Sendable {
    public var id: String
    public var from: String
    public var fromName: String
    public var to: String
    public var toName: String
    public var subject: String
    public var body: String
    public var items: [ItemInstance]
    public var money: Int
    /// Cash on delivery: the recipient pays this to take the items (sent to the sender as a letter).
    public var cod: Int
    public var sent: Double
    public var expires: Double
    public var read: Bool
    /// Sent back to its sender (expired or returned); deleted, with what it holds, when it expires again.
    public var returned: Bool
    /// "player", "codPayment", "system".
    public var kind: String
    public var revision: UInt64

    public init(id: String, from: String, fromName: String, to: String, toName: String, subject: String = "", body: String = "", items: [ItemInstance] = [],
                money: Int = 0, cod: Int = 0, sent: Double = 0, expires: Double = 0, read: Bool = false, returned: Bool = false, kind: String = "player",
                revision: UInt64 = 0) {
        self.id = id
        self.from = from
        self.fromName = fromName
        self.to = to
        self.toName = toName
        self.subject = subject
        self.body = body
        self.items = items
        self.money = money
        self.cod = cod
        self.sent = sent
        self.expires = expires
        self.read = read
        self.returned = returned
        self.kind = kind
        self.revision = revision
    }

    public var isEmpty: Bool { items.isEmpty && money == 0 }
}
