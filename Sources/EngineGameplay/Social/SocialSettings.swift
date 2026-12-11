#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

/// Limits and rules of the social services (the hub's and the zone nodes').
public struct SocialSettings: Equatable, Sendable {
    // Chat
    /// Metres a say or emote carries (on the speaker's zone server).
    public var sayRange: Float = 30
    /// Metres a yell carries.
    public var yellRange: Float = 150
    /// Longest chat line, in characters (longer ones are refused).
    public var maxMessageLength = 255
    public var maxLinks = 8
    /// Chat lines per second per character (a token bucket) and the burst it allows.
    public var chatPerSecond: Double = 2
    public var chatBurst: Double = 8
    /// The same line on the same channel again within this many seconds is refused as spam.
    public var repeatWindow: Double = 3
    /// Refusals (rate, spam) within a minute after which the spam filter mutes for `autoMuteSeconds`.
    public var autoMuteAfter = 12
    public var autoMuteSeconds: Double = 60
    // Lists
    public var maxFriends = 100
    public var maxIgnores = 50
    // Groups
    /// Members of a party and of each raid subgroup.
    public var partySize = 5
    /// Raid subgroups (8 × 5 = 40).
    public var raidGroups = 8
    public var inviteTimeout: Double = 60
    public var readyCheckTimeout: Double = 30
    /// Seconds between a zone node's group frame updates.
    public var memberStatusInterval: Double = 0.25
    // Guilds
    public var guildNameLength = 3...24
    public var maxGuildRanks = 10
    public var maxGuildMembers = 1000
    public var maxMotd = 255
    public var maxNote = 64
    // Channels
    public var channelNameLength = 2...31
    public var maxChannelsPerCharacter = 10
    // Mail
    /// Seconds a letter waits before it goes back to its sender (30 days), and a returned one before it is deleted.
    public var mailLifetime: Double = 30 * 86400
    public var returnedMailLifetime: Double = 30 * 86400
    public var maxMailItems = 12
    public var maxMailbox = 100
    /// Money a letter costs to send, per letter and per attached item.
    public var postage = 30
    public var postagePerItem = 30
    public var maxSubject = 64
    public var maxBody = 2000
    /// Seconds between the hub's sweeps of expired mail.
    public var mailSweepInterval: Double = 60

    public init() {}

    public var raidSize: Int { partySize * raidGroups }
}

/// Faction languages: a listener who doesn't speak the speaker's language reads deterministic
/// gibberish of the same shape (the same words always turn into the same nonsense).
public enum SocialLanguage {
    static let syllables = ["an", "ko", "ru", "mag", "lo", "thu", "ash", "gor", "ze", "mok", "ul", "ra", "nak", "e", "tor", "va", "ish", "lok",
                            "gra", "ka", "bu", "osh", "ne", "dar", "il", "zug", "o", "ri", "kil", "ma"]

    /// `text` in `language` as someone who doesn't speak it reads it.
    public static func scramble(_ text: String, language: String) -> String {
        var out = ""
        var word = ""
        func flush() {
            guard !word.isEmpty else { return }
            out += gibberish(for: word, language: language)
            word = ""
        }
        for character in text {
            if character.isLetter || character.isNumber { word.append(character) } else {
                flush()
                out.append(character)
            }
        }
        flush()
        return out
    }

    static func gibberish(for word: String, language: String) -> String {
        var hash: UInt64 = 0xcbf2_9ce4_8422_2325
        for byte in (language + "|" + word.lowercased()).utf8 {
            hash ^= UInt64(byte)
            hash = hash &* 0x100_0000_01b3
        }
        var random = LootRandom(seed: hash)
        let target = max(1, word.count)
        var result = ""
        while result.count < target {
            result += syllables[Int(random.next() % UInt64(syllables.count))]
        }
        result = String(result.prefix(target))
        if word.first?.isUppercase == true { result = result.prefix(1).uppercased() + result.dropFirst() }
        return result
    }

    /// A salted hash of a channel password (hex). Not a password-grade hash: see `ChatChannelRecord`.
    public static func hashPassword(_ password: String, salt: UInt64) -> String {
        var hash: UInt64 = 0xcbf2_9ce4_8422_2325 ^ salt
        for _ in 0..<64 {
            for byte in password.utf8 {
                hash ^= UInt64(byte)
                hash = hash &* 0x100_0000_01b3
            }
            hash = (hash ^ (hash >> 31)) &* 0x94D0_49BB_1331_11EB
        }
        return String(hash, radix: 16)
    }
}
