#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The parts of instances that live in a scene (ACRO_NEEDS 17): portals in and out, battleground
// capture points, and an instance world's PvP state (teams, scores, the victory condition).

/// A portal: walking within `radius` of it takes the character (and, `bringsGroup`, its group)
/// into an instance of `map` (`exit` false, in the open world: the zone server asks the director)
/// or back to where it came from (`exit` true, inside an instance).
public struct InstancePortal: Component, Equatable, Sendable {
    public static let componentName = "InstancePortal"
    public static var fieldHints: [String: FieldHints] {
        ["map": FieldHints(tooltip: "The instance map (the world file's instances.maps id) it leads into"),
         "exit": FieldHints(tooltip: "An exit inside the instance: back to where the character came from"),
         "radius": FieldHints(range: 0.5...50, step: 0.5, tooltip: "Meters around it that count as walking in"),
         "bringsGroup": FieldHints(tooltip: "The character's whole group (online members) goes in with it")]
    }

    public var map: String
    public var exit: Bool
    public var radius: Float
    public var bringsGroup: Bool

    public init(map: String = "", exit: Bool = false, radius: Float = 3, bringsGroup: Bool = true) {
        self.map = map
        self.exit = exit
        self.radius = radius
        self.bringsGroup = bringsGroup
    }

    private enum CodingKeys: String, CodingKey { case map, exit, radius, bringsGroup }
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(map: try c.decodeIfPresent(String.self, forKey: .map) ?? "", exit: try c.decodeIfPresent(Bool.self, forKey: .exit) ?? false,
                  radius: try c.decodeIfPresent(Float.self, forKey: .radius) ?? 3, bringsGroup: try c.decodeIfPresent(Bool.self, forKey: .bringsGroup) ?? true)
    }
}

/// A battleground capture point: the team with more living players within `radius` turns it its
/// way over `captureTime` seconds; while a team holds it, that team scores `pointsPerSecond`.
public struct CapturePoint: Component, Equatable, Sendable {
    public static let componentName = "CapturePoint"
    public static var fieldHints: [String: FieldHints] {
        ["radius": FieldHints(range: 1...100, step: 0.5, tooltip: "Meters around it that count as standing on it"),
         "captureTime": FieldHints(range: 0...120, step: 0.5, tooltip: "Seconds one player takes to turn it from neutral (more players: faster)"),
         "pointsPerSecond": FieldHints(range: 0...100, step: 0.1, tooltip: "Score per second for the team holding it"),
         "owner": FieldHints(range: 0...2, step: 1, tooltip: "The team holding it at the start (0: neutral)")]
    }

    public var radius: Float
    public var captureTime: Float
    public var pointsPerSecond: Float
    public var owner: Int

    public init(radius: Float = 8, captureTime: Float = 8, pointsPerSecond: Float = 1, owner: Int = 0) {
        self.radius = radius
        self.captureTime = captureTime
        self.pointsPerSecond = pointsPerSecond
        self.owner = owner
    }

    private enum CodingKeys: String, CodingKey { case radius, captureTime, pointsPerSecond, owner }
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(radius: try c.decodeIfPresent(Float.self, forKey: .radius) ?? 8, captureTime: try c.decodeIfPresent(Float.self, forKey: .captureTime) ?? 8,
                  pointsPerSecond: try c.decodeIfPresent(Float.self, forKey: .pointsPerSecond) ?? 1, owner: try c.decodeIfPresent(Int.self, forKey: .owner) ?? 0)
    }
}

/// A capture point's live state.
public struct CapturePointState: Equatable, Sendable {
    /// The holder (0: nobody).
    public var owner: Int
    /// -1 (team 2's) … 0 … 1 (team 1's).
    public var progress: Float
    /// Players of each team on it now.
    public var present: [Int]
    public init(owner: Int = 0, progress: Float = 0, present: [Int] = [0, 0]) {
        self.owner = owner
        self.progress = progress
        self.present = present
    }
}

/// An instance world's own state (`World.instance`): which instance it is, the PvP teams, the
/// score and how the match ended.
@MainActor
public final class InstanceWorldState {
    public var id = ""
    public var map = ""
    public var kind: InstanceKind?
    /// Teams play (battlegrounds, arenas): set by the instance server when the match starts.
    public var pvp = false
    /// Unit → team (1, 2).
    public internal(set) var teams: [Entity: Int] = [:]
    /// The factions (`Health.team`) the teams fight as.
    public var teamFactions = ["pvp-team1", "pvp-team2"]
    public internal(set) var scores: [Float] = [0, 0]
    public var scoreLimit: Float = 0
    public var timeLimit: Double = 0
    /// Seconds of the match so far.
    public internal(set) var elapsed: Double = 0
    public internal(set) var capture: [Entity: CapturePointState] = [:]
    /// The match's end: winning team (0: a draw) and why. Nil while it runs.
    public internal(set) var result: (winner: Int, reason: String)?
    /// The match runs (from `startMatch`).
    public internal(set) var started = false

    public init() {}

    public var intScores: [Int] { scores.map { Int($0.rounded(.down)) } }
}

@MainActor
enum InstanceAttachment {
    private struct Entry {
        weak var world: World?
        let state: InstanceWorldState
    }
    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> InstanceWorldState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = InstanceWorldState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// This world's instance state (PvP teams, scores, capture points).
    public var instance: InstanceWorldState { InstanceAttachment.state(for: self) }

    /// Puts `unit` on PvP team `team` (1 or 2): its `Health.team` becomes the team's faction, so
    /// the teams are hostile to each other and friendly within.
    public func setPvPTeam(_ unit: Entity, _ team: Int) {
        let state = instance
        guard team >= 1, team <= state.teamFactions.count else {
            state.teams[unit] = nil
            return
        }
        state.teams[unit] = team
        modify(Health.self, for: unit) { $0.team = state.teamFactions[team - 1] }
    }

    /// Starts the match clock (battlegrounds: capture points begin scoring).
    public func startMatch() {
        let state = instance
        state.started = true
        state.elapsed = 0
        state.scores = [0, 0]
        state.result = nil
        query(CapturePoint.self) { entity, point in state.capture[entity] = CapturePointState(owner: point.owner, progress: point.owner == 1 ? 1 : point.owner == 2 ? -1 : 0) }
    }

    /// Ends the match now (a forfeit, an operator).
    public func endMatch(winner: Int, reason: String) {
        guard instance.result == nil else { return }
        instance.result = (winner, reason)
    }

    /// Living members of each team.
    public func livingTeamCounts() -> [Int] {
        var counts = [0, 0]
        for (unit, team) in instance.teams where isAlive(unit) && (1...2).contains(team) {
            if let health = get(Health.self, for: unit), !health.dead { counts[team - 1] += 1 }
        }
        return counts
    }

    /// The PvP step (the "mobs" system runs it): capture points, scores, time limit, arena elimination.
    func updatePvP(_ dt: Float) {
        let state = instance
        guard state.pvp, state.started, state.result == nil else { return }
        state.elapsed += Double(dt)
        var points: [(Entity, CapturePoint)] = []
        query(CapturePoint.self) { entity, point in points.append((entity, point)) }
        for (entity, point) in points.sorted(by: { $0.0.index < $1.0.index }) {
            var s = state.capture[entity] ?? CapturePointState(owner: point.owner)
            var present = [0, 0]
            let center = abilityPosition(entity)
            for (unit, team) in state.teams where (1...2).contains(team) && isAlive(unit) {
                guard let health = get(Health.self, for: unit), !health.dead else { continue }
                let d = abilityPosition(unit) - center
                if d.x * d.x + d.z * d.z <= point.radius * point.radius { present[team - 1] += 1 }
            }
            s.present = present
            let push = Float(present[0] - present[1])
            if push != 0 {
                let rate = point.captureTime > 0 ? dt / point.captureTime : 2
                s.progress = Swift.min(1, Swift.max(-1, s.progress + push * rate))
                if s.progress >= 1 { s.owner = 1 } else if s.progress <= -1 { s.owner = 2 } else if (s.owner == 1 && s.progress < 0) || (s.owner == 2 && s.progress > 0) { s.owner = 0 }
            }
            if s.owner > 0 { state.scores[s.owner - 1] += point.pointsPerSecond * dt }
            state.capture[entity] = s
        }
        if state.scoreLimit > 0 {
            if state.scores[0] >= state.scoreLimit || state.scores[1] >= state.scoreLimit {
                state.result = (state.scores[0] >= state.scores[1] ? 1 : 2, "score")
                return
            }
        }
        if state.kind == .arena {
            let living = livingTeamCounts()
            var members = [0, 0]
            for (unit, team) in state.teams where isAlive(unit) && (1...2).contains(team) { members[team - 1] += 1 }
            if members[0] > 0 || members[1] > 0 {
                if living[0] == 0 && living[1] > 0 { state.result = (2, "eliminated"); return }
                if living[1] == 0 && living[0] > 0 { state.result = (1, "eliminated"); return }
                if living[0] == 0 && living[1] == 0 { state.result = (0, "eliminated"); return }
            }
        }
        if state.timeLimit > 0, state.elapsed >= state.timeLimit {
            let a = state.scores[0], b = state.scores[1]
            state.result = (a > b ? 1 : b > a ? 2 : 0, "time")
        }
    }

    /// Instance portals within reach of `position`: (portal entity, settings).
    public func instancePortals(near position: Vec3, exit: Bool) -> [(Entity, InstancePortal)] {
        var out: [(Entity, InstancePortal)] = []
        query(InstancePortal.self) { entity, portal in
            guard portal.exit == exit else { return }
            let d = abilityPosition(entity) - position
            if d.x * d.x + d.z * d.z <= portal.radius * portal.radius, Swift.abs(d.y) <= Swift.max(portal.radius, 4) { out.append((entity, portal)) }
        }
        return out.sorted { $0.0.index < $1.0.index }
    }
}
