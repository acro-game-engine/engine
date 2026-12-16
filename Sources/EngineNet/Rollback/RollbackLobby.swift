// Starting a rollback match from an 8B lobby (Roadmap 10C): once the host starts the match, every
// member builds the same player list (members in join order, itself `.local`, the others reached
// through `PunchTransport` by the tokens in their member data) and the same settings (the match id
// and seed come from the lobby and the match epoch), then makes its `RollbackSession` on the punch
// transport.
//
// ```swift
// lobby.setMemberData(PunchTransport.lobbyKey, PunchToken.text(punch.token))   // every member, once
// case .matchStarted: if let state = lobby.state, let me = lobby.localMemberID,
//     let players = RollbackLobby.players(in: state, localMemberID: me, punch: punch) {
//     session = RollbackSession<PadInput>(world: world, players: players, transport: punch,
//                                         settings: RollbackLobby.settings(for: state))
// }
// ```
import EngineScene

/// Maps a started lobby to a rollback match.
public enum RollbackLobby {
    /// The players in join order: `.local` for `localMemberID`, `.remote` for the others through
    /// `connect` (given each member's punch-through token). nil when a member has no token, the
    /// local member isn't in the lobby, or there are more than 4 players.
    @MainActor
    public static func players(in state: LobbyState, localMemberID: UInt64, connect: (UInt64) -> PeerID?) -> [RollbackPlayer]? {
        let members = state.members.sorted { $0.order < $1.order }
        guard members.count <= 4, members.contains(where: { $0.id == localMemberID }) else { return nil }
        var players: [RollbackPlayer] = []
        for member in members {
            if member.id == localMemberID {
                players.append(.local)
                continue
            }
            guard let text = member.data[PunchToken.lobbyKey], let token = PunchToken.parse(text), let peer = connect(token) else { return nil }
            players.append(.remote(peer))
        }
        return players
    }

    #if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)
    /// `players(in:localMemberID:connect:)` through `punch` (`PunchTransport.connect(to:)`).
    @MainActor
    public static func players(in state: LobbyState, localMemberID: UInt64, punch: PunchTransport) -> [RollbackPlayer]? {
        players(in: state, localMemberID: localMemberID) { punch.connect(to: $0) }
    }
    #endif

    /// The local player's index in `players(in:…)` (its place in join order).
    public static func playerIndex(in state: LobbyState, memberID: UInt64) -> Int? {
        state.members.sorted { $0.order < $1.order }.firstIndex { $0.id == memberID }
    }

    /// `base` with the match id and seed every member derives alike from the lobby id and the
    /// match epoch (a restarted match is a new match).
    public static func settings(for state: LobbyState, base: RollbackSettings = RollbackSettings()) -> RollbackSettings {
        var settings = base
        let epoch = UInt64(state.match?.epoch ?? state.matchEpoch)
        var mix = DeterministicRandom(seed: state.id ^ (epoch << 48))
        settings.matchID = UInt32(truncatingIfNeeded: mix.next())
        settings.seed = mix.next()
        return settings
    }
}
