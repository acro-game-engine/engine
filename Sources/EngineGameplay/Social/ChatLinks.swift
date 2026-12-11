#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Chat links (ACRO_NEEDS 28): items, quests, abilities and player names in chat lines.
//
// The text of a line is safe plain text: a link shows in it as its display text, "[Great Axe]",
// and its ids travel out of band in `ChatMessage.links` (kind, id, text, data). A link belongs to
// the first occurrence of its `text` after the previous link's (`ChatText.spans`), so a reader
// without link support still sees "[Great Axe]". Nothing a client puts in a link is trusted: the
// zone server hosting the speaker resolves every link again from its ids (`SocialNode.resolveLinks`)
// before the line reaches the hub. An item link names an item definition and, optionally, an
// instance the speaker owns; the server rebuilds the display text, quality and instance data
// (durability, random properties) from its own tables and inventory, so a client can't show
// stats an item doesn't have. Links it can't resolve are dropped and their text stays plain.

/// The link kinds the engine resolves (games add others with `SocialNode.linkResolvers`).
public enum ChatLinkKind {
    /// `id`: the item definition; `data`: a `ChatItemLink` (JSON).
    public static let item = "item"
    /// `id`: the quest id.
    public static let quest = "quest"
    /// `id`: the ability key.
    public static let ability = "ability"
    /// `id`: the character name.
    public static let player = "player"
}

/// What an item link carries in its `data` (JSON): the server fills it from its tables.
public struct ChatItemLink: Codable, Equatable, Sendable {
    /// The item definition's id.
    public var item: String
    public var name: String
    /// `ItemQuality` raw value.
    public var quality: String
    public var icon: String
    /// The instance it shows (0: the definition, e.g. a loot roll or a vendor's offer).
    public var instance: UInt64
    public var count: Int
    public var durability: Int
    /// The instance's own properties (random suffix, enchants, crafter).
    public var properties: [String: String]

    public init(item: String, name: String = "", quality: String = "common", icon: String = "", instance: UInt64 = 0, count: Int = 1,
                durability: Int = 0, properties: [String: String] = [:]) {
        self.item = item
        self.name = name
        self.quality = quality
        self.icon = icon
        self.instance = instance
        self.count = count
        self.durability = durability
        self.properties = properties
    }

    private enum CodingKeys: String, CodingKey { case item, name, quality, icon, instance, count, durability, properties }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(item: try c.decodeIfPresent(String.self, forKey: .item) ?? "", name: try c.decodeIfPresent(String.self, forKey: .name) ?? "",
                  quality: try c.decodeIfPresent(String.self, forKey: .quality) ?? "common",
                  icon: try c.decodeIfPresent(String.self, forKey: .icon) ?? "",
                  instance: try c.decodeIfPresent(UInt64.self, forKey: .instance) ?? 0, count: try c.decodeIfPresent(Int.self, forKey: .count) ?? 1,
                  durability: try c.decodeIfPresent(Int.self, forKey: .durability) ?? 0,
                  properties: try c.decodeIfPresent([String: String].self, forKey: .properties) ?? [:])
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(item, forKey: .item)
        if !name.isEmpty { try c.encode(name, forKey: .name) }
        try c.encode(quality, forKey: .quality)
        if !icon.isEmpty { try c.encode(icon, forKey: .icon) }
        if instance != 0 { try c.encode(instance, forKey: .instance) }
        if count != 1 { try c.encode(count, forKey: .count) }
        if durability != 0 { try c.encode(durability, forKey: .durability) }
        if !properties.isEmpty { try c.encode(properties, forKey: .properties) }
    }

    /// The JSON text for `ChatLink.data` (sorted keys, so equal links compare equal).
    public var json: String {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys]
        return (try? encoder.encode(self)).map { String(decoding: $0, as: UTF8.self) } ?? ""
    }

    /// The instance as the tooltip shows it (definition-only links: a fresh one).
    public var itemInstance: ItemInstance {
        ItemInstance(id: instance, item: item, count: count, durability: durability, properties: properties)
    }
}

extension ChatLink {
    /// "[name]": the display text of a link.
    public static func bracketed(_ name: String) -> String { "[\(name)]" }

    /// An item link from the server's definition (and the instance it shows, when one).
    public static func item(_ definition: ItemDefinition, instance: ItemInstance? = nil) -> ChatLink {
        let name = definition.name.isEmpty ? definition.id : definition.name
        let payload = ChatItemLink(item: definition.id, name: name, quality: definition.quality.rawValue, icon: definition.icon,
                                   instance: instance?.id ?? 0, count: instance?.count ?? 1, durability: instance?.durability ?? 0,
                                   properties: instance?.properties ?? [:])
        return ChatLink(kind: ChatLinkKind.item, id: definition.id, text: bracketed(name), data: payload.json)
    }

    /// A client's item link request: the ids (and the name it shows in the edit box). The server
    /// replaces everything else.
    public static func item(id: String, name: String, quality: String = "common", instance: UInt64 = 0) -> ChatLink {
        ChatLink(kind: ChatLinkKind.item, id: id, text: bracketed(name.isEmpty ? id : name),
                 data: ChatItemLink(item: id, name: name, quality: quality, instance: instance).json)
    }

    public static func quest(id: String, title: String) -> ChatLink {
        ChatLink(kind: ChatLinkKind.quest, id: id, text: bracketed(title.isEmpty ? id : title))
    }

    public static func ability(key: String, name: String) -> ChatLink {
        ChatLink(kind: ChatLinkKind.ability, id: key, text: bracketed(name.isEmpty ? key : name))
    }

    public static func player(_ name: String) -> ChatLink {
        ChatLink(kind: ChatLinkKind.player, id: name, text: bracketed(name))
    }

    /// The item payload of an item link.
    public var itemPayload: ChatItemLink? {
        guard kind == ChatLinkKind.item, let bytes = data.data(using: .utf8) else { return nil }
        return try? JSONDecoder().decode(ChatItemLink.self, from: bytes)
    }

    /// The name inside the brackets ("Great Axe").
    public var name: String {
        text.hasPrefix("[") && text.hasSuffix("]") && text.count >= 2 ? String(text.dropFirst().dropLast()) : text
    }
}

/// A piece of a chat line: plain text, or the text of link `link`.
public struct ChatSpan: Equatable, Sendable {
    public var text: String
    /// Index into the line's links (nil: plain text).
    public var link: Int?

    public init(_ text: String, link: Int? = nil) {
        self.text = text
        self.link = link
    }
}

/// Chat text helpers: link spans and where links sit.
public enum ChatText {
    /// Where each link sits in `text`: the first occurrence of its `text` after the previous
    /// link's (nil: not in the text). Character offsets.
    public static func ranges(_ text: String, links: [ChatLink]) -> [Range<Int>?] {
        let characters = Array(text)
        var from = 0
        return links.map { link in
            let needle = Array(link.text)
            guard !needle.isEmpty, needle.count <= characters.count else { return nil }
            var k = from
            while k + needle.count <= characters.count {
                if characters[k] == needle[0], Array(characters[k..<(k + needle.count)]) == needle {
                    from = k + needle.count
                    return k..<(k + needle.count)
                }
                k += 1
            }
            return nil
        }
    }

    /// `text` cut into plain spans and link spans (links not found in the text are left out).
    public static func spans(_ text: String, links: [ChatLink]) -> [ChatSpan] {
        let characters = Array(text)
        var spans: [ChatSpan] = []
        var at = 0
        for (index, range) in ranges(text, links: links).enumerated() {
            guard let range else { continue }
            if range.lowerBound > at { spans.append(ChatSpan(String(characters[at..<range.lowerBound]))) }
            spans.append(ChatSpan(String(characters[range]), link: index))
            at = range.upperBound
        }
        if at < characters.count { spans.append(ChatSpan(String(characters[at...]))) }
        return spans
    }

    /// Character names: letters (any script), apostrophes, hyphens and spaces, 2-24 characters.
    public static func isValidName(_ name: String) -> Bool {
        (2...24).contains(name.count) && name.unicodeScalars.allSatisfy { $0.properties.isAlphabetic || $0 == "'" || $0 == "-" || $0 == " " }
            && !name.hasPrefix(" ") && !name.hasSuffix(" ")
    }
}

// MARK: Server-side validation

extension SocialNode {
    /// Resolves a client's links again from the server's own data, as the zone server hosting
    /// `owner` (the speaker). Returns the text with each link's display text replaced by the
    /// server's, the server-built links, and how many were dropped:
    ///
    /// - item: the definition must exist for the speaker's item table; an `instance` must be in
    ///   the speaker's bags or equipment and be that item. Name, quality, icon, count, durability
    ///   and properties come from there, never from the client.
    /// - quest: a known quest id; ability: a known ability key; player: a valid character name.
    /// - other kinds: `linkResolvers[kind]`, else dropped.
    ///
    /// A link whose text isn't in the line is dropped too; a dropped link's text stays as plain text.
    public func resolveLinks(_ links: [ChatLink], in text: String, owner: String) -> (text: String, links: [ChatLink], dropped: Int) {
        guard !links.isEmpty else { return (text, [], 0) }
        var chars = Array(text)
        var resolved: [ChatLink] = []
        var dropped = 0
        var from = 0
        let inventory = hostedEntity(owner).flatMap { world.get(Inventory.self, for: $0) }
        for link in links {
            let needle = Array(link.text)
            var at: Int?
            if !needle.isEmpty, needle.count <= chars.count {
                var k = from
                while k + needle.count <= chars.count {
                    if Array(chars[k..<(k + needle.count)]) == needle { at = k; break }
                    k += 1
                }
            }
            guard let start = at, let server = resolve(link, owner: owner, inventory: inventory) else {
                dropped += 1
                continue
            }
            chars.replaceSubrange(start..<(start + needle.count), with: Array(server.text))
            from = start + server.text.count
            resolved.append(server)
        }
        stats.linksDropped += dropped
        return (String(chars), resolved, dropped)
    }

    private func hostedEntity(_ owner: String) -> Entity? {
        if let entity = characters[owner], world.isAlive(entity) { return entity }
        return nil
    }

    private func resolve(_ link: ChatLink, owner: String, inventory: Inventory?) -> ChatLink? {
        switch link.kind {
        case ChatLinkKind.item:
            let requested = link.itemPayload
            let id = link.id.isEmpty ? (requested?.item ?? "") : link.id
            guard let definition = world.items.definition(id, table: inventory?.table ?? "") else { return nil }
            if let instanceID = requested?.instance, instanceID != 0 {
                guard let inventory, let held = inventory.allItems.first(where: { $0.item.id == instanceID })?.item, held.item == definition.id
                else { return nil }
                return .item(definition, instance: held)
            }
            return .item(definition)
        case ChatLinkKind.quest:
            guard let quest = world.quests.definition(link.id) else { return nil }
            return .quest(id: quest.id, title: quest.title)
        case ChatLinkKind.ability:
            guard let ability = world.abilities.ability(link.id) else { return nil }
            return .ability(key: link.id, name: ability.name)
        case ChatLinkKind.player:
            let name = link.id.trimmingCharacters(in: .whitespaces)
            guard ChatText.isValidName(name) else { return nil }
            return .player(name)
        default:
            return linkResolvers[link.kind]?(link, owner)
        }
    }
}

// MARK: Profanity filter

/// A word filter for chat: matched words (any case, common letter swaps such as "@" for "a" and
/// "3" for "e", repeated letters, and longer words starting with one of 4+ letters) become
/// asterisks. Link text is never changed. Clients use it as a display option (off by default,
/// `GameplayHUD.profanityFilter`); servers can run it on every line (`SocialHub.chatFilter`,
/// `ChatProfanityFilter.serverHook`).
public struct ChatProfanityFilter: Equatable, Sendable {
    public var words: [String]
    public var mask: Character

    public init(words: [String] = ChatProfanityFilter.defaultWords, mask: Character = "*") {
        self.words = words
        self.mask = mask
    }

    /// A short English list to start from; games replace it (`words`) with their own.
    public static let defaultWords = ["fuck", "shit", "cunt", "bitch", "asshole", "bastard", "dick", "piss", "wanker", "twat"]

    private static func normalized(_ c: Character) -> Character {
        switch c {
        case "0": "o"
        case "1", "!", "|": "i"
        case "3": "e"
        case "4", "@": "a"
        case "5", "$": "s"
        case "7": "t"
        default: Character(c.lowercased())
        }
    }

    /// `word` lowercased with letter swaps undone and runs of one letter collapsed ("fuuuck" → "fuck").
    static func squeezed(_ word: some Sequence<Character>) -> String {
        var out = ""
        for c in word {
            let n = normalized(c)
            if out.last != n { out.append(n) }
        }
        return out
    }

    private func isBad(_ token: some Collection<Character>) -> Bool {
        let squeezed = Self.squeezed(token)
        guard !squeezed.isEmpty else { return false }
        for word in words {
            let w = Self.squeezed(word)
            if squeezed == w || (w.count >= 4 && squeezed.hasPrefix(w)) { return true }
        }
        return false
    }

    /// `text` with bad words masked; characters in `protected` (link text) are left alone.
    public func filter(_ text: String, protected: [Range<Int>] = []) -> String {
        guard !words.isEmpty else { return text }
        var characters = Array(text)
        func isWordCharacter(_ c: Character) -> Bool { c.isLetter || c.isNumber || "@$!|".contains(c) }
        var k = 0
        while k < characters.count {
            guard isWordCharacter(characters[k]) else { k += 1; continue }
            var end = k
            while end < characters.count, isWordCharacter(characters[end]) { end += 1 }
            let range = k..<end
            if !protected.contains(where: { $0.overlaps(range) }), isBad(characters[range]) {
                for i in range { characters[i] = mask }
            }
            k = end
        }
        return String(characters)
    }

    /// The line's text with its link texts protected.
    public func filter(_ message: ChatMessage) -> String {
        filter(message.text, protected: ChatText.ranges(message.text, links: message.links).compactMap { $0 })
    }

    /// A `SocialHub.chatFilter` that masks words on every line the server routes.
    public func serverHook() -> @Sendable (ChatMessage, String) -> ChatFilterVerdict {
        let filter = self
        return { message, _ in
            let masked = filter.filter(message)
            return masked == message.text ? .allow : .replace(masked)
        }
    }
}

/// What a server-side chat filter decides about a line (`SocialHub.chatFilter`).
public enum ChatFilterVerdict: Equatable, Sendable {
    case allow
    /// Send this text instead (masked words).
    case replace(String)
    /// Refuse the line with this message (`SocialFailure.notAllowed`).
    case refuse(String)
}
