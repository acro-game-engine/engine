#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Lobbies for session games (Roadmap 8B, docs/Networking.md "Lobbies"): a group of players
// gathered before a match, with a join code, a member list, ready states, the host's settings,
// chat, the match start and host migration. The lobby itself lives on a lobby service: the
// self-hostable rendezvous server (`LobbyServer` inside `RendezvousServer`, reached through
// `NetLobbyBackend`) or Steam's matchmaking (`SteamLobbyBackend`, EngineSteam). Game code talks to
// a `Lobby`, which runs any `LobbyBackend` and turns its states into `LobbyEvent`s:
//
// ```swift
// let lobby = Lobby(backend: NetLobbyBackend(transport: udp, server: rendezvous))
// lobby.create(LobbySettings(name: "Friday night", maxMembers: 4), playerName: "Ana")
// // each frame:
// for event in lobby.update(dt: dt) {
//     switch event {
//     case .entered(let state): print("code", state.code)            // share the code
//     case .matchStarted(let match): connect(to: match.address)       // everyone, host included
//     case .hostChanged(_, let new) where new == lobby.localMemberID:  // we host now: resume
//         startServer(from: lobby.state!.sessionData); lobby.startMatch(address: myAddress)
//     default: break
//     }
// }
// ```
//
// Host migration: when the host leaves (or times out), the service picks the member who joined
// earliest (`LobbyHostMigration.nextHost`: lowest join order, then lowest id), the same choice on
// every service, and keeps everything else: the code, settings, ready states, chat and the
// session data the host stored (`setSessionData`), so the new host can carry the match on.

/// One player in a lobby.
public struct LobbyMember: Codable, Equatable, Sendable, Identifiable {
    /// Unique in its lobby (the service assigns it; a Steam ID on Steam).
    public var id: UInt64
    public var name: String
    public var isReady: Bool
    /// When the member joined (0 the creator, then 1, 2…): the host migration order.
    public var order: UInt32
    /// The member's own key-value data (a character pick, a team, its punch-through token).
    public var data: [String: String]

    public init(id: UInt64, name: String, isReady: Bool = false, order: UInt32 = 0, data: [String: String] = [:]) {
        self.id = id
        self.name = name
        self.isReady = isReady
        self.order = order
        self.data = data
    }
}

/// What the host decides: shown to every member, changed by the host only.
public struct LobbySettings: Codable, Equatable, Sendable {
    public var name: String
    /// 2 to 64.
    public var maxMembers: Int
    /// Listed by `Lobby.requestList()` (otherwise joined by code only).
    public var isPublic: Bool
    /// The game mode or map, free text.
    public var mode: String
    /// Members may join after the match started.
    public var joinInProgress: Bool
    /// The game's own settings (score limit, difficulty…).
    public var data: [String: String]

    public init(name: String = "Lobby", maxMembers: Int = 8, isPublic: Bool = false, mode: String = "", joinInProgress: Bool = false,
                data: [String: String] = [:]) {
        self.name = name
        self.maxMembers = maxMembers
        self.isPublic = isPublic
        self.mode = mode
        self.joinInProgress = joinInProgress
        self.data = data
    }

    /// The same, with values clamped to what services accept.
    public var clamped: LobbySettings {
        var copy = self
        copy.name = String(name.prefix(Lobby.maxNameLength))
        copy.maxMembers = min(max(maxMembers, 2), 64)
        copy.mode = String(mode.prefix(64))
        return copy
    }
}

public enum LobbyPhase: String, Codable, Equatable, Sendable {
    /// Gathering: members join, ready up, chat.
    case open
    /// The host started the match (`match` says where; nil while a migrated host restarts it).
    case inGame
}

/// Where the match runs, as the host published it with `Lobby.startMatch(address:)`.
public struct LobbyMatch: Codable, Equatable, Sendable {
    /// What members connect to: "host:port" (a dedicated or listen server), "punch:<token>"
    /// (the host's `PunchTransport` token, hex), or anything the game understands.
    public var address: String
    /// The member hosting it.
    public var hostID: UInt64
    /// 1 for the first start, one more for each restart (a migrated host restarting the match).
    public var epoch: UInt32

    public init(address: String, hostID: UInt64, epoch: UInt32) {
        self.address = address
        self.hostID = hostID
        self.epoch = epoch
    }
}

/// One chat line.
public struct LobbyChatLine: Codable, Equatable, Sendable {
    /// Increasing in its lobby.
    public var id: UInt32
    public var from: UInt64
    public var name: String
    public var text: String

    public init(id: UInt32, from: UInt64, name: String, text: String) {
        self.id = id
        self.from = from
        self.name = name
        self.text = text
    }
}

/// Why a member is gone.
public enum LobbyLeaveReason: String, Codable, Equatable, Sendable {
    /// It left (`Lobby.leave`).
    case left
    /// Nothing heard from it for too long (crashed, lost its connection).
    case disconnected
    /// The host removed it.
    case kicked
    /// The lobby was closed (the last member left).
    case closed
    /// This player lost its connection to the lobby service.
    case connectionLost
}

/// A member who left recently (states carry the last few, so events can say why).
public struct LobbyDeparture: Codable, Equatable, Sendable {
    public var member: LobbyMember
    public var reason: LobbyLeaveReason
    /// The state revision it left in.
    public var revision: UInt32

    public init(member: LobbyMember, reason: LobbyLeaveReason, revision: UInt32) {
        self.member = member
        self.reason = reason
        self.revision = revision
    }
}

/// A lobby as every member sees it. Services send the whole state on every change (its
/// `revision` goes up), and `Lobby` compares states to raise events.
public struct LobbyState: Codable, Equatable, Sendable {
    /// The service's id for the lobby (a Steam lobby ID on Steam).
    public var id: UInt64
    /// The join code players share (6 letters and digits without look-alikes).
    public var code: String
    public var hostID: UInt64
    /// In join order.
    public var members: [LobbyMember]
    public var settings: LobbySettings
    public var phase: LobbyPhase
    public var match: LobbyMatch?
    /// Matches started so far (the last match's epoch).
    public var matchEpoch: UInt32
    /// The game's session state, written by the host (`Lobby.setSessionData`) and handed to the
    /// next host on host migration: the score, the round, a save of the match.
    public var sessionData: [String: String]
    /// The latest lines (at most `Lobby.chatHistory`).
    public var chat: [LobbyChatLine]
    /// The latest departures (at most 8).
    public var departures: [LobbyDeparture]
    /// One more for every change.
    public var revision: UInt32

    public init(id: UInt64, code: String, hostID: UInt64, members: [LobbyMember], settings: LobbySettings, phase: LobbyPhase = .open,
                match: LobbyMatch? = nil, matchEpoch: UInt32 = 0, sessionData: [String: String] = [:], chat: [LobbyChatLine] = [],
                departures: [LobbyDeparture] = [], revision: UInt32 = 1) {
        self.id = id
        self.code = code
        self.hostID = hostID
        self.members = members
        self.settings = settings
        self.phase = phase
        self.match = match
        self.matchEpoch = matchEpoch
        self.sessionData = sessionData
        self.chat = chat
        self.departures = departures
        self.revision = revision
    }

    public func member(_ id: UInt64) -> LobbyMember? { members.first { $0.id == id } }
    public var host: LobbyMember? { member(hostID) }
    public var isFull: Bool { members.count >= settings.maxMembers }
    /// Every member is ready (and there are at least two).
    public var allReady: Bool { members.count >= 2 && members.allSatisfy(\.isReady) }
    /// Members that aren't ready.
    public var notReady: [LobbyMember] { members.filter { !$0.isReady } }

    /// Records that `member` left (keeps the last 8).
    mutating func depart(_ member: LobbyMember, reason: LobbyLeaveReason) {
        members.removeAll { $0.id == member.id }
        departures.append(LobbyDeparture(member: member, reason: reason, revision: revision))
        if departures.count > 8 { departures.removeFirst(departures.count - 8) }
    }

    /// Adds a chat line (keeps the last `Lobby.chatHistory`).
    mutating func addChat(from member: LobbyMember, _ text: String) {
        let id = (chat.last?.id ?? 0) + 1
        chat.append(LobbyChatLine(id: id, from: member.id, name: member.name, text: text))
        if chat.count > Lobby.chatHistory { chat.removeFirst(chat.count - Lobby.chatHistory) }
    }

    /// The host leaves: the next one takes over (`LobbyHostMigration`); a running match waits for
    /// the new host to restart it (`match` nil). False when nobody is left.
    mutating func migrateHost() -> Bool {
        guard let next = LobbyHostMigration.nextHost(of: members, excluding: hostID) else { return false }
        hostID = next.id
        if phase == .inGame { match = nil }
        return true
    }
}

/// A public lobby in a list (`Lobby.requestList()`).
public struct LobbySummary: Codable, Equatable, Sendable {
    public var id: UInt64
    public var code: String
    public var name: String
    public var mode: String
    public var hostName: String
    public var members: Int
    public var maxMembers: Int
    public var phase: LobbyPhase

    public init(id: UInt64, code: String, name: String, mode: String, hostName: String, members: Int, maxMembers: Int,
                phase: LobbyPhase) {
        self.id = id
        self.code = code
        self.name = name
        self.mode = mode
        self.hostName = hostName
        self.members = members
        self.maxMembers = maxMembers
        self.phase = phase
    }

    public init(_ state: LobbyState) {
        self.init(id: state.id, code: state.code, name: state.settings.name, mode: state.settings.mode,
                  hostName: state.host?.name ?? "", members: state.members.count, maxMembers: state.settings.maxMembers,
                  phase: state.phase)
    }
}

/// Why a lobby request failed.
public enum LobbyError: String, Codable, Error, Equatable, Sendable, CustomStringConvertible {
    /// No lobby has that code (or it closed).
    case notFound
    case full
    /// The match started and the lobby doesn't take members in progress.
    case inProgress
    /// Only the host may do that.
    case notHost
    /// Not in a lobby (or already in one, for create / join).
    case notInLobby
    case alreadyInLobby
    /// A value out of range (an empty name, a too long chat line, too much session data).
    case invalid
    /// The service didn't answer.
    case timedOut
    /// The service refused (too many lobbies, Steam not running).
    case unavailable

    public var description: String {
        switch self {
        case .notFound: "No lobby with that code"
        case .full: "The lobby is full"
        case .inProgress: "The match already started"
        case .notHost: "Only the host can do that"
        case .notInLobby: "Not in a lobby"
        case .alreadyInLobby: "Already in a lobby"
        case .invalid: "Invalid value"
        case .timedOut: "The lobby service didn't answer"
        case .unavailable: "The lobby service is unavailable"
        }
    }
}

/// What changed in a lobby, in the order it happened.
public enum LobbyEvent: Equatable, Sendable {
    /// This player is in a lobby (created or joined).
    case entered(LobbyState)
    case memberJoined(LobbyMember)
    case memberLeft(LobbyMember, reason: LobbyLeaveReason)
    case readyChanged(member: UInt64, ready: Bool)
    case memberDataChanged(member: UInt64)
    case settingsChanged(LobbySettings)
    case sessionDataChanged
    case chat(LobbyChatLine)
    /// Host migration (or a handover): `new` hosts now.
    case hostChanged(old: UInt64, new: UInt64)
    /// The host started (or a migrated host restarted) the match.
    case matchStarted(LobbyMatch)
    /// This player is out of the lobby.
    case left(reason: LobbyLeaveReason)
    /// A request failed.
    case failed(LobbyError)
    /// The answer to `requestList()`.
    case list([LobbySummary])
    /// A friend invited this player (Steam's overlay invites): join with `join(code:)`.
    case invited(code: String, from: String)
}

extension LobbyState {
    /// The events that lead from `old` to `self`.
    public func events(since old: LobbyState?) -> [LobbyEvent] {
        guard let old, old.id == id else { return [.entered(self)] }
        var events: [LobbyEvent] = []
        let oldIDs = Set(old.members.map(\.id)), newIDs = Set(members.map(\.id))
        for member in old.members where !newIDs.contains(member.id) {
            let reason = departures.last { $0.member.id == member.id }?.reason ?? .left
            events.append(.memberLeft(member, reason: reason))
        }
        if old.hostID != hostID { events.append(.hostChanged(old: old.hostID, new: hostID)) }
        for member in members where !oldIDs.contains(member.id) { events.append(.memberJoined(member)) }
        for member in members {
            guard let before = old.member(member.id) else { continue }
            if before.isReady != member.isReady { events.append(.readyChanged(member: member.id, ready: member.isReady)) }
            if before.data != member.data || before.name != member.name { events.append(.memberDataChanged(member: member.id)) }
        }
        if old.settings != settings { events.append(.settingsChanged(settings)) }
        if old.sessionData != sessionData { events.append(.sessionDataChanged) }
        let lastLine = old.chat.last?.id ?? 0
        for line in chat where line.id > lastLine { events.append(.chat(line)) }
        if let match, match != old.match { events.append(.matchStarted(match)) }
        return events
    }
}

/// The host migration rule every lobby service follows.
public enum LobbyHostMigration {
    /// The next host when `leaving` goes: the member who joined earliest among the others (lowest
    /// `order`, then lowest id), or nil when nobody is left. Deterministic, so every member (and
    /// every service) agrees without asking.
    public static func nextHost(of members: [LobbyMember], excluding leaving: UInt64) -> LobbyMember? {
        members.filter { $0.id != leaving }.min { ($0.order, $0.id) < ($1.order, $1.id) }
    }
}

/// Join codes: `length` characters from 31 that can't be mistaken for each other (no 0 / O, 1 / I / L).
public enum LobbyJoinCode {
    public static let alphabet = Array("23456789ABCDEFGHJKMNPQRSTUVWXYZ")

    public static func make<R: RandomNumberGenerator>(length: Int = 6, using generator: inout R) -> String {
        String((0..<length).map { _ in alphabet[Int(generator.next() % UInt64(alphabet.count))] })
    }

    /// `code` as services store it: upper case, spaces and dashes removed.
    public static func normalized(_ code: String) -> String {
        String(code.uppercased().filter { $0 != " " && $0 != "-" })
    }
}

// MARK: Backends

/// A lobby service as `Lobby` uses it. Requests are asynchronous: their effects arrive as new
/// states (or a failure) from `update`. `NetLobbyBackend` talks to a `LobbyServer` (the
/// rendezvous server), `SteamLobbyBackend` (EngineSteam) to Steam's matchmaking.
@MainActor
public protocol LobbyBackend: AnyObject {
    /// "net", "steam"…
    var kind: String { get }
    /// This player's member id once in a lobby.
    var localMemberID: UInt64? { get }
    /// The lobby as last received (nil when not in one).
    var state: LobbyState? { get }
    func create(_ settings: LobbySettings, playerName: String)
    func join(code: String, playerName: String)
    func leave()
    func setReady(_ ready: Bool)
    func setMemberData(_ key: String, _ value: String)
    /// Host only.
    func updateSettings(_ settings: LobbySettings)
    /// Host only; nil removes the key.
    func setSessionData(_ key: String, _ value: String?)
    func sendChat(_ text: String)
    /// Host only.
    func startMatch(address: String)
    /// Host only.
    func kick(_ member: UInt64)
    /// Public lobbies that are open: a `.list` event.
    func requestList()
    /// Sends and receives; returns what isn't a state change (failures, lists, invites, leaving).
    /// State changes are read from `state`.
    func update(now: Double) -> [LobbyEvent]
}

/// A lobby as a game uses it: runs a backend, raises events, keeps the latest ones for visual
/// scripts and the lobby screen. Host-only calls made by a member fail at once (`.failed(.notHost)`).
@MainActor
public final class Lobby {
    /// Lines kept in `LobbyState.chat`.
    nonisolated public static let chatHistory = 20
    /// Longest player or lobby name, and chat line.
    nonisolated public static let maxNameLength = 32
    nonisolated public static let maxChatLength = 200
    /// Session data size limit (keys and values, UTF-8 bytes). On the rendezvous server each
    /// value also has to fit one request (about 1 KB): split bigger state over several keys.
    nonisolated public static let maxSessionDataBytes = 8192

    public let backend: any LobbyBackend
    /// The player's name for `create` / `join` without one.
    public var playerName: String
    /// Seconds since this lobby object started (the time given to the backend).
    public private(set) var time: Double = 0
    private var lastState: LobbyState?
    private var local: [LobbyEvent] = []
    /// Recent events with increasing numbers (the last 64), for visual scripts and screens that poll.
    public private(set) var recentEvents: [(sequence: Int, event: LobbyEvent)] = []
    public private(set) var lastSequence = 0
    /// The latest list of public lobbies (`requestList`).
    public private(set) var list: [LobbySummary] = []
    /// The latest failure, until the next successful change.
    public private(set) var lastError: LobbyError?

    public init(backend: any LobbyBackend, playerName: String = "Player") {
        self.backend = backend
        self.playerName = playerName
    }

    public var state: LobbyState? { backend.state }
    public var localMemberID: UInt64? { backend.localMemberID }
    public var isInLobby: Bool { state != nil }
    public var isHost: Bool { state != nil && state?.hostID == localMemberID }
    public var localMember: LobbyMember? { localMemberID.flatMap { state?.member($0) } }
    public var code: String? { state?.code }

    public func create(_ settings: LobbySettings = LobbySettings(), playerName: String? = nil) {
        if let playerName { self.playerName = playerName }
        backend.create(settings.clamped, playerName: String(self.playerName.prefix(Self.maxNameLength)))
    }

    public func join(code: String, playerName: String? = nil) {
        if let playerName { self.playerName = playerName }
        backend.join(code: LobbyJoinCode.normalized(code), playerName: String(self.playerName.prefix(Self.maxNameLength)))
    }

    public func leave() { backend.leave() }
    public func setReady(_ ready: Bool) { backend.setReady(ready) }
    public func toggleReady() { setReady(!(localMember?.isReady ?? false)) }
    public func setMemberData(_ key: String, _ value: String) { backend.setMemberData(key, value) }

    public func updateSettings(_ settings: LobbySettings) {
        guard requireHost() else { return }
        backend.updateSettings(settings.clamped)
    }

    public func setSessionData(_ key: String, _ value: String?) {
        guard requireHost() else { return }
        backend.setSessionData(key, value)
    }

    public func sendChat(_ text: String) {
        let line = text.lobbyTrimmed
        guard !line.isEmpty else { return }
        guard line.utf8.count <= Self.maxChatLength else { return fail(.invalid) }
        backend.sendChat(line)
    }

    /// Starts the match: every member gets `.matchStarted` with `address`. Host only.
    public func startMatch(address: String) {
        guard requireHost() else { return }
        backend.startMatch(address: address)
    }

    public func kick(_ member: UInt64) {
        guard requireHost() else { return }
        backend.kick(member)
    }

    public func requestList() { backend.requestList() }

    private func requireHost() -> Bool {
        if isHost { return true }
        fail(isInLobby ? .notHost : .notInLobby)
        return false
    }

    private func fail(_ error: LobbyError) { local.append(.failed(error)) }

    /// Runs the backend and returns the events since the last call.
    @discardableResult
    public func update(dt: Double) -> [LobbyEvent] {
        time += max(dt, 0)
        var events = local
        local = []
        let other = backend.update(now: time)
        let current = backend.state
        if current != lastState, let current { events += current.events(since: lastState) }
        for event in other {
            // A leave reported by the backend replaces the state diff's view of it.
            if case .list(let lobbies) = event { list = lobbies }
            events.append(event)
        }
        lastState = current
        for event in events {
            if case .failed(let error) = event { lastError = error } else if case .entered = event { lastError = nil }
            lastSequence += 1
            recentEvents.append((lastSequence, event))
        }
        if recentEvents.count > 64 { recentEvents.removeFirst(recentEvents.count - 64) }
        return events
    }

    /// Events after `sequence` (from `recentEvents`).
    public func events(after sequence: Int) -> [(sequence: Int, event: LobbyEvent)] {
        recentEvents.filter { $0.sequence > sequence }
    }
}

// MARK: World attachment

@MainActor
enum LobbyAttachment {
    struct Entry {
        weak var world: World?
        let lobby: Lobby
    }
    static var entries: [ObjectIdentifier: Entry] = [:]

    static func get(_ world: World) -> Lobby? {
        guard let entry = entries[ObjectIdentifier(world)], entry.world === world else { return nil }
        return entry.lobby
    }

    static func set(_ lobby: Lobby?, for world: World) {
        entries = entries.filter { $0.value.world != nil }
        entries[ObjectIdentifier(world)] = lobby.map { Entry(world: world, lobby: $0) }
    }
}

extension World {
    /// The game's lobby, for visual scripts and the lobby screen (`LobbyScreen`). The game sets it.
    @MainActor
    public var lobby: Lobby? {
        get { LobbyAttachment.get(self) }
        set { LobbyAttachment.set(newValue, for: self) }
    }
}
