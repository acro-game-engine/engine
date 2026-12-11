#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Instances (ACRO_NEEDS 17; docs/Server.md "Instances", docs/Gameplay.md "Instances, lockouts
// and PvP"): on-demand copies of a scene (a dungeon, raid, battleground or arena), each with its
// own `World`, made for one group or one match. A world file lists the maps (`InstanceDefinition`)
// and the processes that host them (`InstanceHostDefinition`); the world service's
// `InstanceDirector` hands them out, runs the queues and keeps the lockouts.

/// What an instance is for.
public enum InstanceKind: String, Codable, CaseIterable, Sendable {
    /// A 5-player dungeon: entered through a portal or the dungeon finder.
    case dungeon
    /// A raid: lockouts per player (weekly reset, per boss kill), entered through a portal.
    case raid
    /// A battleground: two teams through the queue, a score (capture points) decides it.
    case battleground
    /// An arena: 2v2 / 3v3 groups through the rated queue, last team standing wins.
    case arena

    public var isPvP: Bool { self == .battleground || self == .arena }
}

/// Where an instance's simulation runs.
public enum InstancePlacement: String, Codable, CaseIterable, Sendable {
    /// In a shared instance host process with many other small instances (each its own `World`
    /// and server, ticked one after another on the host's main thread). Dungeons and arenas.
    case shared
    /// In a process of its own the world service starts for it (and that exits when it closes):
    /// raids and battlegrounds (tens of players, long fights; a crash takes only that instance).
    case dedicated

    /// The default for `kind`.
    public static func defaultFor(_ kind: InstanceKind) -> InstancePlacement {
        switch kind {
        case .dungeon, .arena: .shared
        case .raid, .battleground: .dedicated
        }
    }
}

/// Dungeon-finder roles (a bit mask in queue requests).
public struct InstanceRole: OptionSet, Codable, Hashable, Sendable {
    public let rawValue: Int
    public init(rawValue: Int) { self.rawValue = rawValue }
    public static let tank = InstanceRole(rawValue: 1)
    public static let healer = InstanceRole(rawValue: 2)
    public static let dps = InstanceRole(rawValue: 4)
    public static let all: InstanceRole = [.tank, .healer, .dps]

    public var names: [String] {
        var out: [String] = []
        if contains(.tank) { out.append("tank") }
        if contains(.healer) { out.append("healer") }
        if contains(.dps) { out.append("dps") }
        return out
    }

    /// "tank", "healer,dps", "all"...
    public init?(names: String) {
        var role: InstanceRole = []
        for part in names.lowercased().split(whereSeparator: { $0 == "," || $0 == "+" || $0 == " " }) {
            switch part {
            case "tank": role.insert(.tank)
            case "healer", "heal": role.insert(.healer)
            case "dps", "damage": role.insert(.dps)
            case "all", "any": role = .all
            default: return nil
            }
        }
        guard !role.isEmpty else { return nil }
        self = role
    }
}

/// How many of each role a dungeon-finder group needs.
public struct InstanceRoles: Codable, Equatable, Sendable {
    public var tank: Int
    public var healer: Int
    public var dps: Int
    public init(tank: Int = 1, healer: Int = 1, dps: Int = 3) {
        self.tank = tank
        self.healer = healer
        self.dps = dps
    }
    public var total: Int { tank + healer + dps }
}

/// What a battleground or arena gives, as data: honor (the `honor` stat of the players' saved
/// base attributes) and the rating change factor (arenas).
public struct PvPRewards: Codable, Equatable, Sendable {
    public var winHonor: Int
    public var lossHonor: Int
    /// Elo's K: the most rating a match moves (arenas).
    public var ratingK: Double
    public init(winHonor: Int = 0, lossHonor: Int = 0, ratingK: Double = 32) {
        self.winHonor = winHonor
        self.lossHonor = lossHonor
        self.ratingK = ratingK
    }
    private enum CodingKeys: String, CodingKey { case winHonor, lossHonor, ratingK }
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(winHonor: try c.decodeIfPresent(Int.self, forKey: .winHonor) ?? 0, lossHonor: try c.decodeIfPresent(Int.self, forKey: .lossHonor) ?? 0,
                  ratingK: try c.decodeIfPresent(Double.self, forKey: .ratingK) ?? 32)
    }
}

/// One instanced map (the world file's `instances.maps`).
public struct InstanceDefinition: Codable, Equatable, Sendable {
    /// Its id ("deadmines"): queue requests, portals and lockouts name it.
    public var map: String
    public var name: String
    public var kind: InstanceKind
    /// The scene the instance host loads (relative to the world file), or "code:<name>" for a
    /// world the host makes in code (`InstanceHost.worldFactory`).
    public var scene: String
    /// Nil: `InstancePlacement.defaultFor(kind)`.
    public var placement: InstancePlacement?
    public var minLevel: Int
    /// 0: no upper bound.
    public var maxLevel: Int
    public var maxPlayers: Int
    /// Players per team (battlegrounds, arenas: the bracket).
    public var teamSize: Int
    /// The dungeon finder's composition (nil: this dungeon isn't in the finder).
    public var roles: InstanceRoles?
    /// Seconds an instance stays open with nobody inside before it closes.
    public var emptyTimeout: Double
    /// Raid lockouts: a boss kill saves every player in the fight to this instance until the weekly reset.
    public var lockout: Bool
    /// Battlegrounds: the score that wins (capture points add to it). 0: only `timeLimit`.
    public var scoreLimit: Int
    /// Seconds a match lasts at most (the higher score wins; 0: no limit).
    public var timeLimit: Double
    /// Arenas: rated (ratings move with each match).
    public var rated: Bool
    public var rewards: PvPRewards
    /// Minutes of the deserter debuff for leaving a battleground or arena before its end.
    public var deserterMinutes: Double
    /// Battlegrounds: teams by faction (`Health.team` of the players) when both are queued.
    public var factionTeams: Bool
    /// Seconds between a match's end and everyone being sent back.
    public var endDelay: Double

    public init(map: String, name: String = "", kind: InstanceKind, scene: String = "", placement: InstancePlacement? = nil, minLevel: Int = 1,
                maxLevel: Int = 0, maxPlayers: Int? = nil, teamSize: Int = 0, roles: InstanceRoles? = nil, emptyTimeout: Double = 300,
                lockout: Bool? = nil, scoreLimit: Int = 0, timeLimit: Double = 0, rated: Bool? = nil, rewards: PvPRewards = PvPRewards(),
                deserterMinutes: Double = 15, factionTeams: Bool = true, endDelay: Double = 10) {
        self.map = map
        self.name = name.isEmpty ? map : name
        self.kind = kind
        self.scene = scene
        self.placement = placement
        self.minLevel = minLevel
        self.maxLevel = maxLevel
        let teams = kind.isPvP ? 2 : 1
        self.maxPlayers = maxPlayers ?? (kind == .raid ? 40 : kind.isPvP ? teams * max(teamSize, 1) : 5)
        self.teamSize = teamSize
        self.roles = roles
        self.emptyTimeout = emptyTimeout
        self.lockout = lockout ?? (kind == .raid)
        self.scoreLimit = scoreLimit
        self.timeLimit = timeLimit
        self.rated = rated ?? (kind == .arena)
        self.rewards = rewards
        self.deserterMinutes = deserterMinutes
        self.factionTeams = factionTeams
        self.endDelay = endDelay
    }

    private enum CodingKeys: String, CodingKey {
        case map, name, kind, scene, placement, minLevel, maxLevel, maxPlayers, teamSize, roles, emptyTimeout, lockout, scoreLimit, timeLimit, rated
        case rewards, deserterMinutes, factionTeams, endDelay
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(map: try c.decode(String.self, forKey: .map), name: try c.decodeIfPresent(String.self, forKey: .name) ?? "",
                  kind: try c.decode(InstanceKind.self, forKey: .kind), scene: try c.decodeIfPresent(String.self, forKey: .scene) ?? "",
                  placement: try c.decodeIfPresent(InstancePlacement.self, forKey: .placement),
                  minLevel: try c.decodeIfPresent(Int.self, forKey: .minLevel) ?? 1, maxLevel: try c.decodeIfPresent(Int.self, forKey: .maxLevel) ?? 0,
                  maxPlayers: try c.decodeIfPresent(Int.self, forKey: .maxPlayers), teamSize: try c.decodeIfPresent(Int.self, forKey: .teamSize) ?? 0,
                  roles: try c.decodeIfPresent(InstanceRoles.self, forKey: .roles),
                  emptyTimeout: try c.decodeIfPresent(Double.self, forKey: .emptyTimeout) ?? 300, lockout: try c.decodeIfPresent(Bool.self, forKey: .lockout),
                  scoreLimit: try c.decodeIfPresent(Int.self, forKey: .scoreLimit) ?? 0, timeLimit: try c.decodeIfPresent(Double.self, forKey: .timeLimit) ?? 0,
                  rated: try c.decodeIfPresent(Bool.self, forKey: .rated), rewards: try c.decodeIfPresent(PvPRewards.self, forKey: .rewards) ?? PvPRewards(),
                  deserterMinutes: try c.decodeIfPresent(Double.self, forKey: .deserterMinutes) ?? 15,
                  factionTeams: try c.decodeIfPresent(Bool.self, forKey: .factionTeams) ?? true,
                  endDelay: try c.decodeIfPresent(Double.self, forKey: .endDelay) ?? 10)
    }

    public var resolvedPlacement: InstancePlacement { placement ?? .defaultFor(kind) }

    /// Whether a character of `level` may enter.
    public func allows(level: Int) -> Bool { level >= minLevel && (maxLevel <= 0 || level <= maxLevel) }

    /// What's wrong with it (empty: nothing).
    public var problems: [String] {
        var out: [String] = []
        if map.isEmpty { out.append("an instance map has no id") }
        if kind.isPvP, teamSize < 1 { out.append("\(map): a \(kind.rawValue) needs teamSize") }
        if kind == .arena, !(1...5).contains(teamSize) { out.append("\(map): an arena's teamSize (bracket) is 1-5") }
        if let roles, roles.total > maxPlayers { out.append("\(map): the finder's roles need \(roles.total) players but maxPlayers is \(maxPlayers)") }
        if maxLevel > 0, maxLevel < minLevel { out.append("\(map): maxLevel is below minLevel") }
        return out
    }
}

/// A process that hosts instances (the world file's `instances.hosts`): the world service starts
/// it (`serverCommand` + `--world <file> --instance-host <id>`).
public struct InstanceHostDefinition: Codable, Equatable, Sendable {
    public var id: String
    /// Where clients reach its instances.
    public var host: String
    /// UDP ports its instances listen on, `[first, last]` (one per instance).
    public var ports: [UInt16]
    /// Its health endpoint (`/healthz`: every instance with its players).
    public var healthPort: UInt16?
    /// The most instances it runs at once.
    public var capacity: Int
    /// The kinds it takes (nil: the shared ones, dungeons and arenas).
    public var kinds: [InstanceKind]?
    /// Extra command-line arguments when the world service starts it.
    public var arguments: [String]

    public init(id: String, host: String = "127.0.0.1", ports: [UInt16], healthPort: UInt16? = nil, capacity: Int = 50, kinds: [InstanceKind]? = nil,
                arguments: [String] = []) {
        self.id = id
        self.host = host
        self.ports = ports
        self.healthPort = healthPort
        self.capacity = capacity
        self.kinds = kinds
        self.arguments = arguments
    }

    private enum CodingKeys: String, CodingKey { case id, host, ports, healthPort, capacity, kinds, arguments }
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(id: try c.decode(String.self, forKey: .id), host: try c.decodeIfPresent(String.self, forKey: .host) ?? "127.0.0.1",
                  ports: try c.decode([UInt16].self, forKey: .ports), healthPort: try c.decodeIfPresent(UInt16.self, forKey: .healthPort),
                  capacity: try c.decodeIfPresent(Int.self, forKey: .capacity) ?? 50, kinds: try c.decodeIfPresent([InstanceKind].self, forKey: .kinds),
                  arguments: try c.decodeIfPresent([String].self, forKey: .arguments) ?? [])
    }

    /// The ports it may use.
    public var portRange: ClosedRange<UInt16> {
        guard let first = ports.first else { return 0...0 }
        return first...max(first, ports.count > 1 ? ports[1] : first)
    }

    public func takes(_ kind: InstanceKind) -> Bool { (kinds ?? [.dungeon, .arena]).contains(kind) }

    /// A client address of an instance on `port`.
    public func address(port: UInt16) -> String { "\(host.contains(":") ? "[\(host)]" : host):\(port)" }
}

/// The weekly lockout reset: `weekday` (1 Sunday … 7 Saturday) at `hour` UTC.
public struct LockoutSchedule: Codable, Equatable, Sendable {
    public var weekday: Int
    public var hour: Int
    public init(weekday: Int = 3, hour: Int = 15) {
        self.weekday = weekday
        self.hour = hour
    }

    /// The first reset after `time` (Unix seconds).
    public func nextReset(after time: Double) -> Double {
        let day = 86_400.0, week = 7 * day
        // 1970-01-01 was a Thursday (weekday 5).
        let offset = Double((max(1, min(7, weekday)) - 5 + 7) % 7) * day + Double(max(0, min(23, hour))) * 3600
        let weeks = ((time - offset) / week).rounded(.down)
        var next = weeks * week + offset
        while next <= time { next += week }
        return next
    }
}

/// Dedicated instance processes: where they listen (the world service gives each a port of the range).
public struct InstanceDedicatedConfig: Codable, Equatable, Sendable {
    public var host: String
    public var ports: [UInt16]
    public var arguments: [String]
    public init(host: String = "127.0.0.1", ports: [UInt16], arguments: [String] = []) {
        self.host = host
        self.ports = ports
        self.arguments = arguments
    }
    private enum CodingKeys: String, CodingKey { case host, ports, arguments }
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(host: try c.decodeIfPresent(String.self, forKey: .host) ?? "127.0.0.1", ports: try c.decode([UInt16].self, forKey: .ports),
                  arguments: try c.decodeIfPresent([String].self, forKey: .arguments) ?? [])
    }
    public var portRange: ClosedRange<UInt16> {
        guard let first = ports.first else { return 0...0 }
        return first...max(first, ports.count > 1 ? ports[1] : first)
    }
}

/// The world file's `instances` section.
public struct InstanceWorldConfig: Codable, Equatable, Sendable {
    public var maps: [InstanceDefinition]
    public var hosts: [InstanceHostDefinition]
    /// Dedicated processes (raids, battlegrounds); nil: everything goes to the shared hosts.
    public var dedicated: InstanceDedicatedConfig?
    public var weeklyReset: LockoutSchedule
    /// Seconds a queue pop's ready check waits for answers.
    public var readyCheckTimeout: Double
    /// Arena matchmaking: the rating gap accepted at once, and how much it widens per 10 s of waiting.
    public var ratingWindow: Double
    public var ratingWindowGrowth: Double

    public init(maps: [InstanceDefinition] = [], hosts: [InstanceHostDefinition] = [], dedicated: InstanceDedicatedConfig? = nil,
                weeklyReset: LockoutSchedule = LockoutSchedule(), readyCheckTimeout: Double = 30, ratingWindow: Double = 200, ratingWindowGrowth: Double = 50) {
        self.maps = maps
        self.hosts = hosts
        self.dedicated = dedicated
        self.weeklyReset = weeklyReset
        self.readyCheckTimeout = readyCheckTimeout
        self.ratingWindow = ratingWindow
        self.ratingWindowGrowth = ratingWindowGrowth
    }

    private enum CodingKeys: String, CodingKey { case maps, hosts, dedicated, weeklyReset, readyCheckTimeout, ratingWindow, ratingWindowGrowth }
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Self()
        self.init(maps: try c.decodeIfPresent([InstanceDefinition].self, forKey: .maps) ?? [],
                  hosts: try c.decodeIfPresent([InstanceHostDefinition].self, forKey: .hosts) ?? [],
                  dedicated: try c.decodeIfPresent(InstanceDedicatedConfig.self, forKey: .dedicated),
                  weeklyReset: try c.decodeIfPresent(LockoutSchedule.self, forKey: .weeklyReset) ?? d.weeklyReset,
                  readyCheckTimeout: try c.decodeIfPresent(Double.self, forKey: .readyCheckTimeout) ?? d.readyCheckTimeout,
                  ratingWindow: try c.decodeIfPresent(Double.self, forKey: .ratingWindow) ?? d.ratingWindow,
                  ratingWindowGrowth: try c.decodeIfPresent(Double.self, forKey: .ratingWindowGrowth) ?? d.ratingWindowGrowth)
    }

    public func map(_ id: String) -> InstanceDefinition? { maps.first { $0.map == id } }
    public func host(_ id: String) -> InstanceHostDefinition? { hosts.first { $0.id == id } }

    public var problems: [String] {
        var out = maps.flatMap(\.problems)
        var seen = Set<String>()
        for m in maps where !seen.insert(m.map).inserted { out.append("two instance maps are called \(m.map)") }
        var hostIDs = Set<String>()
        for h in hosts {
            if !hostIDs.insert(h.id).inserted { out.append("two instance hosts are called \(h.id)") }
            if h.ports.isEmpty { out.append("instance host \(h.id) has no ports") }
        }
        return out
    }
}

/// The presence-row zone of instance `id` ("instance:<id>").
public enum InstanceNames {
    public static let zonePrefix = "instance:"
    public static func zone(_ id: String) -> String { zonePrefix + id }
    public static func instance(ofZone zone: String) -> String? { zone.hasPrefix(zonePrefix) ? String(zone.dropFirst(zonePrefix.count)) : nil }
    /// The social bus node of an instance's server.
    public static func node(_ id: String) -> String { "inst-\(id)" }
    /// The social bus node of an instance host process.
    public static func hostNode(_ host: String) -> String { "host-\(host)" }
    /// The director's address on the social bus (it runs beside the hub).
    public static let director = "instances"
}
