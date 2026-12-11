#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// Races (ACRO_NEEDS 31, Roadmap 18A): what a `CharacterAppearance` may be. A `.race` file (JSON
// under Assets/, or a built-in race: RaceBuiltIns.swift) names the body template and style, its
// body types (base proportions and face shape), the range each slider may move, color palettes,
// parts (hair, facial hair, ears, horns, tusks, tails: mesh builds on bones, scalp caps and
// shells over regions of the body), painted markings, presets and an optional animation graph.
//
// The race id is the file's name in lower case (`Races/Elf.race` → "elf"); a project race wins
// over a built-in one with the same id. The appearance system builds characters from it
// (EngineMeshBuild/CharacterAssembly.swift).

/// Where a slider may go: the final value at slider 0 and 1 (body sliders are proportion
/// multipliers of the template, face sliders shape amounts; the body type's value sits at 0.5).
public struct RaceRange: Codable, Equatable, Sendable {
    public var min: Float
    public var max: Float

    public init(_ min: Float, _ max: Float) {
        self.min = min
        self.max = max
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        let pair = try c.decode([Float].self)
        guard pair.count == 2 else { throw DecodingError.dataCorruptedError(in: c, debugDescription: "a range is [min, max]") }
        self.init(pair[0], pair[1])
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        try c.encode([min, max])
    }

    /// The value at slider position `t` (0...1), `base` at 0.5.
    public func value(at t: Float, base: Float) -> Float {
        let t = Swift.min(Swift.max(t, 0), 1)
        return t < 0.5 ? min + (base - min) * (t * 2) : base + (max - base) * (t * 2 - 1)
    }

    /// The slider position of `value` (inverse of `value(at:base:)`).
    public func position(of value: Float, base: Float) -> Float {
        if value < base { return base - min > 1e-6 ? Swift.max(0, (value - min) / (base - min) * 0.5) : 0.5 }
        return max - base > 1e-6 ? Swift.min(1, 0.5 + (value - base) / (max - base) * 0.5) : 0.5
    }
}

/// One body type of a race: base proportions (the template's multipliers) and face shape.
public struct RaceBodyType: Codable, Equatable, Sendable {
    public var name: String
    public var proportions: CharacterProportions
    /// Face amounts at slider 0.5: eyes, ears, jaw, nose (1: the template), earTips (0: round).
    public var face: [String: Float]
    /// Starting outfit colors (shirt `body`, trousers `legs`, shoes `accent`), sRGB; nil: the race's.
    public var outfit: CharacterColors?

    public init(name: String, proportions: CharacterProportions = CharacterProportions(), face: [String: Float] = [:], outfit: CharacterColors? = nil) {
        self.name = name
        self.proportions = proportions
        self.face = face
        self.outfit = outfit
    }

    private enum CodingKeys: String, CodingKey { case name, proportions, face, outfit }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(name: try c.decodeIfPresent(String.self, forKey: .name) ?? "Body",
                  proportions: try c.decodeIfPresent(CharacterProportions.self, forKey: .proportions) ?? CharacterProportions(),
                  face: try c.decodeIfPresent([String: Float].self, forKey: .face) ?? [:],
                  outfit: try c.decodeIfPresent(CharacterColors.self, forKey: .outfit))
    }

    /// The face amount `name` at slider 0.5.
    public func faceBase(_ name: String) -> Float { face[name] ?? (name == "earTips" ? 0 : 1) }

    /// The value of body or face slider `name` at 0.5.
    public func base(_ slider: String) -> Float {
        switch slider {
        case "build": proportions.width
        case "height", "head", "torso", "arms", "legs", "neck": proportions[slider] ?? 1
        default: faceBase(slider)
        }
    }
}

/// Which race color a part takes.
public enum RacePartColor: String, Codable, CaseIterable, Sendable {
    /// The mesh build's own colors.
    case fixed
    case hair, skin, eyes, marking
}

/// A region of a body part wrapped in a skinned shell: facial hair, fur, scales. Vertices of
/// `part` ("skin") whose heaviest bone is `bone` and that lie inside the box `min`...`max` (in
/// the bone's space, template proportions) are pushed out `thickness` meters along their normals.
public struct RaceShell: Codable, Equatable, Sendable {
    public var part: String
    public var bone: String
    public var min: Vec3
    public var max: Vec3
    public var thickness: Float

    public init(part: String = "skin", bone: String = "head", min: Vec3, max: Vec3, thickness: Float) {
        self.part = part
        self.bone = bone
        self.min = min
        self.max = max
        self.thickness = thickness
    }

    private enum CodingKeys: String, CodingKey { case part, bone, min, max, thickness }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(part: try c.decodeIfPresent(String.self, forKey: .part) ?? "skin", bone: try c.decodeIfPresent(String.self, forKey: .bone) ?? "head",
                  min: try c.decode(Vec3.self, forKey: .min), max: try c.decode(Vec3.self, forKey: .max),
                  thickness: try c.decodeIfPresent(Float.self, forKey: .thickness) ?? 0.01)
    }
}

/// A part a character of the race can wear: hair, facial hair, ears, horns, tusks, a tail…
public struct RacePart: Codable, Equatable, Sendable {
    public var id: String
    public var name: String
    /// "hair", "facialHair", or any other slot ("horns", "ears", "tusks", "tail"). A character
    /// has at most one part per slot.
    public var slot: String
    /// Body type indexes it fits (empty: all).
    public var bodies: [Int]
    /// The bone it hangs on (bone space: template proportions, scaled with the bone).
    public var bone: String
    public var position: Vec3
    /// Euler degrees.
    public var rotation: Vec3
    public var scale: Float
    /// A mesh build in the bone's space, written into the race file.
    public var build: MeshBuild?
    /// A `.meshbuild` asset instead (path under Assets/ or asset:<id>).
    public var asset: String
    /// A `.groom` (fur or hair strands) grown on the part's mesh (needs the project's assets).
    public var groom: String
    /// A cap over the head's scalp this many meters thick (hair; realistic style only).
    public var scalp: Float
    /// Shells over regions of the body (beards, fur).
    public var shells: [RaceShell]
    public var color: RacePartColor
    /// Hidden under helmets that hide hair (default: hair and the slot "ears" of long hair).
    public var hiddenByHelmet: Bool?

    public init(id: String, name: String = "", slot: String, bodies: [Int] = [], bone: String = "head", position: Vec3 = .zero,
                rotation: Vec3 = .zero, scale: Float = 1, build: MeshBuild? = nil, asset: String = "", groom: String = "", scalp: Float = 0,
                shells: [RaceShell] = [], color: RacePartColor = .hair, hiddenByHelmet: Bool? = nil) {
        self.id = id
        self.name = name
        self.slot = slot
        self.bodies = bodies
        self.bone = bone
        self.position = position
        self.rotation = rotation
        self.scale = scale
        self.build = build
        self.asset = asset
        self.groom = groom
        self.scalp = scalp
        self.shells = shells
        self.color = color
        self.hiddenByHelmet = hiddenByHelmet
    }

    private enum CodingKeys: String, CodingKey { case id, name, slot, bodies, bone, position, rotation, scale, build, asset, groom, scalp, shells, color, hiddenByHelmet }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        func get<T: Decodable>(_ key: CodingKeys, _ fallback: T) throws -> T { try c.decodeIfPresent(T.self, forKey: key) ?? fallback }
        self.init(id: try c.decode(String.self, forKey: .id), name: try get(.name, ""), slot: try get(.slot, "hair"), bodies: try get(.bodies, []),
                  bone: try get(.bone, "head"), position: try get(.position, .zero), rotation: try get(.rotation, .zero), scale: try get(.scale, 1),
                  build: try c.decodeIfPresent(MeshBuild.self, forKey: .build), asset: try get(.asset, ""), groom: try get(.groom, ""),
                  scalp: try get(.scalp, 0), shells: try get(.shells, []), color: try get(.color, .hair),
                  hiddenByHelmet: try c.decodeIfPresent(Bool.self, forKey: .hiddenByHelmet))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(id, forKey: .id)
        if !name.isEmpty { try c.encode(name, forKey: .name) }
        try c.encode(slot, forKey: .slot)
        if !bodies.isEmpty { try c.encode(bodies, forKey: .bodies) }
        try c.encode(bone, forKey: .bone)
        if position != .zero { try c.encode(position, forKey: .position) }
        if rotation != .zero { try c.encode(rotation, forKey: .rotation) }
        if scale != 1 { try c.encode(scale, forKey: .scale) }
        try c.encodeIfPresent(build, forKey: .build)
        if !asset.isEmpty { try c.encode(asset, forKey: .asset) }
        if !groom.isEmpty { try c.encode(groom, forKey: .groom) }
        if scalp != 0 { try c.encode(scalp, forKey: .scalp) }
        if !shells.isEmpty { try c.encode(shells, forKey: .shells) }
        try c.encode(color, forKey: .color)
        try c.encodeIfPresent(hiddenByHelmet, forKey: .hiddenByHelmet)
    }

    public var displayName: String { name.isEmpty ? id : name }
    public func fits(body: Int) -> Bool { bodies.isEmpty || bodies.contains(body) }
    /// Whether a helmet that hides hair hides it.
    public var hidesUnderHelmet: Bool { hiddenByHelmet ?? (slot == "hair") }

    /// The part's placement on its bone.
    public var transform: Transform {
        let r = rotation * (.pi / 180)
        let q = Quat(angle: r.y, axis: Vec3(0, 1, 0)) * Quat(angle: r.x, axis: Vec3(1, 0, 0)) * Quat(angle: r.z, axis: Vec3(0, 0, 1))
        return Transform(position: position, rotation: q, scale: Vec3(repeating: scale))
    }
}

/// One spot of a painted marking: an ellipsoid in a bone's space (template proportions).
public struct RaceStroke: Codable, Equatable, Sendable {
    public var bone: String
    public var center: Vec3
    public var radius: Vec3
    /// Mirrored across the character's middle (x → -x) too.
    public var mirror: Bool

    public init(bone: String = "head", center: Vec3, radius: Vec3, mirror: Bool = false) {
        self.bone = bone
        self.center = center
        self.radius = radius
        self.mirror = mirror
    }

    private enum CodingKeys: String, CodingKey { case bone, center, radius, mirror }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let radius: Vec3
        if let r = try? c.decode(Float.self, forKey: .radius) { radius = Vec3(repeating: r) } else {
            radius = try c.decodeIfPresent(Vec3.self, forKey: .radius) ?? Vec3(repeating: 0.02)
        }
        self.init(bone: try c.decodeIfPresent(String.self, forKey: .bone) ?? "head", center: try c.decode(Vec3.self, forKey: .center),
                  radius: radius, mirror: try c.decodeIfPresent(Bool.self, forKey: .mirror) ?? false)
    }

    /// Whether `p` (bone space) is inside the stroke (or its mirror image).
    public func contains(_ p: Vec3) -> Bool {
        func inside(_ c: Vec3) -> Bool {
            let d = (p - c) / pointwiseMax(radius, Vec3(repeating: 1e-5))
            return dot(d, d) <= 1
        }
        return inside(center) || (mirror && inside(Vec3(-center.x, center.y, center.z)))
    }
}

/// Painted markings: skin triangles under the strokes take the marking color (a separate mesh,
/// so it works on skinned bodies, which have no vertex paint).
public struct RaceMarking: Codable, Equatable, Sendable {
    public var id: String
    public var name: String
    /// sRGB; the appearance's `markingColor` wins.
    public var color: Vec3
    /// Body parts painted (default: skin).
    public var parts: [String]
    public var strokes: [RaceStroke]

    public init(id: String, name: String = "", color: Vec3, parts: [String] = ["skin"], strokes: [RaceStroke]) {
        self.id = id
        self.name = name
        self.color = color
        self.parts = parts
        self.strokes = strokes
    }

    private enum CodingKeys: String, CodingKey { case id, name, color, parts, strokes }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(id: try c.decode(String.self, forKey: .id), name: try c.decodeIfPresent(String.self, forKey: .name) ?? "",
                  color: try c.decodeIfPresent(Vec3.self, forKey: .color) ?? Vec3(0.2, 0.2, 0.25),
                  parts: try c.decodeIfPresent([String].self, forKey: .parts) ?? ["skin"], strokes: try c.decodeIfPresent([RaceStroke].self, forKey: .strokes) ?? [])
    }

    public var displayName: String { name.isEmpty ? id : name }
}

/// A ready-made look (the race and body type come from the race and the preset's `body`).
public struct RacePreset: Codable, Equatable, Sendable {
    public var name: String
    public var appearance: CharacterAppearance

    public init(name: String, appearance: CharacterAppearance) {
        self.name = name
        self.appearance = appearance
    }
}

/// A playable race: what `CharacterAppearance`s of it may be and how they are built.
public struct RaceDefinition: Codable, Equatable, Sendable {
    public var name: String
    public var description: String
    public var template: CharacterTemplate
    public var style: CharacterStyle
    public var bodyTypes: [RaceBodyType]
    /// Slider name → its range (sliders left out get a range around each body type's value).
    public var sliders: [String: RaceRange]
    public var skinTones: [Vec3]
    public var hairColors: [Vec3]
    public var eyeColors: [Vec3]
    /// Starting outfit (body: shirt, legs: trousers, accent: shoes), sRGB.
    public var outfit: CharacterColors
    public var parts: [RacePart]
    public var markings: [RaceMarking]
    public var presets: [RacePreset]
    /// An `.animgraph` its characters play (empty: the template's stock clips: idle, walk, run,
    /// jump, attack, die with a locomotion blend on `speed`).
    public var animationGraph: String

    public init(name: String, description: String = "", template: CharacterTemplate = .humanoid, style: CharacterStyle = .realistic,
                bodyTypes: [RaceBodyType] = [RaceBodyType(name: "Broad"), RaceBodyType(name: "Slender")], sliders: [String: RaceRange] = [:],
                skinTones: [Vec3] = [], hairColors: [Vec3] = [], eyeColors: [Vec3] = [], outfit: CharacterColors = CharacterColors(),
                parts: [RacePart] = [], markings: [RaceMarking] = [], presets: [RacePreset] = [], animationGraph: String = "") {
        self.name = name
        self.description = description
        self.template = template
        self.style = style
        self.bodyTypes = bodyTypes
        self.sliders = sliders
        self.skinTones = skinTones
        self.hairColors = hairColors
        self.eyeColors = eyeColors
        self.outfit = outfit
        self.parts = parts
        self.markings = markings
        self.presets = presets
        self.animationGraph = animationGraph
    }

    private enum CodingKeys: String, CodingKey {
        case name, description, template, style, bodyTypes, sliders, skinTones, hairColors, eyeColors, outfit, parts, markings, presets, animationGraph
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        func get<T: Decodable>(_ key: CodingKeys, _ fallback: T) throws -> T { try c.decodeIfPresent(T.self, forKey: key) ?? fallback }
        self.init(name: try get(.name, "Race"), description: try get(.description, ""), template: try get(.template, .humanoid),
                  style: try get(.style, .realistic), bodyTypes: try get(.bodyTypes, [RaceBodyType(name: "Body")]), sliders: try get(.sliders, [:]),
                  skinTones: try get(.skinTones, []), hairColors: try get(.hairColors, []), eyeColors: try get(.eyeColors, []),
                  outfit: try get(.outfit, CharacterColors()), parts: try get(.parts, []), markings: try get(.markings, []),
                  presets: try get(.presets, []), animationGraph: try get(.animationGraph, ""))
    }

    public static func decode(_ data: Data) throws -> RaceDefinition { try AssetJSON.decoder().decode(RaceDefinition.self, from: data) }
    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    // MARK: Ranges and defaults

    /// Default spread of sliders a race leaves out, around the body type's value.
    static func defaultRange(_ slider: String, base: Float) -> RaceRange {
        switch slider {
        case "height": RaceRange(base * 0.92, base * 1.08)
        case "build": RaceRange(base * 0.85, base * 1.2)
        case "head": RaceRange(base * 0.9, base * 1.12)
        case "torso", "arms": RaceRange(base * 0.92, base * 1.08)
        case "legs": RaceRange(base * 0.9, base * 1.1)
        case "neck": RaceRange(base * 0.85, base * 1.2)
        case "earTips": RaceRange(Swift.max(0, base - 0.4), Swift.min(1.5, base + 0.4))
        default: RaceRange(base * 0.8, base * 1.25)
        }
    }

    /// The range of `slider` for body type `body` (the race's, else a default spread).
    public func range(_ slider: String, body: Int) -> RaceRange {
        sliders[slider] ?? Self.defaultRange(slider, base: bodyType(body).base(slider))
    }

    public func bodyType(_ index: Int) -> RaceBodyType {
        bodyTypes.isEmpty ? RaceBodyType(name: "Body") : bodyTypes[Swift.min(Swift.max(index, 0), bodyTypes.count - 1)]
    }

    /// The value of `slider` for `appearance` (its body type's value moved by the slider).
    public func value(_ slider: String, for appearance: CharacterAppearance) -> Float {
        let body = bodyType(appearance.body)
        return range(slider, body: appearance.body).value(at: appearance.slider(slider), base: body.base(slider))
    }

    /// The proportions `appearance` builds with.
    public func proportions(for appearance: CharacterAppearance) -> CharacterProportions {
        var p = bodyType(appearance.body).proportions
        p.height = value("height", for: appearance)
        p.width = value("build", for: appearance)
        p.head = value("head", for: appearance)
        p.torso = value("torso", for: appearance)
        p.arms = value("arms", for: appearance)
        p.legs = value("legs", for: appearance)
        p.neck = value("neck", for: appearance)
        return p.clamped
    }

    /// The face amounts `appearance` builds with (eyes, ears, earTips, jaw, nose).
    public func face(for appearance: CharacterAppearance) -> [String: Float] {
        Dictionary(uniqueKeysWithValues: CharacterAppearance.faceSliders.map { ($0, value($0, for: appearance)) })
    }

    public func part(_ id: String) -> RacePart? { parts.first { $0.id == id } }
    public func parts(slot: String, body: Int) -> [RacePart] { parts.filter { $0.slot == slot && $0.fits(body: body) } }
    public var slots: [String] {
        var seen: [String] = []
        for part in parts where !seen.contains(part.slot) { seen.append(part.slot) }
        return seen
    }
    public func marking(_ id: String) -> RaceMarking? { markings.first { $0.id == id } }

    public var defaultSkin: Vec3 { skinTones.first ?? CharacterTemplate.humanoid.defaultColor(.skin) }
    public var defaultHairColor: Vec3 { hairColors.first ?? Vec3(0.25, 0.17, 0.11) }
    public var defaultEyeColor: Vec3 { eyeColors.first ?? Vec3(0.3, 0.45, 0.65) }

    /// The colors `appearance` builds with (sRGB): skin, hair, eyes, marking, outfit.
    public func colors(for appearance: CharacterAppearance) -> (skin: Vec3, hair: Vec3, eyes: Vec3, marking: Vec3?, outfit: CharacterColors) {
        let body = bodyType(appearance.body)
        var outfit = outfit
        if let o = body.outfit {
            outfit.body = o.body ?? outfit.body
            outfit.legs = o.legs ?? outfit.legs
            outfit.accent = o.accent ?? outfit.accent
        }
        return (appearance.skin ?? defaultSkin, appearance.hairColor ?? defaultHairColor, appearance.eyeColor ?? defaultEyeColor,
                appearance.markingColor, outfit)
    }

    /// A new appearance of this race: its first preset for `body`, else the defaults.
    public func defaultAppearance(id: String, body: Int = 0) -> CharacterAppearance {
        if let preset = presets.first(where: { $0.appearance.body == body }) ?? presets.first {
            var a = preset.appearance
            a.race = id
            a.body = Swift.min(Swift.max(body, 0), Swift.max(bodyTypes.count - 1, 0))
            return validated(a, id: id).appearance
        }
        var a = CharacterAppearance(race: id, body: body)
        a.hair = parts(slot: "hair", body: body).first?.id ?? ""
        return validated(a, id: id).appearance
    }

    // MARK: Validation

    /// `appearance` made valid for this race (body type in range, sliders 0...1 and known,
    /// parts and markings the race has and the body fits, colors 0...1) and what was changed.
    public func validated(_ appearance: CharacterAppearance, id: String) -> (appearance: CharacterAppearance, problems: [String]) {
        var a = appearance
        var problems: [String] = []
        if a.race != id { problems.append("race '\(a.race)' is not '\(id)'"); a.race = id }
        if a.body < 0 || a.body >= Swift.max(bodyTypes.count, 1) {
            problems.append("body type \(a.body) isn't 0...\(Swift.max(bodyTypes.count - 1, 0))")
            a.body = Swift.min(Swift.max(a.body, 0), Swift.max(bodyTypes.count - 1, 0))
        }
        for (name, value) in a.sliders.sorted(by: { $0.key < $1.key }) {
            if !CharacterAppearance.sliderNames.contains(name) {
                problems.append("no slider '\(name)'")
                a.sliders[name] = nil
            } else if !value.isFinite || value < 0 || value > 1 {
                problems.append("slider '\(name)' is \(value), not 0...1")
                a.sliders[name] = value.isFinite ? Swift.min(Swift.max(value, 0), 1) : nil
            }
        }
        func color(_ c: inout Vec3?, _ what: String) {
            guard let v = c else { return }
            if !(v.x.isFinite && v.y.isFinite && v.z.isFinite) || v.min() < 0 || v.max() > 1 {
                problems.append("\(what) color isn't 0...1")
                c = v.x.isFinite && v.y.isFinite && v.z.isFinite ? pointwiseMin(pointwiseMax(v, Vec3(repeating: 0)), Vec3(repeating: 1)) : nil
            }
        }
        color(&a.skin, "skin")
        color(&a.hairColor, "hair")
        color(&a.eyeColor, "eye")
        color(&a.markingColor, "marking")
        var slots = Set(["hair", "facialHair"])
        for slot in a.parts.keys { slots.insert(slot) }
        for slot in slots.sorted() {
            let id = a.part(slot)
            guard !id.isEmpty else { continue }
            if let part = part(id), part.slot == slot, part.fits(body: a.body) { continue }
            problems.append(part(id) == nil ? "no \(slot) part '\(id)'" : "part '\(id)' isn't a \(slot) for body type \(a.body)")
            a.setPart(slot, "")
        }
        var seen = Set<String>()
        a.markings = a.markings.filter { m in
            guard marking(m) != nil else { problems.append("no marking '\(m)'"); return false }
            return seen.insert(m).inserted
        }
        return (a, problems)
    }

    /// Problems with the race itself (import warnings, `race.get`).
    public var problems: [String] {
        var result: [String] = []
        if bodyTypes.isEmpty { result.append("no body types") }
        if template != .humanoid { result.append("only the humanoid template gets equipment regions, face sliders and markings") }
        let bones = Set(CharacterRig(template: template).bones.map(\.name))
        for (name, range) in sliders.sorted(by: { $0.key < $1.key }) {
            if !CharacterAppearance.sliderNames.contains(name) { result.append("sliders: no slider '\(name)' (\(CharacterAppearance.sliderNames.joined(separator: ", ")))") }
            if !(range.min <= range.max) { result.append("sliders.\(name): min \(range.min) is above max \(range.max)") }
            for (i, body) in bodyTypes.enumerated() {
                let base = body.base(name)
                if base < range.min - 1e-4 || base > range.max + 1e-4 {
                    result.append("sliders.\(name): body type \(i) ('\(body.name)') sits at \(base), outside \(range.min)...\(range.max)")
                }
            }
        }
        for (i, body) in bodyTypes.enumerated() {
            for key in body.face.keys.sorted() where !CharacterAppearance.faceSliders.contains(key) {
                result.append("bodyTypes[\(i)].face: no face slider '\(key)'")
            }
        }
        var ids = Set<String>()
        for part in parts {
            if !ids.insert(part.id).inserted { result.append("parts: '\(part.id)' is listed twice") }
            if !bones.contains(part.bone) { result.append("part '\(part.id)': no bone '\(part.bone)'") }
            if part.build == nil, part.asset.isEmpty, part.scalp <= 0, part.shells.isEmpty {
                result.append("part '\(part.id)' has no build, asset, scalp or shells: it shows nothing")
            }
            if !part.asset.isEmpty, !part.asset.hasPrefix(AssetReference.scheme), !part.asset.lowercased().hasSuffix(".meshbuild") {
                result.append("part '\(part.id)': '\(part.asset)' isn't a .meshbuild")
            }
            if part.scalp > 0, style != .realistic { result.append("part '\(part.id)': a scalp cap needs the realistic style") }
            for shell in part.shells where !bones.contains(shell.bone) { result.append("part '\(part.id)': shell bone '\(shell.bone)' doesn't exist") }
            for b in part.bodies where b < 0 || b >= bodyTypes.count { result.append("part '\(part.id)': no body type \(b)") }
        }
        var markingIDs = Set<String>()
        for marking in markings {
            if !markingIDs.insert(marking.id).inserted { result.append("markings: '\(marking.id)' is listed twice") }
            if marking.strokes.isEmpty { result.append("marking '\(marking.id)' has no strokes") }
            for stroke in marking.strokes where !bones.contains(stroke.bone) { result.append("marking '\(marking.id)': no bone '\(stroke.bone)'") }
        }
        for (i, preset) in presets.enumerated() {
            var a = preset.appearance
            a.race = "-"
            for problem in validated(a, id: "-").problems where !problem.hasPrefix("race ") {
                result.append("presets[\(i)] '\(preset.name)': \(problem)")
            }
        }
        for (what, palette) in [("skinTones", skinTones), ("hairColors", hairColors), ("eyeColors", eyeColors)] {
            if palette.contains(where: { $0.min() < 0 || $0.max() > 1 }) { result.append("\(what): colors are sRGB 0...1") }
        }
        if !animationGraph.isEmpty, !animationGraph.hasPrefix(AssetReference.scheme), !animationGraph.lowercased().hasSuffix(".animgraph") {
            result.append("animationGraph '\(animationGraph)' isn't an .animgraph")
        }
        return result
    }
}

/// Races by id: the built-in ones (RaceBuiltIns.swift) and a project's `.race` files over them.
public struct RaceLibrary: Sendable {
    public var races: [String: RaceDefinition]

    public init(_ races: [String: RaceDefinition] = RaceLibrary.builtIn) { self.races = races }

    public subscript(id: String) -> RaceDefinition? { races[id.lowercased()] }
    /// Ids in display order: the built-in order, then others by name.
    public var ids: [String] {
        let builtIn = RaceLibrary.builtInOrder.filter { races[$0] != nil }
        return builtIn + races.keys.filter { !builtIn.contains($0) }.sorted()
    }

    /// The race id of a `.race` path ("Races/Elf.race" → "elf").
    public static func id(forPath path: String) -> String {
        path.pathLastComponent.pathDeletingExtension.lowercased()
    }
}

/// Imports a `.race` file: checks that it decodes and warns about its problems and missing
/// assets. It has no objects; games read it as written (cooked packs keep it).
public struct RaceImporter: AssetImporter {
    public init() {}

    public var name: String { "race" }
    public var fileExtensions: [String] { ["race"] }
    public var version: Int { 1 }

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        let race: RaceDefinition
        do { race = try RaceDefinition.decode(context.data()) } catch {
            throw AssetError.unreadable("not a race: \(AbilityDefinition.describe(error))")
        }
        for problem in race.problems { context.warn(problem) }
        let paths = context.assetsByPath
        for part in race.parts {
            for value in [part.asset, part.groom] where !value.isEmpty && !DataTableImporter.exists(value, in: paths) {
                context.warn("part '\(part.id)': no asset '\(value)'")
            }
        }
        if !race.animationGraph.isEmpty, !DataTableImporter.exists(race.animationGraph, in: paths) {
            context.warn("no animation graph '\(race.animationGraph)'")
        }
        return ImportedAsset()
    }
}

extension AssetDatabase {
    public func isRace(_ id: AssetID) -> Bool { record(id)?.importer == RaceImporter().name }

    /// The `.race` asset `id` (nil if it isn't one or can't be read). Works in a cooked pack too.
    public func raceContents(of id: AssetID) -> RaceDefinition? {
        guard isRace(id), let data = try? fileData(of: id) else { return nil }
        return try? RaceDefinition.decode(data)
    }

    /// The built-in races with the project's `.race` files over them (by id: the file name).
    public func raceLibrary() -> RaceLibrary {
        var library = RaceLibrary()
        for record in allRecords where record.importer == RaceImporter().name {
            if let race = raceContents(of: record.id) { library.races[RaceLibrary.id(forPath: record.path)] = race }
        }
        return library
    }

    /// Writes `race` to a new `.race` file at `path` and imports it. Returns its id.
    @discardableResult
    public func createRace(_ race: RaceDefinition, at path: String) throws -> AssetID {
        let path = try Self.validated(path)
        let url = project.url(forAssetPath: path)
        if FileManager.default.fileExists(atPath: url.path) { throw AssetFileError.exists(path) }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try race.fileData().write(to: url, options: .engineAtomic)
        refresh()
        guard let id = id(forPath: path) else { throw AssetError.noSuchAsset(path) }
        return id
    }

    /// Problems with `race`, with its asset references checked against the project.
    public func raceProblems(_ race: RaceDefinition) -> [String] {
        var result = race.problems
        for part in race.parts {
            for value in [part.asset, part.groom] where !value.isEmpty && assetID(forTableValue: value) == nil {
                result.append("part '\(part.id)': no asset '\(value)'")
            }
        }
        if !race.animationGraph.isEmpty, assetID(forTableValue: race.animationGraph) == nil { result.append("no animation graph '\(race.animationGraph)'") }
        return result
    }
}
