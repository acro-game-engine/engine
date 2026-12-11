#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// What instances keep in the gameplay store (`GameRecordStore`: acro_records in PostgreSQL), and
// what moves between the director, the instance hosts, the zone servers and the players.
//
// | kind               | key                | what                                                        |
// |--------------------|--------------------|-------------------------------------------------------------|
// | instance.lockouts  | owner              | `PlayerLockouts`: raid saves (map, instance, bosses killed) |
// | instance.state     | instance id        | `InstanceSavedState`: bosses dead in a saved raid instance  |
// | instance.return    | owner              | `InstanceReturn`: where a character goes back to            |
// | pvp.rating         | "<bracket>v/owner" | `PvPRating`                                                 |
// | pvp.deserter       | owner              | `DeserterRecord`                                            |

public enum InstanceRecordKind {
    public static let lockouts = "instance.lockouts"
    public static let state = "instance.state"
    public static let returnTo = "instance.return"
    public static let rating = "pvp.rating"
    public static let deserter = "pvp.deserter"
    public static func ratingKey(bracket: Int, owner: String) -> String { "\(bracket)v/\(owner)" }
}

/// One raid save: the instance a character is saved to and the bosses it killed there.
public struct InstanceLockout: Codable, Equatable, Sendable {
    public var map: String
    public var instance: String
    /// Lockout ids of the bosses killed (`EncounterArea.lockoutID`, else the boss's name).
    public var killed: [String]
    /// Wall-clock seconds of the reset that ends it.
    public var resetsAt: Double
    /// Extended: at the reset it rolls over a week instead of ending (then the flag clears).
    public var extended: Bool

    public init(map: String, instance: String, killed: [String] = [], resetsAt: Double, extended: Bool = false) {
        self.map = map
        self.instance = instance
        self.killed = killed
        self.resetsAt = resetsAt
        self.extended = extended
    }
}

/// A character's raid saves.
public struct PlayerLockouts: Codable, Equatable, Sendable {
    public var owner: String
    public var lockouts: [InstanceLockout]
    public init(owner: String, lockouts: [InstanceLockout] = []) {
        self.owner = owner
        self.lockouts = lockouts
    }

    public static let week: Double = 7 * 86_400

    /// The saves as of `now`: expired ones are gone, extended ones rolled over a week.
    public func normalized(now: Double) -> PlayerLockouts {
        var out = self
        out.lockouts = lockouts.compactMap { lockout in
            var l = lockout
            while l.resetsAt <= now {
                guard l.extended else { return nil }
                l.resetsAt += Self.week
                l.extended = false
            }
            return l
        }
        return out
    }

    public func lockout(for map: String) -> InstanceLockout? { lockouts.first { $0.map == map } }

    /// Records the kill of `boss` in `instance` of `map` (a new save until `resetsAt` when there is none).
    public mutating func recordKill(map: String, instance: String, boss: String, resetsAt: Double) {
        if let i = lockouts.firstIndex(where: { $0.map == map }) {
            if lockouts[i].instance != instance {
                // Saved elsewhere: the director keeps that from happening; the newer save wins.
                lockouts[i] = InstanceLockout(map: map, instance: instance, killed: [], resetsAt: resetsAt)
            }
            if !lockouts[i].killed.contains(boss) { lockouts[i].killed.append(boss) }
        } else {
            lockouts.append(InstanceLockout(map: map, instance: instance, killed: [boss], resetsAt: resetsAt))
        }
    }
}

/// A saved raid instance's state: the bosses dead in it (they stay dead when it is made again).
public struct InstanceSavedState: Codable, Equatable, Sendable {
    public var instance: String
    public var map: String
    public var killed: [String]
    public var resetsAt: Double
    public init(instance: String, map: String, killed: [String] = [], resetsAt: Double) {
        self.instance = instance
        self.map = map
        self.killed = killed
        self.resetsAt = resetsAt
    }
}

/// Where a character in an instance goes back to: the zone, position and scene it left from.
public struct InstanceReturn: Codable, Equatable, Sendable {
    public var zone: String
    public var scene: String
    public var position: [Float]
    public var rotation: [Float]
    public var instance: String
    public init(zone: String, scene: String, position: [Float], rotation: [Float] = [0, 0, 0, 1], instance: String) {
        self.zone = zone
        self.scene = scene
        self.position = position
        self.rotation = rotation
        self.instance = instance
    }
}

/// A character's rating in an arena bracket.
public struct PvPRating: Codable, Equatable, Sendable {
    public var bracket: Int
    public var rating: Double
    public var games: Int
    public var wins: Int
    public static let start: Double = 1500
    public init(bracket: Int, rating: Double = PvPRating.start, games: Int = 0, wins: Int = 0) {
        self.bracket = bracket
        self.rating = rating
        self.games = games
        self.wins = wins
    }
}

/// The deserter debuff: no battleground or arena queue until `until`.
public struct DeserterRecord: Codable, Equatable, Sendable {
    public var until: Double
    public var map: String
    public init(until: Double, map: String) {
        self.until = until
        self.map = map
    }
}

/// Elo: the new ratings of a winning and a losing team.
public enum PvPElo {
    public static func expected(_ a: Double, _ b: Double) -> Double { 1 / (1 + pow(10, (b - a) / 400)) }

    /// (winner's change, loser's change), rounded to whole points.
    public static func changes(winner: Double, loser: Double, k: Double) -> (Double, Double) {
        let gain = (k * (1 - expected(winner, loser))).rounded()
        let loss = (k * (0 - expected(loser, winner))).rounded()
        return (gain, loss)
    }
}

// MARK: Messages

/// A player's ticket into an instance: where to go and on which team.
public struct InstanceTicket: Codable, Equatable, Sendable {
    public var instance: String
    public var map: String
    public var kind: InstanceKind
    public var addresses: [String]
    /// 1 or 2 in battlegrounds and arenas, 0 otherwise.
    public var team: Int
    /// "portal", "queue", "summon".
    public var reason: String
    public init(instance: String, map: String, kind: InstanceKind, addresses: [String], team: Int = 0, reason: String = "") {
        self.instance = instance
        self.map = map
        self.kind = kind
        self.addresses = addresses
        self.team = team
        self.reason = reason
    }
}

/// A queue a character is in.
public struct QueueStatus: Codable, Equatable, Sendable {
    /// "dungeon", "dungeon:<map>", "battleground:<map>", "arena:2".
    public var queue: String
    public var kind: InstanceKind
    public var joined: Double
    /// Its roles (dungeon finder).
    public var roles: Int
    /// Entries ahead and behind in this queue.
    public var waiting: Int
    public var group: Bool
    public init(queue: String, kind: InstanceKind, joined: Double, roles: Int = 0, waiting: Int = 0, group: Bool = false) {
        self.queue = queue
        self.kind = kind
        self.joined = joined
        self.roles = roles
        self.waiting = waiting
        self.group = group
    }
}

/// A queue pop: a match was found; the group's ready check is running.
public struct QueueProposal: Codable, Equatable, Sendable {
    public var id: UInt32
    public var queue: String
    public var map: String
    public var kind: InstanceKind
    /// The role it was picked for (dungeon finder), else 0.
    public var role: Int
    public var team: Int
    /// The hub group whose ready check answers it (`groupReadyAnswer`).
    public var group: String
    public var expires: Double
    public init(id: UInt32, queue: String, map: String, kind: InstanceKind, role: Int = 0, team: Int = 0, group: String, expires: Double) {
        self.id = id
        self.queue = queue
        self.map = map
        self.kind = kind
        self.role = role
        self.team = team
        self.group = group
        self.expires = expires
    }
}

/// How a battleground or arena ended.
public struct PvPMatchResult: Codable, Equatable, Sendable {
    public var map: String
    /// 1 or 2; 0: a draw.
    public var winner: Int
    public var scores: [Int]
    /// Team → owners (those in the match at the end, and leavers).
    public var teams: [[String]]
    public var duration: Double
    public var reason: String
    public init(map: String, winner: Int, scores: [Int] = [0, 0], teams: [[String]] = [[], []], duration: Double = 0, reason: String = "") {
        self.map = map
        self.winner = winner
        self.scores = scores
        self.teams = teams
        self.duration = duration
        self.reason = reason
    }
}

/// An instance as players and tools see it.
public struct InstanceView: Codable, Equatable, Sendable {
    public var id: String
    public var map: String
    public var kind: InstanceKind
    public var host: String
    public var addresses: [String]
    public var players: [String]
    public var group: String
    /// "creating", "ready", "closing".
    public var state: String
    public var created: Double
    public var emptySince: Double?
    public init(id: String, map: String, kind: InstanceKind, host: String = "", addresses: [String] = [], players: [String] = [], group: String = "",
                state: String = "ready", created: Double = 0, emptySince: Double? = nil) {
        self.id = id
        self.map = map
        self.kind = kind
        self.host = host
        self.addresses = addresses
        self.players = players
        self.group = group
        self.state = state
        self.created = created
        self.emptySince = emptySince
    }
}

/// What a player hears about instances and queues (in `SocialEvent.instance`).
public enum InstanceEvent: Codable, Equatable, Sendable {
    /// In a queue (joined, or its place changed).
    case queued(QueueStatus)
    case queueLeft(queue: String, reason: String)
    /// A match was found: answer the group's ready check.
    case proposal(QueueProposal)
    /// The pop went through (everyone ready) or not.
    case proposalResult(accepted: Bool, message: String)
    /// Go there now (the zone server hands the character over and redirects the client).
    case transfer(InstanceTicket)
    /// The instance the character is in now (nil: none).
    case current(InstanceView?)
    /// The character's raid saves.
    case lockouts([InstanceLockout])
    /// An arena rating changed by `change`.
    case rating(PvPRating, change: Double)
    case matchEnded(PvPMatchResult)
    /// The deserter debuff (until, wall clock; 0: none).
    case deserter(until: Double)
    /// A portal didn't let the character in (a raid save elsewhere, the level, no host...).
    case denied(failure: String, message: String)
}

/// What an instance host reports about one instance.
public struct InstanceStatus: Codable, Equatable, Sendable {
    public var id: String
    public var map: String
    public var kind: InstanceKind
    public var addresses: [String]
    /// Owners inside now.
    public var players: [String]
    public var emptySince: Double?
    public var matchOver: Bool
    public var scores: [Int]?
    public init(id: String, map: String, kind: InstanceKind, addresses: [String], players: [String] = [], emptySince: Double? = nil, matchOver: Bool = false,
                scores: [Int]? = nil) {
        self.id = id
        self.map = map
        self.kind = kind
        self.addresses = addresses
        self.players = players
        self.emptySince = emptySince
        self.matchOver = matchOver
        self.scores = scores
    }
}

/// An instance host's heartbeat.
public struct InstanceHostStatus: Codable, Equatable, Sendable {
    public var host: String
    public var capacity: Int
    public var kinds: [InstanceKind]
    /// A process the world service started for one instance (it exits when that closes).
    public var dedicated: Bool
    public var instances: [InstanceStatus]
    public init(host: String, capacity: Int, kinds: [InstanceKind], dedicated: Bool = false, instances: [InstanceStatus] = []) {
        self.host = host
        self.capacity = capacity
        self.kinds = kinds
        self.dedicated = dedicated
        self.instances = instances
    }
}

/// What an instance host needs to make an instance.
public struct InstanceSpec: Codable, Equatable, Sendable {
    public var id: String
    public var definition: InstanceDefinition
    /// The group (or match) it is for.
    public var group: String
    /// Owner → team (PvP; others 0).
    public var teams: [String: Int]
    /// Bosses dead in it already (a saved raid instance made again).
    public var killed: [String]
    /// The lockout reset its kills save to.
    public var resetsAt: Double
    public init(id: String, definition: InstanceDefinition, group: String = "", teams: [String: Int] = [:], killed: [String] = [], resetsAt: Double = 0) {
        self.id = id
        self.definition = definition
        self.group = group
        self.teams = teams
        self.killed = killed
        self.resetsAt = resetsAt
    }
}

/// Between the director, the instance hosts and their instances (on the social bus, beside the
/// social envelopes' commands and deliveries).
public enum InstanceBusMessage: Codable, Equatable, Sendable {
    /// Host → director, every second.
    case hostStatus(InstanceHostStatus)
    /// Director → host.
    case create(InstanceSpec)
    /// Host → director: the instance runs and takes players at `addresses`.
    case created(instance: String, addresses: [String])
    case failed(instance: String, reason: String)
    /// Director → host: close it (sending anyone inside home).
    case close(instance: String, reason: String)
    /// Host → director.
    case closed(instance: String, reason: String)
    /// Director → host: send `owner` back where it came from.
    case sendHome(instance: String, owner: String)
    /// Director → host: more players for a PvP match's teams.
    case teams(instance: String, teams: [String: Int])
    /// Host → director: a boss died; `owners` are saved (the host committed their lockouts).
    case bossKilled(instance: String, map: String, boss: String, owners: [String])
    /// Host → director: a match ended (ratings are the director's).
    case matchEnded(instance: String, result: PvPMatchResult)
    /// Host → director: `owner` left; `early`: before its battleground or arena ended (deserter).
    case left(instance: String, owner: String, early: Bool)
}

/// A character's instance and queue state as its client (and the zone node) mirror it from
/// `InstanceEvent`s.
public struct InstancePlayerState: Codable, Equatable, Sendable {
    public var queues: [QueueStatus] = []
    public var proposal: QueueProposal?
    public var lastProposalResult: String?
    public var current: InstanceView?
    public var lastTicket: InstanceTicket?
    public var lockouts: [InstanceLockout] = []
    /// Arena bracket ("2", "3") → rating.
    public var ratings: [String: PvPRating] = [:]
    public var lastMatch: PvPMatchResult?
    public var deserterUntil: Double = 0
    public var transfers = 0
    /// The last portal refusal (`SocialFailure` raw value, message).
    public var lastDenied: (failure: String, message: String)? {
        get { deniedFailure.map { ($0, deniedMessage) } }
        set {
            deniedFailure = newValue?.failure
            deniedMessage = newValue?.message ?? ""
        }
    }
    public var deniedFailure: String?
    public var deniedMessage = ""
    public var denials = 0
    public init() {}

    public mutating func apply(_ event: InstanceEvent) {
        switch event {
        case .queued(let status):
            queues.removeAll { $0.queue == status.queue }
            queues.append(status)
        case .queueLeft(let queue, _):
            queues.removeAll { $0.queue == queue || queue.isEmpty }
        case .proposal(let p):
            proposal = p
            queues.removeAll { $0.queue == p.queue }
        case .proposalResult(let accepted, let message):
            proposal = nil
            lastProposalResult = (accepted ? "accepted: " : "declined: ") + message
        case .transfer(let ticket):
            lastTicket = ticket
            transfers += 1
            queues.removeAll()
        case .current(let view):
            current = view
        case .lockouts(let list):
            lockouts = list
        case .rating(let rating, _):
            ratings["\(rating.bracket)"] = rating
        case .matchEnded(let result):
            lastMatch = result
        case .deserter(let until):
            deserterUntil = until
        case .denied(let failure, let message):
            lastDenied = (failure, message)
            denials += 1
        }
    }
}
