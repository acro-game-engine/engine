#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// A character's state outside its inventory and quests (ACRO_NEEDS 14): where it is, its base
// stats, pools, health, the cooldowns that outlive a logout, reputation and the game's own
// values. Keyed by owner (`Inventory.owner`) like the other gameplay stores and saved with a
// revision. Positions change every tick, so characters are saved by a policy (periodically, on
// logout, on zone handoff: `World.saveCharacter`) rather than on every change; what must never
// be lost (a quest's experience) is saved in the same transaction as the change that gave it.

/// One character's saved state.
public struct CharacterRecord: Codable, Equatable, Sendable {
    public var owner: String
    /// Bumped by every commit.
    public var revision: UInt64
    /// The scene (zone) it was in.
    public var scene: String
    /// Position (x, y, z) and rotation (x, y, z, w).
    public var position: [Float]
    public var rotation: [Float]
    /// `Attributes.base` (reputation excluded: see `reputation`).
    public var base: [String: Float]
    /// Pool → current value.
    public var pools: [String: Float]
    /// `Health.current`, when it has `Health`.
    public var health: Float?
    /// Ability → when it is ready again (wall clock seconds, Unix time): cooldowns long enough to
    /// outlive a logout (`CharacterState.persistentCooldown`).
    public var cooldowns: [String: Double]
    /// Faction → standing (the `reputation.<faction>` base stats).
    public var reputation: [String: Float]
    /// The game's own values (talent picks, titles, settings...).
    public var values: [String: String]
    /// When it was saved (wall clock).
    public var savedAt: Double

    public init(owner: String = "", revision: UInt64 = 0, scene: String = "", position: [Float] = [0, 0, 0], rotation: [Float] = [0, 0, 0, 1],
                base: [String: Float] = [:], pools: [String: Float] = [:], health: Float? = nil, cooldowns: [String: Double] = [:],
                reputation: [String: Float] = [:], values: [String: String] = [:], savedAt: Double = 0) {
        self.owner = owner
        self.revision = revision
        self.scene = scene
        self.position = position
        self.rotation = rotation
        self.base = base
        self.pools = pools
        self.health = health
        self.cooldowns = cooldowns
        self.reputation = reputation
        self.values = values
        self.savedAt = savedAt
    }

    private enum CodingKeys: String, CodingKey { case owner, revision, scene, position, rotation, base, pools, health, cooldowns, reputation, values, savedAt }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(owner: try c.decodeIfPresent(String.self, forKey: .owner) ?? "",
                  revision: try c.decodeIfPresent(UInt64.self, forKey: .revision) ?? 0,
                  scene: try c.decodeIfPresent(String.self, forKey: .scene) ?? "",
                  position: try c.decodeIfPresent([Float].self, forKey: .position) ?? [0, 0, 0],
                  rotation: try c.decodeIfPresent([Float].self, forKey: .rotation) ?? [0, 0, 0, 1],
                  base: try c.decodeIfPresent([String: Float].self, forKey: .base) ?? [:],
                  pools: try c.decodeIfPresent([String: Float].self, forKey: .pools) ?? [:],
                  health: try c.decodeIfPresent(Float.self, forKey: .health),
                  cooldowns: try c.decodeIfPresent([String: Double].self, forKey: .cooldowns) ?? [:],
                  reputation: try c.decodeIfPresent([String: Float].self, forKey: .reputation) ?? [:],
                  values: try c.decodeIfPresent([String: String].self, forKey: .values) ?? [:],
                  savedAt: try c.decodeIfPresent(Double.self, forKey: .savedAt) ?? 0)
    }

    /// The record without its bookkeeping (revision, save time): equal when nothing a save would change differs.
    var content: CharacterRecord {
        var r = self
        r.revision = 0
        r.savedAt = 0
        return r
    }
}

/// Persistence for characters, keyed by owner.
@MainActor
public protocol CharacterStore: AnyObject {
    func loadCharacter(owner: String) throws -> CharacterRecord?
    /// Writes `character` (its `revision` is the new one); throws, changing nothing, when the
    /// stored revision isn't `expectedRevision` or the write fails.
    func commit(_ character: CharacterRecord, expectedRevision: UInt64, reason: String) throws
}

/// What `SaveGameCharacterStore` saves.
public struct CharacterStoreState: Codable, Equatable, Sendable {
    public var characters: [String: CharacterRecord]
    /// "kind/key" → JSON (`GameRecordCommit`).
    public var records: [String: Data]
    public init(characters: [String: CharacterRecord] = [:], records: [String: Data] = [:]) {
        self.characters = characters
        self.records = records
    }
}

/// Characters and keyed records (buyback lists, vendor stock) in a save game slot, rewritten
/// atomically after each commit: the fallback when a server has no database.
@MainActor
public final class SaveGameCharacterStore: CharacterStore, GameRecordStore {
    public let saves: SaveGames
    public let slot: String
    public private(set) var state: CharacterStoreState

    /// Reads the slot if it exists (throws for a damaged one), else starts empty.
    public init(saves: SaveGames, slot: String = "characters") throws {
        self.saves = saves
        self.slot = slot
        state = saves.exists(slot: slot) ? try saves.load(slot: slot).state(CharacterStoreState.self) : CharacterStoreState()
    }

    public func loadCharacter(owner: String) throws -> CharacterRecord? { state.characters[owner] }

    public func commit(_ character: CharacterRecord, expectedRevision: UInt64, reason: String) throws {
        let stored = state.characters[character.owner]?.revision ?? 0
        guard stored == expectedRevision else {
            throw GameStoreError("character \(character.owner) is at revision \(stored), not \(expectedRevision)", conflict: true)
        }
        var next = state
        next.characters[character.owner] = character
        try write(next)
    }

    public func loadRecord(kind: String, key: String) throws -> Data? { state.records["\(kind)/\(key)"] }

    public func saveRecords(_ records: [GameRecordCommit]) throws {
        var next = state
        for record in records { next.records[record.holder] = record.data }
        try write(next)
    }

    private func write(_ next: CharacterStoreState) throws {
        do {
            try saves.save(slot: slot, state: next)
        } catch {
            throw GameStoreError("saving characters failed: \(error)")
        }
        state = next
    }
}
