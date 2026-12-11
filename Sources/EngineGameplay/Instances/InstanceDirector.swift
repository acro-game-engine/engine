#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The instance director (ACRO_NEEDS 17; docs/Server.md "Instances"): one per realm, beside the
// social hub (in the world service), on the same bus. It
//
// - answers the instance and queue ops players send through their zone server (`SocialOp.instanceOps`);
// - keeps the registry of running instances (made by instance hosts, which report every second)
//   and which group or match each belongs to: a group walking into a dungeon portal gets its own
//   copy, made on the least loaded host that takes that kind (dungeons and arenas share host
//   processes; raids and battlegrounds get a process of their own through `startDedicatedHost`);
// - hands out tickets (`InstanceEvent.transfer`) that make the players' zone servers save them,
//   set their presence row `transferring` to the instance and redirect their clients there;
// - keeps raid lockouts (the store's `instance.lockouts` records, written by the instance host
//   when a boss dies): a player saved to one instance of a raid can't enter another until the
//   weekly reset, and a saved instance is made again with its dead bosses still dead;
// - runs the queues (Matchmaker.swift): a match forms (or grows) a group and starts its ready
//   check (the hub's own group ready check); when everyone is ready the instance is made and
//   everyone gets a ticket; decliners leave the queue, the others keep their place;
// - updates arena ratings (Elo) when a match ends and gives the deserter debuff to players who
//   leave a battleground or arena early.

@MainActor
public final class InstanceDirector {
    public let hub: SocialHub
    public let bus: any SocialBus
    public private(set) var config: InstanceWorldConfig
    /// Lockouts, saved instance state, ratings, deserter records (nil: kept in memory only).
    public var store: (any GameRecordStore)?
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    /// Starts a dedicated host process for `spec` (the world service); returns the host id it will
    /// announce itself with (nil: couldn't, the instance goes to a shared host).
    public var startDedicatedHost: ((InstanceSpec) -> String?)?
    /// Structured log lines (event, fields).
    public var log: ((String, [String: String]) -> Void)?
    /// Seconds without a heartbeat before a host counts as gone.
    public var hostTimeout: Double = 10

    public struct Stats: Codable, Equatable, Sendable {
        public var created = 0
        public var closed = 0
        public var failed = 0
        public var tickets = 0
        public var lockoutRefusals = 0
        public var bossKills = 0
        public var queueJoins = 0
        public var pops = 0
        public var popsAccepted = 0
        public var popsDeclined = 0
        public var matchesEnded = 0
        public var ratingUpdates = 0
        public var deserters = 0
        public var resets = 0
    }
    public private(set) var stats = Stats()

    struct Host {
        var status: InstanceHostStatus
        var lastSeen: Double
        var creating: Set<String> = []
    }
    private var hosts: [String: Host] = [:]

    struct Instance {
        var spec: InstanceSpec
        var host: String
        var addresses: [String] = []
        var state = "creating"
        var created: Double
        var players: [String] = []
        var emptySince: Double?
        var pending: [String: InstanceTicket] = [:]
        var matchOver = false
        var scores: [Int]?
    }
    private var instances: [String: Instance] = [:]
    /// "<group or owner>|<map>" → instance.
    private var groupInstances: [String: String] = [:]
    /// Owner → the instance it is in (hosts' reports).
    private var inside: [String: String] = [:]
    /// Owner → a ticket it got and when.
    private var ticketed: [String: (instance: String, at: Double)] = [:]
    /// Dedicated hosts started for an instance and not announced yet: host → spec.
    private var awaitingHost: [String: InstanceSpec] = [:]
    private var lockoutCache: [String: PlayerLockouts] = [:]
    private var memoryRecords: [String: Data] = [:]

    public private(set) var entries: [QueueEntry] = []
    private var nextEntry: UInt64 = 1

    struct Proposal {
        var id: UInt32
        var match: QueueMatch
        var groups: [String]
        var results: [String: Bool] = [:]
        var expires: Double
    }
    private var proposals: [UInt32: Proposal] = [:]
    private var nextProposal: UInt32 = 1
    private var nextInstance = 1
    private var lastMatchmaking = -Double.infinity
    private let started: Double

    public init(hub: SocialHub, bus: any SocialBus, config: InstanceWorldConfig, store: (any GameRecordStore)? = nil) {
        self.hub = hub
        self.bus = bus
        self.config = config
        self.store = store
        started = Date().timeIntervalSince1970
        hub.instanceHandler = { [unowned self] command, node in handle(command, from: node) }
        hub.onReadyCheckFinished = { [unowned self] group, check in readyCheckFinished(group, check) }
        bus.attach(InstanceNames.director) { [weak self] envelope in self?.receive(envelope) }
    }

    public func detach() {
        bus.detach(InstanceNames.director)
        hub.instanceHandler = nil
        hub.onReadyCheckFinished = nil
    }

    // MARK: Lookups

    /// The instance `owner` is in (from the hosts' reports), if any.
    public func instance(of owner: String) -> String? { inside[owner] }

    public func view(_ id: String) -> InstanceView? {
        guard let i = instances[id] else { return nil }
        return InstanceView(id: id, map: i.spec.definition.map, kind: i.spec.definition.kind, host: i.host, addresses: i.addresses, players: i.players,
                            group: i.spec.group, state: i.state, created: i.created, emptySince: i.emptySince)
    }

    public var views: [InstanceView] { instances.keys.sorted().compactMap { view($0) } }

    /// The addresses of instance `id` (for `/v1/locate` and reconnects).
    public func addresses(of id: String) -> [String]? {
        guard let i = instances[id], i.state == "ready", !i.addresses.isEmpty else { return nil }
        return i.addresses
    }

    /// Instances on `host` (the world service releases their characters when the host dies).
    public func instances(onHost host: String) -> [String] { instances.filter { $0.value.host == host }.keys.sorted() }

    public struct HostView: Codable, Equatable, Sendable {
        public var host: String
        public var capacity: Int
        public var kinds: [InstanceKind]
        public var dedicated: Bool
        public var instances: Int
        public var players: Int
        public var secondsSinceHeartbeat: Double
    }

    public struct Status: Codable, Equatable, Sendable {
        public var hosts: [HostView]
        public var instances: [InstanceView]
        public var queues: [String: Int]
        public var proposals: Int
        public var stats: Stats
    }

    public func status() -> Status {
        let now = clock()
        var queues: [String: Int] = [:]
        for e in entries { queues[e.queue, default: 0] += e.members.count }
        return Status(hosts: hosts.values.sorted { $0.status.host < $1.status.host }.map {
                          HostView(host: $0.status.host, capacity: $0.status.capacity, kinds: $0.status.kinds, dedicated: $0.status.dedicated,
                                   instances: $0.status.instances.count, players: $0.status.instances.reduce(0) { $0 + $1.players.count },
                                   secondsSinceHeartbeat: (now - $0.lastSeen).rounded())
                      },
                      instances: views, queues: queues, proposals: proposals.count, stats: stats)
    }

    // MARK: Records

    private func loadRecord<T: Decodable>(_ type: T.Type, kind: String, key: String) -> T? {
        let data: Data?
        if let store { data = try? store.loadRecord(kind: kind, key: key) } else { data = memoryRecords["\(kind)/\(key)"] }
        return data.flatMap { try? JSONDecoder().decode(T.self, from: $0) }
    }

    private func saveRecord<T: Encodable>(_ value: T, kind: String, key: String) {
        guard let commit = try? GameRecordCommit(kind: kind, key: key, value: value) else { return }
        if let store {
            do { try store.saveRecords([commit]) } catch { log?("instance.recordFailed", ["kind": kind, "key": key, "error": "\(error)"]) }
        } else {
            memoryRecords[commit.holder] = commit.data
        }
    }

    /// `owner`'s raid saves now (expired ones dropped, extended ones rolled over).
    public func lockouts(of owner: String) -> PlayerLockouts {
        let now = clock()
        let stored = lockoutCache[owner] ?? loadRecord(PlayerLockouts.self, kind: InstanceRecordKind.lockouts, key: owner) ?? PlayerLockouts(owner: owner)
        let normal = stored.normalized(now: now)
        lockoutCache[owner] = normal
        return normal
    }

    /// `owner`'s arena rating in `bracket`.
    public func rating(of owner: String, bracket: Int) -> PvPRating {
        loadRecord(PvPRating.self, kind: InstanceRecordKind.rating, key: InstanceRecordKind.ratingKey(bracket: bracket, owner: owner))
            ?? PvPRating(bracket: bracket)
    }

    public func deserterUntil(_ owner: String) -> Double {
        let until = loadRecord(DeserterRecord.self, kind: InstanceRecordKind.deserter, key: owner)?.until ?? 0
        return until > clock() ? until : 0
    }

    // MARK: Ops

    func handle(_ c: SocialCommand, from node: String) -> SocialResult {
        switch c.op {
        case .instanceEnter:
            let result = enter(owner: c.owner, map: c.text, bringGroup: c.value != 1, reason: "portal")
            if let failure = result.failure {
                // A portal has no reply window: the player hears why.
                hub.deliver(c.owner, .instance(.denied(failure: failure.rawValue, message: result.message)))
                hub.systemNotice(c.owner, result.message)
            }
            return result
        case .instanceLeave:
            // Just arrived: the host's next report would say so; the ticket says it already.
            guard let id = inside[c.owner] ?? ticketed[c.owner]?.instance, let i = instances[id] else {
                return .refused(.noInstance, "you aren't in an instance")
            }
            send(.sendHome(instance: id, owner: c.owner), to: i.host)
            return SocialResult(message: "leaving \(i.spec.definition.name)")
        case .instanceReset: return reset(by: c.owner)
        case .instanceInfo:
            sendInfo(c.owner)
            return SocialResult()
        case .lockoutList:
            hub.deliver(c.owner, .instance(.lockouts(lockouts(of: c.owner).lockouts)))
            return SocialResult()
        case .lockoutExtend: return extend(owner: c.owner, map: c.text, extend: c.flag)
        case .queueJoin: return join(c)
        case .queueLeave: return leaveQueue(owner: c.owner, queue: c.text, reason: "left")
        case .queueStatus:
            sendQueueStatus(c.owner)
            return SocialResult()
        default:
            return .refused(.badRequest, "not an instance op")
        }
    }

    private func sendInfo(_ owner: String) {
        hub.deliver(owner, .instance(.current(inside[owner].flatMap { view($0) })))
        hub.deliver(owner, .instance(.lockouts(lockouts(of: owner).lockouts)))
        let until = deserterUntil(owner)
        if until > 0 { hub.deliver(owner, .instance(.deserter(until: until))) }
        sendQueueStatus(owner)
    }

    private func sendQueueStatus(_ owner: String) {
        for entry in entries where entry.members.contains(where: { $0.owner == owner }) {
            hub.deliver(owner, .instance(.queued(queueStatus(entry, for: owner))))
        }
    }

    private func queueStatus(_ entry: QueueEntry, for owner: String) -> QueueStatus {
        let ahead = entries.filter { $0.queue == entry.queue && ($0.joined, $0.id) < (entry.joined, entry.id) }.count
        return QueueStatus(queue: entry.queue, kind: entry.kind, joined: entry.joined,
                           roles: entry.members.first { $0.owner == owner }?.roles.rawValue ?? 0, waiting: ahead, group: entry.isPremade)
    }

    // MARK: Entering through a portal

    /// `owner` (and, `bringGroup`, its online group members not in an instance) into its group's
    /// copy of `map`.
    public func enter(owner: String, map: String, bringGroup: Bool = true, reason: String) -> SocialResult {
        guard let definition = config.map(map) else { return .refused(.notFound, "no instance \(map)") }
        guard definition.kind == .dungeon || definition.kind == .raid else {
            return .refused(.notAllowed, "\(definition.name) is entered through its queue")
        }
        guard let me = hub.online[owner] else { return .refused(.offline, "not online") }
        guard definition.allows(level: me.level) else {
            return .refused(.levelRange, "\(definition.name) is for levels \(definition.minLevel)\(definition.maxLevel > 0 ? "-\(definition.maxLevel)" : "+")")
        }
        guard inside[owner] == nil else { return .refused(.notAllowed, "you are in an instance already") }
        let now = clock()
        if let t = ticketed[owner], now - t.at < 15 { return SocialResult(message: "on the way") }
        let group = hub.group(of: owner)
        var members = bringGroup ? (group?.members.filter(\.online).map(\.owner) ?? [owner]) : [owner]
        if !members.contains(owner) { members.insert(owner, at: 0) }
        members = members.filter { $0 == owner || (inside[$0] == nil && (ticketed[$0].map { now - $0.at >= 15 } ?? true)) }
        let key = "\(group?.id ?? owner)|\(map)"
        var chosen: String?
        if let id = groupInstances[key], let i = instances[id], i.state != "closing" { chosen = id }
        var killed: [String] = []
        var resetsAt = 0.0
        if definition.lockout, chosen == nil, let save = lockouts(of: owner).lockout(for: map), !save.killed.isEmpty {
            // The entering player's save decides which copy (its dead bosses stay dead).
            chosen = save.instance
            resetsAt = save.resetsAt
            killed = loadRecord(InstanceSavedState.self, kind: InstanceRecordKind.state, key: save.instance)?.killed ?? save.killed
        }
        let id = chosen ?? newInstanceID(map)
        var allowed: [String] = []
        for member in members {
            if definition.lockout, let save = lockouts(of: member).lockout(for: map), !save.killed.isEmpty, save.instance != id {
                stats.lockoutRefusals += 1
                let text = "You are saved to another \(definition.name) (\(save.instance), \(save.killed.joined(separator: ", ")) killed) until the reset."
                if member == owner { return .refused(.locked, text) }
                hub.systemNotice(member, text)
                log?("instance.lockoutRefused", ["owner": member, "map": map, "savedTo": save.instance, "wanted": id])
                continue
            }
            allowed.append(member)
        }
        let already = instances[id]?.players.count ?? 0
        guard already + allowed.count <= definition.maxPlayers else { return .refused(.groupFull, "\(definition.name) holds \(definition.maxPlayers)") }
        if instances[id] == nil {
            if definition.lockout, resetsAt == 0 { resetsAt = config.weeklyReset.nextReset(after: now) }
            let spec = InstanceSpec(id: id, definition: definition, group: group?.id ?? owner, killed: killed, resetsAt: resetsAt)
            guard create(spec) else { return .refused(.unavailable, "no instance host can take \(definition.name) now") }
        }
        groupInstances[key] = id
        for member in allowed {
            ticket(member, InstanceTicket(instance: id, map: map, kind: definition.kind, addresses: [], team: 0, reason: reason))
        }
        return SocialResult(message: "entering \(definition.name)")
    }

    private func newInstanceID(_ map: String) -> String {
        defer { nextInstance += 1 }
        let stamp = String(Int(started) % 1_000_000, radix: 36)
        return "\(map)-\(stamp)-\(nextInstance)"
    }

    /// Asks a host to make `spec` (or a dedicated host to start). False: no host can.
    private func create(_ spec: InstanceSpec) -> Bool {
        let now = clock()
        let definition = spec.definition
        if definition.resolvedPlacement == .dedicated, let start = startDedicatedHost, let host = start(spec) {
            instances[spec.id] = Instance(spec: spec, host: host, created: now)
            awaitingHost[host] = spec
            log?("instance.dedicatedStarting", ["instance": spec.id, "host": host])
            return true
        }
        let candidates = hosts.values.filter { h in
            !h.status.dedicated && now - h.lastSeen < hostTimeout && h.status.kinds.contains(definition.kind)
                && h.status.instances.count + h.creating.count < h.status.capacity
        }
        // Raids and battlegrounds without a dedicated host take any shared host that has room.
        let fallback = candidates.isEmpty ? hosts.values.filter { h in
            !h.status.dedicated && now - h.lastSeen < hostTimeout && h.status.instances.count + h.creating.count < h.status.capacity
        } : candidates
        guard let host = fallback.min(by: { ($0.status.instances.count + $0.creating.count, $0.status.host) < ($1.status.instances.count + $1.creating.count, $1.status.host) })
        else {
            stats.failed += 1
            log?("instance.noHost", ["instance": spec.id, "kind": definition.kind.rawValue])
            return false
        }
        hosts[host.status.host]?.creating.insert(spec.id)
        instances[spec.id] = Instance(spec: spec, host: host.status.host, created: now)
        send(.create(spec), to: host.status.host)
        log?("instance.creating", ["instance": spec.id, "host": host.status.host, "map": definition.map])
        return true
    }

    private func ticket(_ owner: String, _ ticket: InstanceTicket) {
        guard var i = instances[ticket.instance] else { return }
        ticketed[owner] = (ticket.instance, clock())
        if i.state == "ready" {
            var t = ticket
            t.addresses = i.addresses
            stats.tickets += 1
            hub.deliver(owner, .instance(.transfer(t)))
            log?("instance.ticket", ["owner": owner, "instance": t.instance, "team": "\(t.team)"])
        } else {
            i.pending[owner] = ticket
            instances[ticket.instance] = i
        }
    }

    // MARK: Resets and lockouts

    private func reset(by owner: String) -> SocialResult {
        let group = hub.group(of: owner)
        if let group, group.leader != owner { return .refused(.notLeader, "only the group leader resets instances") }
        let key = group?.id ?? owner
        let members = Set(group?.owners ?? [owner])
        var closing: [(String, String)] = []
        for (k, id) in groupInstances where k.hasPrefix(key + "|") {
            guard let i = instances[id], i.spec.definition.kind == .dungeon else { continue }
            if i.players.contains(where: members.contains) {
                return .refused(.notAllowed, "someone of your group is still inside \(i.spec.definition.name)")
            }
            closing.append((k, id))
        }
        for (k, id) in closing {
            groupInstances[k] = nil
            if let i = instances[id] {
                send(.close(instance: id, reason: "reset by the leader"), to: i.host)
                instances[id]?.state = "closing"
            }
        }
        stats.resets += closing.count
        let text = closing.isEmpty ? "No instances to reset." : "\(closing.count) instance\(closing.count == 1 ? "" : "s") reset."
        for member in members where hub.online[member] != nil { hub.systemNotice(member, text) }
        return SocialResult(message: text)
    }

    private func extend(owner: String, map: String, extend: Bool) -> SocialResult {
        var saves = lockouts(of: owner)
        guard let i = saves.lockouts.firstIndex(where: { $0.map == map }) else { return .refused(.notFound, "you aren't saved to \(map)") }
        saves.lockouts[i].extended = extend
        lockoutCache[owner] = saves
        saveRecord(saves, kind: InstanceRecordKind.lockouts, key: owner)
        hub.deliver(owner, .instance(.lockouts(saves.lockouts)))
        return SocialResult(message: extend ? "\(map) lockout extended a week past the reset" : "\(map) lockout ends at the reset")
    }

    // MARK: Queues

    /// Parses "dungeon", "dungeon:<map>", "battleground:<map>", "arena:<bracket>".
    public func parseQueue(_ text: String) -> (kind: InstanceKind, map: String, bracket: Int)? {
        let parts = text.split(separator: ":", maxSplits: 1).map(String.init)
        guard let first = parts.first, let kind = InstanceKind(rawValue: first.lowercased()) else { return nil }
        let rest = parts.count > 1 ? parts[1] : ""
        switch kind {
        case .dungeon:
            if !rest.isEmpty, config.map(rest)?.kind != .dungeon { return nil }
            return (.dungeon, rest, 0)
        case .battleground:
            if rest.isEmpty, let only = config.maps.first(where: { $0.kind == .battleground }) { return (.battleground, only.map, 0) }
            guard config.map(rest)?.kind == .battleground else { return nil }
            return (.battleground, rest, 0)
        case .arena:
            let bracket = Int(rest) ?? 2
            guard let map = config.maps.first(where: { $0.kind == .arena && $0.teamSize == bracket }) else { return nil }
            return (.arena, map.map, bracket)
        case .raid:
            return nil
        }
    }

    private func join(_ c: SocialCommand) -> SocialResult {
        guard let parsed = parseQueue(c.text) else { return .refused(.badRequest, "queues: dungeon[:map], battleground:<map>, arena:<2|3>") }
        guard hub.online[c.owner] != nil else { return .refused(.offline, "not online") }
        guard inside[c.owner] == nil else { return .refused(.notAllowed, "leave your instance first") }
        let group = hub.group(of: c.owner)
        if let group, group.leader != c.owner { return .refused(.notLeader, "only the group leader queues the group") }
        let owners = group?.owners ?? [c.owner]
        if let offline = group?.members.first(where: { !$0.online }) { return .refused(.offline, "\(offline.name) is offline") }
        for owner in owners where entries.contains(where: { $0.members.contains { $0.owner == owner } }) {
            return .refused(.queued, "\(hub.online[owner]?.name ?? owner) is queued already")
        }
        for owner in owners where inside[owner] != nil { return .refused(.notAllowed, "\(hub.online[owner]?.name ?? owner) is in an instance") }
        if parsed.kind.isPvP {
            for owner in owners where deserterUntil(owner) > 0 {
                return .refused(.deserter, "\(hub.online[owner]?.name ?? owner) has the deserter debuff")
            }
        }
        // Roles: the requester's from `value`, members' from "Name=roles,…" in `target` (dps by default).
        var named: [String: InstanceRole] = [:]
        for pair in c.target.split(separator: ",") {
            let kv = pair.split(separator: "=", maxSplits: 1).map { $0.trimmingCharacters(in: .whitespaces) }
            guard kv.count == 2 else { continue }
            named[kv[0].lowercased()] = InstanceRole(names: kv[1]) ?? Int(kv[1]).map { InstanceRole(rawValue: $0) }
        }
        var members: [QueueMember] = []
        for owner in owners {
            guard let p = hub.online[owner] else { return .refused(.offline, "\(owner) is offline") }
            var roles = owner == c.owner && c.value > 0 ? InstanceRole(rawValue: c.value & 7) : (named[p.name.lowercased()] ?? .dps)
            if roles.isEmpty { roles = .dps }
            let rating = parsed.kind == .arena ? rating(of: owner, bracket: parsed.bracket).rating : PvPRating.start
            members.append(QueueMember(owner: owner, name: p.name, roles: roles, level: p.level, faction: p.faction, rating: rating))
        }
        switch parsed.kind {
        case .dungeon:
            let maps = config.maps.filter { $0.kind == .dungeon && $0.roles != nil && (parsed.map.isEmpty || $0.map == parsed.map) }
            guard !maps.isEmpty else { return .refused(.notFound, "no dungeon is in the finder") }
            guard maps.contains(where: { d in members.allSatisfy { d.allows(level: $0.level) } && Matchmaker.assignRoles(members, d.roles!) != nil }) else {
                return .refused(.levelRange, "no finder dungeon fits your group's levels and roles")
            }
        case .battleground:
            let d = config.map(parsed.map)!
            guard members.count <= d.teamSize else { return .refused(.groupFull, "\(d.name) teams are \(d.teamSize)") }
            guard members.allSatisfy({ d.allows(level: $0.level) }) else { return .refused(.levelRange, "\(d.name) is for levels \(d.minLevel)+") }
        case .arena:
            guard members.count == parsed.bracket else { return .refused(.badRequest, "the \(parsed.bracket)v\(parsed.bracket) queue takes groups of \(parsed.bracket)") }
        case .raid:
            return .refused(.badRequest, "raids have no queue")
        }
        let queue = parsed.kind == .arena ? "arena:\(parsed.bracket)" : parsed.map.isEmpty ? "dungeon" : "\(parsed.kind.rawValue):\(parsed.map)"
        let entry = QueueEntry(id: nextEntry, queue: queue, kind: parsed.kind, map: parsed.map, bracket: parsed.bracket, members: members,
                               group: group?.id ?? "", joined: clock())
        nextEntry += 1
        entries.append(entry)
        stats.queueJoins += 1
        for m in members { hub.deliver(m.owner, .instance(.queued(queueStatus(entry, for: m.owner)))) }
        log?("queue.joined", ["queue": queue, "owners": owners.joined(separator: ","), "roles": members.map { $0.roles.names.joined(separator: "+") }.joined(separator: ",")])
        return SocialResult(message: "queued for \(queue)")
    }

    private func leaveQueue(owner: String, queue: String, reason: String) -> SocialResult {
        let mine = entries.filter { e in e.members.contains { $0.owner == owner } && (queue.isEmpty || e.queue == queue) }
        guard !mine.isEmpty else { return .refused(.notQueued, "you aren't queued") }
        let ids = Set(mine.map(\.id))
        entries.removeAll { ids.contains($0.id) }
        for e in mine { for m in e.members { hub.deliver(m.owner, .instance(.queueLeft(queue: e.queue, reason: reason))) } }
        return SocialResult(message: "left the queue")
    }

    /// Makes the matches the queues allow (every half second from `update`).
    public func matchmake() {
        let now = clock()
        var made: [QueueMatch] = []
        var pool = entries
        while let m = Matchmaker.dungeon(pool.filter { $0.kind == .dungeon }, maps: config.maps) {
            made.append(m)
            pool.removeAll { m.entryIDs.contains($0.id) }
        }
        for d in config.maps where d.kind == .battleground {
            while let m = Matchmaker.battleground(pool.filter { $0.kind == .battleground }, definition: d) {
                made.append(m)
                pool.removeAll { m.entryIDs.contains($0.id) }
            }
        }
        for bracket in Set(pool.filter { $0.kind == .arena }.map(\.bracket)).sorted() {
            guard let map = config.maps.first(where: { $0.kind == .arena && $0.teamSize == bracket }) else { continue }
            while let m = Matchmaker.arena(pool.filter { $0.kind == .arena }, bracket: bracket, map: map.map, now: now, base: config.ratingWindow,
                                           growth: config.ratingWindowGrowth) {
                made.append(m)
                pool.removeAll { m.entryIDs.contains($0.id) }
            }
        }
        for match in made { propose(match) }
    }

    private func propose(_ match: QueueMatch) {
        let ids = match.entryIDs
        entries.removeAll { ids.contains($0.id) }
        var groups: [String] = []
        for team in match.teams {
            let owners = team.flatMap { $0.members.map(\.owner) }
            let leader = team.first(where: \.isPremade).flatMap { e in hub.group(of: e.members[0].owner)?.leader } ?? owners[0]
            guard let id = hub.formGroup(owners, leader: leader, raid: owners.count > hub.settings.partySize) else {
                // Can't group them (a member joined another group meanwhile): back in the queue.
                entries += match.teams.flatMap { $0 }
                log?("queue.groupFailed", ["queue": match.queue])
                return
            }
            groups.append(id)
        }
        let id = nextProposal
        nextProposal &+= 1
        let expires = clock() + config.readyCheckTimeout
        proposals[id] = Proposal(id: id, match: match, groups: groups, expires: expires)
        stats.pops += 1
        for (t, team) in match.teams.enumerated() {
            for entry in team {
                for m in entry.members {
                    let proposal = QueueProposal(id: id, queue: match.queue, map: match.map, kind: match.kind, role: match.roles[m.owner]?.rawValue ?? 0,
                                                 team: match.kind.isPvP ? t + 1 : 0, group: groups[t], expires: expires)
                    hub.deliver(m.owner, .instance(.proposal(proposal)))
                }
            }
        }
        for group in groups { hub.startReadyCheck(group: group, timeout: config.readyCheckTimeout) }
        log?("queue.pop", ["queue": match.queue, "map": match.map, "proposal": "\(id)", "owners": match.owners.joined(separator: ","),
                           "roles": match.roles.sorted { $0.key < $1.key }.map { "\($0.key)=\($0.value.names.joined())" }.joined(separator: ",")])
    }

    private func readyCheckFinished(_ group: SocialGroup, _ check: ReadyCheckState) {
        guard let (id, proposal) = proposals.first(where: { $0.value.groups.contains(group.id) }) else { return }
        guard let t = proposal.groups.firstIndex(of: group.id) else { return }
        let owners = proposal.match.teams[t].flatMap { $0.members.map(\.owner) }
        var p = proposal
        for owner in owners { p.results[owner] = check.answers[owner] == true }
        proposals[id] = p
        if p.match.owners.allSatisfy({ p.results[$0] != nil }) { resolve(id) }
    }

    private func resolve(_ id: UInt32) {
        guard let p = proposals.removeValue(forKey: id) else { return }
        let notReady = p.match.owners.filter { p.results[$0] != true }
        if notReady.isEmpty {
            launch(p)
            return
        }
        stats.popsDeclined += 1
        let names = notReady.map { hub.online[$0]?.name ?? $0 }
        for owner in p.match.owners {
            hub.deliver(owner, .instance(.proposalResult(accepted: false, message: "not ready: \(names.joined(separator: ", "))")))
        }
        // Entries with a decliner leave the queue; the others keep their place.
        for entry in p.match.teams.flatMap({ $0 }) {
            if entry.members.contains(where: { notReady.contains($0.owner) }) {
                for m in entry.members { hub.deliver(m.owner, .instance(.queueLeft(queue: entry.queue, reason: "not ready"))) }
            } else {
                entries.append(entry)
                for m in entry.members { hub.deliver(m.owner, .instance(.queued(queueStatus(entry, for: m.owner)))) }
            }
        }
        log?("queue.declined", ["proposal": "\(id)", "notReady": notReady.joined(separator: ",")])
    }

    private func launch(_ p: Proposal) {
        guard let definition = config.map(p.match.map) else { return }
        var teams: [String: Int] = [:]
        if definition.kind.isPvP {
            for (t, team) in p.match.teams.enumerated() { for entry in team { for m in entry.members { teams[m.owner] = t + 1 } } }
        }
        let id = newInstanceID(definition.map)
        let spec = InstanceSpec(id: id, definition: definition, group: p.groups.joined(separator: "+"), teams: teams,
                                resetsAt: definition.lockout ? config.weeklyReset.nextReset(after: clock()) : 0)
        guard create(spec) else {
            for owner in p.match.owners { hub.deliver(owner, .instance(.proposalResult(accepted: false, message: "no instance host is free; queue again"))) }
            return
        }
        stats.popsAccepted += 1
        if definition.kind == .dungeon { for g in p.groups { groupInstances["\(g)|\(definition.map)"] = id } }
        for owner in p.match.owners {
            hub.deliver(owner, .instance(.proposalResult(accepted: true, message: "entering \(definition.name)")))
            ticket(owner, InstanceTicket(instance: id, map: definition.map, kind: definition.kind, addresses: [], team: teams[owner] ?? 0, reason: "queue"))
        }
        log?("queue.launched", ["instance": id, "map": definition.map, "owners": p.match.owners.joined(separator: ",")])
    }

    // MARK: The bus

    private func send(_ message: InstanceBusMessage, to host: String) {
        bus.send(SocialEnvelope(from: InstanceNames.director, to: InstanceNames.hostNode(host), sent: clock(), instance: [message]))
    }

    public func receive(_ envelope: SocialEnvelope) {
        for message in envelope.instance ?? [] { handle(message) }
    }

    func handle(_ message: InstanceBusMessage) {
        let now = clock()
        switch message {
        case .hostStatus(let status):
            var host = hosts[status.host] ?? Host(status: status, lastSeen: now)
            host.status = status
            host.lastSeen = now
            host.creating = host.creating.filter { id in !status.instances.contains { $0.id == id } && instances[id]?.state == "creating" }
            hosts[status.host] = host
            if let spec = awaitingHost.removeValue(forKey: status.host) {
                hosts[status.host]?.creating.insert(spec.id)
                send(.create(spec), to: status.host)
            }
            applyReports(status)
        case .created(let id, let addresses):
            guard let i = instances[id] else { return }
            stats.created += 1
            log?("instance.created", ["instance": id, "host": i.host, "addresses": addresses.joined(separator: ",")])
            markReady(id, addresses: addresses)
        case .failed(let id, let reason):
            guard let i = instances.removeValue(forKey: id) else { return }
            hosts[i.host]?.creating.remove(id)
            stats.failed += 1
            for owner in i.pending.keys { hub.systemNotice(owner, "\(i.spec.definition.name) couldn't be made: \(reason)") }
            groupInstances = groupInstances.filter { $0.value != id }
            log?("instance.failed", ["instance": id, "reason": reason])
        case .closed(let id, let reason):
            guard instances.removeValue(forKey: id) != nil else { return }
            stats.closed += 1
            groupInstances = groupInstances.filter { $0.value != id }
            inside = inside.filter { $0.value != id }
            log?("instance.closed", ["instance": id, "reason": reason])
        case .bossKilled(let id, let map, let boss, let owners):
            stats.bossKills += 1
            for owner in owners {
                lockoutCache[owner] = nil
                hub.deliver(owner, .instance(.lockouts(lockouts(of: owner).lockouts)))
            }
            log?("instance.bossKilled", ["instance": id, "map": map, "boss": boss, "saved": owners.joined(separator: ",")])
        case .matchEnded(let id, let result):
            matchEnded(id, result)
        case .left(let id, let owner, let early):
            if inside[owner] == id { inside[owner] = nil }
            instances[id]?.players.removeAll { $0 == owner }
            guard early, let definition = instances[id]?.spec.definition ?? config.maps.first(where: { id.hasPrefix($0.map + "-") }),
                  definition.kind.isPvP, definition.deserterMinutes > 0 else { return }
            let until = now + definition.deserterMinutes * 60
            saveRecord(DeserterRecord(until: until, map: definition.map), kind: InstanceRecordKind.deserter, key: owner)
            stats.deserters += 1
            hub.deliver(owner, .instance(.deserter(until: until)))
            hub.systemNotice(owner, "Deserter: you can't queue for battlegrounds or arenas for \(Int(definition.deserterMinutes)) minutes.")
            log?("pvp.deserter", ["owner": owner, "instance": id])
        default:
            break
        }
    }

    private func applyReports(_ status: InstanceHostStatus) {
        let reported = Set(status.instances.map(\.id))
        for report in status.instances {
            var i = instances[report.id] ?? {
                // A director that restarted learns the running instances from the hosts.
                let definition = config.map(report.map) ?? InstanceDefinition(map: report.map, kind: report.kind)
                return Instance(spec: InstanceSpec(id: report.id, definition: definition), host: status.host, created: clock())
            }()
            let wasCreating = i.state == "creating"
            i.players = report.players
            i.emptySince = report.emptySince
            i.matchOver = report.matchOver
            i.scores = report.scores
            instances[report.id] = i
            if wasCreating { markReady(report.id, addresses: report.addresses) }
            for owner in report.players {
                inside[owner] = report.id
                if ticketed[owner]?.instance == report.id { ticketed[owner] = nil }
            }
        }
        for (owner, id) in inside where instances[id]?.host == status.host && !(instances[id]?.players.contains(owner) ?? false) { inside[owner] = nil }
        // Instances the host no longer has (it restarted) are gone.
        for (id, i) in instances where i.host == status.host && i.state == "ready" && !reported.contains(id) {
            instances[id] = nil
            groupInstances = groupInstances.filter { $0.value != id }
        }
    }

    private func markReady(_ id: String, addresses: [String]) {
        guard var i = instances[id] else { return }
        i.state = "ready"
        i.addresses = addresses
        let pending = i.pending
        i.pending = [:]
        instances[id] = i
        hosts[i.host]?.creating.remove(id)
        for (owner, t) in pending.sorted(by: { $0.key < $1.key }) { ticket(owner, t) }
    }

    private func matchEnded(_ id: String, _ result: PvPMatchResult) {
        stats.matchesEnded += 1
        instances[id]?.matchOver = true
        guard let definition = config.map(result.map) else { return }
        var changes: [String: (PvPRating, Double)] = [:]
        if definition.kind == .arena, definition.rated, result.winner > 0, result.teams.count == 2 {
            let bracket = definition.teamSize
            let ratings = result.teams.map { team in team.map { rating(of: $0, bracket: bracket) } }
            let mean = ratings.map { list in list.isEmpty ? PvPRating.start : list.map(\.rating).reduce(0, +) / Double(list.count) }
            let w = result.winner - 1, l = 1 - w
            let (gain, loss) = PvPElo.changes(winner: mean[w], loser: mean[l], k: definition.rewards.ratingK)
            for (t, team) in result.teams.enumerated() {
                for (i, owner) in team.enumerated() {
                    var r = ratings[t][i]
                    let change = t == w ? gain : loss
                    r.rating = max(0, r.rating + change)
                    r.games += 1
                    if t == w { r.wins += 1 }
                    saveRecord(r, kind: InstanceRecordKind.rating, key: InstanceRecordKind.ratingKey(bracket: bracket, owner: owner))
                    changes[owner] = (r, change)
                    stats.ratingUpdates += 1
                }
            }
        }
        for owner in result.teams.flatMap({ $0 }) {
            hub.deliver(owner, .instance(.matchEnded(result)))
            if let (r, change) = changes[owner] { hub.deliver(owner, .instance(.rating(r, change: change))) }
        }
        log?("pvp.matchEnded", ["instance": id, "map": result.map, "winner": "\(result.winner)", "reason": result.reason,
                                "ratings": changes.sorted { $0.key < $1.key }.map { "\($0.key)=\(Int($0.value.0.rating))(\($0.value.1 >= 0 ? "+" : "")\(Int($0.value.1)))" }
                                    .joined(separator: ",")])
    }

    // MARK: Tick

    /// Matchmaking, proposal timeouts, queue entries of players who went offline, dead hosts.
    public func update() {
        let now = clock()
        // Queue entries whose members went offline leave.
        let gone = entries.filter { e in e.members.contains { hub.online[$0.owner] == nil } }
        if !gone.isEmpty {
            let ids = Set(gone.map(\.id))
            entries.removeAll { ids.contains($0.id) }
            for e in gone { for m in e.members where hub.online[m.owner] != nil { hub.deliver(m.owner, .instance(.queueLeft(queue: e.queue, reason: "a member went offline"))) } }
        }
        for (id, p) in proposals where now > p.expires + 5 {
            var q = p
            for owner in p.match.owners where q.results[owner] == nil { q.results[owner] = false }
            proposals[id] = q
            resolve(id)
        }
        if now - lastMatchmaking >= 0.5 {
            lastMatchmaking = now
            matchmake()
        }
        for (owner, t) in ticketed where now - t.at > 60 { ticketed[owner] = nil }
        for (id, host) in hosts where now - host.lastSeen > hostTimeout * 3 {
            hosts[id] = nil
            for (iid, i) in instances where i.host == id {
                instances[iid] = nil
                groupInstances = groupInstances.filter { $0.value != iid }
                inside = inside.filter { $0.value != iid }
            }
            log?("instance.hostLost", ["host": id])
        }
    }

    /// Forgets the instances of `host` (it died; the world service released their characters).
    public func hostLost(_ host: String) {
        hosts[host] = nil
        for (id, i) in instances where i.host == host {
            instances[id] = nil
            groupInstances = groupInstances.filter { $0.value != id }
            inside = inside.filter { $0.value != id }
        }
        awaitingHost[host] = nil
    }
}
