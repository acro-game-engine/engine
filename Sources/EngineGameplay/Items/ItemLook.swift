#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// How an equipped item looks on a character built from a `CharacterAppearance` (ACRO_NEEDS 31):
// the body regions it covers (hidden, and wrapped in a skinned shell when `shell` is above 0),
// whether it hides the hair, its dye channels, visuals per race or body type, and where a weapon
// is carried while sheathed. Item tables write it in the columns `covers`, `shell`, `finish`,
// `hidesHair`, `dye`, `visuals` and `sheath` (EngineAssets/Assets/ItemTable.swift).

/// A part of the body that equipment can cover. Each humanoid bone belongs to one.
public enum BodyRegion: String, Codable, CaseIterable, Sendable, Comparable {
    case head, torso, upperArms, forearms, hands, thighs, shins, feet

    public static func < (a: Self, b: Self) -> Bool { a.order < b.order }
    var order: Int { Self.allCases.firstIndex(of: self)! }

    /// The region of a humanoid bone ("upperArm.L" → upperArms); nil for unknown bones.
    public static func of(bone: String) -> BodyRegion? {
        let base = bone.split(separator: ".").first.map(String.init) ?? bone
        switch base {
        case "head", "neck": return .head
        case "hips", "spine", "chest": return .torso
        case "upperArm": return .upperArms
        case "lowerArm": return .forearms
        case "hand": return .hands
        case "upperLeg": return .thighs
        case "lowerLeg": return .shins
        case "foot": return .feet
        default: return nil
        }
    }

    /// Regions named in a `covers` list: region names plus `arms` (upper arms and forearms),
    /// `legs` (thighs and shins) and `body` (torso). Unknown names are returned separately.
    public static func parse(_ text: String) -> (regions: [BodyRegion], unknown: [String]) {
        var regions: [BodyRegion] = [], unknown: [String] = []
        for raw in text.split(whereSeparator: { $0 == "," || $0 == ";" || $0 == " " }) {
            let name = raw.trimmingCharacters(in: .whitespaces)
            guard !name.isEmpty else { continue }
            let found: [BodyRegion]
            switch name.lowercased() {
            case "arms": found = [.upperArms, .forearms]
            case "legs": found = [.thighs, .shins]
            case "body": found = [.torso]
            default: found = BodyRegion.allCases.filter { $0.rawValue.lowercased() == name.lowercased() }
            }
            if found.isEmpty { unknown.append(name) }
            for r in found where !regions.contains(r) { regions.append(r) }
        }
        return (regions.sorted(), unknown)
    }
}

/// What a shell over the body is made of: its roughness and metalness.
public enum ItemFinish: String, Codable, CaseIterable, Sendable {
    case cloth, leather, mail, plate

    /// (metallic, roughness).
    public var surface: (metallic: Float, roughness: Float) {
        switch self {
        case .cloth: (0, 0.9)
        case .leather: (0, 0.6)
        case .mail: (0.85, 0.5)
        case .plate: (0.9, 0.32)
        }
    }
}

/// Where a weapon goes while sheathed (out of combat).
public enum ItemSheath: String, Codable, CaseIterable, Sendable {
    /// Always in hand.
    case none
    /// Across the back (two-handers, shields, bows).
    case back
    /// At the left hip (one-handers).
    case hip

    /// The default for a slot: two-handers, ranged weapons and off-hand items on the back,
    /// one-handers at the hip; nil for slots that aren't held.
    public static func `default`(for slot: ItemSlot) -> ItemSheath? {
        switch slot {
        case .twoHand, .ranged, .offHand: .back
        case .oneHand, .mainHand: .hip
        default: nil
        }
    }
}

/// A dye channel: a name and its default sRGB color. Mesh build parts whose name starts with the
/// channel's name (ignoring case: "Trim", "TrimLeft" for `trim`) take its color; the shell takes
/// the first channel's, its edge band the second's. An instance's property `dye.<name>` (a color
/// like `#a02020`) overrides it.
public struct ItemDyeChannel: Codable, Equatable, Hashable, Sendable {
    public var name: String
    public var color: Vec3

    public init(_ name: String, _ color: Vec3) {
        self.name = name
        self.color = color
    }

    /// Parses `#rrggbb`, `#rgb` or three numbers 0...1 (`0.5 0.4 0.3`).
    public static func color(_ text: String) -> Vec3? {
        var t = text.trimmingCharacters(in: .whitespaces)
        if t.hasPrefix("#") {
            t.removeFirst()
            if t.count == 3 { t = t.map { "\($0)\($0)" }.joined() }
            guard t.count == 6, let v = UInt32(t, radix: 16) else { return nil }
            return Vec3(Float((v >> 16) & 0xFF), Float((v >> 8) & 0xFF), Float(v & 0xFF)) / 255
        }
        let numbers = t.split(whereSeparator: { $0 == " " || $0 == "/" }).compactMap { Float($0) }
        guard numbers.count == 3, numbers.allSatisfy({ $0 >= 0 && $0 <= 1 }) else { return nil }
        return Vec3(numbers[0], numbers[1], numbers[2])
    }

    /// `#rrggbb`.
    public static func hex(_ c: Vec3) -> String {
        func b(_ v: Float) -> String {
            let s = String(Int(min(max(v, 0), 1) * 255 + 0.5), radix: 16)
            return s.count == 1 ? "0" + s : s
        }
        return "#" + b(c.x) + b(c.y) + b(c.z)
    }

    /// Parses `primary #8a8f99, trim #c9a640` (a name then a color, entries split by `,` or `;`).
    public static func parseList(_ text: String) -> (channels: [ItemDyeChannel], problems: [String]) {
        var channels: [ItemDyeChannel] = [], problems: [String] = []
        for raw in text.split(whereSeparator: { $0 == "," || $0 == ";" }) {
            let entry = raw.trimmingCharacters(in: .whitespaces)
            guard !entry.isEmpty else { continue }
            let pieces = entry.split(separator: " ", maxSplits: 1).map(String.init)
            guard pieces.count == 2, let color = color(pieces[1]) else {
                problems.append("dye '\(entry)' isn't a channel name and a color (primary #8a8f99)")
                continue
            }
            if channels.contains(where: { $0.name == pieces[0] }) { problems.append("dye channel '\(pieces[0])' is listed twice") }
            channels.append(ItemDyeChannel(pieces[0], color))
        }
        return (channels, problems)
    }
}

/// How an item looks on an appearance-built character. Every field is optional.
public struct ItemLook: Codable, Equatable, Hashable, Sendable {
    /// Regions hidden while it is worn (and wrapped in its shell).
    public var covers: [BodyRegion]
    /// Meters the skinned shell stands off the covered regions (0: they are only hidden, for
    /// items whose `visual` replaces them).
    public var shell: Float
    public var finish: ItemFinish
    /// Hides the hair (nil: helmets, the head slot, do).
    public var hidesHair: Bool?
    public var dye: [ItemDyeChannel]
    /// `.meshbuild` per race (`dwarf`) or race and body type (`dwarf/1`) instead of `visual`.
    public var visuals: [String: String]
    /// Where a weapon goes while sheathed (nil: the slot's default).
    public var sheath: ItemSheath?

    public init(covers: [BodyRegion] = [], shell: Float = 0, finish: ItemFinish = .cloth, hidesHair: Bool? = nil,
                dye: [ItemDyeChannel] = [], visuals: [String: String] = [:], sheath: ItemSheath? = nil) {
        self.covers = covers
        self.shell = shell
        self.finish = finish
        self.hidesHair = hidesHair
        self.dye = dye
        self.visuals = visuals
        self.sheath = sheath
    }

    private enum CodingKeys: String, CodingKey { case covers, shell, finish, hidesHair, dye, visuals, sheath }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        func get<T: Decodable>(_ key: CodingKeys, _ fallback: T) -> T { ((try? c.decodeIfPresent(T.self, forKey: key)) ?? nil) ?? fallback }
        self.init(covers: get(.covers, []), shell: get(.shell, 0), finish: get(.finish, .cloth), hidesHair: get(.hidesHair, nil),
                  dye: get(.dye, []), visuals: get(.visuals, [:]), sheath: get(.sheath, nil))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        if !covers.isEmpty { try c.encode(covers, forKey: .covers) }
        if shell != 0 { try c.encode(shell, forKey: .shell) }
        if finish != .cloth { try c.encode(finish, forKey: .finish) }
        try c.encodeIfPresent(hidesHair, forKey: .hidesHair)
        if !dye.isEmpty { try c.encode(dye, forKey: .dye) }
        if !visuals.isEmpty { try c.encode(visuals, forKey: .visuals) }
        try c.encodeIfPresent(sheath, forKey: .sheath)
    }

    /// The most a shell may stand off the body, meters.
    public static let maxShell: Float = 0.06

    /// Whether it hides the hair in `slot`.
    public func hidesHair(in slot: ItemSlot) -> Bool { hidesHair ?? (slot == .head) }

    /// Where it is carried sheathed in `slot` (nil: it isn't a held item).
    public func sheath(in slot: ItemSlot) -> ItemSheath? { sheath ?? ItemSheath.default(for: slot) }

    /// The visual for a character of `race` with body type `body`: `visuals["race/body"]`, else
    /// `visuals["race"]`, else `fallback`.
    public func visual(race: String, body: Int, fallback: String) -> String {
        visuals["\(race)/\(body)"] ?? visuals[race] ?? fallback
    }

    /// The dye colors by channel, with an instance's `dye.<name>` properties over the defaults.
    public func dyeColors(properties: [String: String] = [:]) -> [ItemDyeChannel] {
        dye.map { channel in
            var c = channel
            if let text = properties["dye.\(channel.name)"], let color = ItemDyeChannel.color(text) { c.color = color }
            return c
        }
    }

    /// Problems with the look alone (the item table adds missing visuals).
    public func problems(slot: ItemSlot) -> [String] {
        var result: [String] = []
        if !shell.isFinite || shell < 0 || shell > Self.maxShell { result.append("shell \(shell) m is outside 0...\(Self.maxShell)") }
        if shell > 0, covers.isEmpty { result.append("a shell of \(shell) m but it covers no region") }
        if sheath != nil, ItemSheath.default(for: slot) == nil {
            result.append("sheath is set but a '\(slot.rawValue)' item isn't held")
        }
        for (key, path) in visuals.sorted(by: { $0.key < $1.key }) {
            if !path.hasPrefix("asset:"), !path.lowercased().hasSuffix(".meshbuild") { result.append("visuals[\(key)]: '\(path)' isn't a .meshbuild") }
        }
        return result
    }
}

extension ItemDefinition {
    /// A copy with `look` set.
    public func with(look: ItemLook) -> ItemDefinition {
        var d = self
        d.look = look
        return d
    }
}
