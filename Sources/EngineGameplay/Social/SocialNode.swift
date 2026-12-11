#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// A zone server's side of the social services (ACRO_NEEDS 18): `world.social`.
//
// It hosts the characters playing in its world (player entities with an `Inventory.owner`),
// tells the hub who is online (`login` / `logout`, presence changes), sends their requests to the
// hub over the bus and keeps what the hub sends back per character: chat lines, friend lists,
// group, guild, channels, replies. It also does what only the zone server can:
//
// - say, yell and emote audiences (characters within range in this world),
// - group frames (health, power, position of local members, `GroupMemberStatus`),
// - the world's `LootGroup`s, derived from the hub's groups (loot rolls, quest credit and the HUD
//   use them),
// - mail and guild bank operations, which move items between an inventory and a stored letter or
//   bank in one store transaction (`world.gameplayTransactionStore` when the social store is the
//   same object), with revision checks so two zone servers can't both take the same letter.
//
// Without configuration the first use makes a hub of its own on an in-process bus (one server, or
// tools in play mode); `connect(bus:id:)` joins a shared hub instead (two servers in one process
// now, other processes with item 16). The network adapter is `NetSocialServer` (EngineNet).

@MainActor
public final class SocialNode {
    public unowned let world: World
    /// This node's address on the bus.
    public private(set) var id: String = "zone"
    public private(set) var bus: (any SocialBus)?
    /// The hub this node made for itself (nil when it joined another's, or before first use).
    public private(set) var hub: SocialHub?
    public var settings = SocialSettings()
    /// The social store for mail and guild banks (nil: the inventory store when it is a
    /// `SocialStore`, else a memory store of this node's).
    public var store: (any SocialStore)? {
        get { explicitStore ?? (world.items.store as? any SocialStore) ?? fallbackStore }
        set { explicitStore = newValue }
    }
    private var explicitStore: (any SocialStore)?
    private lazy var fallbackStore: any SocialStore = MemorySocialStore()
    /// Wall-clock seconds (mail, bank days). Tests set their own; `connect` copies the hub's.
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    /// The zone name characters report (zone chat, rosters); empty: the character scene, else the node id.
    public var zone = ""
    /// Whether a player entity is a game master.
    public var isGameMaster: (Entity) -> Bool = { _ in false }
    /// A client world's mirror: the zone node its server runs (`NetSocialClient` sets it).
    public var mirrorNode = ""
    /// The node whose entity ids this world's entities carry: `mirrorNode` on a client, else `id`.
    public var localNode: String { mirrorNode.isEmpty ? id : mirrorNode }
    /// Called after each envelope from the hub was applied (the network adapter sends the events
    /// on at once instead of waiting for its next update).
    public var onReceive: (() -> Void)?
    /// Called for every event a hosted character gets (after the mirrors below are updated).
    public var onEvent: ((String, SocialEvent) -> Void)?
    /// Instance and queue state per character, from the hub's `SocialEvent.instance`s (ACRO_NEEDS 17).
    public internal(set) var instanceStates: [String: InstancePlayerState] = [:]
    /// Also told about every event (after `onEvent`): servers' own listeners (a zone server's instance travel).
    public var eventListeners: [(String, SocialEvent) -> Void] = []
    /// Resolvers for link kinds beyond item, quest, ability and player (`resolveLinks`): given the
    /// client's link and the speaker, return the server's link, or nil to drop it.
    public var linkResolvers: [String: (ChatLink, String) -> ChatLink?] = [:]

    // Hosted characters
    public private(set) var characters: [String: Entity] = [:] {
        didSet { ownerByEntity = nil }
    }
    /// `characters` the other way round (built on the first say / yell after a change).
    private var ownerByEntity: [Entity: String]?
    private var presences: [String: SocialPresence] = [:]

    // What the hub sent, per hosted character
    public private(set) var groups: [String: SocialGroup] = [:]
    public private(set) var guilds: [String: GuildView] = [:]
    public private(set) var friends: [String: [FriendView]] = [:]
    public private(set) var ignores: [String: [FriendView]] = [:]
    public private(set) var channels: [String: [ChannelView]] = [:]
    public private(set) var mutedUntil: [String: Double] = [:]
    public private(set) var groupInvites: [String: (from: String, group: String)] = [:]
    public private(set) var guildInvites: [String: (from: String, guild: String)] = [:]
    /// Group frames of every member any hosted character groups with.
    public private(set) var statuses: [String: GroupMemberStatus] = [:]
    /// The last chat lines each hosted character got (`chatLogCapacity`).
    public private(set) var chatLog: [String: [ChatMessage]] = [:]
    public var chatLogCapacity = 200
    /// Events not taken yet (`takeEvents`), per character (capped at 1,000).
    private var queues: [String: [SocialEvent]] = [:]

    // Requests
    private var nextRequest: UInt32 = 1
    public private(set) var results: [UInt32: SocialResult] = [:]
    private var resultOrder: [UInt32] = []
    private var lastStatus: Double = -.infinity
    private var nextMailID: UInt64 = 1

    public struct Stats: Equatable, Sendable {
        public var commands = 0
        public var events = 0
        public var mailSent = 0
        public var mailTaken = 0
        public var bankDeposits = 0
        public var bankWithdrawals = 0
        public var refused = 0
        public var storeFailures = 0
        /// Chat links the server couldn't resolve (spoofed or stale), dropped from lines (`resolveLinks`).
        public var linksDropped = 0
    }
    public internal(set) var stats = Stats()

    init(world: World) { self.world = world }

    // MARK: Wiring

    /// Joins `bus` as node `id` (a hub elsewhere on it owns the social state). Characters hosted
    /// before are logged in again there.
    public func connect(bus: any SocialBus, id: String) {
        self.bus?.detach(self.id)
        hub?.detach()
        hub = nil
        self.bus = bus
        self.id = id
        bus.attach(id) { [weak self] envelope in self?.receive(envelope) }
        for (owner, entity) in characters.sorted(by: { $0.key < $1.key }) {
            characters[owner] = nil
            login(entity)
        }
    }

    /// Makes a hub of this node's own on an in-process bus (with this node's store) and joins it.
    @discardableResult
    public func startLocalHub(id: String = "zone", store: (any SocialStore)? = nil) -> SocialHub {
        let bus = InProcessSocialBus()
        bus.encodes = false  // nothing crosses a process: hand the values over as they are
        let hub = SocialHub(bus: bus, store: store ?? self.store, settings: settings)
        hub.clock = { [unowned self] in clock() }
        connect(bus: bus, id: id)
        self.hub = hub
        return hub
    }

    private func ensureConnected() {
        if bus == nil { startLocalHub(id: id) }
    }

    // MARK: Characters

    /// The owner key of a player entity (`Inventory.owner`), or nil.
    public func owner(of entity: Entity) -> String? {
        guard world.isAlive(entity), let owner = world.get(Inventory.self, for: entity)?.owner, !owner.isEmpty else { return nil }
        return owner
    }

    /// The hosted character named `name` (case-insensitive).
    public func entity(named name: String) -> Entity? {
        presences.values.first { $0.name.lowercased() == name.lowercased() }.flatMap { characters[$0.owner] }
    }

    public func presence(of owner: String) -> SocialPresence? { presences[owner] }

    /// What the hub should know about `entity`: name (`name`, its `Name`, else its owner), zone,
    /// faction, level, class.
    public func makePresence(_ entity: Entity, owner: String, name: String? = nil) -> SocialPresence {
        let shown = name ?? presences[owner]?.name ?? world.get(Name.self, for: entity)?.value.nilIfEmpty ?? owner
        let zoneName = zone.nilIfEmpty ?? world.characters.scene.nilIfEmpty ?? id
        return SocialPresence(owner: owner, name: shown, node: id, zone: zoneName, faction: world.faction(of: entity),
                              level: Int(world.stat("level", of: entity) ?? 1), characterClass: world.get(Inventory.self, for: entity)?.characterClass ?? "",
                              gameMaster: isGameMaster(entity))
    }

    /// Tells the hub `entity` is online here (its `Inventory.owner` is the character). `name`
    /// overrides its `Name` (a connect token's character name).
    @discardableResult
    public func login(_ entity: Entity, name: String? = nil) -> SocialResult {
        guard let owner = owner(of: entity) else { return .refused(.notLoggedIn, "no Inventory.owner on that entity") }
        ensureConnected()
        let presence = makePresence(entity, owner: owner, name: name)
        characters[owner] = entity
        presences[owner] = presence
        return perform(SocialCommand(op: .login, owner: owner, presence: presence)) ?? SocialResult()
    }

    /// Tells the hub `owner` left (a disconnect, a handoff out).
    public func logout(_ owner: String) {
        guard characters[owner] != nil else { return }
        send(SocialCommand(op: .logout, owner: owner))
        characters[owner] = nil
        presences[owner] = nil
        if let group = groups.removeValue(forKey: owner) { syncLootGroup(owner: owner, group: nil, old: group) }
        guilds[owner] = nil
        friends[owner] = nil
        ignores[owner] = nil
        channels[owner] = nil
        mutedUntil[owner] = nil
        groupInvites[owner] = nil
        guildInvites[owner] = nil
        chatLog[owner] = nil
        queues[owner] = nil
    }

    /// Forgets `owner` here without telling the hub: it moved to another zone server, whose node
    /// logs it in there (ACRO_NEEDS 16). Its group, guild and channels stay at the hub.
    public func forget(_ owner: String) {
        guard characters[owner] != nil else { return }
        characters[owner] = nil
        presences[owner] = nil
        if let group = groups.removeValue(forKey: owner) { syncLootGroup(owner: owner, group: nil, old: group) }
        guilds[owner] = nil
        friends[owner] = nil
        ignores[owner] = nil
        channels[owner] = nil
        mutedUntil[owner] = nil
        groupInvites[owner] = nil
        guildInvites[owner] = nil
        chatLog[owner] = nil
        queues[owner] = nil
    }

    public func logout(_ entity: Entity) {
        if let owner = characters.first(where: { $0.value == entity })?.key { logout(owner) }
    }

    public func isOnline(_ owner: String) -> Bool { characters[owner] != nil }

    // MARK: Requests

    /// Sends a command to the hub; returns its request number (`result(of:)`).
    @discardableResult
    public func send(_ command: SocialCommand) -> UInt32 {
        ensureConnected()
        var command = command
        if command.request == 0, !SocialOp.nodeOnly.contains(command.op) || command.op == .login || command.op == .announce {
            command.request = nextRequest
            nextRequest = nextRequest == .max ? 1 : nextRequest + 1
        }
        stats.commands += 1
        bus?.send(SocialEnvelope(from: id, to: socialHubAddress, sent: clock(), commands: [command]))
        return command.request
    }

    /// Sends a command and returns its result when the hub already answered (an in-process hub
    /// answers at once), else nil (`result(of:)` later).
    @discardableResult
    public func perform(_ command: SocialCommand) -> SocialResult? {
        let request = send(command)
        return request == 0 ? SocialResult() : results[request]
    }

    /// The hub's answer to `request`, once it came.
    public func result(of request: UInt32) -> SocialResult? { results[request] }

    /// A social op as `owner` (a hosted character): friends, ignores, groups, guilds, channels.
    /// Returns the request number.
    @discardableResult
    public func request(_ op: SocialOp, as owner: String, target: String = "", text: String = "", value: Int = 0, flag: Bool = false,
                        rank: GuildRank? = nil) -> UInt32 {
        send(SocialCommand(op: op, owner: owner, target: target, text: text, value: value, flag: flag, rank: rank))
    }

    /// `request` and its result when the hub answered at once.
    @discardableResult
    public func perform(_ op: SocialOp, as owner: String, target: String = "", text: String = "", value: Int = 0, flag: Bool = false,
                        rank: GuildRank? = nil) -> SocialResult? {
        results[request(op, as: owner, target: target, text: text, value: value, flag: flag, rank: rank)]
    }

    /// Says `text` on `channel` as `owner`. `target` is a whisper's character name or a custom
    /// channel's name. Say, yell and emote reach the characters in range here. Links are
    /// resolved again from this server's data first (`resolveLinks`): spoofed ones are dropped.
    @discardableResult
    public func chat(_ channel: ChatChannel, _ text: String, from owner: String, to target: String = "", links: [ChatLink] = []) -> UInt32 {
        var audience: [String]?
        if [.say, .yell, .emote].contains(channel) { audience = self.audience(of: owner, range: channel == .yell ? settings.yellRange : settings.sayRange) }
        let (text, links, _) = resolveLinks(links, in: text, owner: owner)
        return send(SocialCommand(op: .chat, owner: owner, target: target, chat: ChatMessage(channel: channel, text: text, links: links), audience: audience))
    }

    /// The hosted characters within `range` of `owner` (say, yell, emote and roll audiences).
    func audience(of owner: String, range: Float) -> [String]? {
        guard let speaker = characters[owner] else { return nil }
        let here = position(speaker)
        // Characters near the speaker from the unit grid (ACRO_NEEDS 6), plus any without
        // `Health` (not units, so not in the grid).
        let byEntity = ownerByEntity ?? Dictionary(characters.map { ($0.value, $0.key) }, uniquingKeysWith: { a, _ in a })
        ownerByEntity = byEntity
        var near = Set(world.unitsNear(here, radius: range).compactMap { byEntity[$0] })
        for (name, entity) in characters where !world.has(Health.self, for: entity) { near.insert(name) }
        return near.filter { name in
            guard name != owner, let entity = characters[name], world.isAlive(entity) else { return false }
            return length(position(entity) - here) <= range
        }.sorted()
    }

    /// A random roll ("/roll", "/roll 50", "/roll 10-20") as `owner`: the hub picks the number and
    /// tells the roller's group (else the characters within say range) "Doug rolls 42 (1-100)".
    @discardableResult
    public func roll(as owner: String, low: Int = 1, high: Int = 100) -> UInt32 {
        send(SocialCommand(op: .roll, owner: owner, text: "\(low)-\(high)", audience: audience(of: owner, range: settings.sayRange)))
    }

    /// Server-side moderation (tools, admin consoles): mutes (or unmutes) the character `name` for
    /// `seconds`, as the server itself (`SocialHub.serverOwner`, a game master that is never online).
    @discardableResult
    public func mute(_ name: String, seconds: Int, reason: String = "", unmute: Bool = false) -> UInt32 {
        send(SocialCommand(op: unmute ? .unmute : .mute, owner: SocialHub.serverOwner, target: name, text: reason, value: seconds))
    }

    /// A system line to every character online on every zone server (the hub sends it), as the
    /// server itself or a game master (`as`). `sender` names who announces ("" shows none).
    @discardableResult
    public func announce(_ text: String, sender: String = "", as owner: String = SocialHub.serverOwner) -> UInt32 {
        send(SocialCommand(op: .announce, owner: owner, target: sender, text: text))
    }

    private func position(_ entity: Entity) -> Vec3 {
        let m = world.worldMatrix(of: entity)
        return Vec3(m.c3.x, m.c3.y, m.c3.z)
    }

    // MARK: Receiving

    /// Handles an envelope from the hub (the bus calls it).
    public func receive(_ envelope: SocialEnvelope) {
        for delivery in envelope.deliveries {
            for event in delivery.events { apply(event, for: delivery.owner) }
        }
        onReceive?()
    }

    /// Updates the mirrors for an event `owner` got and queues it. A client world's mirror
    /// (`NetSocialClient`) applies its events with this too.
    public func apply(_ event: SocialEvent, for owner: String) {
        stats.events += 1
        switch event {
        case .reply(let request, let failure, let message):
            results[request] = SocialResult(failure: failure, message: message)
            resultOrder.append(request)
            if resultOrder.count > 1000 { results[resultOrder.removeFirst()] = nil }
            if failure != nil { stats.refused += 1 }
        case .chat(let message):
            chatLog[owner, default: []].append(message)
            if chatLog[owner]!.count > chatLogCapacity { chatLog[owner]!.removeFirst(chatLog[owner]!.count - chatLogCapacity) }
        case .friends(let f, let i):
            friends[owner] = f
            ignores[owner] = i
        case .group(let group):
            let old = groups[owner]
            groups[owner] = group
            groupInvites[owner] = nil
            if group == nil, let old { for member in old.members where member.owner != owner { if !groups.values.contains(where: { $0.member(member.owner) != nil }) { statuses[member.owner] = nil } } }
            syncLootGroup(owner: owner, group: group, old: old)
        case .groupInvite(let from, let group):
            groupInvites[owner] = (from, group)
        case .memberStatus(let list):
            for status in list { statuses[status.owner] = status }
        case .guild(let view):
            guilds[owner] = view
            guildInvites[owner] = nil
        case .guildInvite(let from, let guild):
            guildInvites[owner] = (from, guild)
        case .channels(let list):
            channels[owner] = list
        case .mailArrived, .guildBankChanged:
            break
        case .muted(let until, _):
            mutedUntil[owner] = until
        case .instance(let e):
            instanceStates[owner, default: InstancePlayerState()].apply(e)
        }
        if characters[owner] != nil || bus == nil {
            queues[owner, default: []].append(event)
            if queues[owner]!.count > 1000 { queues[owner]!.removeFirst(queues[owner]!.count - 1000) }
        }
        onEvent?(owner, event)
        for listener in eventListeners { listener(owner, event) }
    }

    /// The events `owner` got since the last call.
    public func takeEvents(for owner: String) -> [SocialEvent] { queues.removeValue(forKey: owner) ?? [] }

    /// Owners with events waiting.
    public var ownersWithEvents: [String] { queues.keys.sorted() }

    /// Keeps the world's loot groups equal to the hub's groups (`LootGroup` derived from `SocialGroup`).
    private func syncLootGroup(owner: String, group: SocialGroup?, old: SocialGroup?) {
        guard world.loot.isAuthority || bus == nil else { return }
        if let group {
            if let old, old.id != group.id { drop(owner, fromLootGroup: old.id) }
            let next = world.loot.groups[group.id]?.nextRoundRobin ?? 0
            world.setLootGroup(group.lootGroup(nextRoundRobin: next))
        } else if let old {
            drop(owner, fromLootGroup: old.id)
        }
    }

    private func drop(_ owner: String, fromLootGroup id: String) {
        guard var loot = world.loot.groups[id] else { return }
        loot.members.removeAll { $0 == owner }
        if loot.members.count < 2 { world.removeLootGroup(id) } else { world.setLootGroup(loot) }
    }

    // MARK: Views for the HUD and tools

    /// `owner`'s group with its members' frames (the HUD's party and raid frames).
    public func groupView(for owner: String) -> (group: SocialGroup, statuses: [GroupMemberStatus])? {
        guard let group = groups[owner] else { return nil }
        return (group, group.members.map { statuses[$0.owner] ?? GroupMemberStatus(owner: $0.owner, name: $0.name, online: $0.online) })
    }

    /// The entities of `owner`'s group members hosted here (interest management's `relevantTo`).
    public func groupEntities(of owner: String) -> Set<Entity> {
        guard let group = groups[owner] else { return [] }
        return Set(group.members.compactMap { $0.owner == owner ? nil : characters[$0.owner] })
    }

    // MARK: Update

    /// Logs out characters whose entities are gone, sends presence changes and group frames, and
    /// runs the local hub's timers. Call once per tick.
    public func update() {
        guard bus != nil else { return }
        for (owner, entity) in characters.sorted(by: { $0.key < $1.key }) {
            guard world.isAlive(entity), self.owner(of: entity) == owner else {
                logout(owner)
                continue
            }
            let now = makePresence(entity, owner: owner)
            if now != presences[owner] {
                presences[owner] = now
                send(SocialCommand(op: .presence, owner: owner, presence: now))
            }
        }
        let now = clock()
        if now - lastStatus >= settings.memberStatusInterval {
            lastStatus = now
            let grouped = characters.filter { groups[$0.key] != nil }
            if let first = grouped.keys.sorted().first {
                let list = grouped.sorted { $0.key < $1.key }.map { status(owner: $0.key, entity: $0.value) }
                send(SocialCommand(op: .memberStatus, owner: first, statuses: list))
            }
        }
        bus?.poll()
        hub?.update()
        (bus as? InProcessSocialBus)?.update(time: now)
    }

    /// A hosted member's frame.
    public func status(owner: String, entity: Entity) -> GroupMemberStatus {
        let health = world.get(Health.self, for: entity)
        let pool = world.get(Attributes.self, for: entity)?.pools.first
        let p = position(entity)
        return GroupMemberStatus(owner: owner, name: presences[owner]?.name ?? owner, node: id, entity: world.ensureID(of: entity),
                                 zone: presences[owner]?.zone ?? "", online: true, dead: health?.dead ?? false, health: health?.current ?? 0,
                                 healthMax: health?.max ?? 0, power: pool?.current ?? 0, powerMax: pool?.max ?? 0, powerType: pool?.name ?? "",
                                 level: presences[owner]?.level ?? 1, position: [p.x, p.y, p.z])
    }

    // MARK: Store helpers

    func newMailID() -> String {
        defer { nextMailID += 1 }
        var random = LootRandom(seed: UInt64(bitPattern: Int64(clock() * 1e6)) ^ nextMailID &* 0x9E37_79B9)
        return "\(id)-\(nextMailID)-\(String(random.next() & 0xFFFF_FFFF, radix: 16))"
    }

    /// The character stored under `name` (the hub's directory): (owner, name).
    public func findCharacter(named name: String) -> (owner: String, name: String)? {
        if let hub, let found = hub.findCharacter(named: name) { return found }
        if let p = presences.values.first(where: { $0.name.lowercased() == name.lowercased() }) { return (p.owner, p.name) }
        guard let store, let record = try? store.findSocial(kind: SocialKind.character, index: name.lowercased()).first,
              let c = try? record.decode(SocialCharacterRecord.self) else { return nil }
        return (c.owner, c.name)
    }

    /// Tells the hub (and through it, an online recipient's node) about a letter or a bank change.
    func notify(_ op: SocialOp, owner: String, target: String, text: String = "") {
        send(SocialCommand(op: op, owner: owner, target: target, text: text))
    }

    func countFailure() { stats.storeFailures += 1 }
    func countRefusal() { stats.refused += 1 }
    func countMail(sent: Bool) { if sent { stats.mailSent += 1 } else { stats.mailTaken += 1 } }
    func countBank(deposit: Bool) { if deposit { stats.bankDeposits += 1 } else { stats.bankWithdrawals += 1 } }
}

extension String {
    var nilIfEmpty: String? { isEmpty ? nil : self }
}

// MARK: World

@MainActor
enum SocialAttachment {
    private struct Entry {
        weak var world: World?
        let node: SocialNode
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func node(for world: World) -> SocialNode {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.node }
        entries = entries.filter { $0.value.world != nil }
        let node = SocialNode(world: world)
        entries[key] = Entry(world: world, node: node)
        return node
    }
}

extension World {
    /// This world's social node: hosted characters, their chat, friends, group, guild and channels,
    /// and the mail and guild bank operations (ACRO_NEEDS 18).
    public var social: SocialNode { SocialAttachment.node(for: self) }
}
