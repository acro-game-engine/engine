#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineNet

// Steam lobbies (Roadmap 8B): a `LobbyBackend` over Steam's matchmaking (ISteamMatchmaking), so a
// game on Steam gets the same `Lobby` as one on its own rendezvous server: create, join by code
// (or through a friend's overlay invite), ready states, member data, the host's settings, chat,
// starting the match and host migration. Steam keeps the lobby; the engine keeps its own fields
// in the lobby's data (keys starting with "acro."):
//
//   acro.code      the join code (lobbies are found by it with a lobby list filter)
//   acro.listed    "1" when the lobby is public (`LobbySettings.isPublic`): the lobby browser's filter
//   acro.settings  `LobbySettings` (JSON)        acro.hostName  the host's name, for lists
//   acro.phase     "open" / "inGame"             acro.match     `LobbyMatch` (JSON), acro.epoch
//   acro.session   the session data (JSON)       acro.kick.<id> a member the host removed
//   member data acro.member: {name, ready, order, data} (JSON)
//
// Steam lobbies are created public (so a code can find them) but only lobbies with acro.listed
// show up in `requestList`. Steam picks a new owner when the owner leaves; that owner then hands
// the lobby to the engine's choice (`LobbyHostMigration.nextHost`) when it is someone else, so
// the rule is the same as on the rendezvous server. Chat lines are Steam's lobby chat messages:
// members see the lines sent since they joined. Steam has no kick: the host marks the member in
// the lobby data and its game leaves.
//
// `SteamMatchmaking` is the API the backend calls: `SteamworksBackend` implements it over the
// flat API, `FakeSteamMatchmaking` in memory (tests, and `ACRO_FAKE_STEAM=1`).

/// ELobbyType.
public enum SteamLobbyType: Int32, Sendable {
    case privateLobby = 0, friendsOnly = 1, publicLobby = 2, invisible = 3
}

/// Matchmaking callbacks, as `SteamMatchmaking.takeLobbyEvents` returns them.
public enum SteamLobbyEvent: Equatable, Sendable {
    /// LobbyCreated_t: the new lobby (nil: creating failed).
    case created(lobby: UInt64?)
    /// LobbyEnter_t: `response` is EChatRoomEnterResponse (1 success, 2 doesn't exist, 3 not allowed, 4 full).
    case entered(lobby: UInt64, response: UInt32)
    /// LobbyDataUpdate_t: the lobby's data (member == lobby) or a member's changed.
    case dataUpdated(lobby: UInt64, member: UInt64)
    /// LobbyChatUpdate_t: `user` entered (1), left (2), disconnected (4), was kicked (8) or banned (16).
    case membership(lobby: UInt64, user: UInt64, change: UInt32)
    /// LobbyChatMsg_t with its text.
    case chat(lobby: UInt64, user: UInt64, text: String)
    /// LobbyMatchList_t: the lobbies found.
    case list([UInt64])
    /// GameLobbyJoinRequested_t: the player accepted a friend's invite in the overlay.
    case joinRequested(lobby: UInt64, friend: UInt64)
}

/// The ISteamMatchmaking calls the lobby backend makes (and ISteamFriends' persona names).
@MainActor
public protocol SteamMatchmaking: AnyObject {
    var localSteamID: UInt64 { get }
    func createLobby(type: SteamLobbyType, maxMembers: Int32) -> Bool
    func joinLobby(_ lobby: UInt64) -> Bool
    func leaveLobby(_ lobby: UInt64)
    func lobbyMembers(_ lobby: UInt64) -> [UInt64]
    func lobbyOwner(_ lobby: UInt64) -> UInt64
    func setLobbyOwner(_ lobby: UInt64, _ member: UInt64) -> Bool
    /// Every key and value of the lobby's data.
    func lobbyData(_ lobby: UInt64) -> [String: String]
    /// "" deletes the key.
    func setLobbyData(_ lobby: UInt64, _ key: String, _ value: String) -> Bool
    func memberData(_ lobby: UInt64, _ member: UInt64, _ key: String) -> String
    func setMemberData(_ lobby: UInt64, _ key: String, _ value: String)
    func sendLobbyChat(_ lobby: UInt64, _ text: String) -> Bool
    func setLobbyJoinable(_ lobby: UInt64, _ joinable: Bool) -> Bool
    func setLobbyMemberLimit(_ lobby: UInt64, _ limit: Int32) -> Bool
    /// Asks for public lobbies whose data matches every filter (key = value): a `.list` event.
    func requestLobbyList(filters: [String: String]) -> Bool
    func inviteToLobby(_ lobby: UInt64, _ friend: UInt64) -> Bool
    func personaName(_ user: UInt64) -> String
    /// The callbacks since the last call (`SteamworksBackend` collects them in `runFrame`).
    func takeLobbyEvents() -> [SteamLobbyEvent]
}

/// A `LobbyBackend` over Steam's matchmaking (see the notes at the top of SteamLobbies.swift).
@MainActor
public final class SteamLobbyBackend: LobbyBackend {
    public let kind = "steam"
    public let steam: any SteamMatchmaking
    public private(set) var state: LobbyState?
    public var localMemberID: UInt64? { lobby == nil ? nil : steam.localSteamID }
    /// The Steam lobby this player is in.
    public private(set) var lobby: UInt64?

    private enum Pending {
        case create(LobbySettings, String)
        case join(String, String)
        case list
        case enter(String)
    }
    private var pending: [Pending] = []
    private var events: [LobbyEvent] = []
    private var chat: [LobbyChatLine] = []
    private var departures: [LobbyDeparture] = []
    private var lastMembers: [LobbyMember] = []
    private var revision: UInt32 = 0
    private var playerName = ""
    private var codeGenerator = SystemRandomNumberGenerator()
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()

    public init(steam: any SteamMatchmaking) {
        self.steam = steam
        encoder.outputFormatting = .sortedKeys
    }

    struct MemberRecord: Codable, Equatable {
        var name: String
        var ready: Bool
        var order: UInt32
        var data: [String: String]
    }

    // MARK: Requests

    public func create(_ settings: LobbySettings, playerName: String) {
        guard lobby == nil else { return events.append(.failed(.alreadyInLobby)) }
        self.playerName = playerName
        guard steam.createLobby(type: .publicLobby, maxMembers: Int32(settings.maxMembers)) else { return events.append(.failed(.unavailable)) }
        pending.append(.create(settings, playerName))
    }

    public func join(code: String, playerName: String) {
        guard lobby == nil else { return events.append(.failed(.alreadyInLobby)) }
        self.playerName = playerName
        // An overlay invite's code is the lobby id itself.
        if code.hasPrefix("STEAM"), let id = UInt64(code.dropFirst(5)) {
            guard steam.joinLobby(id) else { return events.append(.failed(.unavailable)) }
            pending.append(.enter(code))
            return
        }
        guard steam.requestLobbyList(filters: ["acro.code": code]) else { return events.append(.failed(.unavailable)) }
        pending.append(.join(code, playerName))
    }

    public func leave() {
        guard let lobby else { return }
        steam.leaveLobby(lobby)
        out(.left)
    }

    public func setReady(_ ready: Bool) { updateMember { $0.ready = ready } }
    public func setMemberData(_ key: String, _ value: String) { updateMember { $0.data[key] = value } }

    public func updateSettings(_ settings: LobbySettings) {
        guard let lobby, isOwner else { return events.append(.failed(lobby == nil ? .notInLobby : .notHost)) }
        guard settings.maxMembers >= steam.lobbyMembers(lobby).count else { return events.append(.failed(.invalid)) }
        writeSettings(settings, lobby: lobby)
    }

    public func setSessionData(_ key: String, _ value: String?) {
        guard let lobby, isOwner else { return events.append(.failed(lobby == nil ? .notInLobby : .notHost)) }
        var data = decode([String: String].self, steam.lobbyData(lobby)["acro.session"]) ?? [:]
        data[key] = value
        guard data.reduce(0, { $0 + $1.key.utf8.count + $1.value.utf8.count }) <= Lobby.maxSessionDataBytes else {
            return events.append(.failed(.invalid))
        }
        _ = steam.setLobbyData(lobby, "acro.session", encode(data))
    }

    public func sendChat(_ text: String) {
        guard let lobby else { return events.append(.failed(.notInLobby)) }
        if !steam.sendLobbyChat(lobby, text) { events.append(.failed(.unavailable)) }
    }

    public func startMatch(address: String) {
        guard let lobby, isOwner else { return events.append(.failed(lobby == nil ? .notInLobby : .notHost)) }
        let data = steam.lobbyData(lobby)
        let epoch = (UInt32(data["acro.epoch"] ?? "") ?? 0) + 1
        _ = steam.setLobbyData(lobby, "acro.epoch", String(epoch))
        _ = steam.setLobbyData(lobby, "acro.match", encode(LobbyMatch(address: address, hostID: steam.localSteamID, epoch: epoch)))
        _ = steam.setLobbyData(lobby, "acro.phase", LobbyPhase.inGame.rawValue)
        let settings = decode(LobbySettings.self, data["acro.settings"]) ?? LobbySettings()
        _ = steam.setLobbyJoinable(lobby, settings.joinInProgress)
    }

    public func kick(_ member: UInt64) {
        guard let lobby, isOwner else { return events.append(.failed(lobby == nil ? .notInLobby : .notHost)) }
        guard member != steam.localSteamID, steam.lobbyMembers(lobby).contains(member) else { return events.append(.failed(.invalid)) }
        _ = steam.setLobbyData(lobby, "acro.kick.\(member)", "1")
    }

    public func requestList() {
        guard steam.requestLobbyList(filters: ["acro.listed": "1"]) else { return events.append(.failed(.unavailable)) }
        pending.append(.list)
    }

    /// Opens nothing: sends a Steam invite to `friend` (they get it in the overlay and chat).
    public func invite(_ friend: UInt64) -> Bool {
        guard let lobby else { return false }
        return steam.inviteToLobby(lobby, friend)
    }

    private var isOwner: Bool { lobby.map { steam.lobbyOwner($0) == steam.localSteamID } ?? false }

    private func updateMember(_ change: (inout MemberRecord) -> Void) {
        guard let lobby else { return events.append(.failed(.notInLobby)) }
        var record = decode(MemberRecord.self, steam.memberData(lobby, steam.localSteamID, "acro.member"))
            ?? MemberRecord(name: playerName, ready: false, order: 0, data: [:])
        change(&record)
        steam.setMemberData(lobby, "acro.member", encode(record))
    }

    private func writeSettings(_ settings: LobbySettings, lobby: UInt64) {
        _ = steam.setLobbyData(lobby, "acro.settings", encode(settings))
        _ = steam.setLobbyData(lobby, "acro.listed", settings.isPublic ? "1" : "")
        _ = steam.setLobbyMemberLimit(lobby, Int32(settings.maxMembers))
        let inGame = steam.lobbyData(lobby)["acro.phase"] == LobbyPhase.inGame.rawValue
        _ = steam.setLobbyJoinable(lobby, !inGame || settings.joinInProgress)
    }

    // MARK: Callbacks

    public func update(now: Double) -> [LobbyEvent] {
        for event in steam.takeLobbyEvents() { handle(event) }
        if let lobby { refresh(lobby) }
        defer { events = [] }
        return events
    }

    private func handle(_ event: SteamLobbyEvent) {
        switch event {
        case .created(let id):
            guard let index = pending.firstIndex(where: { if case .create = $0 { true } else { false } }),
                  case .create(let settings, let name) = pending.remove(at: index) else { return }
            guard let id else { return events.append(.failed(.unavailable)) }
            let code = LobbyJoinCode.make(using: &codeGenerator)
            _ = steam.setLobbyData(id, "acro.code", code)
            _ = steam.setLobbyData(id, "acro.phase", LobbyPhase.open.rawValue)
            _ = steam.setLobbyData(id, "acro.hostName", name)
            writeSettings(settings, lobby: id)
            enter(id, order: 0)
        case .list(let lobbies):
            guard let index = pending.firstIndex(where: { if case .create = $0 { false } else if case .enter = $0 { false } else { true } })
            else { return }
            switch pending.remove(at: index) {
            case .join(let code, _):
                guard let id = lobbies.first else { return events.append(.failed(.notFound)) }
                guard steam.joinLobby(id) else { return events.append(.failed(.unavailable)) }
                pending.append(.enter(code))
            case .list:
                events.append(.list(lobbies.map(summary)))
            default:
                break
            }
        case .entered(let id, let response):
            guard let index = pending.firstIndex(where: { if case .enter = $0 { true } else { false } }) else { return }
            pending.remove(at: index)
            guard response == 1 else { return events.append(.failed(response == 4 ? .full : response == 2 ? .notFound : .unavailable)) }
            let data = steam.lobbyData(id)
            let settings = decode(LobbySettings.self, data["acro.settings"]) ?? LobbySettings()
            if data["acro.phase"] == LobbyPhase.inGame.rawValue, !settings.joinInProgress {
                steam.leaveLobby(id)
                return events.append(.failed(.inProgress))
            }
            let orders = steam.lobbyMembers(id).compactMap { decode(MemberRecord.self, steam.memberData(id, $0, "acro.member"))?.order }
            enter(id, order: (orders.max() ?? 0) + 1)
        case .chat(let id, let user, let text):
            guard id == lobby else { return }
            let name = lastMembers.first { $0.id == user }?.name ?? steam.personaName(user)
            chat.append(LobbyChatLine(id: (chat.last?.id ?? 0) + 1, from: user, name: name, text: text))
            if chat.count > Lobby.chatHistory { chat.removeFirst(chat.count - Lobby.chatHistory) }
        case .membership(let id, let user, let change):
            guard id == lobby, change & 1 == 0, let member = lastMembers.first(where: { $0.id == user }) else { return }
            let kicked = steam.lobbyData(id)["acro.kick.\(user)"] != nil
            let reason: LobbyLeaveReason = kicked || change & (8 | 16) != 0 ? .kicked : change & 4 != 0 ? .disconnected : .left
            departures.append(LobbyDeparture(member: member, reason: reason, revision: revision + 1))
            if departures.count > 8 { departures.removeFirst(departures.count - 8) }
        case .joinRequested(let id, let friend):
            events.append(.invited(code: "STEAM\(id)", from: steam.personaName(friend)))
        case .dataUpdated:
            break
        }
    }

    private func enter(_ id: UInt64, order: UInt32) {
        lobby = id
        chat = []
        departures = []
        lastMembers = []
        steam.setMemberData(id, "acro.member", encode(MemberRecord(name: playerName, ready: false, order: order, data: [:])))
        refresh(id)
    }

    /// Rebuilds the state from Steam's view of the lobby.
    private func refresh(_ id: UInt64) {
        let ids = steam.lobbyMembers(id)
        guard ids.contains(steam.localSteamID) else { return out(.connectionLost) }
        let data = steam.lobbyData(id)
        if data["acro.kick.\(steam.localSteamID)"] != nil {
            steam.leaveLobby(id)
            return out(.kicked)
        }
        var members = ids.map { member -> LobbyMember in
            let record = decode(MemberRecord.self, steam.memberData(id, member, "acro.member"))
            return LobbyMember(id: member, name: record?.name ?? steam.personaName(member), isReady: record?.ready ?? false,
                               order: record?.order ?? UInt32.max, data: record?.data ?? [:])
        }
        members.sort { ($0.order, $0.id) < ($1.order, $1.id) }
        let me = steam.localSteamID
        var owner = steam.lobbyOwner(id)
        // Steam chose a new owner after the host left: its owner hands the lobby to the engine's
        // choice, and every member shows that choice as the host meanwhile.
        if let previous = state?.hostID, previous != owner, !ids.contains(previous),
           let choice = LobbyHostMigration.nextHost(of: members, excluding: previous), choice.id != owner {
            if owner == me { _ = steam.setLobbyOwner(id, choice.id) }
            owner = choice.id
        }
        let previousState = state
        if owner == me, steam.lobbyOwner(id) == me {
            // The host (a migrated one too) keeps the list's host name current and clears a
            // match the previous host started: it waits for this host's restart.
            let name = members.first { $0.id == me }?.name ?? playerName
            if data["acro.hostName"] != name { _ = steam.setLobbyData(id, "acro.hostName", name) }
            if let stale = decode(LobbyMatch.self, data["acro.match"]), stale.hostID != me { _ = steam.setLobbyData(id, "acro.match", "") }
        }
        var match = decode(LobbyMatch.self, data["acro.match"])
        if let current = match, current.hostID != owner { match = nil }
        let next = LobbyState(id: id, code: data["acro.code"] ?? "", hostID: owner, members: members,
                              settings: decode(LobbySettings.self, data["acro.settings"]) ?? LobbySettings(),
                              phase: LobbyPhase(rawValue: data["acro.phase"] ?? "") ?? .open, match: match,
                              matchEpoch: UInt32(data["acro.epoch"] ?? "") ?? 0,
                              sessionData: decode([String: String].self, data["acro.session"]) ?? [:], chat: chat,
                              departures: departures, revision: revision)
        if next != previousState {
            revision += 1
            var changed = next
            changed.revision = revision
            state = changed
        }
        lastMembers = members
    }

    private func summary(_ id: UInt64) -> LobbySummary {
        let data = steam.lobbyData(id)
        let settings = decode(LobbySettings.self, data["acro.settings"]) ?? LobbySettings()
        return LobbySummary(id: id, code: data["acro.code"] ?? "", name: settings.name, mode: settings.mode,
                            hostName: data["acro.hostName"] ?? "", members: steam.lobbyMembers(id).count,
                            maxMembers: settings.maxMembers, phase: LobbyPhase(rawValue: data["acro.phase"] ?? "") ?? .open)
    }

    private func out(_ reason: LobbyLeaveReason) {
        guard lobby != nil else { return }
        lobby = nil
        state = nil
        lastMembers = []
        events.append(.left(reason: reason))
    }

    private func encode<T: Encodable>(_ value: T) -> String {
        (try? encoder.encode(value)).map { String(decoding: $0, as: UTF8.self) } ?? ""
    }

    private func decode<T: Decodable>(_ type: T.Type, _ text: String?) -> T? {
        guard let text, !text.isEmpty else { return nil }
        return try? decoder.decode(type, from: Data(text.utf8))
    }
}

// MARK: Fake

/// Steam's matchmaking servers in memory: lobbies shared by every `Client` made from it, so tests
/// (and a fake-Steam run, `ACRO_FAKE_STEAM=1`) have several players in one process. It behaves
/// like Steam where the backend relies on it: only the owner writes lobby data, member limits
/// and joinable are enforced, a new owner is picked when the owner leaves, and callbacks queue
/// until `takeLobbyEvents`.
@MainActor
public final class FakeSteamMatchmaking {
    /// Who Steam makes owner when the owner leaves (Steam doesn't say; tests try both).
    public enum OwnerChoice: Sendable { case firstRemaining, lastRemaining }

    public final class LobbyRecord {
        public let id: UInt64
        public var owner: UInt64
        /// In the order they entered.
        public var members: [UInt64]
        public var data: [String: String] = [:]
        public var memberData: [UInt64: [String: String]] = [:]
        public var type: SteamLobbyType
        public var maxMembers: Int32
        public var joinable = true

        init(id: UInt64, owner: UInt64, type: SteamLobbyType, maxMembers: Int32) {
            self.id = id
            self.owner = owner
            members = [owner]
            self.type = type
            self.maxMembers = maxMembers
        }
    }

    public private(set) var lobbies: [UInt64: LobbyRecord] = [:]
    public var ownerChoice: OwnerChoice = .firstRemaining
    private var clients: [UInt64: Client] = [:]
    private var nextLobby: UInt64 = 109_775_240_000_000_001  // a lobby-like Steam ID (a placeholder)
    /// Every call, in order: what tests check.
    public private(set) var calls: [String] = []

    public init() {}

    /// A player's view: `steamID` and the name friends see.
    public func client(steamID: UInt64, name: String) -> Client {
        let client = Client(hub: self, steamID: steamID, name: name)
        clients[steamID] = client
        return client
    }

    /// Delivers an overlay invite acceptance to `user`, as if a friend's invite was clicked.
    public func acceptInvite(user: UInt64, lobby: UInt64, from friend: UInt64) {
        clients[user]?.queue.append(.joinRequested(lobby: lobby, friend: friend))
    }

    fileprivate func post(_ lobby: LobbyRecord, _ event: SteamLobbyEvent) {
        for member in lobby.members { clients[member]?.queue.append(event) }
    }

    fileprivate func remove(_ user: UInt64, from id: UInt64, change: UInt32) {
        guard let lobby = lobbies[id], lobby.members.contains(user) else { return }
        post(lobby, .membership(lobby: id, user: user, change: change))
        lobby.members.removeAll { $0 == user }
        lobby.memberData[user] = nil
        if lobby.members.isEmpty {
            lobbies[id] = nil
        } else if lobby.owner == user {
            lobby.owner = ownerChoice == .firstRemaining ? lobby.members.first! : lobby.members.last!
            post(lobby, .dataUpdated(lobby: id, member: id))
        }
    }

    /// A player crashed: Steam drops it from its lobbies (disconnected).
    public func disconnect(_ user: UInt64) {
        for id in lobbies.keys.sorted() { remove(user, from: id, change: 4) }
    }

    @MainActor
    public final class Client: SteamMatchmaking {
        let hub: FakeSteamMatchmaking
        public let localSteamID: UInt64
        public var name: String
        fileprivate var queue: [SteamLobbyEvent] = []

        init(hub: FakeSteamMatchmaking, steamID: UInt64, name: String) {
            self.hub = hub
            localSteamID = steamID
            self.name = name
        }

        public func createLobby(type: SteamLobbyType, maxMembers: Int32) -> Bool {
            hub.calls.append("createLobby \(type) \(maxMembers)")
            let id = hub.nextLobby
            hub.nextLobby += 1
            hub.lobbies[id] = LobbyRecord(id: id, owner: localSteamID, type: type, maxMembers: maxMembers)
            queue.append(.created(lobby: id))
            queue.append(.entered(lobby: id, response: 1))
            return true
        }

        public func joinLobby(_ id: UInt64) -> Bool {
            hub.calls.append("joinLobby \(id)")
            guard let lobby = hub.lobbies[id] else {
                queue.append(.entered(lobby: id, response: 2))
                return true
            }
            guard lobby.joinable else { queue.append(.entered(lobby: id, response: 3)); return true }
            guard lobby.members.count < Int(lobby.maxMembers) else { queue.append(.entered(lobby: id, response: 4)); return true }
            if !lobby.members.contains(localSteamID) {
                lobby.members.append(localSteamID)
                hub.post(lobby, .membership(lobby: id, user: localSteamID, change: 1))
            }
            queue.append(.entered(lobby: id, response: 1))
            return true
        }

        public func leaveLobby(_ id: UInt64) {
            hub.calls.append("leaveLobby \(id)")
            hub.remove(localSteamID, from: id, change: 2)
        }

        public func lobbyMembers(_ id: UInt64) -> [UInt64] { hub.lobbies[id]?.members ?? [] }
        public func lobbyOwner(_ id: UInt64) -> UInt64 { hub.lobbies[id]?.owner ?? 0 }

        public func setLobbyOwner(_ id: UInt64, _ member: UInt64) -> Bool {
            hub.calls.append("setLobbyOwner \(id) \(member)")
            guard let lobby = hub.lobbies[id], lobby.owner == localSteamID, lobby.members.contains(member) else { return false }
            lobby.owner = member
            hub.post(lobby, .dataUpdated(lobby: id, member: id))
            return true
        }

        public func lobbyData(_ id: UInt64) -> [String: String] { hub.lobbies[id]?.data ?? [:] }

        public func setLobbyData(_ id: UInt64, _ key: String, _ value: String) -> Bool {
            guard let lobby = hub.lobbies[id], lobby.owner == localSteamID else { return false }
            if value.isEmpty { lobby.data[key] = nil } else { lobby.data[key] = value }
            hub.post(lobby, .dataUpdated(lobby: id, member: id))
            return true
        }

        public func memberData(_ id: UInt64, _ member: UInt64, _ key: String) -> String { hub.lobbies[id]?.memberData[member]?[key] ?? "" }

        public func setMemberData(_ id: UInt64, _ key: String, _ value: String) {
            guard let lobby = hub.lobbies[id], lobby.members.contains(localSteamID) else { return }
            lobby.memberData[localSteamID, default: [:]][key] = value
            hub.post(lobby, .dataUpdated(lobby: id, member: localSteamID))
        }

        public func sendLobbyChat(_ id: UInt64, _ text: String) -> Bool {
            guard let lobby = hub.lobbies[id], lobby.members.contains(localSteamID) else { return false }
            hub.post(lobby, .chat(lobby: id, user: localSteamID, text: text))
            return true
        }

        public func setLobbyJoinable(_ id: UInt64, _ joinable: Bool) -> Bool {
            guard let lobby = hub.lobbies[id], lobby.owner == localSteamID else { return false }
            lobby.joinable = joinable
            return true
        }

        public func setLobbyMemberLimit(_ id: UInt64, _ limit: Int32) -> Bool {
            guard let lobby = hub.lobbies[id], lobby.owner == localSteamID else { return false }
            lobby.maxMembers = limit
            return true
        }

        public func requestLobbyList(filters: [String: String]) -> Bool {
            hub.calls.append("requestLobbyList \(filters.sorted { $0.key < $1.key }.map { "\($0.key)=\($0.value)" }.joined(separator: ","))")
            let found = hub.lobbies.values.filter { lobby in
                lobby.type == .publicLobby && lobby.joinable && filters.allSatisfy { lobby.data[$0.key] == $0.value }
            }.map(\.id).sorted()
            queue.append(.list(found))
            return true
        }

        public func inviteToLobby(_ id: UInt64, _ friend: UInt64) -> Bool {
            hub.calls.append("inviteToLobby \(id) \(friend)")
            return hub.lobbies[id]?.members.contains(localSteamID) ?? false
        }

        public func personaName(_ user: UInt64) -> String { hub.clients[user]?.name ?? "" }

        public func takeLobbyEvents() -> [SteamLobbyEvent] {
            defer { queue = [] }
            return queue
        }
    }
}
