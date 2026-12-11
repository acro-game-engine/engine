#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Runtime character appearance (ACRO_NEEDS 31, Roadmap 18A): what a player picked on the
// character create screen. A race (`.race` file, EngineAssets/Assets/Race.swift) says what each
// field may be; the Engine's "appearance" system builds the skinned character from it
// (EngineMeshBuild/CharacterAssembly.swift) together with the character's `EquipmentVisuals`.
//
// It replicates to everyone (others must see it), and fits a connect token's user data in its
// compact form (`compactBytes`), so the account service can hand it to the game server, which
// puts it on the player's character when it spawns.

/// How a character looks: race, body type, slider positions, colors and chosen parts. Every
/// field is optional in JSON (the account service stores it as the character's `appearance`).
public struct CharacterAppearance: ReplicationScoped, Equatable, Hashable, Sendable {
    public static let componentName = "CharacterAppearance"
    public static let replicationAudience = ReplicationAudience.everyone
    public static var fieldHints: [String: FieldHints] {
        ["race": FieldHints(tooltip: "The race id: a .race file's name (\"elf\" for Races/Elf.race) or a built-in race"),
         "body": FieldHints(range: 0...7, step: 1, tooltip: "Which of the race's body types (0 or 1 for the built-in races)"),
         "sliders": FieldHints(tooltip: "Slider name → 0...1 (0.5: the body type's default). Body: height, build, head, torso, arms, legs, neck; face: eyes, ears, earTips, jaw, nose"),
         "skin": FieldHints(color: true, srgb: true, tooltip: "Skin color (empty: the race's first skin tone)"),
         "hair": FieldHints(tooltip: "A hair part of the race (empty: bald)"),
         "hairColor": FieldHints(color: true, srgb: true, tooltip: "Hair and facial hair color"),
         "eyeColor": FieldHints(color: true, srgb: true, tooltip: "Iris color"),
         "facialHair": FieldHints(tooltip: "A facialHair part of the race (empty: none)"),
         "parts": FieldHints(tooltip: "Other part slots → part ids (horns, ears, tusks, tail…)"),
         "markings": FieldHints(tooltip: "Painted markings of the race, by id"),
         "markingColor": FieldHints(color: true, srgb: true, tooltip: "Color of the markings (empty: the race's)")]
    }

    /// Body sliders, mapped onto `CharacterProportions` by the race (build is the width).
    public static let bodySliders = ["height", "build", "head", "torso", "arms", "legs", "neck"]
    /// Face sliders: eye size, ear size, pointed ear tips, jaw width, nose size (shape changes of
    /// the head mesh; there are no blend shapes yet).
    public static let faceSliders = ["eyes", "ears", "earTips", "jaw", "nose"]
    public static var sliderNames: [String] { bodySliders + faceSliders }

    public var race: String
    public var body: Int
    /// 0...1 per slider; a missing slider is 0.5 (the body type's default).
    public var sliders: [String: Float]
    /// sRGB colors; nil: the race's default.
    public var skin: Vec3?
    public var hair: String
    public var hairColor: Vec3?
    public var eyeColor: Vec3?
    public var facialHair: String
    /// Part slot → part id, for slots besides hair and facial hair ("horns": "ram").
    public var parts: [String: String]
    public var markings: [String]
    public var markingColor: Vec3?

    public init(race: String = "human", body: Int = 0, sliders: [String: Float] = [:], skin: Vec3? = nil, hair: String = "",
                hairColor: Vec3? = nil, eyeColor: Vec3? = nil, facialHair: String = "", parts: [String: String] = [:],
                markings: [String] = [], markingColor: Vec3? = nil) {
        self.race = race
        self.body = body
        self.sliders = sliders
        self.skin = skin
        self.hair = hair
        self.hairColor = hairColor
        self.eyeColor = eyeColor
        self.facialHair = facialHair
        self.parts = parts
        self.markings = markings
        self.markingColor = markingColor
    }

    private enum CodingKeys: String, CodingKey { case race, body, sliders, skin, hair, hairColor, eyeColor, facialHair, parts, markings, markingColor }

    /// Lenient: a missing or mistyped field reads as its default.
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        func get<T: Decodable>(_ key: CodingKeys, _ fallback: T) -> T { ((try? c.decodeIfPresent(T.self, forKey: key)) ?? nil) ?? fallback }
        func color(_ key: CodingKeys) -> Vec3? { (try? c.decodeIfPresent(Vec3.self, forKey: key)) ?? nil }
        self.init(race: get(.race, "human"), body: get(.body, 0), sliders: get(.sliders, [:]), skin: color(.skin), hair: get(.hair, ""),
                  hairColor: color(.hairColor), eyeColor: color(.eyeColor), facialHair: get(.facialHair, ""), parts: get(.parts, [:]),
                  markings: get(.markings, []), markingColor: color(.markingColor))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(race, forKey: .race)
        try c.encode(body, forKey: .body)
        if !sliders.isEmpty { try c.encode(sliders, forKey: .sliders) }
        try c.encodeIfPresent(skin, forKey: .skin)
        if !hair.isEmpty { try c.encode(hair, forKey: .hair) }
        try c.encodeIfPresent(hairColor, forKey: .hairColor)
        try c.encodeIfPresent(eyeColor, forKey: .eyeColor)
        if !facialHair.isEmpty { try c.encode(facialHair, forKey: .facialHair) }
        if !parts.isEmpty { try c.encode(parts, forKey: .parts) }
        if !markings.isEmpty { try c.encode(markings, forKey: .markings) }
        try c.encodeIfPresent(markingColor, forKey: .markingColor)
    }

    /// The slider's value, 0...1 (0.5 when unset).
    public func slider(_ name: String) -> Float { min(max(sliders[name] ?? 0.5, 0), 1) }

    /// The part chosen for `slot` ("hair" and "facialHair" read their own fields).
    public func part(_ slot: String) -> String {
        switch slot {
        case "hair": hair
        case "facialHair": facialHair
        default: parts[slot] ?? ""
        }
    }

    public mutating func setPart(_ slot: String, _ id: String) {
        switch slot {
        case "hair": hair = id
        case "facialHair": facialHair = id
        default: parts[slot] = id.isEmpty ? nil : id
        }
    }

    // MARK: Compact form

    /// At most this many bytes (`compactBytes`); longer names are cut, extra parts dropped.
    public static let maxCompactSize = 160
    static let compactMagic: UInt8 = 0xA7

    /// A short binary form (sliders and colors quantized to bytes) for a connect token's user
    /// data: magic, version 1, race, body, a bit set of sliders then their values, a bit set of
    /// colors then their RGB, hair, facial hair, parts and markings (strings as a length byte and
    /// UTF-8). At most `maxCompactSize` bytes.
    public var compactBytes: [UInt8] {
        var out: [UInt8] = [Self.compactMagic, 1]
        func string(_ s: String, _ limit: Int = 32) {
            var bytes = Array(s.utf8.prefix(limit))
            while !bytes.isEmpty, String(bytes: bytes, encoding: .utf8) == nil { bytes.removeLast() }
            out.append(UInt8(bytes.count))
            out += bytes
        }
        func byte(_ v: Float) -> UInt8 { UInt8(min(max(v, 0), 1) * 255 + 0.5) }
        string(race)
        out.append(UInt8(min(max(body, 0), 255)))
        let names = Self.sliderNames
        var mask: UInt16 = 0
        for (i, name) in names.enumerated() where sliders[name] != nil { mask |= 1 << UInt16(i) }
        out += [UInt8(mask & 0xFF), UInt8(mask >> 8)]
        for name in names where sliders[name] != nil { out.append(byte(sliders[name]!)) }
        let colors = [skin, hairColor, eyeColor, markingColor]
        var colorMask: UInt8 = 0
        for (i, c) in colors.enumerated() where c != nil { colorMask |= 1 << UInt8(i) }
        out.append(colorMask)
        for c in colors.compactMap({ $0 }) { out += [byte(c.x), byte(c.y), byte(c.z)] }
        string(hair)
        string(facialHair)
        let partList = parts.sorted { $0.key < $1.key }.prefix(6)
        out.append(UInt8(partList.count))
        for (slot, id) in partList { string(slot, 16); string(id, 24) }
        let markingList = markings.prefix(4)
        out.append(UInt8(markingList.count))
        for m in markingList { string(m, 24) }
        // Over the limit (long names): drop markings, then parts, keeping the rest.
        if out.count > Self.maxCompactSize {
            var trimmed = self
            if !trimmed.markings.isEmpty { trimmed.markings = [] } else if !trimmed.parts.isEmpty { trimmed.parts = [:] } else {
                return Array(out.prefix(Self.maxCompactSize))
            }
            return trimmed.compactBytes
        }
        return out
    }

    /// Reads `compactBytes`; nil when they aren't an appearance.
    public init?(compactBytes bytes: [UInt8]) {
        var i = 0
        func u8() -> UInt8? {
            guard i < bytes.count else { return nil }
            defer { i += 1 }
            return bytes[i]
        }
        func string() -> String? {
            guard let n = u8(), i + Int(n) <= bytes.count else { return nil }
            defer { i += Int(n) }
            return String(bytes: bytes[i..<i + Int(n)], encoding: .utf8)
        }
        guard u8() == Self.compactMagic, u8() == 1, let race = string(), let body = u8(), let lo = u8(), let hi = u8() else { return nil }
        var appearance = CharacterAppearance(race: race, body: Int(body))
        let mask = UInt16(lo) | UInt16(hi) << 8
        for (k, name) in Self.sliderNames.enumerated() where mask & (1 << UInt16(k)) != 0 {
            guard let v = u8() else { return nil }
            appearance.sliders[name] = Float(v) / 255
        }
        guard let colorMask = u8() else { return nil }
        var colors: [Vec3?] = [nil, nil, nil, nil]
        for k in 0..<4 where colorMask & (1 << UInt8(k)) != 0 {
            guard let r = u8(), let g = u8(), let b = u8() else { return nil }
            colors[k] = Vec3(Float(r), Float(g), Float(b)) / 255
        }
        (appearance.skin, appearance.hairColor, appearance.eyeColor, appearance.markingColor) = (colors[0], colors[1], colors[2], colors[3])
        guard let hair = string(), let facialHair = string(), let partCount = u8() else { return nil }
        appearance.hair = hair
        appearance.facialHair = facialHair
        for _ in 0..<partCount {
            guard let slot = string(), let id = string() else { return nil }
            appearance.parts[slot] = id
        }
        guard let markingCount = u8() else { return nil }
        for _ in 0..<markingCount {
            guard let id = string() else { return nil }
            appearance.markings.append(id)
        }
        self = appearance
    }

    /// The same appearance after a trip through `compactBytes` (sliders and colors quantized).
    public var quantized: CharacterAppearance { CharacterAppearance(compactBytes: compactBytes) ?? self }
}
