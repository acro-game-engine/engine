#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Saving characters (ACRO_NEEDS 14): `world.loadCharacter(for:)` when a player logs in (its
// record, inventory and buyback list), then `world.updateCharacterSaves(time:)` every tick saves
// the tracked characters every `saveInterval`, and `world.saveCharacter(_:now:)` on logout and
// zone handoff (item 16). Saves are skipped when nothing changed. A dedicated server calls the
// periodic save and flushes everything on shutdown (`DedicatedServer`, docs/Server.md "Database").

/// Counters (`world.characters.stats`).
public struct CharacterSaveStats: Equatable, Sendable {
    public var loads = 0
    public var saves = 0
    /// Saves skipped because nothing had changed since the last one.
    public var unchanged = 0
    public var failures = 0
    public var lastError = ""
}

/// The world's character persistence: stores, the save policy and the tracked characters (`World.characters`).
@MainActor
public final class CharacterState {
    public struct Tracked: Equatable, Sendable {
        public var owner: String
        /// The stored revision (0: never saved).
        public var revision: UInt64
        /// What was last saved (bookkeeping cleared), to skip saves that change nothing.
        var saved: CharacterRecord?
        /// A save was asked for (`saveCharacter(_:now: false)`) before the next periodic one.
        var dirty = false
    }

    /// Where characters persist (nil: they aren't saved).
    public var store: (any CharacterStore)?
    /// Where buyback lists and vendor stock persist (nil: memory only).
    public var records: (any GameRecordStore)?
    /// Seconds between periodic saves of every tracked character (0: only explicit saves).
    public var saveInterval: Double = 60
    /// Cooldowns at least this long (seconds left when saved) are saved and resume after a logout.
    public var persistentCooldown: Float = 60
    /// The scene (zone) name written into records.
    public var scene = ""
    /// The wall clock (Unix seconds) for cooldowns and `savedAt`.
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    public internal(set) var tracked: [Entity: Tracked] = [:]
    public internal(set) var stats = CharacterSaveStats()
    var nextSave: Double?

    public init() {}
}

@MainActor
enum CharacterAttachment {
    private struct Entry {
        weak var world: World?
        let state: CharacterState
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> CharacterState {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = CharacterState()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

extension World {
    /// Character persistence: stores, save policy, tracked characters.
    public var characters: CharacterState { CharacterAttachment.state(for: self) }

    /// The store that commits every gameplay store's changes in one transaction: the inventory
    /// store when it is a `GameplayTransactionStore` and the quest and character stores are the
    /// same object (or unset). Nil otherwise: requests then commit each store on its own.
    public var gameplayTransactionStore: (any GameplayTransactionStore)? {
        guard let store = items.store, let transactional = store as? any GameplayTransactionStore else { return nil }
        if let quests = quests.store, quests !== store { return nil }
        if let characters = characters.store, characters !== store { return nil }
        return transactional
    }

    // MARK: Records

    /// `entity`'s state as a character record (owner: its `Inventory.owner`), or nil without an owner.
    public func characterRecord(of entity: Entity) -> CharacterRecord? {
        guard isAlive(entity), let owner = get(Inventory.self, for: entity)?.owner, !owner.isEmpty else { return nil }
        let state = characters
        var record = CharacterRecord(owner: owner, scene: state.scene)
        if let t = get(Transform.self, for: entity) {
            record.position = [t.position.x, t.position.y, t.position.z]
            record.rotation = [t.rotation.vector.x, t.rotation.vector.y, t.rotation.vector.z, t.rotation.vector.w]
        }
        if let a = get(Attributes.self, for: entity) {
            for (stat, value) in a.base {
                if stat.hasPrefix("reputation.") { record.reputation[String(stat.dropFirst("reputation.".count))] = value } else { record.base[stat] = value }
            }
            for pool in a.pools { record.pools[pool.name] = pool.current }
        }
        record.health = get(Health.self, for: entity)?.current
        let now = state.clock()
        for (ability, left) in abilities.timers[entity]?.cooldowns ?? [:] where left >= state.persistentCooldown {
            record.cooldowns[ability] = now + Double(left)
        }
        // Discovered map areas (fog of war, ACRO_NEEDS 30).
        if let discovery = get(MapDiscovery.self, for: entity), discovery.zones.values.contains(where: { !$0.isEmpty }) {
            record.values[MapDiscovery.recordKey] = discovery.recordText
        }
        record.revision = state.tracked[entity]?.revision ?? 0
        record.savedAt = now
        return record
    }

    /// Puts `record` on `entity`: position, base stats and reputation, pools, health, cooldowns, discovered map areas.
    public func applyCharacter(_ record: CharacterRecord, to entity: Entity) {
        guard isAlive(entity) else { return }
        if var t = get(Transform.self, for: entity) {
            if record.position.count == 3 { t.position = Vec3(record.position[0], record.position[1], record.position[2]) }
            if record.rotation.count == 4 { t.rotation = Quat(record.rotation[0], record.rotation[1], record.rotation[2], record.rotation[3]) }
            add(t, to: entity)
        }
        if !record.base.isEmpty || !record.reputation.isEmpty || !record.pools.isEmpty {
            if !has(Attributes.self, for: entity) { add(Attributes(), to: entity) }
            modifyAttributes(entity) { a in
                for (stat, value) in record.base { a.base[stat] = value }
                for (faction, value) in record.reputation { a.base["reputation.\(faction)"] = value }
            }
            modifyAttributes(entity) { a in
                for i in a.pools.indices {
                    if let current = record.pools[a.pools[i].name] { a.pools[i].current = Swift.min(Swift.max(0, current), a.pools[i].max) }
                }
            }
        }
        if let current = record.health, var health = get(Health.self, for: entity) {
            health.current = Swift.min(current, health.max)
            add(health, to: entity)
        }
        if let text = record.values[MapDiscovery.recordKey], var discovery = MapDiscovery(recordText: text) {
            discovery.radius = get(MapDiscovery.self, for: entity)?.radius ?? 0
            add(discovery, to: entity)
        }
        let now = characters.clock()
        for (ability, ready) in record.cooldowns where ready > now {
            abilities.timers[entity, default: CasterTimers()].cooldowns[ability] = Float(ready - now)
        }
    }

    // MARK: Login, saves, logout

    /// A player logged in: loads `entity`'s character record (when its owner has one), its stored
    /// inventory and buyback list, and tracks it for saves. Returns whether a record was found.
    @discardableResult
    public func loadCharacter(for entity: Entity) throws -> Bool {
        guard let owner = get(Inventory.self, for: entity)?.owner, !owner.isEmpty else { return false }
        let state = characters
        let record = try state.store?.loadCharacter(owner: owner)
        if let record { applyCharacter(record, to: entity) }
        try loadInventory(for: entity)
        if let data = try state.records?.loadRecord(kind: "buyback", key: owner),
           let list = try? JSONDecoder().decode([VendorBuyback].self, from: data) {
            vendors.buyback[owner] = list
        }
        quests.unload(owner)
        state.tracked[entity] = CharacterState.Tracked(owner: owner, revision: record?.revision ?? 0, saved: record?.content)
        state.stats.loads += 1
        return record != nil
    }

    /// The commit that saves `entity`'s character now (nil: not tracked, no owner or no store).
    func characterCommit(for entity: Entity, reason: String) -> CharacterCommit? {
        guard characters.store != nil, let tracked = characters.tracked[entity], var record = characterRecord(of: entity),
              record.owner == tracked.owner else { return nil }
        record.revision = tracked.revision + 1
        return CharacterCommit(record: record, expectedRevision: tracked.revision, reason: reason)
    }

    /// After `commit` was stored.
    func characterCommitted(_ commit: CharacterCommit, entity: Entity) {
        guard var tracked = characters.tracked[entity] else { return }
        tracked.revision = commit.record.revision
        tracked.saved = commit.record.content
        tracked.dirty = false
        characters.tracked[entity] = tracked
        characters.stats.saves += 1
    }

    /// Saves `entity`'s character: at once (`now`: logout, zone handoff, before a risky step), or
    /// with the next periodic save. Its buyback list is saved with it. Returns false when the save
    /// failed (`characters.stats.lastError`) or the entity isn't a tracked character.
    @discardableResult
    public func saveCharacter(_ entity: Entity, now: Bool = true, reason: String = "save") -> Bool {
        let state = characters
        guard let tracked = state.tracked[entity] else { return false }
        guard now else {
            state.tracked[entity]?.dirty = true
            return true
        }
        guard let store = state.store, let commit = characterCommit(for: entity, reason: reason) else { return state.store == nil }
        if commit.record.content == tracked.saved {
            state.stats.unchanged += 1
            return true
        }
        do {
            if let transactional = gameplayTransactionStore, (transactional as AnyObject) === (store as AnyObject) {
                try transactional.commit(GameplayTransaction(characters: [commit], records: buybackRecords([tracked.owner])))
            } else {
                try store.commit(commit.record, expectedRevision: commit.expectedRevision, reason: reason)
                if let records = state.records { try records.saveRecords(buybackRecords([tracked.owner])) }
            }
        } catch {
            state.stats.failures += 1
            state.stats.lastError = "\(tracked.owner): \(error)"
            return false
        }
        characterCommitted(commit, entity: entity)
        return true
    }

    /// Saves every tracked character (skipping unchanged ones) and the vendors' stock. Returns how many saves failed.
    @discardableResult
    public func saveCharacters(reason: String = "save") -> Int {
        let state = characters
        var failed = 0
        for entity in state.tracked.keys.sorted(by: { $0.index < $1.index }) {
            if !isAlive(entity) {
                state.tracked[entity] = nil
                continue
            }
            if !saveCharacter(entity, now: true, reason: reason) { failed += 1 }
        }
        if let records = state.records {
            let stock = vendorStockRecords()
            if !stock.isEmpty {
                do { try records.saveRecords(stock) } catch {
                    failed += 1
                    state.stats.failures += 1
                    state.stats.lastError = "vendor stock: \(error)"
                }
            }
        }
        return failed
    }

    /// The periodic save: call every tick with the simulation time. Every `saveInterval` seconds
    /// it saves all tracked characters; characters marked with `saveCharacter(_:now: false)` are
    /// saved on the next tick.
    public func updateCharacterSaves(time: Double) {
        let state = characters
        guard state.store != nil || state.records != nil else { return }
        if state.nextSave == nil { state.nextSave = time + state.saveInterval }
        if state.saveInterval > 0, let next = state.nextSave, time >= next {
            state.nextSave = time + state.saveInterval
            saveCharacters(reason: "periodic")
            return
        }
        for (entity, tracked) in state.tracked where tracked.dirty { saveCharacter(entity, now: true, reason: "requested") }
    }

    /// A player logged out (or moved to another zone server): saves its character and stops
    /// tracking it; its quest record and buyback list are forgotten here (reloaded at the next
    /// login). Returns whether the save succeeded.
    @discardableResult
    public func logoutCharacter(_ entity: Entity, reason: String = "logout") -> Bool {
        let state = characters
        guard let tracked = state.tracked[entity] else { return false }
        let saved = saveCharacter(entity, now: true, reason: reason)
        state.tracked[entity] = nil
        quests.unload(tracked.owner)
        if state.records != nil || gameplayTransactionStore != nil { vendors.buyback[tracked.owner] = nil }
        return saved
    }

    /// Stops tracking `entity`'s character without saving it: it was saved by the transaction that
    /// handed it to another zone server (ACRO_NEEDS 16), which owns it now. Its quest record and
    /// buyback list are forgotten here like at a logout.
    public func forgetCharacter(_ entity: Entity) {
        let state = characters
        guard let tracked = state.tracked.removeValue(forKey: entity) else { return }
        quests.unload(tracked.owner)
        vendors.buyback[tracked.owner] = nil
    }

    /// The revision `entity`'s tracked character was last loaded or saved at (nil: not tracked).
    public func characterRevision(of entity: Entity) -> UInt64? { characters.tracked[entity]?.revision }

    /// The commit that saves `entity`'s character now, for a transaction of the caller's (a zone
    /// handoff's), and records it as saved once `stored` is called after the commit succeeded.
    public func characterSave(of entity: Entity, reason: String) -> (commit: CharacterCommit, records: [GameRecordCommit], stored: () -> Void)? {
        guard let tracked = characters.tracked[entity], let commit = characterCommit(for: entity, reason: reason) else { return nil }
        return (commit, buybackRecords([tracked.owner]), { [unowned self] in self.characterCommitted(commit, entity: entity) })
    }

    // MARK: Buyback lists and vendor stock

    /// The buyback records of `owners` as they are now.
    func buybackRecords(_ owners: [String]) -> [GameRecordCommit] {
        owners.compactMap { owner in
            let list = vendors.buyback[owner] ?? []
            return try? GameRecordCommit(kind: "buyback", key: owner, value: list, items: list.map(\.item))
        }
    }

    /// The buyback record of `owner` with `list`.
    func buybackRecord(_ owner: String, _ list: [VendorBuyback]) -> GameRecordCommit? {
        try? GameRecordCommit(kind: "buyback", key: owner, value: list, items: list.map(\.item))
    }

    struct VendorStockEntry: Codable {
        var index: Int
        var left: Int
        /// Seconds until it refills (nil: not counting down).
        var restockIn: Double?
    }

    /// A vendor's key in the record store: its persistent `EntityID` (nil without one).
    func vendorKey(_ vendor: Entity) -> String? { id(of: vendor).map { "\($0)" } }

    /// Every vendor's stock as records.
    func vendorStockRecords() -> [GameRecordCommit] {
        let state = vendors
        var out: [GameRecordCommit] = []
        for (vendor, offers) in state.stock {
            guard let key = vendorKey(vendor) else { continue }
            let entries = offers.map { VendorStockEntry(index: $0.key, left: $0.value.left, restockIn: $0.value.restockAt.map { $0 - state.time }) }
                .sorted { $0.index < $1.index }
            if let record = try? GameRecordCommit(kind: "vendorStock", key: key, value: entries) { out.append(record) }
        }
        return out
    }

    /// Restores the stock of every vendor (an entity with `Vendor` and a persistent id) from the record store.
    @discardableResult
    public func loadVendorStock() throws -> Int {
        guard let records = characters.records else { return 0 }
        var loaded = 0
        var vendorsFound: [Entity] = []
        query(Vendor.self) { entity, _ in vendorsFound.append(entity) }
        let state = vendors
        for vendor in vendorsFound {
            guard let key = vendorKey(vendor), let data = try records.loadRecord(kind: "vendorStock", key: key),
                  let entries = try? JSONDecoder().decode([VendorStockEntry].self, from: data) else { continue }
            var stock: [Int: (left: Int, restockAt: Double?)] = [:]
            for e in entries { stock[e.index] = (e.left, e.restockIn.map { state.time + $0 }) }
            state.stock[vendor] = stock
            loaded += 1
        }
        return loaded
    }
}
