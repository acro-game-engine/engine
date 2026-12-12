#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Achievements and stats (Roadmap 7C), independent of any store front. A game defines them in a
// Data Table (`Data/achievements.table`, see AchievementTable.swift in EngineAssets: one row per
// achievement with its name, description, icon, whether it is hidden, and either a stat and the
// threshold that unlocks it or nothing for a manual unlock), and code or visual scripts report
// what happens:
//
// ```swift
// let achievements = Achievements(definitions: try assets.achievementDefinitions(path: "Data/achievements.table"))
// achievements.store = SaveGameAchievementStore(saves: saves)   // the `_achievements` slot
// try achievements.load()
// achievements.addStat("goblinsKilled")       // unlocks "goblinSlayer" at its threshold
// achievements.unlock("foundSecretRoom")      // a manual one
// world.achievements = achievements           // visual script nodes, the toast
// ```
//
// Unlocks and stats are kept in one `AchievementRecord`, saved through `SaveGame` (a system slot
// `_achievements` that load menus don't list) when something unlocks and at most every
// `saveInterval` seconds for stat changes (`update(dt:)`; `flush()` saves now). Platforms such as
// Steam (EngineSteam) connect as `AchievementPlatform`s: unlocks and stats are pushed as they
// happen and `sync()` merges both ways (an achievement unlocked on the platform unlocks here
// without a toast; the larger of the two values wins for a stat). Text comes from `Localization`
// when a row has `nameKey` / `descriptionKey`.

/// What an achievement's stat counts in: Steam keeps INT and FLOAT stats apart.
public enum AchievementStatType: String, Codable, CaseIterable, Sendable {
    case int
    case float
}

/// One achievement as the game defines it (a Data Table row).
public struct AchievementDefinition: Codable, Equatable, Sendable {
    /// The id code and tools use ("goblinSlayer").
    public var id: String
    /// Shown when there is no `nameKey` (or no translation for it).
    public var name: String
    public var description: String
    /// `Localization` keys for the name and description ("" uses the text above).
    public var nameKey: String
    public var descriptionKey: String
    /// The icon: a project image (path under `Assets/`, or "asset:<id>"); `lockedIcon` while locked.
    public var icon: String
    public var lockedIcon: String
    /// Hidden until unlocked: lists show "Hidden achievement" instead of the name and description.
    public var hidden: Bool
    /// The stat that unlocks it when it reaches `threshold` ("" for a manual unlock).
    public var stat: String
    public var threshold: Double
    public var statType: AchievementStatType
    /// Its API name on platforms ("" is `id`): Steam's achievement API name.
    public var platformID: String
    /// Lists sort by it, then by table order.
    public var order: Int

    public init(id: String, name: String = "", description: String = "", nameKey: String = "", descriptionKey: String = "",
                icon: String = "", lockedIcon: String = "", hidden: Bool = false, stat: String = "", threshold: Double = 0,
                statType: AchievementStatType = .int, platformID: String = "", order: Int = 0) {
        self.id = id
        self.name = name
        self.description = description
        self.nameKey = nameKey
        self.descriptionKey = descriptionKey
        self.icon = icon
        self.lockedIcon = lockedIcon
        self.hidden = hidden
        self.stat = stat
        self.threshold = threshold
        self.statType = statType
        self.platformID = platformID
        self.order = order
    }

    /// Unlocked by code (`Achievements.unlock`), not by a stat.
    public var isManual: Bool { stat.isEmpty }
    /// The name platforms know it by.
    public var platformName: String { platformID.isEmpty ? id : platformID }

    /// The name in the player's language: `nameKey`'s text, else `name`, else the id.
    public func displayName(_ localization: Localization = .current) -> String {
        if !nameKey.isEmpty, let text = localization.text(nameKey) { return text }
        return name.isEmpty ? id : name
    }

    /// The description in the player's language: `descriptionKey`'s text, else `description`.
    public func displayDescription(_ localization: Localization = .current) -> String {
        if !descriptionKey.isEmpty, let text = localization.text(descriptionKey) { return text }
        return description
    }
}

/// A stat the achievements read (made from the definitions: one per distinct `stat`).
public struct AchievementStatDefinition: Codable, Equatable, Sendable {
    public var id: String
    public var type: AchievementStatType
    public init(id: String, type: AchievementStatType = .int) {
        self.id = id
        self.type = type
    }
}

/// The player's unlocks and stats: what is saved.
public struct AchievementRecord: Codable, Equatable, Sendable {
    /// When each achievement unlocked, by id.
    public var unlocked: [String: Date]
    /// Every stat's value, by name (stats no achievement reads are kept too).
    public var stats: [String: Double]

    public init(unlocked: [String: Date] = [:], stats: [String: Double] = [:]) {
        self.unlocked = unlocked
        self.stats = stats
    }
}

/// Where an achievement stands.
public struct AchievementProgress: Codable, Equatable, Sendable {
    public var id: String
    public var unlocked: Bool
    public var unlockedAt: Date?
    /// The stat's value (0 for a manual achievement) and the threshold (1 for a manual one).
    public var current: Double
    public var threshold: Double
    /// 0...1.
    public var fraction: Double
}

/// Something that happened to achievements, for the toast, visual scripts and tools.
public struct AchievementEvent: Equatable, Sendable {
    public enum Kind: String, Codable, Sendable {
        /// Unlocked here (the toast shows it).
        case unlocked
        /// Unlocked on a platform and taken over by `sync()` (no toast).
        case synced
        /// A stat-driven achievement crossed a `progressSteps` mark.
        case progress
        /// Relocked by `reset`.
        case reset
    }

    public var kind: Kind
    public var id: String
    /// The stat's value and the threshold at the time (progress events).
    public var current: Double
    public var threshold: Double
    /// Increases by one per event.
    public var sequence: Int
}

/// Problems the achievements system hit (an unknown id, a failed save).
public struct AchievementError: Error, Equatable, Sendable, CustomStringConvertible {
    public var message: String
    public init(_ message: String) { self.message = message }
    public var description: String { message }
}

// MARK: Stores

/// Where the record is kept between runs.
@MainActor
public protocol AchievementStore: AnyObject {
    /// The saved record, nil when there is none yet.
    func load() throws -> AchievementRecord?
    func save(_ record: AchievementRecord) throws
}

/// Keeps the record in memory (tests, editor play mode).
@MainActor
public final class MemoryAchievementStore: AchievementStore {
    public var record: AchievementRecord?
    public private(set) var saveCount = 0
    public init(_ record: AchievementRecord? = nil) { self.record = record }
    public func load() throws -> AchievementRecord? { record }
    public func save(_ record: AchievementRecord) throws {
        self.record = record
        saveCount += 1
    }
}

/// Keeps the record in a `SaveGames` slot (default `_achievements`: a system slot, so load menus
/// don't list it). The slot follows the saves to the cloud when they have one (`SaveGames.cloud`).
@MainActor
public final class SaveGameAchievementStore: AchievementStore {
    public static let defaultSlot = "_achievements"
    public let saves: SaveGames
    public let slot: String

    public init(saves: SaveGames, slot: String = SaveGameAchievementStore.defaultSlot) {
        self.saves = saves
        self.slot = slot
    }

    public func load() throws -> AchievementRecord? {
        guard saves.exists(slot: slot) else { return nil }
        return try saves.load(slot: slot).state(AchievementRecord.self)
    }

    public func save(_ record: AchievementRecord) throws {
        try saves.save(slot: slot, state: record, sceneName: "")
    }
}

// MARK: Platforms

/// A store front's achievements and stats (Steam: `SteamAchievements` in EngineSteam). Names are
/// the platform's (`AchievementDefinition.platformName`, stat names as defined).
@MainActor
public protocol AchievementPlatform: AnyObject {
    /// "steam".
    var platformName: String { get }
    /// Whether it can take calls now (the client is running, stats arrived).
    var isAvailable: Bool { get }
    /// The achievements unlocked there among `names`, or nil when it can't tell yet.
    func unlockedAchievements(among names: [String]) -> Set<String>?
    func unlockAchievement(_ name: String)
    func clearAchievement(_ name: String)
    func stat(_ name: String, type: AchievementStatType) -> Double?
    func setStat(_ name: String, _ value: Double, type: AchievementStatType)
    /// Shows the platform's progress popup ("Goblin Slayer 50/100").
    func indicateProgress(_ name: String, current: Int, max: Int)
    /// Sends what changed (Steam's StoreStats).
    func commit()
}

// MARK: Achievements

/// A game's achievements and stats: see the notes at the top of Achievements.swift.
@MainActor
public final class Achievements {
    /// The achievements, in display order (`order`, then as given).
    public var definitions: [AchievementDefinition] {
        didSet {
            definitions = Self.sorted(definitions)
            evaluateAll()
        }
    }
    public private(set) var record = AchievementRecord()
    public var store: (any AchievementStore)?
    /// Store fronts unlocks and stats go to (`connect`).
    public private(set) var platforms: [any AchievementPlatform] = []
    /// Seconds between saves of stat changes (`update(dt:)`); unlocks save at once.
    public var saveInterval: Double = 5
    /// Fractions of a stat achievement's threshold that raise a `progress` event and the
    /// platform's progress popup (none at 0 or 1).
    public var progressSteps: [Double] = [0.25, 0.5, 0.75]
    /// The last save's error, if it failed (saving doesn't throw into the game).
    public private(set) var lastError: Error?
    /// Warnings worth showing a developer: unknown ids and stats nothing reads.
    public private(set) var warnings: [String] = []

    private var events: [AchievementEvent] = []
    private var nextSequence = 1
    private var dirty = false
    private var sinceSave = 0.0
    private var listeners: [Int: (AchievementEvent) -> Void] = [:]
    private var nextListener = 0

    public init(definitions: [AchievementDefinition] = []) {
        self.definitions = Self.sorted(definitions)
    }

    private static func sorted(_ definitions: [AchievementDefinition]) -> [AchievementDefinition] {
        definitions.enumerated().sorted { ($0.element.order, $0.offset) < ($1.element.order, $1.offset) }.map(\.element)
    }

    public func definition(_ id: String) -> AchievementDefinition? { definitions.first { $0.id == id } }

    /// The stats the achievements read, each once (float when any achievement on it says so).
    public var statDefinitions: [AchievementStatDefinition] {
        var result: [AchievementStatDefinition] = []
        for definition in definitions where !definition.stat.isEmpty {
            if let i = result.firstIndex(where: { $0.id == definition.stat }) {
                if definition.statType == .float { result[i].type = .float }
            } else {
                result.append(AchievementStatDefinition(id: definition.stat, type: definition.statType))
            }
        }
        return result
    }

    private func statType(_ name: String) -> AchievementStatType {
        statDefinitions.first { $0.id == name }?.type ?? .int
    }

    // MARK: Loading and saving

    /// Reads the record from `store` (keeping what was earned since, if anything), then unlocks
    /// what its stats already reach and syncs with the platforms.
    public func load() throws {
        guard let store else { return }
        if let saved = try store.load() {
            var merged = saved
            for (id, date) in record.unlocked where merged.unlocked[id] == nil { merged.unlocked[id] = date }
            for (name, value) in record.stats { merged.stats[name] = max(merged.stats[name] ?? value, value) }
            record = merged
        }
        evaluateAll()
        sync()
    }

    /// Replaces the record (an editor tool, a test); nothing is pushed to the platforms.
    public func restore(_ record: AchievementRecord) {
        self.record = record
        dirty = true
    }

    /// Saves now if anything changed since the last save.
    public func flush() {
        guard dirty else { return }
        saveNow()
    }

    private func saveNow() {
        dirty = false
        sinceSave = 0
        guard let store else { return }
        do {
            try store.save(record)
            lastError = nil
        } catch {
            lastError = error
            dirty = true
        }
    }

    /// Per frame (hosts call it): saves stat changes at most every `saveInterval` seconds.
    public func update(dt: Double) {
        guard dirty else { return }
        sinceSave += dt
        if sinceSave >= saveInterval { saveNow() }
    }

    // MARK: Unlocks

    public func isUnlocked(_ id: String) -> Bool { record.unlocked[id] != nil }

    /// The unlocked achievements' ids, in display order.
    public var unlockedIDs: [String] { definitions.map(\.id).filter(isUnlocked) }

    /// Unlocks `id`: records it, saves, tells the platforms and raises an `unlocked` event (the
    /// toast). False when it was unlocked already or isn't defined (then `warnings` says so).
    @discardableResult
    public func unlock(_ id: String, date: Date = Date()) -> Bool {
        guard let definition = definition(id) else {
            warn("no achievement '\(id)'")
            return false
        }
        guard record.unlocked[id] == nil else { return false }
        // Unlocked by hand before its stat got there: the stat stays where it is.
        record.unlocked[id] = date
        for platform in platforms where platform.isAvailable {
            platform.unlockAchievement(definition.platformName)
            platform.commit()
        }
        raise(.unlocked, id, current: progress(id)?.current ?? 1, threshold: max(definition.threshold, 1))
        saveNow()
        return true
    }

    /// Locks `id` again (or everything with nil), and with `stats` sets the stats back to 0.
    /// For testing and debug menus; the platforms are reset too.
    public func reset(_ id: String? = nil, stats: Bool = false) {
        let ids = id.map { [$0] } ?? definitions.map(\.id)
        for id in ids {
            let wasUnlocked = record.unlocked.removeValue(forKey: id) != nil
            if let definition = definition(id) {
                for platform in platforms where platform.isAvailable { platform.clearAchievement(definition.platformName) }
                if stats, !definition.stat.isEmpty {
                    record.stats[definition.stat] = 0
                    for platform in platforms where platform.isAvailable { platform.setStat(definition.stat, 0, type: statType(definition.stat)) }
                }
            }
            if wasUnlocked { raise(.reset, id, current: 0, threshold: 0) }
        }
        if id == nil, stats {
            for name in record.stats.keys.sorted() {
                record.stats[name] = 0
                for platform in platforms where platform.isAvailable { platform.setStat(name, 0, type: statType(name)) }
            }
        }
        for platform in platforms where platform.isAvailable { platform.commit() }
        saveNow()
    }

    // MARK: Stats

    public func stat(_ name: String) -> Double { record.stats[name] ?? 0 }

    /// Sets a stat, then unlocks the achievements it reaches and raises progress events.
    public func setStat(_ name: String, _ value: Double) {
        guard !name.isEmpty, value.isFinite else { return }
        let old = stat(name)
        guard value != old else { return }
        record.stats[name] = value
        dirty = true
        let type = statType(name)
        for platform in platforms where platform.isAvailable { platform.setStat(name, value, type: type) }
        var unlockedAny = false
        for definition in definitions where definition.stat == name && definition.threshold > 0 && !isUnlocked(definition.id) {
            if value >= definition.threshold {
                unlockedAny = unlock(definition.id) || unlockedAny
            } else if let step = progressSteps.last(where: { old < $0 * definition.threshold && value >= $0 * definition.threshold }),
                      step > 0, step < 1 {
                raise(.progress, definition.id, current: value, threshold: definition.threshold)
                for platform in platforms where platform.isAvailable {
                    platform.indicateProgress(definition.platformName, current: Int(value), max: Int(definition.threshold))
                }
            }
        }
        if !unlockedAny, !definitions.contains(where: { $0.stat == name }) {
            warn("no achievement reads the stat '\(name)'")
        }
    }

    /// Adds `amount` (default 1) to a stat.
    public func addStat(_ name: String, _ amount: Double = 1) {
        setStat(name, stat(name) + amount)
    }

    /// Where `id` stands, nil for an unknown id.
    public func progress(_ id: String) -> AchievementProgress? {
        guard let definition = definition(id) else { return nil }
        let unlocked = record.unlocked[id]
        if definition.isManual || definition.threshold <= 0 {
            return AchievementProgress(id: id, unlocked: unlocked != nil, unlockedAt: unlocked, current: unlocked != nil ? 1 : 0,
                                       threshold: 1, fraction: unlocked != nil ? 1 : 0)
        }
        let current = stat(definition.stat)
        let fraction = unlocked != nil ? 1 : min(max(current / definition.threshold, 0), 1)
        return AchievementProgress(id: id, unlocked: unlocked != nil, unlockedAt: unlocked, current: current,
                                   threshold: definition.threshold, fraction: fraction)
    }

    /// Unlocks every stat achievement its stat already reaches (after loading or changing the definitions).
    private func evaluateAll() {
        for definition in definitions where !definition.stat.isEmpty && definition.threshold > 0 && !isUnlocked(definition.id) {
            if stat(definition.stat) >= definition.threshold { unlock(definition.id) }
        }
    }

    // MARK: Platforms

    /// Adds a store front and syncs with it.
    public func connect(_ platform: any AchievementPlatform) {
        guard !platforms.contains(where: { $0 === platform }) else { return }
        platforms.append(platform)
        sync()
    }

    public func disconnect(_ platform: any AchievementPlatform) {
        platforms.removeAll { $0 === platform }
    }

    /// Merges with every available platform: achievements unlocked there unlock here (a `synced`
    /// event, no toast), ones unlocked here are unlocked there, and each stat takes the larger
    /// value. Returns how many unlocks came from the platforms.
    @discardableResult
    public func sync() -> Int {
        var taken = 0
        for platform in platforms where platform.isAvailable {
            let remote = platform.unlockedAchievements(among: definitions.map(\.platformName))
            for definition in definitions {
                let there = remote?.contains(definition.platformName) ?? false
                if there, record.unlocked[definition.id] == nil {
                    record.unlocked[definition.id] = Date()
                    raise(.synced, definition.id, current: 1, threshold: 1)
                    taken += 1
                    dirty = true
                } else if !there, remote != nil, record.unlocked[definition.id] != nil {
                    platform.unlockAchievement(definition.platformName)
                }
            }
            for stat in statDefinitions {
                let local = record.stats[stat.id] ?? 0
                let theirs = platform.stat(stat.id, type: stat.type) ?? 0
                if theirs > local {
                    record.stats[stat.id] = theirs
                    dirty = true
                } else if local > theirs {
                    platform.setStat(stat.id, local, type: stat.type)
                }
            }
            platform.commit()
        }
        let before = record.unlocked.count
        evaluateAll()
        if dirty || record.unlocked.count != before { saveNow() }
        return taken
    }

    // MARK: Events

    /// The newest event's sequence (0 before any).
    public var lastSequence: Int { nextSequence - 1 }

    /// Events after `sequence` (the last 256 are kept).
    public func events(after sequence: Int) -> ArraySlice<AchievementEvent> {
        guard let i = events.firstIndex(where: { $0.sequence > sequence }) else { return [] }
        return events[i...]
    }

    /// Calls `handler` for every event from now on; returns a token for `removeListener`.
    @discardableResult
    public func onEvent(_ handler: @escaping (AchievementEvent) -> Void) -> Int {
        nextListener += 1
        listeners[nextListener] = handler
        return nextListener
    }

    public func removeListener(_ token: Int) { listeners[token] = nil }

    private func raise(_ kind: AchievementEvent.Kind, _ id: String, current: Double, threshold: Double) {
        let event = AchievementEvent(kind: kind, id: id, current: current, threshold: threshold, sequence: nextSequence)
        nextSequence += 1
        events.append(event)
        if events.count > 256 { events.removeFirst(events.count - 256) }
        for key in listeners.keys.sorted() { listeners[key]?(event) }
    }

    private func warn(_ message: String) {
        guard !warnings.contains(message) else { return }
        warnings.append(message)
        if warnings.count > 64 { warnings.removeFirst() }
        EngineLog.warning("Achievements: \(message)")
    }
}

// MARK: World

@MainActor
enum AchievementAttachment {
    private struct Entry {
        weak var world: World?
        let achievements: Achievements
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func get(_ world: World) -> Achievements? {
        let key = ObjectIdentifier(world)
        guard let entry = entries[key], entry.world === world else { return nil }
        return entry.achievements
    }

    static func set(_ achievements: Achievements?, for world: World) {
        entries = entries.filter { $0.value.world != nil }
        entries[ObjectIdentifier(world)] = achievements.map { Entry(world: world, achievements: $0) }
    }
}

extension World {
    /// The game's achievements, for visual scripts, the achievement toast and tools. Hosts set it
    /// (`ScenePlayback` from the project's `runtime.achievements`, the editor in play mode); the
    /// same object usually serves every scene of a run.
    public var achievements: Achievements? {
        get { AchievementAttachment.get(self) }
        set { AchievementAttachment.set(newValue, for: self) }
    }
}
