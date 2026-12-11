#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

#if !os(WASI)
import EngineMCP
import EngineNet
import EngineViewport
import EngineKit
import EngineGameUI

// Live operations (ACRO_NEEDS 35, docs/LiveOps.md "GM tools"): the game master tools, one list for
// the remote MCP endpoint (a dedicated server's or the world service's) and the in-game chat
// commands (".tele", ".summon", ".kick"…), which run the same implementation (`GMService`).

/// Who runs a GM tool.
public struct GMActor: Equatable, Sendable {
    /// The account id (or the static key's name).
    public var id: String
    public var name: String
    public var role: AcroRole
    /// The API key id, "session", or "chat".
    public var credential: String
    /// "mcp", "chat", "console".
    public var via: String
    /// A chat command's own character (owner key), for ".summon" (to me) and ".tele" (me).
    public var character: String?

    public init(id: String, name: String, role: AcroRole, credential: String, via: String, character: String? = nil) {
        self.id = id
        self.name = name
        self.role = role
        self.credential = credential
        self.via = via
        self.character = character
    }

    public init?(principal: MCPPrincipal, via: String = "mcp") {
        guard let role = AcroRole(name: principal.role) else { return nil }
        self.init(id: principal.id, name: principal.name, role: role, credential: principal.credential, via: via)
    }

    public var principal: MCPPrincipal { MCPPrincipal(id: id, name: name, role: role.rawValue, credential: credential) }
}

/// Where a multi-zone world's service runs a tool (`GMToolSpec.routing`).
public enum GMRouting: String, Sendable {
    /// On the zone server hosting the player `name` (else any zone, for offline reads).
    case player
    /// On the zone owning the position (`x`, `z`), else the player `near`'s zone.
    case position
    /// On every zone until one succeeds (an entity id).
    case anyZone
    /// At the world service itself (the hub, the account service, the audit log).
    case world
}

/// One GM tool.
public struct GMToolSpec: Sendable {
    public var name: String
    public var title: String
    public var minimumRole: AcroRole
    public var description: String
    public var inputSchema: JSON
    public var readOnly: Bool
    public var routing: GMRouting
    /// The chat command (".tele"), and its aliases.
    public var chat: [String]

    public var mcpTool: MCPTool {
        MCPTool(name: name, title: title, description: description + " Needs the \(minimumRole.rawValue) role or higher.", inputSchema: inputSchema,
                annotations: MCPToolAnnotations(title: title, readOnlyHint: readOnly, destructiveHint: !readOnly, idempotentHint: readOnly,
                                                openWorldHint: false))
    }
}

/// The GM tools.
public enum GMTools {
    static func schema(_ properties: [String: JSON], required: [String] = []) -> JSON {
        var object: [String: JSON] = ["type": "object", "properties": .object(properties), "additionalProperties": false]
        if !required.isEmpty { object["required"] = .array(required.map { .string($0) }) }
        return .object(object)
    }

    static let name: JSON = ["type": "string", "description": "The character's name (case doesn't matter)."]
    static let number: JSON = ["type": "number"]
    static let reason: JSON = ["type": "string", "description": "Why (shown to the player where it applies; kept in the audit log)."]

    public static let all: [GMToolSpec] = [
        GMToolSpec(name: "gm.players", title: "List online players", minimumRole: .moderator,
                   description: "The characters online: name, zone, position, account, role.",
                   inputSchema: schema(["limit": ["type": "integer", "description": "At most this many (default 200)."]]), readOnly: true, routing: .world,
                   chat: [".players", ".online"]),
        GMToolSpec(name: "gm.find", title: "Find a player", minimumRole: .moderator,
                   description: "Where a character is: online or not, its zone server, position, account and role.",
                   inputSchema: schema(["name": name], required: ["name"]), readOnly: true, routing: .player, chat: [".find", ".where"]),
        GMToolSpec(name: "gm.inspect", title: "Inspect a player", minimumRole: .moderator,
                   description: "A character's inventory (items, money), quests (active, completed), position, health, level and stats, online state, account and mute. Offline characters are read from the stores.",
                   inputSchema: schema(["name": name, "owner": ["type": "string", "description": "The owner key (character-<id>) for an offline character whose name isn't known here."]]),
                   readOnly: true, routing: .player, chat: [".inspect", ".pinfo"]),
        GMToolSpec(name: "gm.teleport", title: "Teleport a player", minimumRole: .gameMaster,
                   description: "Moves the character `name` to a position (x, y, z) or to the character `to`. In chat, \".tele x y z\" or \".tele Name\" moves yourself.",
                   inputSchema: schema(["name": name, "x": number, "y": number, "z": number, "to": ["type": "string", "description": "Another character: move next to it."]],
                                       required: ["name"]), readOnly: false, routing: .player, chat: [".tele", ".teleport", ".goto"]),
        GMToolSpec(name: "gm.summon", title: "Summon a player", minimumRole: .gameMaster,
                   description: "Brings the character `name` next to the character `to` (in chat: next to you).",
                   inputSchema: schema(["name": name, "to": ["type": "string", "description": "The character to bring it to."]], required: ["name", "to"]),
                   readOnly: false, routing: .player, chat: [".summon"]),
        GMToolSpec(name: "gm.spawn", title: "Spawn a creature or prefab", minimumRole: .gameMaster,
                   description: "Spawns `prefab` (a creature template or project prefab, as spawners name them) `count` times at (x, y, z) or next to the character `near`. Answers the new entities' ids.",
                   inputSchema: schema(["prefab": ["type": "string"], "x": number, "y": number, "z": number, "near": ["type": "string"],
                                        "count": ["type": "integer", "minimum": 1, "maximum": 20]], required: ["prefab"]),
                   readOnly: false, routing: .position, chat: [".spawn", ".npc"]),
        GMToolSpec(name: "gm.despawn", title: "Despawn an entity", minimumRole: .gameMaster,
                   description: "Removes the entity `entity` (its 32-hex-digit id, as gm.spawn answers). Players can't be despawned (kick them).",
                   inputSchema: schema(["entity": ["type": "string"]], required: ["entity"]), readOnly: false, routing: .anyZone, chat: [".despawn", ".delete"]),
        GMToolSpec(name: "gm.kick", title: "Kick a player", minimumRole: .moderator,
                   description: "Disconnects the character `name`.",
                   inputSchema: schema(["name": name, "reason": reason], required: ["name"]), readOnly: false, routing: .player, chat: [".kick"]),
        GMToolSpec(name: "gm.ban", title: "Ban an account", minimumRole: .gameMaster,
                   description: "Bans the account that owns the character `name` through the account service (it can't log in or select characters; its sessions end) for `hours` (none: until lifted), and kicks it.",
                   inputSchema: schema(["name": name, "reason": reason, "hours": number], required: ["name", "reason"]), readOnly: false, routing: .world,
                   chat: [".ban"]),
        GMToolSpec(name: "gm.unban", title: "Lift a ban", minimumRole: .gameMaster,
                   description: "Lifts the bans of the account that owns the character `name` (or the ban `banID`).",
                   inputSchema: schema(["name": name, "banID": ["type": "integer"]]), readOnly: false, routing: .world, chat: [".unban"]),
        GMToolSpec(name: "gm.mute", title: "Mute a player", minimumRole: .moderator,
                   description: "Mutes the character `name` in every chat channel for `minutes` (default 10).",
                   inputSchema: schema(["name": name, "minutes": number, "reason": reason], required: ["name"]), readOnly: false, routing: .player,
                   chat: [".mute"]),
        GMToolSpec(name: "gm.unmute", title: "Unmute a player", minimumRole: .moderator,
                   description: "Lifts the character `name`'s mute.",
                   inputSchema: schema(["name": name], required: ["name"]), readOnly: false, routing: .player, chat: [".unmute"]),
        GMToolSpec(name: "gm.giveItem", title: "Give an item", minimumRole: .gameMaster,
                   description: "Puts `count` of the item `item` (its id in the item tables) in the online character `name`'s bags, committed to the inventory store.",
                   inputSchema: schema(["name": name, "item": ["type": "string"], "count": ["type": "integer", "minimum": 1, "maximum": 1000]],
                                       required: ["name", "item"]), readOnly: false, routing: .player, chat: [".additem", ".give"]),
        GMToolSpec(name: "gm.takeItem", title: "Take an item", minimumRole: .gameMaster,
                   description: "Removes `count` (default all) of the item `item` from the online character `name`'s bags (a duplicated or wrongly given item). It goes to the item history, so gm.restoreItem can give it back.",
                   inputSchema: schema(["name": name, "item": ["type": "string"], "count": ["type": "integer", "minimum": 1]], required: ["name", "item"]),
                   readOnly: false, routing: .player, chat: [".takeitem", ".removeitem"]),
        GMToolSpec(name: "gm.itemHistory", title: "Deleted items", minimumRole: .moderator,
                   description: "The items the character `name` destroyed or a GM took (and whether they were restored), newest first, with the history ids gm.restoreItem takes.",
                   inputSchema: schema(["name": name, "owner": ["type": "string"], "limit": ["type": "integer"]]), readOnly: true, routing: .player,
                   chat: [".itemhistory", ".deleted"]),
        GMToolSpec(name: "gm.restoreItem", title: "Restore a deleted item", minimumRole: .gameMaster,
                   description: "Gives the online character `name` back the item of history entry `historyID` (gm.itemHistory): same item, count, durability and properties, a new instance id. Each entry restores once.",
                   inputSchema: schema(["name": name, "historyID": ["type": "integer"]], required: ["name", "historyID"]), readOnly: false,
                   routing: .player, chat: [".restore"]),
        GMToolSpec(name: "gm.setLevel", title: "Set a player's level", minimumRole: .gameMaster,
                   description: "Sets the online character `name`'s base `level` stat.",
                   inputSchema: schema(["name": name, "level": ["type": "integer", "minimum": 1, "maximum": 1000]], required: ["name", "level"]),
                   readOnly: false, routing: .player, chat: [".level", ".setlevel"]),
        GMToolSpec(name: "gm.setStat", title: "Set a player's stat", minimumRole: .gameMaster,
                   description: "Sets the online character `name`'s base stat `stat` to `value` (no value: back to the table's base).",
                   inputSchema: schema(["name": name, "stat": ["type": "string"], "value": number], required: ["name", "stat"]), readOnly: false,
                   routing: .player, chat: [".stat", ".setstat"]),
        GMToolSpec(name: "gm.revive", title: "Revive a player", minimumRole: .gameMaster,
                   description: "Brings the online character `name` back to life at full health where it is.",
                   inputSchema: schema(["name": name], required: ["name"]), readOnly: false, routing: .player, chat: [".revive", ".res"]),
        GMToolSpec(name: "gm.announce", title: "Announce", minimumRole: .moderator,
                   description: "A system message to everyone online on every zone server.",
                   inputSchema: schema(["text": ["type": "string", "maxLength": 255]], required: ["text"]), readOnly: false, routing: .world,
                   chat: [".announce", ".ann"]),
        GMToolSpec(name: "gm.audit", title: "Query the audit log", minimumRole: .moderator,
                   description: "GM actions from the immutable audit log, newest first: who, what, target, when, before and after. Filter by `actor` (account id or name), `target`, `action` (\"gm.teleport\" or \"teleport\"), `sinceMinutes`.",
                   inputSchema: schema(["actor": ["type": "string"], "target": ["type": "string"], "action": ["type": "string"], "sinceMinutes": number,
                                        "limit": ["type": "integer", "minimum": 1, "maximum": 500]]), readOnly: true, routing: .world, chat: []),
        GMToolSpec(name: "gm.crashes", title: "Client crash reports", minimumRole: .moderator,
                   description: "The newest client crash reports the account service received (app, version, platform, message, backtrace).",
                   inputSchema: schema(["limit": ["type": "integer", "minimum": 1, "maximum": 200], "app": ["type": "string"]]), readOnly: true,
                   routing: .world, chat: []),
    ]

    public static func spec(_ name: String) -> GMToolSpec? { all.first { $0.name == name } }

    /// The tool and arguments a chat line names (".tele 10 0 20", ".kick Bob spamming"), or nil when
    /// it isn't a GM command. `me` is the speaker's character name.
    public static func parseChat(_ line: String, me: String) -> (tool: String, arguments: JSON)? {
        let text = line.trimmingCharacters(in: .whitespaces)
        guard text.hasPrefix("."), text.count > 1 else { return nil }
        let words = text.split(separator: " ", omittingEmptySubsequences: true).map(String.init)
        let command = words[0].lowercased()
        guard let spec = all.first(where: { $0.chat.contains(command) }) else { return nil }
        let rest = Array(words.dropFirst())
        let tail = rest.dropFirst().joined(separator: " ")
        func numbers(_ from: [String]) -> [Double]? {
            let values = from.compactMap { Double($0) }
            return values.count == from.count && !values.isEmpty ? values : nil
        }
        var args: [String: JSON] = [:]
        switch spec.name {
        case "gm.players": break
        case "gm.teleport":
            // .tele x y z | .tele x z | .tele Name | .tele Name x y z
            if let n = numbers(rest), n.count == 3 || n.count == 2 {
                args = ["name": .string(me), "x": .double(n[0]), "y": .double(n.count == 3 ? n[1] : 0), "z": .double(n.count == 3 ? n[2] : n[1])]
            } else if rest.count == 1 {
                args = ["name": .string(me), "to": .string(rest[0])]
            } else if rest.count >= 3, let n = numbers(Array(rest.dropFirst())) {
                args = ["name": .string(rest[0]), "x": .double(n[0]), "y": .double(n.count == 3 ? n[1] : 0), "z": .double(n.count == 3 ? n[2] : n[1])]
            } else { return nil }
        case "gm.summon":
            guard let target = rest.first else { return nil }
            args = ["name": .string(target), "to": .string(me)]
        case "gm.spawn":
            guard let prefab = rest.first else { return nil }
            args = ["prefab": .string(prefab), "near": .string(me)]
            if rest.count > 1, let count = Int(rest[1]) { args["count"] = .int(Int64(count)) }
        case "gm.despawn":
            guard let id = rest.first else { return nil }
            args = ["entity": .string(id)]
        case "gm.kick", "gm.ban":
            guard let target = rest.first else { return nil }
            args = ["name": .string(target), "reason": .string(tail.isEmpty ? "by a game master" : tail)]
            if spec.name == "gm.ban", rest.count > 1, let hours = Double(rest[1]) {
                args["hours"] = .double(hours)
                args["reason"] = .string(rest.dropFirst(2).joined(separator: " ").isEmpty ? "by a game master" : rest.dropFirst(2).joined(separator: " "))
            }
        case "gm.mute":
            guard let target = rest.first else { return nil }
            args = ["name": .string(target)]
            if rest.count > 1, let minutes = Double(rest[1]) {
                args["minutes"] = .double(minutes)
                args["reason"] = .string(rest.dropFirst(2).joined(separator: " "))
            } else if !tail.isEmpty { args["reason"] = .string(tail) }
        case "gm.giveItem":
            // .additem Name item [count] | .additem item [count] (yourself)
            if rest.count >= 2, Int(rest[1]) == nil {
                args = ["name": .string(rest[0]), "item": .string(rest[1]), "count": .int(Int64(rest.count > 2 ? Int(rest[2]) ?? 1 : 1))]
            } else if let item = rest.first {
                args = ["name": .string(me), "item": .string(item), "count": .int(Int64(rest.count > 1 ? Int(rest[1]) ?? 1 : 1))]
            } else { return nil }
        case "gm.takeItem":
            guard rest.count >= 2 else { return nil }
            args = ["name": .string(rest[0]), "item": .string(rest[1])]
            if rest.count > 2, let count = Int(rest[2]) { args["count"] = .int(Int64(count)) }
        case "gm.restoreItem":
            guard rest.count >= 2, let id = Int64(rest[1]) else { return nil }
            args = ["name": .string(rest[0]), "historyID": .int(id)]
        case "gm.setLevel":
            if rest.count == 1, let level = Int64(rest[0]) { args = ["name": .string(me), "level": .int(level)] }
            else if rest.count == 2, let level = Int64(rest[1]) { args = ["name": .string(rest[0]), "level": .int(level)] }
            else { return nil }
        case "gm.setStat":
            guard rest.count >= 2 else { return nil }
            if rest.count == 2, let value = Double(rest[1]) { args = ["name": .string(me), "stat": .string(rest[0]), "value": .double(value)] }
            else if rest.count >= 3, let value = Double(rest[2]) { args = ["name": .string(rest[0]), "stat": .string(rest[1]), "value": .double(value)] }
            else { return nil }
        case "gm.announce":
            guard !rest.isEmpty else { return nil }
            args = ["text": .string(rest.joined(separator: " "))]
        case "gm.unban":
            guard let target = rest.first else { return nil }
            if let id = Int64(target) { args = ["banID": .int(id)] } else { args = ["name": .string(target)] }
        default:
            // .find Name, .inspect Name, .unmute Name, .revive Name, .itemhistory Name (default: yourself)
            args = ["name": .string(rest.first ?? me)]
        }
        return (spec.name, .object(args))
    }
}
#endif
