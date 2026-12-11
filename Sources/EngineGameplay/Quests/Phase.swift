#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Per-player phasing (ACRO_NEEDS 12): an entity with a `Phase` exists only for players who meet
// its condition: a quest's state, a game flag, a stat formula. `world.isVisible(entity,
// toPlayer:)` answers it (for the entity or any ancestor's `Phase`, so a phased NPC's children go
// with it). The server uses it wherever a player touches the world: interaction (Engine),
// targeting and tab-targeting, ability targets, mob aggro, quest NPCs, and per-client relevance
// (replication, ACRO_NEEDS 2: the interest manager must drop an entity for a client whose player
// `isVisible` says no).

/// Which state of `Phase.quest` makes the entity visible.
public enum PhaseQuestState: String, Codable, CaseIterable, Sendable {
    /// In the player's log (active, ready or failed).
    case inLog
    /// Not in the player's log.
    case notInLog
    /// In the log with objectives to do.
    case active
    /// In the log with every objective done.
    case ready
    /// Turned in at least once.
    case turnedIn
    /// Never turned in.
    case notTurnedIn
    /// In the log or turned in (the player has taken it).
    case accepted
    /// Neither in the log nor turned in.
    case notAccepted
}

/// Makes an entity (and its children) visible only to players who meet every condition given.
public struct Phase: Component, Equatable, Sendable {
    public static let componentName = "Phase"
    public static var fieldHints: [String: FieldHints] {
        ["quest": FieldHints(tooltip: "A quest id; with `state`, the quest state that shows the entity"),
         "state": FieldHints(tooltip: "inLog, notInLog, active, ready, turnedIn, notTurnedIn, accepted or notAccepted"),
         "flag": FieldHints(tooltip: "A game flag the player must have (\"!name\": must not have)"),
         "requires": FieldHints(tooltip: "A stat formula over the player's stats that must be non-zero"),
         "showToNPCs": FieldHints(tooltip: "Whether units that aren't players (no Inventory.owner) see it")]
    }

    public var quest: String
    public var state: PhaseQuestState
    public var flag: String
    public var requires: String
    public var showToNPCs: Bool

    public init(quest: String = "", state: PhaseQuestState = .inLog, flag: String = "", requires: String = "", showToNPCs: Bool = true) {
        self.quest = quest
        self.state = state
        self.flag = flag
        self.requires = requires
        self.showToNPCs = showToNPCs
    }

    private enum CodingKeys: String, CodingKey { case quest, state, flag, requires, showToNPCs }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self), d = Phase()
        self.init(quest: try c.value(.quest, d.quest), state: try c.value(.state, d.state), flag: try c.value(.flag, d.flag),
                  requires: try c.value(.requires, d.requires), showToNPCs: try c.value(.showToNPCs, d.showToNPCs))
    }

    /// Whether `quests` (a player's record) and `stats` meet every condition.
    public func admits(_ quests: PlayerQuests, stats: [String: Float]) -> Bool {
        if !quest.isEmpty {
            let entry = quests.progress(of: quest)
            let done = quests.hasTurnedIn(quest)
            let ok: Bool
            switch state {
            case .inLog: ok = entry != nil
            case .notInLog: ok = entry == nil
            case .active: ok = entry?.status == .active
            case .ready: ok = entry?.status == .ready
            case .turnedIn: ok = done
            case .notTurnedIn: ok = !done
            case .accepted: ok = entry != nil || done
            case .notAccepted: ok = entry == nil && !done
            }
            if !ok { return false }
        }
        if !flag.isEmpty {
            let negated = flag.hasPrefix("!")
            let name = negated ? String(flag.dropFirst()) : flag
            if quests.hasFlag(name) == negated { return false }
        }
        if !requires.isEmpty {
            guard let formula = try? StatFormula(requires) else { return false }
            if formula.evaluate({ stats[$0] ?? 0 }) == 0 { return false }
        }
        return true
    }

    /// "quest wolfCull turnedIn, flag !metIlsa".
    public var summary: String {
        var parts: [String] = []
        if !quest.isEmpty { parts.append("quest \(quest) \(state.rawValue)") }
        if !flag.isEmpty { parts.append("flag \(flag)") }
        if !requires.isEmpty { parts.append("if \(requires)") }
        return parts.isEmpty ? "always" : parts.joined(separator: ", ")
    }
}

extension World {
    /// The `Phase` that decides who sees `entity`: its own or its nearest ancestor's.
    public func phase(of entity: Entity) -> (entity: Entity, phase: Phase)? {
        var current: Entity? = entity
        var depth = 0
        while let e = current, isAlive(e), depth < 64 {
            if let p = get(Phase.self, for: e) { return (e, p) }
            current = parent(of: e)
            depth += 1
        }
        return nil
    }

    /// Whether `player` (a character, or a unit owned by one: a pet, a body part) may see and
    /// touch `entity`: true without a `Phase` on it or an ancestor; else the phase's conditions
    /// against the player's quests, flags and stats (`Phase.showToNPCs` for units that aren't
    /// players), then every rule in `world.quests.visibilityRules`. The server's relevance
    /// (ACRO_NEEDS 2) must call it per client player and entity; the gameplay systems already do.
    public func isVisible(_ entity: Entity, toPlayer player: Entity) -> Bool {
        guard isAlive(entity) else { return false }
        let rules = quests.visibilityRules
        guard let (_, phase) = self.phase(of: entity) else {
            return rules.isEmpty || rules.allSatisfy { $0(self, entity, player) }
        }
        guard let owner = questOwner(of: player) else { return phase.showToNPCs }
        let record = questRecord(owner)
        let unit = entityForQuests(player) ?? player
        guard phase.admits(record, stats: get(Attributes.self, for: unit)?.values ?? [:]) else { return false }
        return rules.allSatisfy { $0(self, entity, player) }
    }

    /// The entities with a `Phase` that `player` can't see (a relevance filter's list).
    public func phasedOut(for player: Entity) -> [Entity] {
        var out: [Entity] = []
        query(Phase.self) { entity, _ in out.append(entity) }
        return out.filter { !isVisible($0, toPlayer: player) }
    }
}
