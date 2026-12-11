#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineNet
import EngineScene
import EngineGameplay
import EngineUI
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineRendering

// The gameplay HUD's chat (ACRO_NEEDS 28): the `chat`, `chatNames` and `chatChannels` values
// from the social services (a network client's `NetSocialClient`, else the world's own
// `world.social`), links with tooltips built from the local tables, the chat box's events
// (send, social requests, rolls) and keybinds (Enter, R, /), shift-click links from the bags,
// quest log and spellbook, and the colored, linked combat log.

extension GameplayHUD {
    // MARK: Values

    /// The chat lines the player got: the network client's, else the world's social node's.
    private var chatSource: [ChatMessage] {
        if let social = client?.social { return social.chat }
        let owner = self.owner
        return owner.isEmpty ? [] : world.social.chatLog[owner] ?? []
    }

    func chatValues(_ out: inout [String: JSONValue], player: Entity?) {
        let messages = chatSource
        if let last = messages.last?.id, last < lastChatID { chatRows.removeAll(); lastChatID = 0 }  // a new hub
        for message in messages where message.id > lastChatID {
            chatRows.append(chatRow(message, player: player))
            lastChatID = message.id
        }
        if chatRows.count > chatLines { chatRows.removeFirst(chatRows.count - chatLines) }
        out["chat"] = .array(chatRows)
        // Names for Tab completion: friends, the group, the guild and recent speakers.
        var names: [String] = []
        let owner = self.owner
        if let social = client?.social {
            names += social.friends.map(\.name) + (social.group?.members.map(\.name) ?? []) + (social.guild?.members.map(\.name) ?? [])
        } else if !owner.isEmpty {
            names += (world.social.friends[owner] ?? []).map(\.name) + (world.social.groups[owner]?.members.map(\.name) ?? [])
                + (world.social.guilds[owner]?.members.map(\.name) ?? [])
        }
        names += messages.suffix(100).map(\.sender).filter { !$0.isEmpty }
        var seen = Set<String>()
        out["chatNames"] = .array(names.filter { seen.insert($0.lowercased()).inserted }.map { .string($0) })
        let channels = client?.social?.channels ?? (owner.isEmpty ? [] : world.social.channels[owner] ?? [])
        out["chatChannels"] = .array(channels.map { .string($0.name) })
    }

    /// A chat line in the chat box's shape, links with their tooltips.
    func chatRow(_ message: ChatMessage, player: Entity?) -> JSONValue {
        let text = profanityFilter?.filter(message) ?? message.text
        var fields: [String: JSONValue] = ["id": .int(Int64(message.id)), "channel": .string(message.channel.rawValue),
                                           "channelName": .string(message.channelName), "sender": .string(message.sender),
                                           "target": .string(message.target), "text": .string(text), "time": .double(message.time)]
        if message.echo { fields["echo"] = .bool(true) }
        if message.gameMaster { fields["gm"] = .bool(true) }
        if message.scrambled { fields["scrambled"] = .bool(true) }
        fields["links"] = .array(message.links.map { linkValue($0, player: player) })
        return .object(fields)
    }

    /// A link as the chat box shows it: kind, ids, text, color and tooltip.
    public func linkValue(_ link: ChatLink, player: Entity?) -> JSONValue {
        var fields: [String: JSONValue] = ["kind": .string(link.kind), "id": .string(link.id), "text": .string(link.text), "data": .string(link.data)]
        switch link.kind {
        case ChatLinkKind.item:
            let payload = link.itemPayload ?? ChatItemLink(item: link.id, name: link.name)
            fields["quality"] = .string(payload.quality)
            fields["item"] = .string(payload.item)
            let table = player.flatMap { world.get(Inventory.self, for: $0)?.table } ?? ""
            if let definition = world.items.definition(payload.item, table: table), let player {
                fields["tooltip"] = itemTooltip(definition, instance: payload.instance != 0 ? payload.itemInstance : nil, player: player)
            } else {
                fields["tooltip"] = .array([HUDTooltipLine(payload.name.isEmpty ? link.name : payload.name, color: UIBuildHUD.qualityColor(payload.quality)).json])
            }
        case ChatLinkKind.quest:
            fields["tooltip"] = questTooltip(link.id, title: link.name)
        case ChatLinkKind.ability:
            if let definition = world.abilities.ability(link.id), let player {
                fields["tooltip"] = abilityTooltip(definition, key: link.id, player: player)
            } else {
                fields["tooltip"] = .array([HUDTooltipLine(link.name, color: "#71D5FF").json])
            }
        default:
            break
        }
        return .object(fields)
    }

    /// A quest's tooltip: its title, level, summary and objectives, and the player's progress.
    public func questTooltip(_ id: String, title: String = "") -> JSONValue {
        guard let quest = world.quests.definition(id) else { return .array([HUDTooltipLine(title.isEmpty ? id : title, color: "#FFD100").json]) }
        var lines = [HUDTooltipLine(quest.title.isEmpty ? id : quest.title, color: "#FFD100", right: quest.level > 0 ? "Level \(quest.level)" : "",
                                    rightColor: "#B0B6C8")]
        let summary = quest.summary.isEmpty ? quest.description : quest.summary
        if !summary.isEmpty { lines.append(HUDTooltipLine(summary)) }
        let record = client?.quests?.record ?? (owner.isEmpty ? nil : world.questRecord(owner))
        let progress = record?.log.first { $0.quest == id }
        for (k, objective) in quest.objectives.enumerated() {
            let label = objective.text.isEmpty ? (objective.target.isEmpty ? objective.item : objective.target) : objective.text
            let have = progress.map { $0.counts.indices.contains(k) ? $0.counts[k] : 0 }
            lines.append(HUDTooltipLine("- \(label)", color: "#D8D8D8", right: have.map { "\(min($0, objective.count))/\(objective.count)" } ?? "\(objective.count)"))
        }
        if let progress { lines.append(HUDTooltipLine(progress.status == .ready ? "Ready to turn in" : "On your quest log", color: "#7CFC00")) }
        return .array(lines.map(\.json))
    }

    // MARK: Combat log spans

    /// A combat log line cut into colored spans: names by reaction (you, friends, enemies), the
    /// ability as a link with its tooltip, auras and amounts highlighted.
    func combatLogSpans(_ entry: CombatLogEntry, text: String, category: String, player: Entity?) -> JSONValue {
        let base = UIBuildHUD.combatLogColor(category)
        func nameColor(_ entity: Entity?) -> String {
            guard let entity else { return base }
            if entity == player { return "#7FC8FF" }
            guard let player else { return "#E8E8E8" }
            return world.reaction(player, entity) == .hostile ? "#FF6B5B" : "#8CE08C"
        }
        var highlights: [(text: String, color: String, link: JSONValue?)] = []
        if entry.source != nil { highlights.append((world.abilityDisplayName(entry.source), nameColor(entry.source), nil)) }
        if entry.target != nil { highlights.append((world.abilityDisplayName(entry.target), nameColor(entry.target), nil)) }
        let ability = entry.name.isEmpty ? entry.ability : entry.name
        if !ability.isEmpty {
            let link = linkValue(.ability(key: entry.ability.isEmpty ? ability : entry.ability, name: ability), player: player)
            highlights.append((ability, "#71D5FF", link))
        }
        let aura = entry.auraName.isEmpty ? entry.aura : entry.auraName
        if !aura.isEmpty { highlights.append((aura, "#C59BFF", nil)) }
        if entry.amount != 0 { highlights.append((AbilityFormat.number((abs(entry.amount) * 10).rounded() / 10), "#FFFFFF", nil)) }
        // Each highlight at its first place after the previous one (names may repeat: "Doug's … hits Doug").
        let characters = Array(text)
        var found: [(range: Range<Int>, color: String, link: JSONValue?)] = []
        for h in highlights where !h.text.isEmpty {
            let needle = Array(h.text)
            var k = 0
            while k + needle.count <= characters.count {
                let range = k..<(k + needle.count)
                if Array(characters[range]) == needle, !found.contains(where: { $0.range.overlaps(range) }) {
                    found.append((range, h.color, h.link))
                    break
                }
                k += 1
            }
        }
        found.sort { $0.range.lowerBound < $1.range.lowerBound }
        var spans: [JSONValue] = []
        var at = 0
        func span(_ s: String, _ color: String, _ link: JSONValue? = nil) {
            var fields: [String: JSONValue] = ["text": .string(s), "color": .string(color)]
            if let link {
                var withText = link.objectFields ?? [:]
                withText["text"] = .string(s)
                fields["link"] = .object(withText)
            }
            spans.append(.object(fields))
        }
        for f in found {
            if f.range.lowerBound > at { span(String(characters[at..<f.range.lowerBound]), base) }
            span(String(characters[f.range]), f.color, f.link)
            at = f.range.upperBound
        }
        if at < characters.count { span(String(characters[at...]), base) }
        return .array(spans)
    }

    // MARK: Chat box

    /// The chat boxes (with edit boxes) of the attached layouts.
    var chatBoxes: [HUDChatBox] {
        targets.flatMap { view in
            view.build.widgets.filter { $0.type == .chatBox }.compactMap { view.widget($0.id) as? HUDChatBox }.filter { !$0.isLog }
        }
    }

    /// Opens the chat edit box (as Enter does): with `text` ("/" for the slash key), on the reply target for `reply`.
    @discardableResult
    public func openChat(text: String = "", reply: Bool = false) -> Bool {
        guard let box = chatBoxes.first else { return false }
        if reply {
            var input = box.chatInput
            guard let target = input.reply() else { box.addLocal("Nobody has whispered you yet."); return true }
            box.open(target: target)
        } else {
            box.open(text: text)
        }
        return true
    }

    /// Puts `link` in the chat edit box (opening it), as shift-click does.
    @discardableResult
    public func insertChatLink(_ link: ChatLink) -> Bool { chatBoxes.first?.insertLink(link) ?? false }

    /// Whether the chat edit box is open.
    public var isChatOpen: Bool { chatBoxes.contains { $0.isEditing } }

    func handleChatKeys(_ keybinds: Keybinds) {
        guard let box = chatBoxes.first, !box.isEditing else { return }
        // Not while a menu or another field has focus.
        if box.context?.focusedWidget != nil { return }
        if keybinds.wasPressed("chatOpen") { openChat() }
        else if keybinds.wasPressed("chatSlash") { openChat(text: "/") }
        else if keybinds.wasPressed("chatReply") { openChat(reply: true) }
    }

    /// Shift-click on a bag, equipment, loot, vendor, spellbook or quest cell: link it in chat.
    func linkInChat(_ value: JSONValue) -> Bool {
        guard !chatBoxes.isEmpty else { return false }
        let link: ChatLink
        if !value.text("item").isEmpty {
            let instance = value.number("instance").map { UInt64(bitPattern: Int64($0)) } ?? 0
            link = .item(id: value.text("item"), name: value.text("name"), quality: value.text("quality"), instance: instance)
        } else if !value.text("ability").isEmpty {
            let name = value.text("name").isEmpty ? world.abilities.ability(value.text("ability"))?.name ?? value.text("ability") : value.text("name")
            link = .ability(key: value.text("ability"), name: name)
        } else if !value.text("quest").isEmpty {
            link = .quest(id: value.text("quest"), title: world.quests.definition(value.text("quest"))?.title ?? value.text("title"))
        } else {
            return false
        }
        return insertChatLink(link)
    }

    func handleChat(action: String, value: JSONValue) -> Bool {
        switch action {
        case "send":
            guard let channel = ChatChannel(rawValue: value.text("channel")) else { return true }
            let links = (value["links"]?.arrayItems ?? []).map { ChatLink(kind: $0.text("kind"), id: $0.text("id"), text: $0.text("text"), data: $0.text("data")) }
            sendChat(channel, value.text("text"), to: value.text("target"), links: links)
        case "request":
            guard let op = SocialOp(rawValue: value.text("op")), !SocialOp.nodeOnly.contains(op) else { return true }
            if let social = client?.social {
                chatRequests.append(social.request(op, target: value.text("target"), text: value.text("text")))
            } else if !owner.isEmpty {
                chatRequests.append(world.social.request(op, as: owner, target: value.text("target"), text: value.text("text")))
            }
        case "roll":
            let low = Int(value.number("low") ?? 1), high = Int(value.number("high") ?? 100)
            if let social = client?.social {
                chatRequests.append(social.request(.roll, text: "\(low)-\(high)"))
            } else if !owner.isEmpty {
                chatRequests.append(world.social.roll(as: owner, low: low, high: high))
            }
        default:
            break
        }
        return true
    }

    /// Sends a chat line as the player (through the network client when there is one).
    @discardableResult
    public func sendChat(_ channel: ChatChannel, _ text: String, to target: String = "", links: [ChatLink] = []) -> UInt32 {
        let request: UInt32
        if let social = client?.social {
            request = social.say(text, on: channel, to: target, links: links)
        } else {
            guard !owner.isEmpty else { return 0 }
            request = world.social.chat(channel, text, from: owner, to: target, links: links)
        }
        chatRequests.append(request)
        return request
    }

    /// Shows refused chat and social requests ("Ilsa isn't online") as lines in the chat box.
    func checkChatReplies() {
        guard !chatRequests.isEmpty else { return }
        var waiting: [UInt32] = []
        for request in chatRequests {
            var refusal: String?
            var answered = false
            if let social = client?.social {
                if let reply = social.replies[request] { answered = true; if !reply.accepted { refusal = reply.message.isEmpty ? reply.failure : reply.message } }
            } else if let result = world.social.result(of: request) {
                answered = true
                if !result.succeeded { refusal = result.message.isEmpty ? result.failure.map { "\($0)" } : result.message }
            }
            if !answered { waiting.append(request); continue }
            if let refusal, let box = chatBoxes.first { box.addLocal(refusal.prefix(1).uppercased() + refusal.dropFirst() + ".") }
        }
        chatRequests = Array(waiting.suffix(64))
    }
}
