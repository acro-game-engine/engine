#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// The chat edit box's logic (ACRO_NEEDS 28), without UI: slash commands, the sticky channel,
// history and name completion. The HUD's chat box (`chatBox` widget, Engine) drives it; tools and
// tests can too.
//
// Slash commands (case-insensitive):
//   /s /say, /y /yell, /e /em /me /emote, /w /whisper /t /tell <name>, /r /reply, /p /party,
//   /raid /ra, /g /guild, /o /officer, /1-/9 (1 zone "General", 2 trade, 3+ the custom channels
//   in the order joined), /c <channel> (a custom channel by name), /join <channel> [password],
//   /leave <channel or number>, /invite /inv <name>, /kick <name>, /ignore <name>,
//   /unignore <name>, /friend <name>, /unfriend <name>, /roll [max | min-max], /who (a stub),
//   /help (/?), /clear.
// A channel command with no text switches the box's channel without sending ("/p "). Say, yell,
// party, raid, guild, officer, whispers and numbered channels are sticky: the next line goes
// there too; emotes are not.

/// Where a line goes: a channel and, for whispers and custom channels, the name.
public struct ChatTarget: Equatable, Sendable {
    public var channel: ChatChannel
    /// A whisper's character or a custom channel's name.
    public var name: String

    public init(_ channel: ChatChannel, _ name: String = "") {
        self.channel = channel
        self.name = name
    }

    public static let say = ChatTarget(.say)

    /// The edit box's prompt: "Say:", "Party:", "To Ilsa:", "[3. traders]:".
    public func prompt(customChannels: [String] = []) -> String {
        switch channel {
        case .whisper: return "To \(name):"
        case .custom:
            let number = customChannels.firstIndex { $0.lowercased() == name.lowercased() }.map { "\($0 + 3). " } ?? ""
            return "[\(number)\(name)]:"
        case .zone: return "[1. General]:"
        case .trade: return "[2. Trade]:"
        default: return channel.rawValue.capitalized + ":"
        }
    }
}

/// What a line typed in the edit box does.
public enum ChatCommand: Equatable, Sendable {
    /// Send `text` to `target` (with the links that are still in the text).
    case send(ChatTarget, text: String)
    /// A social request: invite, kick, ignore, friend, join, leave.
    case request(SocialOp, target: String, text: String)
    /// A random roll.
    case roll(low: Int, high: Int)
    /// Switch the box's channel without sending.
    case switchChannel(ChatTarget)
    /// Show `text` locally as a system line (help, errors, the /who stub).
    case local(String)
    /// Clear the chat window.
    case clear
    /// Nothing (an empty line).
    case none
}

/// Slash command parsing and the sticky channel.
public struct ChatInput: Equatable, Sendable {
    /// The channel the next plain line goes to.
    public var sticky = ChatTarget.say
    /// The last character who whispered the player ("/r", the reply keybind).
    public var lastWhisperFrom = ""
    /// The custom channels the player is in, in the order joined ("/3" is the first).
    public var customChannels: [String] = []

    public init(sticky: ChatTarget = .say, lastWhisperFrom: String = "", customChannels: [String] = []) {
        self.sticky = sticky
        self.lastWhisperFrom = lastWhisperFrom
        self.customChannels = customChannels
    }

    /// The help text "/help" shows.
    public static let help = """
        Chat commands: /s say, /y yell, /e emote, /w <name> whisper, /r reply, /p party, /raid, /g guild, /o officer, \
        /1 General, /2 Trade, /3-/9 your channels, /join <channel> [password], /leave <channel>, /invite <name>, \
        /kick <name>, /ignore <name>, /unignore <name>, /friend <name>, /unfriend <name>, /roll [max | min-max], /who, /clear. \
        Shift-click an item, quest, ability or name to link it; Tab completes names; Up / Down recall lines.
        """

    /// Parses `line` (what the box holds when Enter is pressed) and updates the sticky channel.
    public mutating func parse(_ line: String) -> ChatCommand {
        let trimmed = line.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return .none }
        guard trimmed.hasPrefix("/"), !trimmed.hasPrefix("//") else {
            return .send(sticky, text: trimmed)
        }
        // Command word and the rest.
        let body = trimmed.dropFirst()
        let space = body.firstIndex(of: " ")
        let word = String(space.map { body[..<$0] } ?? body).lowercased()
        let rest = space.map { String(body[body.index(after: $0)...]).trimmingCharacters(in: .whitespaces) } ?? ""
        func firstWord(_ text: String) -> (String, String) {
            guard let gap = text.firstIndex(of: " ") else { return (text, "") }
            return (String(text[..<gap]), String(text[text.index(after: gap)...]).trimmingCharacters(in: .whitespaces))
        }
        func channel(_ target: ChatTarget, sticky stays: Bool = true) -> ChatCommand {
            if stays { sticky = target }
            return rest.isEmpty ? .switchChannel(target) : .send(target, text: rest)
        }
        switch word {
        case "s", "say": return channel(.say)
        case "y", "yell", "sh", "shout": return channel(ChatTarget(.yell))
        case "e", "em", "me", "emote":
            return rest.isEmpty ? .local("Type an emote after /e.") : .send(ChatTarget(.emote), text: rest)
        case "p", "party": return channel(ChatTarget(.party))
        case "raid", "ra": return channel(ChatTarget(.raid))
        case "g", "guild": return channel(ChatTarget(.guild))
        case "o", "officer": return channel(ChatTarget(.officer))
        case "w", "whisper", "t", "tell", "msg":
            let (name, text) = firstWord(rest)
            guard !name.isEmpty else { return .local("Whisper whom? /w <name> <message>") }
            let target = ChatTarget(.whisper, name)
            sticky = target
            return text.isEmpty ? .switchChannel(target) : .send(target, text: text)
        case "r", "reply":
            guard !lastWhisperFrom.isEmpty else { return .local("Nobody has whispered you yet.") }
            let target = ChatTarget(.whisper, lastWhisperFrom)
            sticky = target
            return rest.isEmpty ? .switchChannel(target) : .send(target, text: rest)
        case "c", "channel":
            let (name, text) = firstWord(rest)
            guard !name.isEmpty else { return .local("Which channel? /c <channel> <message>") }
            let target = ChatTarget(.custom, name)
            sticky = target
            return text.isEmpty ? .switchChannel(target) : .send(target, text: text)
        case "join":
            let (name, password) = firstWord(rest)
            guard !name.isEmpty else { return .local("Join which channel? /join <channel> [password]") }
            return .request(.channelJoin, target: name, text: password)
        case "leave":
            guard !rest.isEmpty else { return .local("Leave which channel? /leave <channel or number>") }
            let name = Int(rest).flatMap { n in n >= 3 && n - 3 < customChannels.count ? customChannels[n - 3] : nil } ?? rest
            if Int(rest) == 2 { return .request(.leaveTrade, target: "", text: "") }
            if sticky.channel == .custom, sticky.name.lowercased() == name.lowercased() { sticky = .say }
            return .request(.channelLeave, target: name, text: "")
        case "invite", "inv":
            return rest.isEmpty ? .local("Invite whom? /invite <name>") : .request(.groupInvite, target: firstWord(rest).0, text: "")
        case "kick", "uninvite":
            return rest.isEmpty ? .local("Remove whom? /kick <name>") : .request(.groupKick, target: firstWord(rest).0, text: "")
        case "ignore":
            return rest.isEmpty ? .local("Ignore whom? /ignore <name>") : .request(.addIgnore, target: firstWord(rest).0, text: "")
        case "unignore":
            return rest.isEmpty ? .local("Stop ignoring whom? /unignore <name>") : .request(.removeIgnore, target: firstWord(rest).0, text: "")
        case "friend", "addfriend":
            let (name, note) = firstWord(rest)
            return name.isEmpty ? .local("Befriend whom? /friend <name>") : .request(.addFriend, target: name, text: note)
        case "unfriend", "removefriend":
            return rest.isEmpty ? .local("Remove which friend? /unfriend <name>") : .request(.removeFriend, target: firstWord(rest).0, text: "")
        case "roll", "random", "rand":
            let parts = rest.split(separator: "-").map { Int($0.trimmingCharacters(in: .whitespaces)) }
            if rest.isEmpty { return .roll(low: 1, high: 100) }
            if parts.count == 1, let high = parts[0], high > 0 { return .roll(low: 1, high: high) }
            if parts.count == 2, let low = parts[0], let high = parts[1], low >= 0, high >= low { return .roll(low: low, high: high) }
            return .local("Usage: /roll, /roll <max> or /roll <min>-<max>")
        case "who":
            return .local("/who isn't available yet: there is no player directory to search.")
        case "help", "?", "h":
            return .local(Self.help)
        case "clear", "cls":
            return .clear
        default:
            if let number = Int(word), (1...9).contains(number) {
                if number == 1 { return channel(ChatTarget(.zone)) }
                if number == 2 { return channel(ChatTarget(.trade)) }
                guard number - 3 < customChannels.count else { return .local("You aren't in a channel \(number).") }
                return channel(ChatTarget(.custom, customChannels[number - 3]))
            }
            return .local("Unknown command /\(word). Type /help for the list.")
        }
    }

    /// Remembers who whispered last (for /r and the reply key).
    public mutating func received(_ message: ChatMessage) {
        if message.channel == .whisper, !message.echo, !message.sender.isEmpty { lastWhisperFrom = message.sender }
    }

    /// The box's text for the reply keybind ("/r " on an empty box goes to the last whisperer).
    public mutating func reply() -> ChatTarget? {
        guard !lastWhisperFrom.isEmpty else { return nil }
        return ChatTarget(.whisper, lastWhisperFrom)
    }

    /// Name completion: the word ending at `caret` in `text` completed from `names`, cycling
    /// through the matches on repeated presses (`previous`: the completion shown last).
    /// Returns the new text, its caret and the completion used, or nil when nothing matches.
    public static func complete(_ text: String, caret: Int, names: [String], previous: String? = nil, prefix lastPrefix: String? = nil)
        -> (text: String, caret: Int, completion: String, prefix: String)? {
        let chars = Array(text)
        let caret = min(max(caret, 0), chars.count)
        var start = caret
        while start > 0, chars[start - 1] != " " { start -= 1 }
        let typed = String(chars[start..<caret])
        let prefix = (previous != nil && previous == typed) ? (lastPrefix ?? typed) : typed
        guard !prefix.isEmpty, !prefix.hasPrefix("/") else { return nil }
        var seen = Set<String>()
        let matches = names.filter { $0.lowercased().hasPrefix(prefix.lowercased()) && seen.insert($0.lowercased()).inserted }.sorted()
        guard !matches.isEmpty else { return nil }
        let next: String
        if let previous, previous == typed, let index = matches.firstIndex(of: previous) {
            next = matches[(index + 1) % matches.count]
        } else {
            next = matches[0]
        }
        let result = String(chars[..<start]) + next + String(chars[caret...])
        return (result, start + next.count, next, prefix)
    }
}

/// Sent lines for Up / Down in the edit box.
public struct ChatHistory: Equatable, Sendable {
    public private(set) var lines: [String] = []
    public var capacity = 50
    /// The line shown (nil: the line being typed).
    public private(set) var position: Int?
    private var draft = ""

    public init(capacity: Int = 50) { self.capacity = capacity }

    /// Adds a sent line (not a repeat of the last one) and resets the position.
    public mutating func add(_ line: String) {
        position = nil
        let line = line.trimmingCharacters(in: .whitespaces)
        guard !line.isEmpty, lines.last != line else { return }
        lines.append(line)
        if lines.count > capacity { lines.removeFirst(lines.count - capacity) }
    }

    /// The older line (Up); `current` is what the box holds, kept to come back to.
    public mutating func up(_ current: String) -> String? {
        guard !lines.isEmpty else { return nil }
        if position == nil { draft = current; position = lines.count - 1 } else if position! > 0 { position! -= 1 } else { return nil }
        return lines[position!]
    }

    /// The newer line (Down), back to the draft past the newest.
    public mutating func down() -> String? {
        guard let p = position else { return nil }
        if p + 1 < lines.count {
            position = p + 1
            return lines[p + 1]
        }
        position = nil
        return draft
    }
}
