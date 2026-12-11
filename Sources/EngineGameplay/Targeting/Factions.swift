#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Factions and reactions (ACRO_NEEDS 9): who is hostile, neutral or friendly to whom, from data.
// A unit's faction is its `Health.team`. A faction table (a `.table` with a `reaction` column,
// read in EngineAssets/Assets/FactionTable.swift) lists the factions, each one's default
// reaction to other factions and its overrides:
//
// | id       | reaction | friendly         | hostile | neutral   | display        |
// |----------|----------|------------------|---------|-----------|----------------|
// | players  | neutral  | guards           | wolves  |           | Adventurers    |
// | wolves   | hostile  |                  |         |           | Wolves         |
// | guards   | neutral  | players          | wolves  |           | City Guard     |
// | merchants| friendly |                  |         |           | Traders' Guild |
//
// A faction is always friendly to itself. Between two factions the less friendly of the two
// directions wins (hostile < neutral < friendly), so reactions are symmetric. Without a table, or
// for a team the table doesn't list: the same non-empty team is friendly, anything else hostile
// (an empty team is everyone's enemy), as before tables existed. A pet takes its owner's reaction.
//
// Hostile and neutral units can be attacked (`World.isHostile`: ability "enemies", tab targeting);
// only friendly ones are allies (`World.isFriendly`: ability "allies", heals). Whether an NPC
// attacks on sight (hostile) or only when attacked (neutral) is aggro, ACRO_NEEDS 13.

/// How one faction feels about another.
public enum FactionReaction: String, Codable, CaseIterable, Sendable, Comparable {
    case hostile, neutral, friendly

    private var rank: Int {
        switch self {
        case .hostile: 0
        case .neutral: 1
        case .friendly: 2
        }
    }

    public static func < (a: FactionReaction, b: FactionReaction) -> Bool { a.rank < b.rank }
}

/// One faction: its default reaction to other factions and the factions it treats differently.
public struct FactionDefinition: Codable, Equatable, Sendable {
    public var id: String
    public var display: String
    public var reaction: FactionReaction
    public var friendly: [String]
    public var hostile: [String]
    public var neutral: [String]

    public init(id: String, display: String = "", reaction: FactionReaction = .hostile, friendly: [String] = [], hostile: [String] = [],
                neutral: [String] = []) {
        self.id = id
        self.display = display
        self.reaction = reaction
        self.friendly = friendly
        self.hostile = hostile
        self.neutral = neutral
    }

    /// This faction's own reaction toward `other` (before the other side's is considered).
    public func reaction(toward other: String) -> FactionReaction {
        if other == id { return .friendly }
        if hostile.contains(other) { return .hostile }
        if neutral.contains(other) { return .neutral }
        if friendly.contains(other) { return .friendly }
        return reaction
    }
}

/// The factions of a world (`World.targeting.factions`).
public struct FactionTable: Equatable, Sendable {
    public private(set) var factions: [FactionDefinition]
    private var index: [String: Int]

    public init(_ factions: [FactionDefinition]) {
        self.factions = factions
        var index: [String: Int] = [:]
        for (i, f) in factions.enumerated() where index[f.id] == nil { index[f.id] = i }
        self.index = index
    }

    public func faction(_ id: String) -> FactionDefinition? { index[id].map { factions[$0] } }
    public func contains(_ id: String) -> Bool { index[id] != nil }

    /// The reaction between factions `a` and `b`: the less friendly of the two directions. Nil when
    /// the table doesn't list one of them (the caller falls back to the team rule).
    public func reaction(_ a: String, _ b: String) -> FactionReaction? {
        guard let fa = faction(a), let fb = faction(b) else { return nil }
        if a == b { return .friendly }
        return Swift.min(fa.reaction(toward: b), fb.reaction(toward: a))
    }

    /// Problems: duplicate ids, overrides naming factions that don't exist, a faction listed in two
    /// override lists, a faction overriding itself, and pairs whose directions disagree (the less
    /// friendly one applies).
    public var warnings: [String] {
        var out: [String] = []
        var seen = Set<String>()
        for f in factions {
            if f.id.isEmpty { out.append("a faction has no id") }
            if !seen.insert(f.id).inserted { out.append("two factions have the id '\(f.id)'") }
            let lists: [(String, [String])] = [("friendly", f.friendly), ("hostile", f.hostile), ("neutral", f.neutral)]
            var listed: [String: String] = [:]
            for (name, list) in lists {
                for other in list {
                    if other == f.id { out.append("'\(f.id)' lists itself as \(name) (a faction is always friendly to itself)") }
                    else if !contains(other) { out.append("'\(f.id)' \(name): no faction '\(other)'") }
                    if let before = listed[other], before != name { out.append("'\(f.id)' lists '\(other)' as both \(before) and \(name)") }
                    listed[other] = name
                }
            }
        }
        for (i, a) in factions.enumerated() {
            for b in factions[(i + 1)...] where a.id != b.id {
                let ab = a.reaction(toward: b.id), ba = b.reaction(toward: a.id)
                if ab != ba {
                    out.append("'\(a.id)' is \(ab.rawValue) to '\(b.id)' but '\(b.id)' is \(ba.rawValue) to '\(a.id)': both are \(Swift.min(ab, ba).rawValue)")
                }
            }
        }
        return out
    }

    public static func == (a: FactionTable, b: FactionTable) -> Bool { a.factions == b.factions }
}

extension World {
    /// The faction (`Health.team`) of `unit`, or of its owner when it is a pet.
    public func faction(of unit: Entity) -> String {
        let u = damageable(unit) ?? unit
        let owner = petOwner(u) ?? u
        return get(Health.self, for: owner)?.team ?? ""
    }

    /// How `a` and `b` react to each other: friendly for a unit and itself, a pet and its owner,
    /// and pets of one owner; else the faction table's reaction between their factions; else the
    /// team rule (the same non-empty team is friendly, anything else hostile).
    public func reaction(_ a: Entity, _ b: Entity) -> FactionReaction {
        let ua = damageable(a) ?? a, ub = damageable(b) ?? b
        if ua == ub { return .friendly }
        let oa = petOwner(ua) ?? ua, ob = petOwner(ub) ?? ub
        if oa == ob { return .friendly }
        let ta = get(Health.self, for: oa)?.team ?? "", tb = get(Health.self, for: ob)?.team ?? ""
        if !ta.isEmpty, !tb.isEmpty, let table = targeting.factionTable(), let r = table.reaction(ta, tb) { return r }
        return ta.isEmpty || tb.isEmpty || ta != tb ? .hostile : .friendly
    }

    /// Whether `a` and `b` are allies (friendly): heals and "allies" abilities.
    public func isFriendly(_ a: Entity, _ b: Entity) -> Bool { reaction(a, b) == .friendly }
}
