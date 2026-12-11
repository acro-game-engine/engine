import Engine
import Foundation

// A bot profile (ACRO_NEEDS 34): what a bot does, as data. Activities are picked by weight
// whenever the last one finishes; chat runs beside them at its own rates. JSON:
//
// {
//   "name": "mixed",
//   "weights": {"wander": 1, "patrol": 1, "fight": 4, "quest": 2, "crossZone": 1, "idle": 0.5},
//   "chat": {"sayPerMinute": 1, "whisperPerMinute": 0.5, "groupPerMinute": 1, "guildPerMinute": 0.5},
//   "groupChance": 0.3, "guildChance": 0.5, "lootChance": 0.9, "equipChance": 1,
//   "abilities": [{"key": "LoadTest/Bolt.ability", "every": 1.75}, {"key": "LoadTest/Nova.ability", "every": 8.25, "area": true}],
//   "speed": 6, "wanderRadius": 40, "patrol": [[-40, 0], [40, 0]], "crossZoneX": [-150, 150]
// }
//
// Missing keys keep the defaults (the load-test world's content: LoadTestWorld.swift).

public struct BotProfile: Codable, Equatable, Sendable {
    public struct Ability: Codable, Equatable, Sendable {
        /// The `.ability` key (path) to cast.
        public var key: String
        /// Seconds between casts of it (at least the global cooldown).
        public var every: Double
        /// Cast at the target's position too (area abilities aim at the unit).
        public var area: Bool
        public init(key: String, every: Double, area: Bool = false) {
            self.key = key
            self.every = every
            self.area = area
        }
        private enum CodingKeys: String, CodingKey { case key, every, area }
        public init(from decoder: any Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            key = try c.decode(String.self, forKey: .key)
            every = try c.decodeIfPresent(Double.self, forKey: .every) ?? 1.75
            area = try c.decodeIfPresent(Bool.self, forKey: .area) ?? false
        }
    }

    /// Chat lines per minute on each channel (0: never). Whispers go to another bot of the swarm,
    /// group and guild lines only while the bot is in one.
    public struct Chat: Codable, Equatable, Sendable {
        public var sayPerMinute: Double = 1
        public var whisperPerMinute: Double = 0.5
        public var groupPerMinute: Double = 1
        public var guildPerMinute: Double = 0.5
        public init() {}
        private enum CodingKeys: String, CodingKey { case sayPerMinute, whisperPerMinute, groupPerMinute, guildPerMinute }
        public init(from decoder: any Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            let d = Chat()
            sayPerMinute = try c.decodeIfPresent(Double.self, forKey: .sayPerMinute) ?? d.sayPerMinute
            whisperPerMinute = try c.decodeIfPresent(Double.self, forKey: .whisperPerMinute) ?? d.whisperPerMinute
            groupPerMinute = try c.decodeIfPresent(Double.self, forKey: .groupPerMinute) ?? d.groupPerMinute
            guildPerMinute = try c.decodeIfPresent(Double.self, forKey: .guildPerMinute) ?? d.guildPerMinute
        }
    }

    public enum Activity: String, Codable, CaseIterable, Sendable {
        /// Walk to random points around where the bot logged in.
        case wander
        /// Walk the profile's patrol points in turn.
        case patrol
        /// Walk to a camp, tab-target mobs, cast the abilities until it dies, loot it, equip gear.
        case fight
        /// Take the quest from the nearest giver, kill for it, turn it in.
        case quest
        /// Walk across the map to the other side of `crossZoneX` (a zone border in a two-zone world).
        case crossZone
        /// Stand still a while (AFK players).
        case idle
    }

    public var name: String = "mixed"
    public var weights: [String: Double] = ["wander": 1, "patrol": 0.5, "fight": 4, "quest": 2, "crossZone": 1, "idle": 0.5]
    public var chat = Chat()
    /// Chance to invite a nearby bot to a group when not in one (per think, scaled), and to accept an invite.
    public var groupChance: Double = 0.3
    public var acceptGroupChance: Double = 0.9
    /// Chance a bot founds a guild (the first of each 25), and accepts guild invites.
    public var guildChance: Double = 0.5
    public var lootChance: Double = 0.9
    public var equipChance: Double = 1
    public var abilities: [Ability] = [Ability(key: LoadTestContent.boltKey, every: 1.75),
                                       Ability(key: LoadTestContent.novaKey, every: 8.25, area: true)]
    public var questID: String = LoadTestContent.questID
    public var questGiver: String = LoadTestContent.questGiver
    public var mobName: String = LoadTestContent.mobName
    /// Items to equip from the bags (empty: any the server lets it equip, tried once each).
    public var gear: [String] = LoadTestContent.gear
    /// Stackable junk to destroy when the backpack fills.
    public var junk: [String] = [LoadTestContent.pelt]
    /// Movement speed (m/s) sent as `NetCharacterInput.move`.
    public var speed: Float = 6
    public var wanderRadius: Float = 40
    /// Patrol points [x, z].
    public var patrol: [[Float]] = [[-40, 0], [40, 0]]
    /// Two x values on either side of a zone border: crossZone walks from one side to the other.
    public var crossZoneX: [Float] = [-150, 150]
    /// Seconds between decisions (movement inputs go out every tick in between).
    public var thinkInterval: Double = 0.25
    /// Seconds an activity may take before the bot gives up on it.
    public var activityTimeout: Double = 60
    /// A playtest file whose steps the bot plays over the network instead of the activities
    /// (BotScript.swift); `scriptRepeat` loops it.
    public var script: String?
    public var scriptRepeat: Bool = true

    public init() {}

    public func weight(_ activity: Activity) -> Double { max(0, weights[activity.rawValue] ?? 0) }

    private enum CodingKeys: String, CodingKey {
        case name, weights, chat, groupChance, acceptGroupChance, guildChance, lootChance, equipChance, abilities, questID, questGiver, mobName, gear, junk
        case speed, wanderRadius, patrol, crossZoneX, thinkInterval, activityTimeout, script, scriptRepeat
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = BotProfile()
        name = try c.decodeIfPresent(String.self, forKey: .name) ?? d.name
        weights = try c.decodeIfPresent([String: Double].self, forKey: .weights) ?? d.weights
        for key in weights.keys where Activity(rawValue: key) == nil {
            throw DecodingError.dataCorruptedError(forKey: .weights, in: c,
                                                   debugDescription: "unknown activity '\(key)' (\(Activity.allCases.map(\.rawValue).joined(separator: ", ")))")
        }
        chat = try c.decodeIfPresent(Chat.self, forKey: .chat) ?? d.chat
        groupChance = try c.decodeIfPresent(Double.self, forKey: .groupChance) ?? d.groupChance
        acceptGroupChance = try c.decodeIfPresent(Double.self, forKey: .acceptGroupChance) ?? d.acceptGroupChance
        guildChance = try c.decodeIfPresent(Double.self, forKey: .guildChance) ?? d.guildChance
        lootChance = try c.decodeIfPresent(Double.self, forKey: .lootChance) ?? d.lootChance
        equipChance = try c.decodeIfPresent(Double.self, forKey: .equipChance) ?? d.equipChance
        abilities = try c.decodeIfPresent([Ability].self, forKey: .abilities) ?? d.abilities
        questID = try c.decodeIfPresent(String.self, forKey: .questID) ?? d.questID
        questGiver = try c.decodeIfPresent(String.self, forKey: .questGiver) ?? d.questGiver
        mobName = try c.decodeIfPresent(String.self, forKey: .mobName) ?? d.mobName
        gear = try c.decodeIfPresent([String].self, forKey: .gear) ?? d.gear
        junk = try c.decodeIfPresent([String].self, forKey: .junk) ?? d.junk
        speed = try c.decodeIfPresent(Float.self, forKey: .speed) ?? d.speed
        wanderRadius = try c.decodeIfPresent(Float.self, forKey: .wanderRadius) ?? d.wanderRadius
        patrol = try c.decodeIfPresent([[Float]].self, forKey: .patrol) ?? d.patrol
        crossZoneX = try c.decodeIfPresent([Float].self, forKey: .crossZoneX) ?? d.crossZoneX
        thinkInterval = try c.decodeIfPresent(Double.self, forKey: .thinkInterval) ?? d.thinkInterval
        activityTimeout = try c.decodeIfPresent(Double.self, forKey: .activityTimeout) ?? d.activityTimeout
        script = try c.decodeIfPresent(String.self, forKey: .script)
        scriptRepeat = try c.decodeIfPresent(Bool.self, forKey: .scriptRepeat) ?? d.scriptRepeat
    }

    /// Built-in profiles: "mixed" (the default), "fighter", "social", "explorer", "idle".
    public static func builtIn(_ name: String) -> BotProfile? {
        var p = BotProfile()
        p.name = name
        switch name {
        case "mixed": break
        case "fighter":
            p.weights = ["fight": 6, "quest": 3, "wander": 0.5]
            p.chat.sayPerMinute = 0.3
            p.chat.whisperPerMinute = 0.1
        case "social":
            p.weights = ["wander": 2, "idle": 2, "patrol": 1, "fight": 1]
            p.chat.sayPerMinute = 4
            p.chat.whisperPerMinute = 2
            p.chat.groupPerMinute = 3
            p.chat.guildPerMinute = 2
            p.groupChance = 0.8
        case "explorer":
            p.weights = ["crossZone": 4, "wander": 1, "patrol": 1]
            p.speed = 7
        case "idle":
            p.weights = ["idle": 1]
            p.chat = Chat()
            p.chat.sayPerMinute = 0
            p.chat.whisperPerMinute = 0
            p.chat.groupPerMinute = 0
            p.chat.guildPerMinute = 0
            p.groupChance = 0
            p.guildChance = 0
        default: return nil
        }
        return p
    }

    public static let builtInNames = ["mixed", "fighter", "social", "explorer", "idle"]

    /// A built-in name or a JSON file.
    public static func load(_ nameOrPath: String) throws -> BotProfile {
        if let builtIn = builtIn(nameOrPath) { return builtIn }
        let url = URL(fileURLWithPath: (nameOrPath as NSString).expandingTildeInPath)
        var profile = try JSONDecoder().decode(BotProfile.self, from: Data(contentsOf: url))
        // A script path relative to the profile's folder.
        if let script = profile.script, !script.hasPrefix("/") {
            profile.script = url.deletingLastPathComponent().appendingPathComponent(script).path
        }
        return profile
    }

    public func json() throws -> Data {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]
        return try encoder.encode(self)
    }
}

/// A weighted mix of profiles for a swarm: "mixed", "fighter:3,social:1", or file paths with weights.
public struct BotProfileMix: Sendable {
    public var entries: [(profile: BotProfile, weight: Double)]

    public init(_ spec: String) throws {
        entries = []
        for part in spec.split(separator: ",") {
            let pieces = part.split(separator: ":", maxSplits: 1).map(String.init)
            // A Windows-free path never has ':' except a weight suffix.
            let weight = pieces.count > 1 ? Double(pieces[1]) ?? 1 : 1
            entries.append((try BotProfile.load(pieces[0]), weight))
        }
        if entries.isEmpty { entries = [(BotProfile(), 1)] }
    }

    /// One profile for every bot.
    public init(single profile: BotProfile) { entries = [(profile, 1)] }

    /// The profile of bot `index` (deterministic: spread by weight over the indices).
    public func profile(for index: Int) -> BotProfile {
        let total = entries.reduce(0) { $0 + $1.weight }
        guard total > 0 else { return entries[0].profile }
        // A low-discrepancy walk so any prefix of the bots has about the right mix.
        let u = (Double(index) * 0.618_033_988_75).truncatingRemainder(dividingBy: 1)
        var acc = 0.0
        for entry in entries {
            acc += entry.weight / total
            if u < acc { return entry.profile }
        }
        return entries[entries.count - 1].profile
    }
}
