#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Matchmaking (ACRO_NEEDS 17): pure functions over the queue entries, so they are tested without
// a network. The `InstanceDirector` calls them every tick.
//
// - Dungeon finder: a party of the map's roles (1 tank, 1 healer, 3 dps by default) from entries
//   in join order, each member placed in one of the roles it offered (a small backtracking
//   search); a premade group stays together and at most one premade is in a party (the solo
//   players join its group); every member's level fits the dungeon. "dungeon" (random) takes any
//   finder dungeon all of them fit, "dungeon:<map>" only that one.
// - Battlegrounds: two teams of `teamSize`. With `factionTeams` and both factions queued, each
//   team is one faction (the leader's `SocialPresence.faction`); otherwise entries go to the
//   smaller team. Each team holds at most one premade.
// - Arenas: whole groups of the bracket size (2v2, 3v3). A team's rating is its members' mean;
//   two teams match when their ratings are within the window, which starts at `ratingWindow` and
//   widens by `ratingWindowGrowth` per 10 s the longer-waiting team has waited.

/// One member of a queue entry.
public struct QueueMember: Codable, Equatable, Sendable {
    public var owner: String
    public var name: String
    public var roles: InstanceRole
    public var level: Int
    public var faction: String
    /// Arena: its rating in the bracket.
    public var rating: Double
    public init(owner: String, name: String = "", roles: InstanceRole = .dps, level: Int = 1, faction: String = "", rating: Double = PvPRating.start) {
        self.owner = owner
        self.name = name.isEmpty ? owner : name
        self.roles = roles
        self.level = level
        self.faction = faction
        self.rating = rating
    }
}

/// A solo player or a premade group in a queue.
public struct QueueEntry: Codable, Equatable, Sendable {
    public var id: UInt64
    /// "dungeon", "dungeon:<map>", "battleground:<map>", "arena:2".
    public var queue: String
    public var kind: InstanceKind
    /// The map asked for ("": any, the random dungeon finder).
    public var map: String
    /// Arena bracket (players per team).
    public var bracket: Int
    public var members: [QueueMember]
    /// The hub group it queued as ("": solo).
    public var group: String
    public var joined: Double

    public init(id: UInt64, queue: String, kind: InstanceKind, map: String = "", bracket: Int = 0, members: [QueueMember], group: String = "", joined: Double) {
        self.id = id
        self.queue = queue
        self.kind = kind
        self.map = map
        self.bracket = bracket
        self.members = members
        self.group = group
        self.joined = joined
    }

    public var isPremade: Bool { members.count > 1 }
    public var rating: Double { members.isEmpty ? PvPRating.start : members.map(\.rating).reduce(0, +) / Double(members.count) }
    public var faction: String { members.first?.faction ?? "" }
}

/// A match the queues made: the map and the teams (one team for a dungeon), each a list of entries.
public struct QueueMatch: Equatable, Sendable {
    public var queue: String
    public var map: String
    public var kind: InstanceKind
    public var teams: [[QueueEntry]]
    /// Dungeon finder: the role each member was picked for.
    public var roles: [String: InstanceRole]
    public init(queue: String, map: String, kind: InstanceKind, teams: [[QueueEntry]], roles: [String: InstanceRole] = [:]) {
        self.queue = queue
        self.map = map
        self.kind = kind
        self.teams = teams
        self.roles = roles
    }
    public var entryIDs: Set<UInt64> { Set(teams.flatMap { $0.map(\.id) }) }
    public var owners: [String] { teams.flatMap { $0.flatMap { $0.members.map(\.owner) } } }
}

public enum Matchmaker {
    /// A dungeon-finder party from `entries` (join order) for one of `maps` (finder dungeons).
    public static func dungeon(_ entries: [QueueEntry], maps: [InstanceDefinition]) -> QueueMatch? {
        let sorted = entries.sorted { ($0.joined, $0.id) < ($1.joined, $1.id) }
        let finder = maps.filter { $0.kind == .dungeon && $0.roles != nil }
        for anchor in sorted.indices {
            let first = sorted[anchor]
            let candidates = first.map.isEmpty ? finder : finder.filter { $0.map == first.map }
            for definition in candidates where first.members.allSatisfy({ definition.allows(level: $0.level) }) {
                let needs = definition.roles!
                var chosen: [QueueEntry] = [first]
                var premade = first.isPremade
                var count = first.members.count
                guard count <= needs.total, assignRoles(chosen.flatMap(\.members), needs) != nil else { continue }
                for other in sorted where other.id != first.id && count < needs.total {
                    guard other.map.isEmpty || other.map == definition.map,
                          other.members.allSatisfy({ definition.allows(level: $0.level) }),
                          count + other.members.count <= needs.total, !(premade && other.isPremade) else { continue }
                    let trial = chosen + [other]
                    guard assignRoles(trial.flatMap(\.members), needs) != nil else { continue }
                    chosen = trial
                    count += other.members.count
                    premade = premade || other.isPremade
                }
                if count == needs.total, let roles = assignRoles(chosen.flatMap(\.members), needs) {
                    return QueueMatch(queue: first.queue, map: definition.map, kind: .dungeon, teams: [chosen], roles: roles)
                }
            }
        }
        return nil
    }

    /// Places every member in a role it offered without exceeding `needs` (nil: impossible).
    public static func assignRoles(_ members: [QueueMember], _ needs: InstanceRoles) -> [String: InstanceRole]? {
        var left = [InstanceRole.tank: needs.tank, .healer: needs.healer, .dps: needs.dps]
        var picked: [String: InstanceRole] = [:]
        // Fewest options first: faster and finds the same answers.
        let order = members.sorted { ($0.roles.names.count, $0.owner) < ($1.roles.names.count, $1.owner) }
        func place(_ i: Int) -> Bool {
            guard i < order.count else { return true }
            for role in [InstanceRole.tank, .healer, .dps] where order[i].roles.contains(role) && left[role]! > 0 {
                left[role]! -= 1
                picked[order[i].owner] = role
                if place(i + 1) { return true }
                left[role]! += 1
                picked[order[i].owner] = nil
            }
            return false
        }
        return place(0) ? picked : nil
    }

    /// Two battleground teams of `definition.teamSize` from `entries` (join order).
    public static func battleground(_ entries: [QueueEntry], definition: InstanceDefinition) -> QueueMatch? {
        let size = max(1, definition.teamSize)
        let sorted = entries.filter { $0.map == definition.map && $0.members.allSatisfy({ definition.allows(level: $0.level) }) }
            .sorted { ($0.joined, $0.id) < ($1.joined, $1.id) }
        let factions = Array(Set(sorted.map(\.faction))).sorted()
        var teams: [[QueueEntry]] = [[], []]
        func count(_ t: Int) -> Int { teams[t].reduce(0) { $0 + $1.members.count } }
        func premade(_ t: Int) -> Bool { teams[t].contains(where: \.isPremade) }
        func fits(_ entry: QueueEntry, _ t: Int) -> Bool { count(t) + entry.members.count <= size && !(entry.isPremade && premade(t)) }
        if definition.factionTeams, factions.count >= 2 {
            // The two factions with the most players queued, one per team.
            let ranked = factions.sorted { a, b in
                let ca = sorted.filter { $0.faction == a }.reduce(0) { $0 + $1.members.count }
                let cb = sorted.filter { $0.faction == b }.reduce(0) { $0 + $1.members.count }
                return (ca, b) > (cb, a)
            }
            let pair = Array(ranked.prefix(2)).sorted()
            for entry in sorted {
                guard let t = pair.firstIndex(of: entry.faction), fits(entry, t) else { continue }
                teams[t].append(entry)
            }
        } else {
            for entry in sorted {
                let order = count(0) <= count(1) ? [0, 1] : [1, 0]
                if let t = order.first(where: { fits(entry, $0) }) { teams[t].append(entry) }
            }
        }
        guard count(0) == size, count(1) == size else { return nil }
        return QueueMatch(queue: "battleground:\(definition.map)", map: definition.map, kind: .battleground, teams: teams)
    }

    /// The rating gap accepted after waiting `waited` seconds.
    public static func ratingWindow(waited: Double, base: Double, growth: Double) -> Double { base + growth * (max(0, waited) / 10).rounded(.down) }

    /// Two arena teams of `bracket` from `entries` (whole groups) within the rating window.
    public static func arena(_ entries: [QueueEntry], bracket: Int, map: String, now: Double, base: Double = 200, growth: Double = 50) -> QueueMatch? {
        let teams = entries.filter { $0.bracket == bracket && $0.members.count == bracket }.sorted { ($0.joined, $0.id) < ($1.joined, $1.id) }
        for i in teams.indices {
            for j in teams.indices where j > i {
                let a = teams[i], b = teams[j]
                guard Set(a.members.map(\.owner)).isDisjoint(with: b.members.map(\.owner)) else { continue }
                let window = ratingWindow(waited: now - min(a.joined, b.joined), base: base, growth: growth)
                if abs(a.rating - b.rating) <= window {
                    return QueueMatch(queue: "arena:\(bracket)", map: map, kind: .arena, teams: [[a], [b]])
                }
            }
        }
        return nil
    }
}
