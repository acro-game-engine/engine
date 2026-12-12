#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The lobby preset of the UI / HUD Builder (Roadmap 8B): "lobby", the default screen
// `LobbyScreen` (EngineGameUI, `GameUILayer.showLobby`) shows for a session game's lobby, in the
// menu kit's look (theme colors, so the project's UI style and high contrast restyle it).
// `uiLayout.new {preset: "lobby"}` makes an editable copy that reads the same values:
//
// Values: `lobby.inLobby`, `lobby.title`, `lobby.code`, `lobby.members` (`keybindList` rows
// {category: member id, name: "★ Ana · Ready", selected}), `lobby.memberCount`, `lobby.chatText`
// (the latest lines), `lobby.chatInput`, `lobby.codeInput`, `lobby.status`, `lobby.ready`,
// `lobby.isHost`, `lobby.canStart`, `lobby.canKick`, `lobby.mode`.
// Events: `lobby.create`, `lobby.join` (the code field's Enter too), `lobby.ready` (toggles),
// `lobby.select` (a member row), `lobby.kick`, `lobby.chat` (the chat field's Enter), `lobby.start`,
// `lobby.leave`, `lobby.back`.

extension UIBuild {
    static var lobbySampleValues: [String: JSONValue] {
        let rows: [JSONValue] = [
            .object(["category": .string("1"), "name": .string("★ Ana · Ready"), "selected": .bool(true)]),
            .object(["category": .string("2"), "name": .string("Ben · Ready"), "selected": .bool(false)]),
            .object(["category": .string("3"), "name": .string("Cy"), "selected": .bool(false)]),
        ]
        return ["lobby.inLobby": .bool(true), "lobby.title": .string("Friday Night"), "lobby.code": .string("K7QX2M"),
                "lobby.members": .array(rows), "lobby.memberCount": .string("3 / 4"), "lobby.mode": .string("Capture the flag"),
                "lobby.chatText": .string("Ben: ready when you are\nCy: one sec"), "lobby.chatInput": .string(""),
                "lobby.codeInput": .string(""), "lobby.status": .string("Waiting for Cy to get ready"), "lobby.ready": .bool(true),
                "lobby.isHost": .bool(true), "lobby.canStart": .bool(false), "lobby.canKick": .bool(false)]
    }

    /// A lobby screen: before joining, a code field with Join and Create; in a lobby, its title
    /// and join code, the members (the host starred, ready ones marked), chat, and Ready, Start
    /// (the host, once everyone is ready), Kick (the host, a member picked) and Leave.
    public static var lobby: UIBuild {
        let window = "lobbyWindow"
        let join = "lobbyJoinPanel", room = "lobbyRoom", footer = "lobbyFooter"
        func button(_ id: String, _ parent: String, _ text: String, _ event: String, primary: Bool = false, visibleWhen: String = "") -> UIBuildWidget {
            UIBuildWidget(id: id, type: .button, parent: parent, text: text, primary: primary, event: event, visibleWhen: visibleWhen)
        }
        var build = UIBuild(theme: "game", safeArea: 0, scaleMode: .fit, show: UIBuildTransition(kind: .fade, duration: 0.15),
                            focus: "lobbyCodeField", values: lobbySampleValues, widgets: [
            UIBuildWidget(id: "lobbyDim", type: .panel, anchor: .fill, background: "#000000B3"),
            UIBuildWidget(id: window, type: .panel, anchor: .center, width: 820, height: 560, padding: 20, background: "panel",
                          borderColor: "panelBorder", cornerRadius: 12),
            UIBuildWidget(id: "lobbyTitle", type: .label, parent: window, anchor: .topLeft, text: "{lobby.title}", fontSize: 24),
            UIBuildWidget(id: "lobbyStatus", type: .label, parent: window, anchor: .bottomLeft, offset: Vec2(0, 52), text: "{lobby.status}",
                          fontSize: 14, color: "warning", visibleWhen: "lobby.status"),

            // Not in a lobby: join by code, or create one.
            UIBuildWidget(id: join, type: .vstack, parent: window, anchor: .center, width: 360, spacing: 12, align: .stretch,
                          visibleWhen: "!lobby.inLobby"),
            UIBuildWidget(id: "lobbyJoinHint", type: .label, parent: join, text: "Enter a join code", fontSize: 16, color: "secondaryText",
                          textAlign: .center),
            UIBuildWidget(id: "lobbyCodeField", type: .textField, parent: join, fontSize: 22, event: "lobby.join", bind: "lobby.codeInput",
                          placeholder: "CODE", maxLength: 12),
            button("lobbyJoin", join, "Join", "lobby.join", primary: true),
            button("lobbyCreate", join, "Create Lobby", "lobby.create"),
            button("lobbyBack", join, "Back", "lobby.back"),

            // In a lobby.
            UIBuildWidget(id: room, type: .panel, parent: window, anchor: .fill, offset: Vec2(0, 44), visibleWhen: "lobby.inLobby"),
            UIBuildWidget(id: "lobbyCode", type: .label, parent: room, anchor: .topLeft, text: "Code  {lobby.code}", fontSize: 20,
                          color: "accent"),
            UIBuildWidget(id: "lobbyMode", type: .label, parent: room, anchor: .topRight, text: "{lobby.mode}  ·  {lobby.memberCount}",
                          fontSize: 15, color: "secondaryText"),
            UIBuildWidget(id: "lobbyMembers", type: .keybindList, parent: room, anchor: .topLeft, offset: Vec2(0, 36), width: 360,
                          height: 330, background: "#00000033", cornerRadius: 6, event: "lobby.select", bind: "lobby.members", cellSize: 40),
            UIBuildWidget(id: "lobbyChat", type: .label, parent: room, anchor: .topRight, offset: Vec2(0, 36), width: 400, height: 286,
                          padding: 10, background: "#00000033", cornerRadius: 6, text: "{lobby.chatText}", fontSize: 14, wrap: true),
            UIBuildWidget(id: "lobbyChatField", type: .textField, parent: room, anchor: .topRight, offset: Vec2(0, 330), width: 400,
                          event: "lobby.chat", bind: "lobby.chatInput", placeholder: "Say something (Enter)", maxLength: 200),
            UIBuildWidget(id: footer, type: .hstack, parent: room, anchor: .bottomRight, spacing: 8),
            button("lobbyReady", footer, "Ready", "lobby.ready", primary: true, visibleWhen: "!lobby.ready"),
            button("lobbyUnready", footer, "Not Ready", "lobby.ready", visibleWhen: "lobby.ready"),
            button("lobbyKick", footer, "Kick", "lobby.kick", visibleWhen: "lobby.canKick"),
            button("lobbyStart", footer, "Start Match", "lobby.start", primary: true, visibleWhen: "lobby.canStart"),
            button("lobbyLeave", footer, "Leave", "lobby.leave"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }
}
