#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene
import EngineNet

// Visual script nodes for lobbies (Roadmap 8B, `world.lobby`): create, join by code, leave, ready
// up, chat, the host's settings and session data, start the match, read the lobby, and events for
// what changes. Without a lobby in the world (the game didn't set `world.lobby`) the actions do
// nothing and the reads say "not in a lobby", so graphs run the same in tests and tools.

@MainActor
package enum VisualScriptLobbyNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.lobby") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let key = VisualScriptPin("key", .string, required: true)
        return [
            S.action("lobby.create", "Create Lobby", "Lobby",
                     "Creates a lobby with this player as its host (`name`, `maxMembers` (0: 8), `public`: listed for others, `mode`). "
                     + "On Lobby Entered runs once it exists; its join code is in Lobby State.",
                     [VisualScriptPin("name", .string), VisualScriptPin("maxMembers", .int, doc: "0: 8"),
                      VisualScriptPin("public", .bool), VisualScriptPin("mode", .string)]) { c in
                var settings = LobbySettings()
                let name = try c.string("name"), maxMembers = try c.int("maxMembers")
                if !name.isEmpty { settings.name = name }
                if maxMembers > 0 { settings.maxMembers = maxMembers }
                settings.isPublic = try c.bool("public")
                settings.mode = try c.string("mode")
                c.world.lobby?.create(settings)
                return .next
            },
            S.action("lobby.join", "Join Lobby", "Lobby",
                     "Joins the lobby with join code `code` (case, spaces and dashes don't matter). On Lobby Entered or On Lobby Failed follows.",
                     [VisualScriptPin("code", .string, required: true)]) { c in
                c.world.lobby?.join(code: try c.string("code"))
                return .next
            },
            S.action("lobby.leave", "Leave Lobby", "Lobby", "Leaves the lobby (the host's leaving hands the lobby to the next member).") { c in
                c.world.lobby?.leave()
                return .next
            },
            S.action("lobby.setReady", "Set Ready", "Lobby", "Marks this player ready (or not).", [VisualScriptPin("ready", .bool)]) { c in
                c.world.lobby?.setReady(try c.bool("ready"))
                return .next
            },
            S.action("lobby.chat", "Send Lobby Chat", "Lobby", "Sends a chat line to the lobby (up to 200 bytes).",
                     [VisualScriptPin("text", .string, required: true)]) { c in
                c.world.lobby?.sendChat(try c.string("text"))
                return .next
            },
            S.action("lobby.setMemberData", "Set Member Data", "Lobby", "Sets one of this player's own values (a character pick, a team).",
                     [key, VisualScriptPin("value", .string)]) { c in
                c.world.lobby?.setMemberData(try c.string("key"), try c.string("value"))
                return .next
            },
            S.action("lobby.setSetting", "Set Lobby Setting", "Lobby", "Host only: sets one of the game's lobby settings (`settings.data`).",
                     [key, VisualScriptPin("value", .string)]) { c in
                guard let lobby = c.world.lobby, var settings = lobby.state?.settings else { return .next }
                settings.data[try c.string("key")] = try c.string("value")
                lobby.updateSettings(settings)
                return .next
            },
            S.action("lobby.setSessionData", "Set Session Data", "Lobby",
                     "Host only: stores a value of the match's state in the lobby, handed to the next host if this one leaves (empty removes it).",
                     [key, VisualScriptPin("value", .string)]) { c in
                let value = try c.string("value")
                c.world.lobby?.setSessionData(try c.string("key"), value.isEmpty ? nil : value)
                return .next
            },
            S.action("lobby.start", "Start Match", "Lobby",
                     "Host only: starts the match; every member gets On Match Started with `address` (where to connect).",
                     [VisualScriptPin("address", .string, required: true)]) { c in
                c.world.lobby?.startMatch(address: try c.string("address"))
                return .next
            },
            S.pure("lobby.state", "Lobby State", "Lobby",
                   "The lobby as this player sees it: in one, hosting, the join code, members, how many are ready, all ready, phase "
                   + "(\"open\", \"inGame\", \"\" outside one) and the match address.",
                   [], [VisualScriptPin("inLobby", .bool), VisualScriptPin("isHost", .bool), VisualScriptPin("code", .string),
                        VisualScriptPin("members", .int), VisualScriptPin("ready", .int), VisualScriptPin("allReady", .bool),
                        VisualScriptPin("phase", .string), VisualScriptPin("matchAddress", .string)]) { c in
                let lobby = c.world.lobby, state = lobby?.state
                c.set("inLobby", .bool(state != nil))
                c.set("isHost", .bool(lobby?.isHost ?? false))
                c.set("code", .string(state?.code ?? ""))
                c.set("members", .int(state?.members.count ?? 0))
                c.set("ready", .int(state?.members.filter(\.isReady).count ?? 0))
                c.set("allReady", .bool(state?.allReady ?? false))
                c.set("phase", .string(state?.phase.rawValue ?? ""))
                c.set("matchAddress", .string(state?.match?.address ?? ""))
            },
            S.pure("lobby.value", "Lobby Value", "Lobby",
                   "A value of the lobby: `from` \"session\" (session data), \"setting\" (the game's settings) or \"member\" (this player's data).",
                   [key, VisualScriptPin("from", .string, doc: "session (the default), setting or member")],
                   [VisualScriptPin("value", .string), VisualScriptPin("found", .bool)]) { c in
                let name = try c.string("key"), state = c.world.lobby?.state
                let value: String? = switch try c.string("from") {
                case "setting": state?.settings.data[name]
                case "member": c.world.lobby?.localMember?.data[name]
                default: state?.sessionData[name]
                }
                c.set("value", .string(value ?? ""))
                c.set("found", .bool(value != nil))
            },
            event("event.lobbyEntered", "On Lobby Entered", "This player created or joined a lobby. `code` is its join code.", "lobbyEntered",
                  [VisualScriptPin("code", .string), VisualScriptPin("isHost", .bool)]),
            event("event.lobbyMemberJoined", "On Lobby Member Joined", "Someone joined the lobby.", "lobbyMemberJoined",
                  [VisualScriptPin("name", .string)]),
            event("event.lobbyMemberLeft", "On Lobby Member Left", "Someone left (`reason`: left, disconnected, kicked).", "lobbyMemberLeft",
                  [VisualScriptPin("name", .string), VisualScriptPin("reason", .string)]),
            event("event.lobbyReady", "On Lobby Ready Changed", "A member became ready or not. `allReady`: every member is.", "lobbyReady",
                  [VisualScriptPin("name", .string), VisualScriptPin("ready", .bool), VisualScriptPin("allReady", .bool)]),
            event("event.lobbyChat", "On Lobby Chat", "A chat line arrived.", "lobbyChat",
                  [VisualScriptPin("name", .string), VisualScriptPin("text", .string)]),
            event("event.lobbyHostChanged", "On Lobby Host Changed",
                  "The host left and another member hosts now (`isHost`: this player). A new host restarts the match from the session data.",
                  "lobbyHostChanged", [VisualScriptPin("host", .string), VisualScriptPin("isHost", .bool)]),
            event("event.lobbyMatchStarted", "On Match Started", "The host started (or a new host restarted) the match: connect to `address`.",
                  "lobbyMatchStarted", [VisualScriptPin("address", .string), VisualScriptPin("epoch", .int)]),
            event("event.lobbyLeft", "On Lobby Left", "This player is out of the lobby (`reason`: left, kicked, disconnected, connectionLost).",
                  "lobbyLeft", [VisualScriptPin("reason", .string)]),
            event("event.lobbyFailed", "On Lobby Failed", "A lobby request failed (`error`: notFound, full, inProgress, notHost…).",
                  "lobbyFailed", [VisualScriptPin("error", .string), VisualScriptPin("message", .string)]),
        ]
    }

    private static func event(_ id: String, _ title: String, _ doc: String, _ name: String, _ outputs: [VisualScriptPin]) -> VisualScriptNodeDefinition {
        VisualScriptNodeDefinition(id: id, title: title, category: "Events", doc: doc, kind: .event, event: name, outputs: outputs, run: nil)
    }

    final class Watch {
        weak var lobby: Lobby?
        var sequence = 0
    }

    /// A lobby event as a graph event: its name and outputs (nil: graphs don't see it).
    static func graphEvent(_ event: LobbyEvent, in lobby: Lobby) -> (String, [String: VisualScriptValue])? {
        let state = lobby.state
        func name(_ id: UInt64) -> String { state?.member(id)?.name ?? "" }
        switch event {
        case .entered(let entered):
            return ("lobbyEntered", ["code": .string(entered.code), "isHost": .bool(entered.hostID == lobby.localMemberID)])
        case .memberJoined(let member):
            return ("lobbyMemberJoined", ["name": .string(member.name)])
        case .memberLeft(let member, let reason):
            return ("lobbyMemberLeft", ["name": .string(member.name), "reason": .string(reason.rawValue)])
        case .readyChanged(let member, let ready):
            return ("lobbyReady", ["name": .string(name(member)), "ready": .bool(ready), "allReady": .bool(state?.allReady ?? false)])
        case .chat(let line):
            return ("lobbyChat", ["name": .string(line.name), "text": .string(line.text)])
        case .hostChanged(_, let new):
            return ("lobbyHostChanged", ["host": .string(name(new)), "isHost": .bool(new == lobby.localMemberID)])
        case .matchStarted(let match):
            return ("lobbyMatchStarted", ["address": .string(match.address), "epoch": .int(Int(match.epoch))])
        case .left(let reason):
            return ("lobbyLeft", ["reason": .string(reason.rawValue)])
        case .failed(let error):
            return ("lobbyFailed", ["error": .string(error.rawValue), "message": .string(error.description)])
        case .memberDataChanged, .settingsChanged, .sessionDataChanged, .list, .invited:
            return nil
        }
    }

    package static func addEventSource(to runtime: VisualScriptRuntime) {
        let watch = Watch()
        watch.lobby = runtime.world.lobby
        watch.sequence = watch.lobby?.lastSequence ?? 0
        runtime.addEventSource("engine.lobby") { runtime in
            guard let lobby = runtime.world.lobby else { return }
            if watch.lobby !== lobby {
                watch.lobby = lobby
                watch.sequence = lobby.lastSequence
                return
            }
            let events = lobby.events(after: watch.sequence)
            watch.sequence = lobby.lastSequence
            guard !runtime.instances.isEmpty else { return }
            for (_, event) in events {
                guard let (name, outputs) = graphEvent(event, in: lobby) else { continue }
                for instance in runtime.instances.values.sorted(by: { $0.entity.index < $1.entity.index }) where instance.program.handles(name) {
                    runtime.raise(name, on: instance, outputs: outputs) { _ in true }
                }
            }
        }
    }
}
