#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineNet

// The lobby screen at runtime (Roadmap 8B): the "lobby" preset (UIBuildLobby.swift) or a
// project's own `.ui` made from it, driven by a `Lobby`. It joins by the typed code, creates a
// lobby with `createSettings`, toggles ready, sends chat, kicks the picked member and starts the
// match with the address `matchAddress` gives (the host's server, or its punch token).
//
// ```swift
// let screen = world.gameUI!.showLobby(lobby)
// screen.matchAddress = { PunchToken.matchAddress(punch.token) }
// screen.onMatchStarted = { match in connect(to: match.address) }
// // each frame, after lobby.update(dt:):
// screen.update()
// ```

/// Runs the lobby screen for a `Lobby` (see the notes at the top of LobbyScreen.swift).
@MainActor
public final class LobbyScreen {
    public let lobby: Lobby
    public private(set) var view: UIBuildView?
    private weak var layer: GameUILayer?
    private var listener: GameUIListener?
    /// The settings "Create Lobby" uses.
    public var createSettings = LobbySettings()
    /// The address "Start Match" publishes; nil leaves the button doing nothing but a status line.
    public var matchAddress: (() -> String?)?
    /// Called once per match start (and restart after host migration), for every member.
    public var onMatchStarted: ((LobbyMatch) -> Void)?
    /// "Back" (outside a lobby) was pressed; the screen closes itself unless this is set.
    public var onBack: (() -> Void)?
    /// The member row picked (the host can kick it).
    public private(set) var selectedMember: UInt64?
    private var lastSequence = 0
    private var startedEpoch: UInt32 = 0

    init(layer: GameUILayer, lobby: Lobby, layout: String, order: Int) {
        self.layer = layer
        self.lobby = lobby
        lastSequence = lobby.lastSequence
        view = layer.showMenuLayout(layout, preset: UIBuild.lobby, order: order)
        listener = layer.onEvent { [weak self] event, _ in self?.handle(event) }
        update()
    }

    /// Hides the screen (the lobby itself stays: leave it with `lobby.leave()`).
    public func close() {
        if let listener { layer?.removeListener(listener) }
        listener = nil
        if let view { layer?.hide(view) }
        view = nil
    }

    public var isOpen: Bool { view != nil }

    /// Reads the lobby's new events and writes the screen's values. Call after `lobby.update(dt:)`.
    public func update() {
        for (sequence, event) in lobby.events(after: lastSequence) {
            lastSequence = sequence
            if case .matchStarted(let match) = event, match.epoch > startedEpoch {
                startedEpoch = match.epoch
                onMatchStarted?(match)
            }
        }
        layer?.set(Self.values(for: lobby, selected: selectedMember))
    }

    /// The screen's values for `lobby`'s current state.
    public static func values(for lobby: Lobby, selected: UInt64? = nil) -> [String: JSONValue] {
        guard let state = lobby.state else {
            return ["lobby.inLobby": .bool(false), "lobby.title": .string("Lobby"), "lobby.code": .string(""), "lobby.members": .array([]),
                    "lobby.isHost": .bool(false), "lobby.canStart": .bool(false), "lobby.canKick": .bool(false), "lobby.ready": .bool(false),
                    "lobby.status": .string(lobby.lastError?.description ?? ""), "lobby.chatText": .string(""), "lobby.memberCount": .string(""),
                    "lobby.mode": .string("")]
        }
        let me = lobby.localMemberID
        let rows: [JSONValue] = state.members.map { member in
            var text = (member.id == state.hostID ? "★ " : "") + member.name
            if member.isReady { text += " · Ready" }
            if member.id == me { text += " (you)" }
            return .object(["category": .string(String(member.id)), "name": .string(text), "selected": .bool(member.id == selected)])
        }
        let chat = state.chat.suffix(10).map { "\($0.name): \($0.text)" }.joined(separator: "\n")
        let status: String
        if let error = lobby.lastError {
            status = error.description
        } else if state.phase == .inGame {
            status = state.match.map { "Match running at \($0.address)" } ?? "The host left: waiting for \(state.host?.name ?? "the new host") to restart the match"
        } else if state.members.count < 2 {
            status = "Share the code \(state.code) to invite players"
        } else if !state.notReady.isEmpty {
            status = "Waiting for \(state.notReady.map(\.name).joined(separator: ", ")) to get ready"
        } else {
            status = lobby.isHost ? "Everyone is ready: start the match" : "Everyone is ready: waiting for the host"
        }
        return ["lobby.inLobby": .bool(true), "lobby.title": .string(state.settings.name), "lobby.code": .string(state.code),
                "lobby.members": .array(rows), "lobby.memberCount": .string("\(state.members.count) / \(state.settings.maxMembers)"),
                "lobby.mode": .string(state.settings.mode), "lobby.chatText": .string(chat), "lobby.status": .string(status),
                "lobby.ready": .bool(lobby.localMember?.isReady ?? false), "lobby.isHost": .bool(lobby.isHost),
                "lobby.canStart": .bool(lobby.isHost && state.allReady && state.match == nil),
                "lobby.canKick": .bool(lobby.isHost && selected != nil && selected != me && state.member(selected ?? 0) != nil)]
    }

    public static func handles(_ event: String) -> Bool { event.hasPrefix("lobby.") }

    private func handle(_ event: UIBuildEvent) {
        guard Self.handles(event.name), let layer else { return }
        switch event.name {
        case "lobby.create":
            lobby.create(createSettings)
        case "lobby.join":
            let code = event.widget == "lobbyCodeField" ? (event.value.map(UIBuild.display) ?? "") : (layer.values["lobby.codeInput"].map(UIBuild.display) ?? "")
            guard !code.isEmpty else { return }
            lobby.join(code: code)
        case "lobby.ready":
            lobby.toggleReady()
        case "lobby.select":
            selectedMember = event.value.flatMap { UInt64($0.text("category")) }
        case "lobby.kick":
            if let selectedMember { lobby.kick(selectedMember) }
            selectedMember = nil
        case "lobby.chat":
            let text = event.value.map(UIBuild.display) ?? ""
            lobby.sendChat(text)
            layer.set("lobby.chatInput", .string(""))
        case "lobby.start":
            guard let address = matchAddress?() else { return }
            lobby.startMatch(address: address)
        case "lobby.leave":
            lobby.leave()
        case "lobby.back":
            if let onBack { onBack() } else { close() }
        default:
            return
        }
        update()
    }
}

extension GameUILayer {
    /// Shows the lobby screen for `lobby` (the "lobby" preset in the project's UI style, or the
    /// project's `layout`) with focus. Call the screen's `update()` each frame.
    @discardableResult
    public func showLobby(_ lobby: Lobby, layout: String = "", order: Int = 850) -> LobbyScreen {
        LobbyScreen(layer: self, lobby: lobby, layout: layout, order: order)
    }
}
