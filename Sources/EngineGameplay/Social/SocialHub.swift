#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The social hub (ACRO_NEEDS 18): the one owner of presence, chat routing and moderation, friend
// and ignore lists, groups and raids, guild rosters and ranks, and custom channels. Zone nodes
// talk to it only through a `SocialBus` (SocialBus.swift), so it can run beside them in one
// process now and in its own (or the world service's) process with item 16.
//
// It persists characters' social records, guilds and channels in a `SocialStore` (it is their
// single writer); groups live in memory. Guild banks and mail are written by the zone nodes that
// move the items (SocialNode.swift); the hub only notifies, and sweeps expired mail.

@MainActor
public final class SocialHub {
    public let bus: any SocialBus
    public let store: any SocialStore
    public var settings: SocialSettings
    /// Wall-clock seconds (chat timestamps, mutes, mail expiry). Tests set their own.
    public var clock: () -> Double = { Date().timeIntervalSince1970 }
    /// Whether a listener of faction `listener` understands a speaker of faction `speaker` (say and
    /// yell from others arrive scrambled; whispers between them are refused). The default: the
    /// same faction, or either has none. `NetGameplayServer` sets it from the world's faction table
    /// (friendly factions understand each other).
    public var understands: (_ listener: String, _ speaker: String) -> Bool = { $0 == $1 || $0.isEmpty || $1.isEmpty }
    /// Game masters (mute, unmute; exempt from rate limits): `SocialPresence.gameMaster`, or this.
    public var isGameMaster: (String) -> Bool = { _ in false }
    /// Every chat line routed (the audit trail: the message and who got it).
    public var onChat: ((ChatMessage, [String]) -> Void)?

    public struct Stats: Equatable, Sendable {
        public var commands = 0
        public var chatRouted = 0
        public var chatRefused = 0
        public var deliveries = 0
        public var storeFailures = 0
        public var mailReturned = 0
        public var mailDeleted = 0
        /// Items and money destroyed with expired returned letters.
        public var mailItemsDestroyed = 0
        public var mailMoneyDestroyed = 0
    }
    public private(set) var stats = Stats()

    public private(set) var online: [String: SocialPresence] = [:]
    public private(set) var characters: [String: SocialCharacterRecord] = [:]
    private var byName: [String: String] = [:]
    public private(set) var groups: [String: SocialGroup] = [:]
    private var groupOf: [String: String] = [:]
    private var groupInvites: [String: (from: String, expires: Double)] = [:]
    public private(set) var statuses: [String: GroupMemberStatus] = [:]
    public private(set) var guilds: [String: Guild] = [:]
    private var guildInvites: [String: (from: String, guild: String, expires: Double)] = [:]
    public private(set) var channels: [String: ChatChannelRecord] = [:]
    private var rate: [String: RateState] = [:]
    private var nextMessage: UInt64 = 1
    private var rollCounter: UInt64 = 0
    /// An optional server-side chat filter (ACRO_NEEDS 28): sees every line after the length and
    /// link checks (with the speaker's owner key) and allows it, replaces its text (masked words:
    /// `ChatProfanityFilter.serverHook()`) or refuses it. Nil: no filter.
    public var chatFilter: (@Sendable (ChatMessage, String) -> ChatFilterVerdict)?
    private var nextGroup = 1
    private var nextReadyCheck: UInt32 = 1
    private var outbox: [String: [String: [SocialEvent]]] = [:]
    private var lastSweep: Double = -.infinity

    private struct RateState {
        var tokens: Double
        var last: Double
        var lastText = ""
        var lastChannel = ""
        var lastTextTime: Double = -.infinity
        var strikes: [Double] = []
    }

    /// A hub on `bus` (attached as `socialHubAddress`) persisting in `store` (memory when nil).
    public init(bus: any SocialBus, store: (any SocialStore)? = nil, settings: SocialSettings = SocialSettings()) {
        self.bus = bus
        self.store = store ?? MemorySocialStore()
        self.settings = settings
        bus.attach(socialHubAddress) { [weak self] envelope in self?.receive(envelope) }
    }

    /// Stops receiving (a replaced hub).
    public func detach() { bus.detach(socialHubAddress) }

    // MARK: Lookups

    /// The online character named `name` (case-insensitive).
    public func onlineOwner(named name: String) -> String? { byName[name.lowercased()] }

    /// A character by name, online or stored: (owner, name).
    public func findCharacter(named name: String) -> (owner: String, name: String)? {
        let key = name.lowercased()
        if let owner = byName[key], let p = online[owner] { return (owner, p.name) }
        if let record = try? store.findSocial(kind: SocialKind.character, index: key).first,
           let character = try? record.decode(SocialCharacterRecord.self) {
            return (character.owner, character.name)
        }
        return nil
    }

    public func group(of owner: String) -> SocialGroup? { groupOf[owner].flatMap { groups[$0] } }

    public func guild(of owner: String) -> Guild? {
        guard let id = characters[owner]?.guild, !id.isEmpty else { return nil }
        return loadGuild(id)
    }

    /// The guild named `name` (case-insensitive), loaded or stored.
    public func guild(named name: String) -> Guild? {
        if let g = guilds.values.first(where: { $0.name.lowercased() == name.lowercased() }) { return g }
        guard let record = try? store.findSocial(kind: SocialKind.guild, index: name.lowercased()).first,
              var guild = try? record.decode(Guild.self) else { return nil }
        guild.revision = record.revision
        guilds[guild.id] = guild
        return guild
    }

    public func channel(named name: String) -> ChatChannelRecord? { loadChannel(name.lowercased()) }

    public func isGM(_ owner: String) -> Bool { owner == Self.serverOwner || (online[owner]?.gameMaster ?? false) || isGameMaster(owner) }

    /// The owner a node uses to act as the server itself (a game master that is never online):
    /// `SocialNode.mute`. Nodes are trusted; `NetSocialServer` only ever sends its clients' own owners.
    public static let serverOwner = "@server"

    // MARK: Receiving

    /// Handles an envelope from a node (the bus calls it).
    public func receive(_ envelope: SocialEnvelope) {
        for command in envelope.commands { handle(command, from: envelope.from) }
        flush()
    }

    /// Handles one command from `node` and sends what it caused.
    public func handle(_ command: SocialCommand, from node: String) {
        stats.commands += 1
        let result = run(command, from: node)
        if command.request != 0 {
            emit(command.owner, .reply(request: command.request, failure: result.failure, message: result.message))
        }
    }

    /// A zone server went away without logging its characters out (it crashed, ACRO_NEEDS 16):
    /// every character online on `node` is logged out (their groups keep them as offline
    /// members). Returns how many.
    @discardableResult
    public func dropNode(_ node: String) -> Int {
        let owners = online.filter { $0.value.node == node }.keys.sorted()
        for owner in owners { _ = logout(owner) }
        flush()
        return owners.count
    }

    /// Characters online per node (the world service's "where is everyone").
    public var onlineByNode: [String: Int] {
        var counts: [String: Int] = [:]
        for p in online.values { counts[p.node, default: 0] += 1 }
        return counts
    }

    /// The node hosting `owner`, when it is online.
    public func node(of owner: String) -> String? { online[owner]?.node }

    /// Expires invites and ready checks and sweeps expired mail. Call once per tick (any node's
    /// host may; `NetGameplayServer` does when it made the hub).
    public func update() {
        let now = clock()
        for (owner, invite) in groupInvites where invite.expires < now { groupInvites[owner] = nil }
        for (owner, invite) in guildInvites where invite.expires < now { guildInvites[owner] = nil }
        for (id, group) in groups {
            if let check = group.readyCheck, !check.finished, check.expires <= now { finishReadyCheck(id) }
        }
        if now - lastSweep >= settings.mailSweepInterval {
            lastSweep = now
            sweepMail(now: now)
        }
        flush()
    }

    // MARK: Delivery

    private func emit(_ owner: String, _ event: SocialEvent) {
        guard let node = online[owner]?.node else { return }
        outbox[node, default: [:]][owner, default: []].append(event)
    }

    private func flush() {
        guard !outbox.isEmpty else { return }
        let batches = outbox
        outbox.removeAll()
        let now = clock()
        for (node, byOwner) in batches.sorted(by: { $0.key < $1.key }) {
            let deliveries = byOwner.sorted { $0.key < $1.key }.map { SocialDelivery(owner: $0.key, events: $0.value) }
            stats.deliveries += deliveries.count
            bus.send(SocialEnvelope(from: socialHubAddress, to: node, sent: now, deliveries: deliveries))
        }
    }

    private func notice(_ owner: String, _ text: String) {
        emit(owner, .chat(ChatMessage(id: takeMessageID(), channel: .system, text: text, time: clock())))
    }

    private func takeMessageID() -> UInt64 {
        defer { nextMessage += 1 }
        return nextMessage
    }

    // MARK: Persistence

    @discardableResult
    private func commit(_ changes: [SocialRecordCommit]) -> SocialResult {
        do {
            try store.commitSocial(changes)
            return SocialResult()
        } catch {
            stats.storeFailures += 1
            return .refused(.storeFailed, "the social store refused the change: \(error)")
        }
    }

    private func characterCommit(_ record: SocialCharacterRecord) throws -> SocialRecordCommit {
        var stored = record
        stored.revision = record.revision + 1
        return try SocialRecordCommit(kind: SocialKind.character, key: record.owner, index: record.name.lowercased(), expectedRevision: record.revision,
                                      value: stored, reason: "social")
    }

    /// Loads (or makes) `owner`'s record, cached while online.
    private func character(_ owner: String) -> SocialCharacterRecord {
        if let cached = characters[owner] { return cached }
        if let record = try? store.loadSocial(kind: SocialKind.character, key: owner), var c = try? record.decode(SocialCharacterRecord.self) {
            c.revision = record.revision
            return c
        }
        return SocialCharacterRecord(owner: owner, name: online[owner]?.name ?? owner)
    }

    /// Changes `owner`'s record (online or not) and commits it, with `also` in the same commit.
    @discardableResult
    private func updateCharacter(_ owner: String, also: [SocialRecordCommit] = [], _ change: (inout SocialCharacterRecord) -> Void) -> SocialResult {
        var record = character(owner)
        change(&record)
        do {
            let commit = try characterCommit(record)
            let result = self.commit([commit] + also)
            guard result.succeeded else { return result }
            record.revision = commit.newRevision
            if online[owner] != nil { characters[owner] = record }
            return result
        } catch {
            return .refused(.storeFailed, "\(error)")
        }
    }

    private func guildCommit(_ guild: Guild, delete: Bool = false) throws -> SocialRecordCommit {
        if delete { return .delete(kind: SocialKind.guild, key: guild.id, expectedRevision: guild.revision, reason: "guild") }
        var stored = guild
        stored.revision = guild.revision + 1
        return try SocialRecordCommit(kind: SocialKind.guild, key: guild.id, index: guild.name.lowercased(), expectedRevision: guild.revision,
                                      value: stored, reason: "guild")
    }

    private func loadGuild(_ id: String) -> Guild? {
        if let g = guilds[id] { return g }
        guard let record = try? store.loadSocial(kind: SocialKind.guild, key: id), var guild = try? record.decode(Guild.self) else { return nil }
        guild.revision = record.revision
        guilds[id] = guild
        return guild
    }

    /// Commits `guild` (and `also`); on success caches it with its new revision.
    private func saveGuild(_ guild: Guild, also: [SocialRecordCommit] = []) -> SocialResult {
        do {
            let commit = try guildCommit(guild)
            let result = self.commit([commit] + also)
            guard result.succeeded else {
                // Another writer may have moved it on: forget the cache so the next request reloads.
                guilds[guild.id] = nil
                return result
            }
            var saved = guild
            saved.revision = commit.newRevision
            guilds[guild.id] = saved
            return result
        } catch {
            return .refused(.storeFailed, "\(error)")
        }
    }

    private func loadChannel(_ key: String) -> ChatChannelRecord? {
        if let c = channels[key] { return c }
        guard let record = try? store.loadSocial(kind: SocialKind.channel, key: key), var channel = try? record.decode(ChatChannelRecord.self) else { return nil }
        channel.revision = record.revision
        channels[key] = channel
        return channel
    }

    private func saveChannel(_ channel: ChatChannelRecord, also: [SocialRecordCommit] = []) -> SocialResult {
        do {
            let commit: SocialRecordCommit
            if channel.members.isEmpty {
                commit = .delete(kind: SocialKind.channel, key: channel.key, expectedRevision: channel.revision, reason: "channel")
            } else {
                var stored = channel
                stored.revision = channel.revision + 1
                commit = try SocialRecordCommit(kind: SocialKind.channel, key: channel.key, index: channel.key, expectedRevision: channel.revision,
                                                value: stored, reason: "channel")
            }
            let result = self.commit([commit] + also)
            guard result.succeeded else {
                channels[channel.key] = nil
                return result
            }
            if channel.members.isEmpty {
                channels[channel.key] = nil
            } else {
                var saved = channel
                saved.revision = commit.newRevision
                channels[channel.key] = saved
            }
            return result
        } catch {
            return .refused(.storeFailed, "\(error)")
        }
    }

    // MARK: Commands

    private func run(_ c: SocialCommand, from node: String) -> SocialResult {
        let asServer = c.owner == Self.serverOwner && (c.op == .mute || c.op == .unmute || c.op == .announce)
        if c.op != .login, online[c.owner] == nil, !asServer { return .refused(.notLoggedIn, "\(c.owner) isn't online") }
        switch c.op {
        case .login: return login(c, node: node)
        case .logout:
            // A logout from a node that no longer hosts the character (it moved on in a zone
            // handoff, ACRO_NEEDS 16, and the new node's login came first) changes nothing.
            if let p = online[c.owner], p.node != node { return SocialResult() }
            return logout(c.owner)
        case .presence: return presence(c)
        case .memberStatus: return memberStatus(c)
        case .chat: return chat(c)
        case .roll: return roll(c)
        case .mute, .unmute: return mute(c)
        case .announce: return announce(c)
        case .leaveTrade, .joinTrade:
            return updateCharacter(c.owner) { $0.leftTrade = c.op == .leaveTrade }
        case .addFriend, .removeFriend, .friendNote, .addIgnore, .removeIgnore: return lists(c)
        case .groupInvite, .groupAccept, .groupDecline, .groupLeave, .groupKick, .groupPromote, .groupAssistant, .groupConvertToRaid, .groupMove,
             .groupLootMode, .groupReadyCheck, .groupReadyAnswer:
            return groupCommand(c)
        case .guildCreate, .guildInvite, .guildAccept, .guildDecline, .guildLeave, .guildKick, .guildPromote, .guildDemote, .guildSetLeader, .guildMotd,
             .guildInfo, .guildNote, .guildOfficerNote, .guildSetRank, .guildAddRank, .guildRemoveRank, .guildDisband:
            return guildCommand(c)
        case .channelJoin, .channelLeave, .channelPassword, .channelModerator, .channelUnmoderator, .channelKick, .channelBan, .channelUnban, .channelOwner:
            return channelCommand(c)
        case .mailSent:
            if online[c.target] != nil { emit(c.target, .mailArrived(from: c.text)) }
            return SocialResult()
        case .guildBankChanged:
            if let guild = loadGuild(c.target) {
                for member in guild.members where online[member.owner] != nil { emit(member.owner, .guildBankChanged(guild: guild.id)) }
            }
            return SocialResult()
        case .instanceEnter, .instanceLeave, .instanceReset, .instanceInfo, .lockoutList, .lockoutExtend, .queueJoin, .queueLeave, .queueStatus:
            guard let instanceHandler else { return .refused(.unavailable, "this realm has no instances") }
            return instanceHandler(c, node)
        }
    }

    // MARK: Instances (ACRO_NEEDS 17)

    /// Answers the instance and queue ops (`SocialOp.instanceOps`): the `InstanceDirector`.
    public var instanceHandler: ((SocialCommand, String) -> SocialResult)?
    /// A ready check ended (everyone answered, or it timed out): the group and the answers.
    public var onReadyCheckFinished: ((SocialGroup, ReadyCheckState) -> Void)?

    /// Sends `event` to `owner` (when online), now.
    public func deliver(_ owner: String, _ event: SocialEvent) {
        emit(owner, event)
        flush()
    }

    /// A system line for `owner`.
    public func systemNotice(_ owner: String, _ text: String) {
        notice(owner, text)
        flush()
    }

    /// Puts `owners` (online) in one group led by `leader` for a queue pop: the one group some of
    /// them are in already gets the others (nil when more than one group is involved or it would
    /// be too big), else a new one. A raid when they don't fit a party (or `raid`). Returns its id.
    public func formGroup(_ owners: [String], leader: String, raid: Bool = false) -> String? {
        let members = owners.filter { online[$0] != nil }
        guard !members.isEmpty else { return nil }
        let existing = Set(members.compactMap { groupOf[$0] })
        guard existing.count <= 1 else { return nil }
        let needsRaid = raid || members.count > settings.partySize
        if let id = existing.first, var group = groups[id] {
            if needsRaid { group.raid = true }
            for owner in members where group.member(owner) == nil {
                groupInvites[owner] = nil
                var member = SocialGroupMember(owner: owner, name: online[owner]?.name ?? owner)
                groups[id] = group
                guard let subgroup = freeSubgroup(group) else { return nil }
                member.subgroup = subgroup
                group.members.append(member)
                groupOf[owner] = id
            }
            groups[id] = group
            broadcastGroup(id)
            flush()
            return id
        }
        let id = "group-\(nextGroup)"
        nextGroup += 1
        let lead = members.contains(leader) ? leader : members[0]
        var group = SocialGroup(id: id, leader: lead, members: [], raid: needsRaid)
        for owner in [lead] + members.filter({ $0 != lead }) {
            groupInvites[owner] = nil
            group.members.append(SocialGroupMember(owner: owner, name: online[owner]?.name ?? owner,
                                                   subgroup: needsRaid ? group.members.count / max(1, settings.partySize) + 1 : 1))
            groupOf[owner] = id
        }
        groups[id] = group
        broadcastGroup(id)
        flush()
        return id
    }

    /// Starts a ready check on group `id` as the server (a queue pop): it replaces one running;
    /// `onReadyCheckFinished` hears how it ended. `timeout` overrides the settings' seconds.
    @discardableResult
    public func startReadyCheck(group id: String, timeout: Double? = nil) -> UInt32? {
        guard var group = groups[id] else { return nil }
        let now = clock()
        let check = ReadyCheckState(id: nextReadyCheck, by: Self.serverOwner, started: now, expires: now + (timeout ?? settings.readyCheckTimeout),
                                    answers: [:], finished: false)
        nextReadyCheck += 1
        group.readyCheck = check
        groups[id] = group
        broadcastGroup(id)
        flush()
        return check.id
    }

    // MARK: Presence

    private func login(_ c: SocialCommand, node: String) -> SocialResult {
        guard var p = c.presence, !p.owner.isEmpty, p.owner == c.owner else { return .refused(.badRequest, "login needs a presence") }
        p.node = node
        if let old = online[p.owner], old.node != node {
            // Moved to another zone server (a handoff): same character, new address.
            byName[old.name.lowercased()] = nil
        }
        let wasOnline = online[p.owner] != nil
        online[p.owner] = p
        byName[p.name.lowercased()] = p.owner
        rate[p.owner] = RateState(tokens: settings.chatBurst, last: clock())
        // The stored record: name directory, last seen; created on the first login.
        var stored = character(p.owner)
        let renamed = stored.name != p.name
        stored.name = p.name
        stored.level = p.level
        stored.characterClass = p.characterClass
        stored.faction = p.faction
        stored.zone = p.zone
        stored.lastOnline = clock()
        if let commit = try? characterCommit(stored), (try? store.commitSocial([commit])) != nil {
            stored.revision = commit.newRevision
        } else if renamed || stored.revision == 0 {
            // A name another stored character holds: online under it, not stored in the directory.
            stats.storeFailures += 1
        }
        characters[p.owner] = stored
        emit(p.owner, .friends(friends: listViews(stored.friends), ignores: listViews(stored.ignores)))
        if stored.mutedUntil > clock() { emit(p.owner, .muted(until: stored.mutedUntil, reason: stored.mutedReason)) }
        if !wasOnline { friendStatusChanged(p.owner, online: true) }
        // Group: back online in it.
        if let id = groupOf[p.owner], var group = groups[id], let i = group.members.firstIndex(where: { $0.owner == p.owner }) {
            group.members[i].online = true
            groups[id] = group
            broadcastGroup(id)
        } else {
            emit(p.owner, .group(nil))
        }
        // Guild: roster and message of the day.
        if !stored.guild.isEmpty, var guild = loadGuild(stored.guild), let i = guild.members.firstIndex(where: { $0.owner == p.owner }) {
            guild.members[i].level = p.level
            guild.members[i].zone = p.zone
            guild.members[i].characterClass = p.characterClass
            guild.members[i].name = p.name
            guilds[guild.id] = guild
            broadcastGuild(guild.id)
            if !guild.motd.isEmpty { notice(p.owner, "Guild Message of the Day: \(guild.motd)") }
        } else {
            if !stored.guild.isEmpty { updateCharacter(p.owner) { $0.guild = "" } }
            emit(p.owner, .guild(nil))
        }
        // Custom channels: rejoined.
        sendChannels(p.owner)
        return SocialResult()
    }

    private func logout(_ owner: String) -> SocialResult {
        guard let p = online[owner] else { return SocialResult() }
        var record = character(owner)
        record.lastOnline = clock()
        if let commit = try? characterCommit(record), (try? store.commitSocial([commit])) != nil { record.revision = commit.newRevision }
        online[owner] = nil
        if byName[p.name.lowercased()] == owner { byName[p.name.lowercased()] = nil }
        characters[owner] = nil
        rate[owner] = nil
        statuses[owner] = nil
        groupInvites[owner] = nil
        guildInvites[owner] = nil
        friendStatusChanged(owner, online: false, name: p.name)
        if let id = groupOf[owner], var group = groups[id], let i = group.members.firstIndex(where: { $0.owner == owner }) {
            group.members[i].online = false
            if !group.members.contains(where: \.online) {
                disbandGroup(id)
            } else {
                if group.leader == owner, let next = group.members.first(where: \.online) { group.leader = next.owner }
                groups[id] = group
                broadcastGroup(id)
            }
        }
        if !record.guild.isEmpty, var guild = loadGuild(record.guild), let i = guild.members.firstIndex(where: { $0.owner == owner }) {
            guild.members[i].lastOnline = clock()
            if !saveGuild(guild).succeeded { guilds[guild.id] = nil }
            broadcastGuild(guild.id)
        }
        for key in record.channels { if channels[key] != nil { sendChannelsToMembers(key) } }
        return SocialResult()
    }

    private func presence(_ c: SocialCommand) -> SocialResult {
        guard var p = c.presence, let old = online[c.owner] else { return .refused(.badRequest, "presence needs one") }
        p.owner = old.owner
        p.node = old.node
        if p.name != old.name {
            byName[old.name.lowercased()] = nil
            byName[p.name.lowercased()] = p.owner
        }
        online[c.owner] = p
        if let id = characters[c.owner]?.guild, !id.isEmpty, (p.level != old.level || p.zone != old.zone), var guild = loadGuild(id),
           let i = guild.members.firstIndex(where: { $0.owner == c.owner }) {
            guild.members[i].level = p.level
            guild.members[i].zone = p.zone
            guilds[id] = guild
            broadcastGuild(id)
        }
        return SocialResult()
    }

    private func memberStatus(_ c: SocialCommand) -> SocialResult {
        var changed: [String: [GroupMemberStatus]] = [:]
        for status in c.statuses ?? [] where online[status.owner]?.node == online[c.owner]?.node {
            if let old = statuses[status.owner], old.isClose(to: status) { continue }
            statuses[status.owner] = status
            if let id = groupOf[status.owner] { changed[id, default: []].append(status) }
        }
        for (id, list) in changed {
            for member in groups[id]?.members ?? [] where member.online { emit(member.owner, .memberStatus(list)) }
        }
        return SocialResult()
    }

    // MARK: Friends and ignores

    private func listViews(_ entries: [SocialListEntry]) -> [FriendView] {
        entries.map { entry in
            if let p = online[entry.owner] {
                return FriendView(owner: entry.owner, name: p.name, note: entry.note, online: true, level: p.level, characterClass: p.characterClass, zone: p.zone)
            }
            return FriendView(owner: entry.owner, name: entry.name, note: entry.note)
        }
    }

    private func sendLists(_ owner: String) {
        let record = character(owner)
        emit(owner, .friends(friends: listViews(record.friends), ignores: listViews(record.ignores)))
    }

    private func friendStatusChanged(_ owner: String, online isOnline: Bool, name: String? = nil) {
        let shown = name ?? online[owner]?.name ?? owner
        for (other, record) in characters where other != owner && record.friends.contains(where: { $0.owner == owner }) {
            sendLists(other)
            notice(other, isOnline ? "\(shown) has come online." : "\(shown) has gone offline.")
        }
    }

    private func lists(_ c: SocialCommand) -> SocialResult {
        let me = character(c.owner)
        guard let (target, targetName) = findCharacter(named: c.target) else { return .refused(.notFound, "no character named \(c.target)") }
        guard target != c.owner else { return .refused(.badRequest, "that's you") }
        let result: SocialResult
        switch c.op {
        case .addFriend:
            guard !me.friends.contains(where: { $0.owner == target }) else { return .refused(.badRequest, "\(targetName) is already your friend") }
            guard me.friends.count < settings.maxFriends else { return .refused(.listFull, "your friend list is full") }
            result = updateCharacter(c.owner) { $0.friends.append(SocialListEntry(owner: target, name: targetName, note: String(c.text.prefix(self.settings.maxNote)))) }
        case .removeFriend:
            guard me.friends.contains(where: { $0.owner == target }) else { return .refused(.notFound, "\(targetName) isn't your friend") }
            result = updateCharacter(c.owner) { $0.friends.removeAll { $0.owner == target } }
        case .friendNote:
            guard let i = me.friends.firstIndex(where: { $0.owner == target }) else { return .refused(.notFound, "\(targetName) isn't your friend") }
            result = updateCharacter(c.owner) { $0.friends[i].note = String(c.text.prefix(self.settings.maxNote)) }
        case .addIgnore:
            guard !me.ignores.contains(where: { $0.owner == target }) else { return .refused(.badRequest, "you already ignore \(targetName)") }
            guard me.ignores.count < settings.maxIgnores else { return .refused(.listFull, "your ignore list is full") }
            result = updateCharacter(c.owner) { $0.ignores.append(SocialListEntry(owner: target, name: targetName)) }
        default:
            guard me.ignores.contains(where: { $0.owner == target }) else { return .refused(.notFound, "you don't ignore \(targetName)") }
            result = updateCharacter(c.owner) { $0.ignores.removeAll { $0.owner == target } }
        }
        if result.succeeded { sendLists(c.owner) }
        return result
    }

    /// Whether `listener` ignores `speaker`.
    public func ignores(_ listener: String, _ speaker: String) -> Bool {
        characters[listener]?.ignores.contains { $0.owner == speaker } ?? false
    }

    // MARK: Chat

    private func strike(_ owner: String, _ failure: SocialFailure, _ message: String) -> SocialResult {
        stats.chatRefused += 1
        let now = clock()
        var state = rate[owner] ?? RateState(tokens: settings.chatBurst, last: now)
        state.strikes = state.strikes.filter { now - $0 < 60 } + [now]
        rate[owner] = state
        if state.strikes.count >= settings.autoMuteAfter, !isGM(owner) {
            rate[owner]?.strikes = []
            let until = now + settings.autoMuteSeconds
            updateCharacter(owner) {
                $0.mutedUntil = until
                $0.mutedReason = "spam"
            }
            emit(owner, .muted(until: until, reason: "spam"))
        }
        return .refused(failure, message)
    }

    /// Cleans a chat line: control characters become spaces, ends trimmed.
    public static func clean(_ text: String) -> String {
        String(String.UnicodeScalarView(text.unicodeScalars.map { [.control, .format].contains($0.properties.generalCategory) && $0 != "\u{200D}" ? " " : $0 }))
            .trimmingCharacters(in: .whitespaces)
    }

    private func chat(_ c: SocialCommand) -> SocialResult {
        guard var message = c.chat, let me = online[c.owner] else { return .refused(.badRequest, "no message") }
        let now = clock()
        let gm = isGM(c.owner)
        let record = character(c.owner)
        if record.mutedUntil > now, !gm {
            stats.chatRefused += 1
            return .refused(.muted, "you are muted for \(Int((record.mutedUntil - now).rounded(.up))) more seconds")
        }
        message.text = Self.clean(message.text)
        guard !message.text.isEmpty else { stats.chatRefused += 1; return .refused(.empty, "say something") }
        guard message.text.count <= settings.maxMessageLength else {
            return strike(c.owner, .tooLong, "chat lines are at most \(settings.maxMessageLength) characters")
        }
        guard message.links.count <= settings.maxLinks,
              message.links.allSatisfy({ $0.kind.utf8.count <= 32 && $0.id.utf8.count <= 128 && $0.text.utf8.count <= 256 && $0.data.utf8.count <= 1024 })
        else { return strike(c.owner, .tooLong, "too many or too long links") }
        guard message.channel != .system else { return .refused(.notAllowed, "only the server sends system messages") }
        if let chatFilter {
            switch chatFilter(message, c.owner) {
            case .allow: break
            case .replace(let text):
                message.text = Self.clean(text)
                guard !message.text.isEmpty, message.text.count <= settings.maxMessageLength else { stats.chatRefused += 1; return .refused(.notAllowed, "filtered") }
            case .refuse(let reason):
                stats.chatRefused += 1
                return .refused(.notAllowed, reason)
            }
        }
        if !gm {
            var state = rate[c.owner] ?? RateState(tokens: settings.chatBurst, last: now)
            state.tokens = min(settings.chatBurst, state.tokens + (now - state.last) * settings.chatPerSecond)
            state.last = now
            let channelKey = message.channel.rawValue + "/" + c.target.lowercased()
            if state.lastText == message.text, state.lastChannel == channelKey, now - state.lastTextTime < settings.repeatWindow {
                rate[c.owner] = state
                return strike(c.owner, .spam, "you just said that")
            }
            guard state.tokens >= 1 else {
                rate[c.owner] = state
                return strike(c.owner, .rateLimited, "you are sending messages too fast")
            }
            state.tokens -= 1
            state.lastText = message.text
            state.lastChannel = channelKey
            state.lastTextTime = now
            rate[c.owner] = state
        }
        message.id = takeMessageID()
        message.time = now
        message.sender = me.name
        message.senderOwner = me.owner
        message.senderFaction = me.faction
        message.gameMaster = gm
        message.scrambled = false
        message.echo = false
        message.target = ""
        var recipients: [String] = []
        switch message.channel {
        case .say, .yell, .emote:
            message.channelName = ""
            recipients = [c.owner] + (c.audience ?? []).filter { $0 != c.owner && online[$0] != nil }
        case .whisper:
            guard let target = byName[c.target.lowercased()], let them = online[target] else {
                stats.chatRefused += 1
                return .refused(findCharacter(named: c.target) == nil ? .notFound : .offline, "\(c.target) isn't online")
            }
            guard target != c.owner else { stats.chatRefused += 1; return .refused(.badRequest, "you can't whisper yourself") }
            guard !ignores(target, c.owner) else { stats.chatRefused += 1; return .refused(.ignored, "\(them.name) is ignoring you") }
            guard gm || them.gameMaster || isGameMaster(target) || (understands(them.faction, me.faction) && understands(me.faction, them.faction)) else {
                stats.chatRefused += 1
                return .refused(.notAllowed, "you can't whisper the other faction")
            }
            message.channelName = ""
            route(message, to: [target], speaker: me)
            var echo = message
            echo.echo = true
            echo.target = them.name
            emit(c.owner, .chat(echo))
            stats.chatRouted += 1
            onChat?(message, [target])
            return SocialResult()
        case .party, .raid:
            guard let group = group(of: c.owner) else { stats.chatRefused += 1; return .refused(.notInGroup, "you aren't in a group") }
            guard message.channel == .party || group.raid else { stats.chatRefused += 1; return .refused(.notInGroup, "you aren't in a raid") }
            recipients = group.members.filter(\.online).map(\.owner)
        case .guild, .officer:
            guard let guild = guild(of: c.owner) else { stats.chatRefused += 1; return .refused(.notInGuild, "you aren't in a guild") }
            let speak: GuildPermissions = message.channel == .guild ? .guildChatSpeak : .officerChatSpeak
            let listen: GuildPermissions = message.channel == .guild ? .guildChatListen : .officerChatListen
            guard guild.permissions(of: c.owner).contains(speak) else { stats.chatRefused += 1; return .refused(.noPermission, "your rank can't speak there") }
            message.channelName = guild.name
            recipients = guild.members.filter { online[$0.owner] != nil && guild.permissions(of: $0.owner).contains(listen) }.map(\.owner)
        case .zone, .trade:
            message.channelName = me.zone
            if message.channel == .trade, record.leftTrade { stats.chatRefused += 1; return .refused(.notInChannel, "you left trade (join it again)") }
            recipients = online.values.filter { $0.zone == me.zone && (message.channel == .zone || !(characters[$0.owner]?.leftTrade ?? false)) }.map(\.owner)
        case .custom:
            guard let channel = loadChannel(c.target.lowercased()), channel.members.contains(c.owner) else {
                stats.chatRefused += 1
                return .refused(.notInChannel, "you aren't in \(c.target)")
            }
            message.channelName = channel.name
            recipients = channel.members.filter { online[$0] != nil }
        case .system:
            return .refused(.notAllowed, "only the server sends system messages")
        }
        recipients = recipients.filter { $0 == c.owner || !ignores($0, c.owner) }
        route(message, to: recipients, speaker: me)
        stats.chatRouted += 1
        onChat?(message, recipients)
        return SocialResult()
    }

    /// "/roll": a number from the command's `text` range ("1-100") for the roller's group (its
    /// online members), else for the roller and its `audience` (within say range on its node).
    private func roll(_ c: SocialCommand) -> SocialResult {
        guard let me = online[c.owner] else { return .refused(.notLoggedIn, "not online") }
        let parts = c.text.split(separator: "-").compactMap { Int($0.trimmingCharacters(in: .whitespaces)) }
        let low = parts.count == 2 ? parts[0] : 1, high = parts.count == 2 ? parts[1] : parts.first ?? 100
        guard low >= 0, high >= low, high <= 1_000_000 else { return .refused(.badRequest, "roll between 0 and 1000000") }
        // The rate limit of chat applies (a roll is a line others see).
        let now = clock()
        if !isGM(c.owner) {
            var state = rate[c.owner] ?? RateState(tokens: settings.chatBurst, last: now)
            state.tokens = min(settings.chatBurst, state.tokens + (now - state.last) * settings.chatPerSecond)
            state.last = now
            guard state.tokens >= 1 else { rate[c.owner] = state; return strike(c.owner, .rateLimited, "you are rolling too fast") }
            state.tokens -= 1
            rate[c.owner] = state
        }
        rollCounter &+= 1
        var random = LootRandom(seed: UInt64(bitPattern: Int64(now * 1000)) ^ rollCounter &* 0x9E37_79B9 ^ UInt64(truncatingIfNeeded: c.owner.hashValue))
        let result = low + Int(random.next() % UInt64(high - low + 1))
        let recipients: [String]
        if let group = group(of: c.owner) {
            recipients = group.members.filter(\.online).map(\.owner)
        } else {
            recipients = [c.owner] + (c.audience ?? []).filter { $0 != c.owner && online[$0] != nil && !ignores($0, c.owner) }
        }
        let text = "\(me.name) rolls \(result) (\(low)-\(high))"
        let id = takeMessageID()
        for owner in recipients { emit(owner, .chat(ChatMessage(id: id, channel: .system, sender: me.name, senderOwner: me.owner, text: text, time: now))) }
        return SocialResult(message: text)
    }

    /// Sends `message` to each recipient, scrambling say / yell / emote for listeners who don't
    /// understand the speaker.
    private func route(_ message: ChatMessage, to recipients: [String], speaker: SocialPresence) {
        for owner in recipients {
            var copy = message
            if [.say, .yell, .emote].contains(message.channel), owner != speaker.owner, let listener = online[owner],
               !message.gameMaster, !listener.gameMaster, !understands(listener.faction, speaker.faction) {
                copy.scrambled = true
                copy.text = message.channel == .emote ? "makes some strange gestures." : SocialLanguage.scramble(message.text, language: speaker.faction)
                copy.links = []
            }
            emit(owner, .chat(copy))
        }
    }

    private func mute(_ c: SocialCommand) -> SocialResult {
        guard isGM(c.owner) else { return .refused(.noPermission, "only game masters mute") }
        guard let (target, name) = findCharacter(named: c.target) else { return .refused(.notFound, "no character named \(c.target)") }
        let until = c.op == .mute ? clock() + Double(max(1, c.value)) : 0
        let reason = c.op == .mute ? (c.text.isEmpty ? "muted by a game master" : String(c.text.prefix(128))) : ""
        let result = updateCharacter(target) {
            $0.mutedUntil = until
            $0.mutedReason = reason
        }
        guard result.succeeded else { return result }
        emit(target, .muted(until: until, reason: reason))
        notice(target, c.op == .mute ? "You have been muted for \(max(1, c.value)) seconds: \(reason)" : "You are no longer muted.")
        return SocialResult(message: c.op == .mute ? "\(name) is muted" : "\(name) is unmuted")
    }

    /// A system line to everyone online (game masters and the server only).
    private func announce(_ c: SocialCommand) -> SocialResult {
        guard isGM(c.owner) else { return .refused(.noPermission, "only game masters announce") }
        let text = String(c.text.trimmingCharacters(in: .whitespacesAndNewlines).prefix(255))
        guard !text.isEmpty else { return .refused(.badRequest, "nothing to announce") }
        let id = takeMessageID(), now = clock()
        let sender = String(c.target.prefix(32))
        for owner in online.keys.sorted() {
            emit(owner, .chat(ChatMessage(id: id, channel: .system, sender: sender, text: text, time: now, gameMaster: true)))
        }
        return SocialResult(message: "announced to \(online.count) online")
    }

    // MARK: Groups

    private func broadcastGroup(_ id: String) {
        guard let group = groups[id] else { return }
        for member in group.members where member.online { emit(member.owner, .group(group)) }
    }

    private func disbandGroup(_ id: String) {
        guard let group = groups.removeValue(forKey: id) else { return }
        for member in group.members {
            groupOf[member.owner] = nil
            emit(member.owner, .group(nil))
        }
    }

    private func removeFromGroup(_ owner: String) {
        guard let id = groupOf[owner], var group = groups[id] else { return }
        group.members.removeAll { $0.owner == owner }
        groupOf[owner] = nil
        emit(owner, .group(nil))
        if group.members.count < 2 {
            groups[id] = group
            disbandGroup(id)
            return
        }
        if group.leader == owner { group.leader = (group.members.first(where: \.online) ?? group.members[0]).owner }
        if group.masterLooter == owner { group.masterLooter = "" }
        groups[id] = group
        broadcastGroup(id)
    }

    /// The first raid subgroup with room (nil: full).
    private func freeSubgroup(_ group: SocialGroup) -> Int? {
        guard group.raid else { return group.members.count < settings.partySize ? 1 : nil }
        for g in 1...max(1, settings.raidGroups) where group.members.filter({ $0.subgroup == g }).count < settings.partySize { return g }
        return nil
    }

    private func canLead(_ group: SocialGroup, _ owner: String) -> Bool {
        group.leader == owner || (group.raid && group.member(owner)?.assistant == true)
    }

    private func groupCommand(_ c: SocialCommand) -> SocialResult {
        let now = clock()
        switch c.op {
        case .groupInvite:
            guard let target = byName[c.target.lowercased()], let them = online[target] else { return .refused(.offline, "\(c.target) isn't online") }
            guard target != c.owner else { return .refused(.badRequest, "you can't invite yourself") }
            guard groupOf[target] == nil else { return .refused(.alreadyInGroup, "\(them.name) is already in a group") }
            if let group = group(of: c.owner) {
                guard canLead(group, c.owner) else { return .refused(.notLeader, "only the leader (or a raid assistant) invites") }
                guard freeSubgroup(group) != nil else { return .refused(.groupFull, "the group is full") }
            }
            guard !ignores(target, c.owner) else { return .refused(.ignored, "\(them.name) is ignoring you") }
            groupInvites[target] = (c.owner, now + settings.inviteTimeout)
            emit(target, .groupInvite(from: online[c.owner]?.name ?? c.owner, group: groupOf[c.owner] ?? ""))
            return SocialResult(message: "invited \(them.name)")
        case .groupAccept:
            guard let invite = groupInvites.removeValue(forKey: c.owner), invite.expires >= now, let inviter = online[invite.from] else {
                return .refused(.noInvite, "no group invitation")
            }
            guard groupOf[c.owner] == nil else { return .refused(.alreadyInGroup, "you are already in a group") }
            let me = online[c.owner]!
            if let id = groupOf[inviter.owner], var group = groups[id] {
                guard let subgroup = freeSubgroup(group) else { return .refused(.groupFull, "the group is full") }
                group.members.append(SocialGroupMember(owner: c.owner, name: me.name, subgroup: subgroup))
                groups[id] = group
                groupOf[c.owner] = id
                broadcastGroup(id)
                return SocialResult(message: "joined \(group.leader == inviter.owner ? inviter.name : "the group")'s group")
            }
            let id = "group-\(nextGroup)"
            nextGroup += 1
            let group = SocialGroup(id: id, leader: inviter.owner, members: [SocialGroupMember(owner: inviter.owner, name: inviter.name),
                                                                              SocialGroupMember(owner: c.owner, name: me.name)])
            groups[id] = group
            groupOf[inviter.owner] = id
            groupOf[c.owner] = id
            broadcastGroup(id)
            return SocialResult(message: "joined \(inviter.name)'s group")
        case .groupDecline:
            guard let invite = groupInvites.removeValue(forKey: c.owner) else { return .refused(.noInvite, "no group invitation") }
            notice(invite.from, "\(online[c.owner]?.name ?? c.owner) declines your group invitation.")
            return SocialResult()
        default:
            break
        }
        guard let id = groupOf[c.owner], var group = groups[id] else { return .refused(.notInGroup, "you aren't in a group") }
        switch c.op {
        case .groupLeave:
            removeFromGroup(c.owner)
            return SocialResult()
        case .groupKick:
            guard let member = group.members.first(where: { $0.name.lowercased() == c.target.lowercased() }) else {
                return .refused(.notFound, "\(c.target) isn't in your group")
            }
            guard canLead(group, c.owner), member.owner != group.leader, member.owner != c.owner else {
                return .refused(.notLeader, "only the leader (or an assistant, not on the leader) kicks")
            }
            removeFromGroup(member.owner)
            notice(member.owner, "You have been removed from the group.")
            return SocialResult()
        case .groupPromote, .groupAssistant:
            guard group.leader == c.owner else { return .refused(.notLeader, "only the leader does that") }
            guard let i = group.members.firstIndex(where: { $0.name.lowercased() == c.target.lowercased() }) else {
                return .refused(.notFound, "\(c.target) isn't in your group")
            }
            if c.op == .groupPromote {
                guard group.members[i].online else { return .refused(.offline, "\(group.members[i].name) is offline") }
                group.leader = group.members[i].owner
            } else {
                guard group.raid else { return .refused(.notInGroup, "assistants are for raids") }
                group.members[i].assistant = c.flag
            }
        case .groupConvertToRaid:
            guard group.leader == c.owner else { return .refused(.notLeader, "only the leader does that") }
            guard !group.raid else { return .refused(.badRequest, "already a raid") }
            group.raid = true
        case .groupMove:
            guard group.raid else { return .refused(.notInGroup, "subgroups are for raids") }
            guard canLead(group, c.owner) else { return .refused(.notLeader, "only the leader or an assistant moves members") }
            guard (1...max(1, settings.raidGroups)).contains(c.value) else { return .refused(.badRequest, "subgroup is 1-\(settings.raidGroups)") }
            guard let i = group.members.firstIndex(where: { $0.name.lowercased() == c.target.lowercased() }) else {
                return .refused(.notFound, "\(c.target) isn't in your raid")
            }
            if group.members[i].subgroup != c.value {
                if group.members.filter({ $0.subgroup == c.value }).count >= settings.partySize {
                    // Full: swap with its last member.
                    guard let j = group.members.lastIndex(where: { $0.subgroup == c.value }) else { return .refused(.groupFull, "that subgroup is full") }
                    group.members[j].subgroup = group.members[i].subgroup
                }
                group.members[i].subgroup = c.value
            }
        case .groupLootMode:
            guard group.leader == c.owner else { return .refused(.notLeader, "only the leader sets the loot rules") }
            if !c.text.isEmpty {
                guard let mode = LootMode(rawValue: c.text) else { return .refused(.badRequest, "loot mode is \(LootMode.allCases.map(\.rawValue).joined(separator: ", "))") }
                group.lootMode = mode
            }
            if c.value > 0 {
                guard c.value - 1 < ItemQuality.allCases.count else { return .refused(.badRequest, "bad threshold") }
                group.threshold = ItemQuality.allCases[c.value - 1]
            }
            if !c.target.isEmpty {
                guard let member = group.members.first(where: { $0.name.lowercased() == c.target.lowercased() }) else {
                    return .refused(.notFound, "\(c.target) isn't in your group")
                }
                group.masterLooter = member.owner
            }
        case .groupReadyCheck:
            guard canLead(group, c.owner) else { return .refused(.notLeader, "only the leader or an assistant starts a ready check") }
            if let check = group.readyCheck, !check.finished { return .refused(.badRequest, "a ready check is running") }
            group.readyCheck = ReadyCheckState(id: nextReadyCheck, by: c.owner, started: now, expires: now + settings.readyCheckTimeout,
                                               answers: [c.owner: true], finished: false)
            nextReadyCheck += 1
        case .groupReadyAnswer:
            guard var check = group.readyCheck, !check.finished else { return .refused(.badRequest, "no ready check") }
            check.answers[c.owner] = c.flag
            group.readyCheck = check
            groups[id] = group
            if group.members.filter(\.online).allSatisfy({ check.answers[$0.owner] != nil }) {
                finishReadyCheck(id)
                return SocialResult()
            }
        default:
            return .refused(.badRequest, "not a group command")
        }
        groups[id] = group
        broadcastGroup(id)
        return SocialResult()
    }

    private func finishReadyCheck(_ id: String) {
        guard var group = groups[id], var check = group.readyCheck else { return }
        check.finished = true
        group.readyCheck = check
        groups[id] = group
        broadcastGroup(id)
        let notReady = group.members.filter { check.answers[$0.owner] != true }.map(\.name)
        let text = notReady.isEmpty ? "Everyone is ready." : "Not ready: \(notReady.joined(separator: ", "))."
        for member in group.members where member.online { notice(member.owner, text) }
        group.readyCheck = nil
        groups[id] = group
        onReadyCheckFinished?(group, check)
    }

    // MARK: Guilds

    /// `guild` as `owner` sees it.
    public func guildView(_ guild: Guild, for owner: String) -> GuildView {
        let permissions = guild.permissions(of: owner)
        let officer = permissions.contains(.viewOfficerNote)
        let members = guild.members.sorted { ($0.rank, $0.name) < ($1.rank, $1.name) }.map { m -> GuildView.Member in
            let p = online[m.owner]
            return GuildView.Member(owner: m.owner, name: p?.name ?? m.name, rank: m.rank, rankName: m.rank < guild.ranks.count ? guild.ranks[m.rank].name : "",
                                    online: p != nil, level: p?.level ?? m.level, characterClass: p?.characterClass ?? m.characterClass,
                                    zone: p?.zone ?? m.zone, note: m.note, officerNote: officer ? m.officerNote : "", lastOnline: m.lastOnline)
        }
        return GuildView(id: guild.id, name: guild.name, leader: guild.leader, motd: guild.motd, info: guild.info, ranks: guild.ranks, members: members,
                         rank: guild.member(owner)?.rank ?? -1, permissions: permissions)
    }

    private func broadcastGuild(_ id: String) {
        guard let guild = guilds[id] ?? loadGuild(id) else { return }
        for member in guild.members where online[member.owner] != nil { emit(member.owner, .guild(guildView(guild, for: member.owner))) }
    }

    private func validGuildName(_ name: String) -> Bool {
        settings.guildNameLength.contains(name.count) && name.allSatisfy { $0.isLetter || $0 == " " || $0 == "'" || $0 == "-" }
            && !name.hasPrefix(" ") && !name.hasSuffix(" ") && !name.contains("  ")
    }

    private func guildCommand(_ c: SocialCommand) -> SocialResult {
        let now = clock()
        let record = character(c.owner)
        switch c.op {
        case .guildCreate:
            let name = Self.clean(c.text.isEmpty ? c.target : c.text)
            guard record.guild.isEmpty else { return .refused(.alreadyInGuild, "leave your guild first") }
            guard validGuildName(name) else {
                return .refused(.badName, "a guild name is \(settings.guildNameLength.lowerBound)-\(settings.guildNameLength.upperBound) letters, spaces, ' and -")
            }
            guard guild(named: name) == nil else { return .refused(.nameTaken, "a guild named \(name) exists") }
            let me = online[c.owner]!
            var random = LootRandom(seed: UInt64(bitPattern: Int64(now * 1000)) ^ UInt64(truncatingIfNeeded: c.owner.hashValue))
            let id = "guild-" + String(random.next(), radix: 16)
            let newGuild = Guild(id: id, name: name, leader: c.owner,
                              members: [GuildMember(owner: c.owner, name: me.name, rank: 0, joined: now, level: me.level, characterClass: me.characterClass,
                                                    zone: me.zone, lastOnline: now)], created: now)
            do {
                let bank = try SocialRecordCommit(kind: SocialKind.guildBank, key: id, expectedRevision: 0, value: GuildBank(guild: id), reason: "guild created")
                let result = updateCharacter(c.owner, also: [try guildCommit(newGuild), bank]) { $0.guild = id }
                guard result.succeeded else {
                    return result.failure == .storeFailed && self.guild(named: name) != nil ? .refused(.nameTaken, "a guild named \(name) exists") : result
                }
                var saved = newGuild
                saved.revision = 1
                guilds[id] = saved
                broadcastGuild(id)
                return SocialResult(message: "created \(name)")
            } catch {
                return .refused(.storeFailed, "\(error)")
            }
        case .guildAccept:
            guard let invite = guildInvites.removeValue(forKey: c.owner), invite.expires >= now else { return .refused(.noInvite, "no guild invitation") }
            guard record.guild.isEmpty else { return .refused(.alreadyInGuild, "leave your guild first") }
            guard var guild = loadGuild(invite.guild) else { return .refused(.notFound, "that guild is gone") }
            guard guild.members.count < settings.maxGuildMembers else { return .refused(.listFull, "the guild is full") }
            let me = online[c.owner]!
            guild.members.append(GuildMember(owner: c.owner, name: me.name, rank: guild.ranks.count - 1, joined: now, level: me.level,
                                             characterClass: me.characterClass, zone: me.zone, lastOnline: now))
            do {
                let result = updateCharacter(c.owner, also: [try guildCommit(guild)]) { $0.guild = guild.id }
                guard result.succeeded else { guilds[guild.id] = nil; return result }
                guild.revision += 1
                guilds[guild.id] = guild
            } catch {
                return .refused(.storeFailed, "\(error)")
            }
            broadcastGuild(guild.id)
            for m in guild.members where online[m.owner] != nil && m.owner != c.owner { notice(m.owner, "\(me.name) has joined the guild.") }
            return SocialResult(message: "joined \(guild.name)")
        case .guildDecline:
            guard let invite = guildInvites.removeValue(forKey: c.owner) else { return .refused(.noInvite, "no guild invitation") }
            notice(invite.from, "\(online[c.owner]?.name ?? c.owner) declines your guild invitation.")
            return SocialResult()
        default:
            break
        }
        guard !record.guild.isEmpty, var guild = loadGuild(record.guild), let me = guild.member(c.owner) else {
            return .refused(.notInGuild, "you aren't in a guild")
        }
        let mine = guild.permissions(of: c.owner)
        func targetMember() -> GuildMember? { guild.members.first { $0.name.lowercased() == c.target.lowercased() } }
        switch c.op {
        case .guildInvite:
            guard mine.contains(.invite) else { return .refused(.noPermission, "your rank can't invite") }
            guard let target = byName[c.target.lowercased()], let them = online[target] else { return .refused(.offline, "\(c.target) isn't online") }
            guard character(target).guild.isEmpty else { return .refused(.alreadyInGuild, "\(them.name) is in a guild") }
            guard !ignores(target, c.owner) else { return .refused(.ignored, "\(them.name) is ignoring you") }
            guildInvites[target] = (c.owner, guild.id, now + settings.inviteTimeout)
            emit(target, .guildInvite(from: online[c.owner]?.name ?? c.owner, guild: guild.name))
            return SocialResult(message: "invited \(them.name)")
        case .guildLeave, .guildKick:
            let leaving: GuildMember
            if c.op == .guildLeave {
                leaving = me
                guard c.owner != guild.leader || guild.members.count == 1 else {
                    return .refused(.noPermission, "the guild master can't leave: make someone else guild master (or disband)")
                }
                if guild.members.count == 1 { return disband(guild) }
            } else {
                guard mine.contains(.remove) else { return .refused(.noPermission, "your rank can't remove members") }
                guard let target = targetMember() else { return .refused(.notFound, "\(c.target) isn't in the guild") }
                guard target.rank > me.rank, target.owner != guild.leader else { return .refused(.rankTooHigh, "\(target.name)'s rank isn't below yours") }
                leaving = target
            }
            guild.members.removeAll { $0.owner == leaving.owner }
            do {
                let result = updateCharacter(leaving.owner, also: [try guildCommit(guild)]) { $0.guild = "" }
                guard result.succeeded else { guilds[guild.id] = nil; return result }
                guild.revision += 1
                guilds[guild.id] = guild
            } catch {
                return .refused(.storeFailed, "\(error)")
            }
            emit(leaving.owner, .guild(nil))
            if c.op == .guildKick { notice(leaving.owner, "You have been removed from \(guild.name).") }
            broadcastGuild(guild.id)
            return SocialResult()
        case .guildPromote, .guildDemote:
            guard let i = guild.members.firstIndex(where: { $0.name.lowercased() == c.target.lowercased() }) else {
                return .refused(.notFound, "\(c.target) isn't in the guild")
            }
            let target = guild.members[i]
            if c.op == .guildPromote {
                guard mine.contains(.promote) else { return .refused(.noPermission, "your rank can't promote") }
                guard target.rank - 1 > me.rank || (c.owner == guild.leader && target.rank > 1) else {
                    return .refused(.rankTooHigh, "you can only promote to ranks below yours")
                }
                guild.members[i].rank -= 1
            } else {
                guard mine.contains(.demote) else { return .refused(.noPermission, "your rank can't demote") }
                guard target.rank > me.rank, target.owner != guild.leader else { return .refused(.rankTooHigh, "\(target.name)'s rank isn't below yours") }
                guard target.rank < guild.ranks.count - 1 else { return .refused(.badRequest, "\(target.name) is at the lowest rank") }
                guild.members[i].rank += 1
            }
        case .guildSetLeader:
            guard c.owner == guild.leader else { return .refused(.noPermission, "only the guild master does that") }
            guard let i = guild.members.firstIndex(where: { $0.name.lowercased() == c.target.lowercased() }), guild.members[i].owner != c.owner else {
                return .refused(.notFound, "\(c.target) isn't in the guild")
            }
            guard let j = guild.members.firstIndex(where: { $0.owner == c.owner }) else { return .refused(.notInGuild, "you aren't in the guild") }
            guild.members[j].rank = guild.members[i].rank == 0 ? 1 : guild.members[i].rank
            guild.members[i].rank = 0
            guild.leader = guild.members[i].owner
        case .guildMotd, .guildInfo:
            guard mine.contains(.setMotd) else { return .refused(.noPermission, "your rank can't set the message of the day") }
            let text = Self.clean(c.text)
            guard text.count <= settings.maxMotd else { return .refused(.tooLong, "at most \(settings.maxMotd) characters") }
            if c.op == .guildMotd { guild.motd = text } else { guild.info = text }
        case .guildNote, .guildOfficerNote:
            guard let i = guild.members.firstIndex(where: { $0.name.lowercased() == (c.target.isEmpty ? me.name : c.target).lowercased() }) else {
                return .refused(.notFound, "\(c.target) isn't in the guild")
            }
            let text = Self.clean(c.text)
            guard text.count <= settings.maxNote else { return .refused(.tooLong, "at most \(settings.maxNote) characters") }
            if c.op == .guildNote {
                guard mine.contains(.editPublicNote) || guild.members[i].owner == c.owner else { return .refused(.noPermission, "your rank can't edit notes") }
                guild.members[i].note = text
            } else {
                guard mine.contains(.editOfficerNote) else { return .refused(.noPermission, "your rank can't edit officer notes") }
                guild.members[i].officerNote = text
            }
        case .guildSetRank:
            guard mine.contains(.editRanks) else { return .refused(.noPermission, "your rank can't edit ranks") }
            guard c.value > 0, c.value < guild.ranks.count, var rank = c.rank else {
                return .refused(.badRequest, "rank 1-\(guild.ranks.count - 1) (the guild master's can't change)")
            }
            rank.name = Self.clean(rank.name)
            guard !rank.name.isEmpty, rank.name.count <= 24 else { return .refused(.badName, "a rank name is 1-24 characters") }
            guild.ranks[c.value] = rank
        case .guildAddRank:
            guard mine.contains(.editRanks) else { return .refused(.noPermission, "your rank can't edit ranks") }
            guard guild.ranks.count < settings.maxGuildRanks else { return .refused(.listFull, "at most \(settings.maxGuildRanks) ranks") }
            let name = Self.clean(c.text)
            guard !name.isEmpty, name.count <= 24 else { return .refused(.badName, "a rank name is 1-24 characters") }
            guild.ranks.append(c.rank.map { var r = $0; r.name = name; return r } ?? GuildRank(name: name, permissions: [.guildChatListen, .guildChatSpeak]))
        case .guildRemoveRank:
            guard mine.contains(.editRanks) else { return .refused(.noPermission, "your rank can't edit ranks") }
            guard guild.ranks.count > 2 else { return .refused(.badRequest, "a guild keeps at least two ranks") }
            guard !guild.members.contains(where: { $0.rank == guild.ranks.count - 1 }) else {
                return .refused(.badRequest, "promote the lowest rank's members first")
            }
            guild.ranks.removeLast()
        case .guildDisband:
            guard c.owner == guild.leader else { return .refused(.noPermission, "only the guild master disbands") }
            return disband(guild)
        default:
            return .refused(.badRequest, "not a guild command")
        }
        let result = saveGuild(guild)
        guard result.succeeded else { return result }
        broadcastGuild(guild.id)
        return SocialResult()
    }

    private func disband(_ guild: Guild) -> SocialResult {
        let bankRecord = try? store.loadSocial(kind: SocialKind.guildBank, key: guild.id)
        if let bankRecord, let bank = try? bankRecord.decode(GuildBank.self), !bank.isEmpty {
            return .refused(.badRequest, "empty the guild bank first")
        }
        do {
            var changes = [try guildCommit(guild, delete: true)]
            if let bankRecord { changes.append(.delete(kind: SocialKind.guildBank, key: guild.id, expectedRevision: bankRecord.revision)) }
            var updated: [String: SocialRecordCommit] = [:]
            for m in guild.members {
                var r = character(m.owner)
                r.guild = ""
                updated[m.owner] = try characterCommit(r)
            }
            let result = commit(changes + updated.values.sorted { $0.key < $1.key })
            guard result.succeeded else { guilds[guild.id] = nil; return result }
            for (owner, change) in updated where online[owner] != nil {
                characters[owner]?.guild = ""
                characters[owner]?.revision = change.newRevision
            }
        } catch {
            return .refused(.storeFailed, "\(error)")
        }
        guilds[guild.id] = nil
        for m in guild.members where online[m.owner] != nil {
            emit(m.owner, .guild(nil))
            notice(m.owner, "\(guild.name) has been disbanded.")
        }
        return SocialResult(message: "disbanded \(guild.name)")
    }

    // MARK: Custom channels

    static func salt(_ seed: Double) -> UInt64 {
        var random = LootRandom(seed: UInt64(bitPattern: Int64(seed * 1000)))
        return random.next()
    }

    static let reservedChannels: Set<String> = Set(ChatChannel.allCases.map(\.rawValue) + ["general", "localdefense", "lookingforgroup", "world"])

    private func channelView(_ channel: ChatChannelRecord) -> ChannelView {
        ChannelView(name: channel.name, owner: online[channel.owner]?.name ?? character(channel.owner).name,
                    moderators: channel.moderators.map { online[$0]?.name ?? $0 }, online: channel.members.compactMap { online[$0]?.name }.sorted(),
                    members: channel.members.count, hasPassword: channel.hasPassword)
    }

    private func sendChannels(_ owner: String) {
        let record = character(owner)
        emit(owner, .channels(record.channels.compactMap { loadChannel($0) }.filter { $0.members.contains(owner) }.map(channelView)))
    }

    private func sendChannelsToMembers(_ key: String) {
        for member in channels[key]?.members ?? [] where online[member] != nil { sendChannels(member) }
    }

    private func channelCommand(_ c: SocialCommand) -> SocialResult {
        let name = Self.clean(c.target)
        let key = name.lowercased()
        let record = character(c.owner)
        if c.op == .channelJoin {
            guard settings.channelNameLength.contains(name.count), name.allSatisfy({ $0.isLetter || $0.isNumber || $0 == "-" || $0 == "_" }) else {
                return .refused(.badName, "a channel name is \(settings.channelNameLength.lowerBound)-\(settings.channelNameLength.upperBound) letters, digits, - and _")
            }
            guard !Self.reservedChannels.contains(key) else { return .refused(.notAllowed, "\(name) is reserved") }
            guard record.channels.count < settings.maxChannelsPerCharacter || record.channels.contains(key) else {
                return .refused(.listFull, "at most \(settings.maxChannelsPerCharacter) channels")
            }
            var channel = loadChannel(key) ?? {
                var new = ChatChannelRecord(key: key, name: name, owner: c.owner, created: clock())
                if !c.text.isEmpty {
                    new.salt = Self.salt(clock())
                    new.passwordHash = SocialLanguage.hashPassword(c.text, salt: new.salt)
                }
                return new
            }()
            if channel.members.contains(c.owner) { return .refused(.badRequest, "you are in \(channel.name)") }
            guard !channel.banned.contains(c.owner) else { return .refused(.banned, "you are banned from \(channel.name)") }
            if channel.revision != 0, channel.hasPassword, SocialLanguage.hashPassword(c.text, salt: channel.salt) != channel.passwordHash {
                return .refused(.wrongPassword, "wrong password for \(channel.name)")
            }
            channel.members.append(c.owner)
            var me = record
            if !me.channels.contains(key) { me.channels.append(key) }
            do {
                let result = saveChannel(channel, also: [try characterCommit(me)])
                guard result.succeeded else { return result }
                me.revision += 1
                characters[c.owner] = me
            } catch {
                return .refused(.storeFailed, "\(error)")
            }
            sendChannelsToMembers(key)
            return SocialResult(message: "joined \(channel.name)")
        }
        guard var channel = loadChannel(key), channel.members.contains(c.owner) else { return .refused(.notInChannel, "you aren't in \(name)") }
        let moderator = channel.owner == c.owner || channel.moderators.contains(c.owner)
        var removed: String?
        switch c.op {
        case .channelLeave:
            channel.members.removeAll { $0 == c.owner }
            channel.moderators.removeAll { $0 == c.owner }
            if channel.owner == c.owner { channel.owner = channel.moderators.first ?? channel.members.first ?? "" }
            removed = c.owner
        case .channelPassword:
            guard moderator else { return .refused(.noPermission, "only the owner or a moderator sets the password") }
            if c.text.isEmpty {
                channel.passwordHash = ""
            } else {
                channel.salt = Self.salt(clock() + Double(channel.salt % 1000))
                channel.passwordHash = SocialLanguage.hashPassword(c.text, salt: channel.salt)
            }
        case .channelModerator, .channelUnmoderator, .channelOwner:
            guard channel.owner == c.owner else { return .refused(.noPermission, "only the channel owner does that") }
            guard let target = byName[c.text.lowercased()] ?? findCharacter(named: c.text)?.owner, channel.members.contains(target) else {
                return .refused(.notFound, "\(c.text) isn't in \(channel.name)")
            }
            switch c.op {
            case .channelModerator: if !channel.moderators.contains(target) { channel.moderators.append(target) }
            case .channelUnmoderator: channel.moderators.removeAll { $0 == target }
            default: channel.owner = target
            }
        case .channelKick, .channelBan, .channelUnban:
            guard moderator else { return .refused(.noPermission, "only the owner or a moderator does that") }
            guard let (target, targetName) = findCharacter(named: c.text) else { return .refused(.notFound, "no character named \(c.text)") }
            guard target != channel.owner || c.op == .channelUnban else { return .refused(.noPermission, "not the owner") }
            if c.op == .channelUnban {
                channel.banned.removeAll { $0 == target }
            } else {
                guard channel.members.contains(target) || c.op == .channelBan else { return .refused(.notFound, "\(targetName) isn't in \(channel.name)") }
                if channel.members.contains(target) {
                    channel.members.removeAll { $0 == target }
                    channel.moderators.removeAll { $0 == target }
                    removed = target
                }
                if c.op == .channelBan, !channel.banned.contains(target) { channel.banned.append(target) }
            }
        default:
            return .refused(.badRequest, "not a channel command")
        }
        var also: [SocialRecordCommit] = []
        var leaving: SocialCharacterRecord?
        if let removed {
            var r = character(removed)
            r.channels.removeAll { $0 == key }
            leaving = r
            if let commit = try? characterCommit(r) { also.append(commit) }
        }
        let others = channel.members
        let result = saveChannel(channel, also: also)
        guard result.succeeded else { return result }
        if let removed, var r = leaving {
            r.revision += 1
            if online[removed] != nil { characters[removed] = r }
            sendChannels(removed)
            if removed != c.owner { notice(removed, "You have been removed from \(channel.name).") }
        }
        for member in others where online[member] != nil { sendChannels(member) }
        return SocialResult()
    }

    // MARK: Mail expiry

    private func sweepMail(now: Double) {
        guard let expired = try? store.expiredSocial(kind: SocialKind.mail, before: now, limit: 200) else { return }
        for record in expired {
            guard var mail = try? record.decode(Mail.self) else { continue }
            let change: SocialRecordCommit
            if mail.returned || mail.kind != "player" || mail.isEmpty {
                change = .delete(kind: SocialKind.mail, key: mail.id, expectedRevision: record.revision, reason: "mail expired")
            } else {
                mail = mail.returnedToSender(now: now, lifetime: settings.returnedMailLifetime)
                guard let c = try? SocialRecordCommit(kind: SocialKind.mail, key: mail.id, index: mail.to, expectedRevision: record.revision,
                                                      expires: mail.expires, value: mail, items: mail.items, reason: "mail returned") else { continue }
                change = c
            }
            // A node may be changing it right now: the revision check refuses one of the two.
            guard (try? store.commitSocial([change])) != nil else { continue }
            if change.data == nil {
                stats.mailDeleted += 1
                stats.mailItemsDestroyed += mail.items.count
                stats.mailMoneyDestroyed += mail.money
            } else {
                stats.mailReturned += 1
                if online[mail.to] != nil { emit(mail.to, .mailArrived(from: mail.fromName)) }
            }
        }
    }
}

extension Mail {
    /// The letter sent back: to its sender, from its recipient, unread, with a new expiry; its COD dropped.
    public func returnedToSender(now: Double, lifetime: Double) -> Mail {
        var mail = self
        swap(&mail.from, &mail.to)
        swap(&mail.fromName, &mail.toName)
        mail.returned = true
        mail.read = false
        mail.cod = 0
        mail.sent = now
        mail.expires = now + lifetime
        return mail
    }
}
