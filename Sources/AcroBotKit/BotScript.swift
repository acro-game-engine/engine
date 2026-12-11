import Engine
import EngineMCP
import Foundation

// A playtest played by a bot over the network (ACRO_NEEDS 34): the same `.playtest.json` an agent
// records in the editor (docs/Playtesting.md) runs as a bot script against a real server.
//
// - `frames` waits that many frames of the playtest's dt (1/60 s by default).
// - `action` (with `duration` / `down`) moves the bot's avatar: forward / back / left / right (also
//   up / down, moveForward…, w a s d, the arrow keys) and jump become `NetCharacterInput`s at the
//   profile's speed (forward is -z). `gamepad` leftStickX / leftStickY do the same.
// - `tool` steps that act as a network client in editor network play run here as this bot's typed
//   requests: `ability.cast` {ability, target}, `target.set` {target}, `quest.state` {op, quest, npc},
//   `inventory.equip` {from, slot | unequip}, `inventory.move` {from, to}, `chat.send` {channel, text,
//   target}, `group.state` {op, name}. Entity arguments are an `EntityID` the bot's world has or a
//   name. `expect` {ok: true|false} waits up to 3 s for the server's reply and checks it accepted
//   (or refused) the request. Editor-only steps (`net.start`, `net.stop`, `net.setConditions`) are skipped.
// - `assert` checks the bot's client world: an entity exists (or not), a position (`near`, `min`,
//   `max` on position.x / .y / .z). Other assertions are skipped (counted, not failed).
// - `note` and raw `input` steps are skipped.
//
// Failures and skipped steps go into the swarm's metrics (`scriptFailures`, `scriptSteps`).

@MainActor
struct BotScript {
    let playtest: Playtest
    let repeats: Bool
    var index = 0
    var waitUntil: Double = 0
    var started: Double?
    /// Held movement: direction (x, z) per action name, and when each releases.
    var held: [String: (direction: Vec2, until: Double)] = [:]
    var jumpUntil: Double = 0
    /// A request whose reply a step expects: kind, request number, expected acceptance, deadline.
    var awaiting: (kind: String, request: UInt32, ok: Bool?, deadline: Double, label: String)?
    var finished = false

    init(playtest: Playtest, repeats: Bool) {
        self.playtest = playtest
        self.repeats = repeats
    }

    var dt: Double { playtest.dt ?? 1.0 / 60 }

    static func direction(of action: String) -> Vec2? {
        switch action.lowercased() {
        case "forward", "up", "moveforward", "move_forward", "w", "key.w", "uparrow", "key.up": return Vec2(0, -1)
        case "back", "backward", "down", "moveback", "movebackward", "s", "key.s", "downarrow", "key.down": return Vec2(0, 1)
        case "left", "moveleft", "strafeleft", "a", "key.a", "leftarrow", "key.left": return Vec2(-1, 0)
        case "right", "moveright", "straferight", "d", "key.d", "rightarrow", "key.right": return Vec2(1, 0)
        default: return nil
        }
    }

    /// Runs the steps due now and sets the bot's move.
    mutating func step(_ bot: Bot, now: Double, here: Vec3) {
        if started == nil { started = now }
        // Movement from held actions.
        held = held.filter { $0.value.until > now }
        var move = held.values.reduce(Vec2(0, 0)) { $0 + $1.direction }
        let length = (move.x * move.x + move.y * move.y).squareRoot()
        if length > 1e-3 { move = move / length * bot.profile.speed }
        bot.move = move
        if let a = awaiting {
            if let reply = bot.scriptReplies.removeValue(forKey: "\(a.kind)#\(a.request)") {
                if let ok = a.ok, ok != reply { bot.metrics.edit { $0.scriptFailures["expect: \(a.label)", default: 0] += 1 } }
                awaiting = nil
            } else if now > a.deadline {
                bot.metrics.edit { $0.scriptFailures["no reply: \(a.label)", default: 0] += 1 }
                awaiting = nil
            } else {
                return
            }
        }
        guard now >= waitUntil, !finished else { return }
        var budget = 64
        while index < playtest.steps.count, now >= waitUntil, awaiting == nil, budget > 0 {
            budget -= 1
            let step = playtest.steps[index]
            index += 1
            bot.metrics.edit { $0.scriptSteps += 1 }
            run(step, bot: bot, now: now, here: here)
        }
        if index >= playtest.steps.count, now >= waitUntil, awaiting == nil {
            if repeats {
                index = 0
            } else {
                finished = true
            }
        }
    }

    mutating func run(_ step: PlaytestStep, bot: Bot, now: Double, here: Vec3) {
        if let frames = step.frames {
            waitUntil = now + Double(max(frames, 0)) * (step.dt ?? dt)
            return
        }
        if let action = step.action {
            if action.lowercased() == "jump" {
                jumpUntil = now + (step.duration ?? dt)
                bot.zone?.sendInput(NetCharacterInput(move: bot.move, jump: true).encoded())
                return
            }
            guard let direction = Self.direction(of: action) else {
                bot.metrics.edit { $0.scriptFailures["unknown action \(action)", default: 0] += 1 }
                return
            }
            if step.down == false {
                held[action] = nil
            } else {
                let until = step.down == true ? Double.infinity : now + (step.duration ?? dt)
                held[action] = (direction * Float(step.value.map { abs($0) } ?? 1), until)
            }
            return
        }
        if let pad = step.gamepad, let axis = pad.axis {
            let v = Float(pad.value ?? 0)
            let until = step.down == false ? now : now + (step.duration ?? dt)
            switch axis.rawValue.lowercased() {
            case "leftstickx": held["pad.x"] = (Vec2(v, 0), until)
            case "leftsticky": held["pad.y"] = (Vec2(0, -v), until)
            default: bot.metrics.edit { $0.scriptFailures["unsupported gamepad axis \(axis.rawValue)", default: 0] += 1 }
            }
            return
        }
        if let tool = step.tool {
            runTool(tool, step: step, bot: bot, now: now)
            return
        }
        if let assertion = step.assert {
            check(assertion, bot: bot)
            return
        }
        if step.clearInput == true { held = [:] }
        // note, input: skipped.
    }

    func entity(_ value: JSON?, in bot: Bot) -> Entity? {
        guard let world = bot.world, case .string(let text)? = value else { return nil }
        if let id = EntityID(text), let entity = world.entity(for: id) { return entity }
        var found: Entity?
        world.query(Name.self) { entity, name in if found == nil, name.value == text { found = entity } }
        return found
    }

    static func location(_ value: JSON?) -> ItemLocation? {
        guard case .string(let text)? = value else { return nil }
        let parts = text.split(separator: ":")
        if parts.count == 2, let c = Int(parts[0]), let s = Int(parts[1]) { return .bag(c, s) }
        return text.isEmpty ? nil : .equipped(text)
    }

    mutating func runTool(_ tool: String, step: PlaytestStep, bot: Bot, now: Double) {
        guard let gameplay = bot.gameplay else { return }
        let args: [String: JSON]
        if case .object(let o)? = step.arguments { args = o } else { args = [:] }
        func string(_ key: String) -> String {
            if case .string(let s)? = args[key] { return s }
            return ""
        }
        var expectOK: Bool?
        if case .object(let e)? = step.expect {
            for key in ["ok", "accepted", "started"] { if case .bool(let b)? = e[key] { expectOK = b } }
        }
        let label = step.label ?? tool
        var sent: (String, UInt32)?
        switch tool {
        case "net.start", "net.stop", "net.setConditions":
            return
        case "ability.cast":
            let target = entity(args["target"], in: bot)
            gameplay.abilities?.cast(string("ability"), target: target)
            bot.metrics.request("cast")
            // Cast replies carry the client's own numbering; wait on the next one.
            sent = ("cast", 0)
        case "target.set":
            let target = entity(args["target"], in: bot)
            if gameplay.targets?.setTarget(target, focus: { if case .bool(let b)? = args["focus"] { return b }; return false }()) == nil {
                bot.targetRequests &+= 1
                bot.sentRequest("target", bot.targetRequests, now: now)
                sent = ("target", bot.targetRequests)
            } else if expectOK == true {
                bot.metrics.edit { $0.scriptFailures["expect: \(label)", default: 0] += 1 }
            }
        case "quest.state":
            let ops: [String: QuestOp] = ["accept": .accept, "abandon": .abandon, "turnIn": .turnIn, "share": .share, "interact": .interact]
            guard let op = ops[string("op")], let quests = gameplay.quests else { break }
            let npc = entity(args["npc"], in: bot).flatMap { bot.world?.id(of: $0) }
            let request = quests.send(op, quest: string("quest"), npc: npc)
            bot.sentRequest("quest", request, now: now)
            sent = ("quest", request)
        case "inventory.equip":
            guard let inventory = gameplay.inventory else { break }
            let request: UInt32
            if !string("unequip").isEmpty {
                request = inventory.unequip(string("unequip"), to: Self.location(args["to"]))
            } else if let from = Self.location(args["from"]) {
                request = inventory.equip(from: from, slot: string("slot"))
            } else {
                break
            }
            bot.sentRequest("inventory", request, now: now)
            sent = ("inventory", request)
        case "inventory.move":
            guard let inventory = gameplay.inventory, let from = Self.location(args["from"]), let to = Self.location(args["to"]) else { break }
            let request = inventory.move(from: from, to: to)
            bot.sentRequest("inventory", request, now: now)
            sent = ("inventory", request)
        case "chat.send":
            guard let social = gameplay.social else { break }
            let channel = ChatChannel(rawValue: string("channel")) ?? .say
            let request = social.say(string("text"), on: channel, to: string("target"))
            bot.sentRequest("chat", request, now: now)
            bot.metrics.edit { $0.chatSent[channel.rawValue, default: 0] += 1 }
            sent = ("chat", request)
        case "group.state":
            let ops: [String: SocialOp] = ["invite": .groupInvite, "accept": .groupAccept, "decline": .groupDecline, "leave": .groupLeave,
                                           "kick": .groupKick, "promote": .groupPromote]
            guard let social = gameplay.social, let op = ops[string("op")] else { break }
            let request = social.request(op, target: string("name"))
            bot.sentRequest("social", request, now: now)
            sent = ("social", request)
        default:
            bot.metrics.edit { $0.scriptFailures["unsupported tool \(tool)", default: 0] += 1 }
            return
        }
        if let sent, step.expect != nil {
            bot.scriptWatch.insert("\(sent.0)#\(sent.1)")
            awaiting = (sent.0, sent.1, expectOK, now + 3, label)
        }
    }

    func check(_ a: PlaytestAssertion, bot: Bot) {
        let label = a.label ?? a.entity ?? "assert"
        guard a.count == nil, a.variable == nil, a.component == nil else {
            bot.metrics.edit { $0.scriptFailures["skipped (client world): \(label)", default: 0] += 1 }
            return
        }
        guard let name = a.entity else { return }
        let found = entity(.string(name), in: bot)
        if let exists = a.exists, a.field == nil {
            if (found != nil) != exists { bot.metrics.edit { $0.scriptFailures["assert: \(label)", default: 0] += 1 } }
            return
        }
        guard let found, let p = bot.world?.get(Transform.self, for: found)?.position else {
            bot.metrics.edit { $0.scriptFailures["assert: \(label)", default: 0] += 1 }
            return
        }
        var ok = true
        let field = a.field ?? "position"
        if field == "position", let near = a.near, near.count == 3 {
            let d = Vec3(Float(near[0]), Float(near[1]), Float(near[2])) - p
            ok = (d.x * d.x + d.y * d.y + d.z * d.z).squareRoot() <= Float(a.tolerance ?? 0.01)
        } else if field.hasPrefix("position.") {
            let v = Double(field.hasSuffix("x") ? p.x : field.hasSuffix("y") ? p.y : p.z)
            if let min = a.min, v < min { ok = false }
            if let max = a.max, v > max { ok = false }
        } else {
            bot.metrics.edit { $0.scriptFailures["skipped (client world): \(label)", default: 0] += 1 }
            return
        }
        if !ok { bot.metrics.edit { $0.scriptFailures["assert: \(label)", default: 0] += 1 } }
    }
}
