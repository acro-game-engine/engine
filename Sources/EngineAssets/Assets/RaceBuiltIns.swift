#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay

// The built-in races: eight placeholder races with two body types each, all from the humanoid
// template's realistic body, told apart by proportions, face shape, colors and parts (stylized:
// larger heads and eyes than the template). `race.new {from}` writes one as a `.race` file to
// change. Bone-space numbers are for the template's head (the head bone's origin at the top of
// the neck; eyes at y 0.124, z 0.071; ears at x ±0.073, y 0.106; chin at y 0.016, z 0.085).

extension RaceLibrary {
    /// Built-in races by id.
    public static let builtIn: [String: RaceDefinition] = Dictionary(uniqueKeysWithValues: builtInOrder.map { ($0, BuiltInRaces.make($0)) })
    public static let builtInOrder = ["human", "elf", "dwarf", "orc", "halfling", "troll", "beastkin", "draconid"]
}

enum BuiltInRaces {
    static func c(_ r: Float, _ g: Float, _ b: Float) -> Vec3 { Vec3(r, g, b) }

    // MARK: Parts

    static func part(_ name: String, _ shape: MeshBuildShape, at position: Vec3, size: Vec3, rotation: Vec3 = .zero, color: Vec3 = Vec3(0.8, 0.8, 0.8),
                     roughness: Float = 0.7, mirror: Bool = false, path: [Vec3]? = nil, radius: Float? = nil, radii: [Float]? = nil) -> MeshBuildPart {
        MeshBuildPart(name: name, shape: shape, position: position, rotation: rotation, size: size, segments: 20, color: color, roughness: roughness,
                      mirror: mirror ? [.x] : nil, path: path, radius: radius, radii: radii)
    }

    static func build(_ parts: MeshBuildPart...) -> MeshBuild { MeshBuild(parts: parts) }

    static let hairColorTag = Vec3(0.8, 0.8, 0.8)

    static func hairParts(curly: Bool = false) -> [RacePart] {
        var parts = [
            RacePart(id: "short", name: "Short", slot: "hair", scalp: 0.008),
            RacePart(id: "buzz", name: "Buzzed", slot: "hair", scalp: 0.0035),
            RacePart(id: "long", name: "Long", slot: "hair", build: build(
                part("Back", .sphere, at: Vec3(0, 0.08, -0.075), size: Vec3(0.18, 0.28, 0.1))),
                scalp: 0.009),
            RacePart(id: "bun", name: "Bun", slot: "hair", build: build(part("Bun", .sphere, at: Vec3(0, 0.215, -0.1), size: Vec3(repeating: 0.09))),
                     scalp: 0.008),
            RacePart(id: "ponytail", name: "Ponytail", slot: "hair", build: build(
                part("Tail", .sweep, at: .zero, size: Vec3(1, 1, 1), path: [Vec3(0, 0.17, -0.105), Vec3(0, 0.12, -0.15), Vec3(0, 0.0, -0.16), Vec3(0, -0.1, -0.14)],
                     radius: 0.03, radii: [1, 1.1, 0.8, 0.3])), scalp: 0.008),
            RacePart(id: "mohawk", name: "Crest", slot: "hair", build: build(
                part("Crest", .sweep, at: .zero, size: Vec3(1, 1, 1), path: [Vec3(0, 0.215, 0.07), Vec3(0, 0.265, 0.0), Vec3(0, 0.255, -0.07), Vec3(0, 0.2, -0.13)],
                     radius: 0.024, radii: [0.6, 1, 1, 0.5])), scalp: 0.0025),
        ]
        if curly {
            var curls: [MeshBuildPart] = []
            for (i, p) in [Vec3(0.05, 0.22, 0.04), Vec3(-0.05, 0.22, 0.04), Vec3(0, 0.25, 0.0), Vec3(0.07, 0.19, -0.05), Vec3(-0.07, 0.19, -0.05),
                           Vec3(0, 0.23, -0.08), Vec3(0.045, 0.16, -0.11), Vec3(-0.045, 0.16, -0.11), Vec3(0.08, 0.14, 0.0), Vec3(-0.08, 0.14, 0.0)].enumerated() {
                curls.append(part("Curl\(i)", .sphere, at: p, size: Vec3(repeating: 0.06)))
            }
            parts.append(RacePart(id: "curly", name: "Curly", slot: "hair", build: MeshBuild(parts: curls), scalp: 0.012))
        }
        return parts
    }

    static let beardBox = (min: Vec3(-0.085, -0.02, -0.012), max: Vec3(0.085, 0.073, 0.14))

    static func facialHairParts(big: Bool = false) -> [RacePart] {
        var parts = [
            RacePart(id: "stubble", name: "Stubble", slot: "facialHair",
                     shells: [RaceShell(min: beardBox.min, max: beardBox.max, thickness: 0.0022)]),
            RacePart(id: "beard", name: "Beard", slot: "facialHair",
                     shells: [RaceShell(min: beardBox.min, max: beardBox.max, thickness: 0.011)]),
            RacePart(id: "mustache", name: "Mustache", slot: "facialHair", build: build(
                part("Mustache", .sweep, at: .zero, size: Vec3(1, 1, 1),
                     path: [Vec3(-0.032, 0.058, 0.094), Vec3(-0.016, 0.068, 0.106), Vec3(0, 0.07, 0.109), Vec3(0.016, 0.068, 0.106), Vec3(0.032, 0.058, 0.094)],
                     radius: 0.0065, radii: [0.4, 1, 1, 1, 0.4]))),
        ]
        if big {
            parts.append(RacePart(id: "greatBeard", name: "Great Beard", slot: "facialHair", build: build(
                part("Beard", .sphere, at: Vec3(0, -0.035, 0.08), size: Vec3(0.13, 0.16, 0.085)),
                part("Braid", .sweep, at: .zero, size: Vec3(1, 1, 1), path: [Vec3(0, -0.08, 0.1), Vec3(0, -0.15, 0.11), Vec3(0, -0.22, 0.1)],
                     radius: 0.018, radii: [1, 0.85, 0.5])),
                shells: [RaceShell(min: beardBox.min, max: beardBox.max, thickness: 0.018)]))
        }
        return parts
    }

    static func tusks(_ id: String, size: Float, color: Vec3 = Vec3(0.93, 0.89, 0.78)) -> RacePart {
        RacePart(id: id, name: size > 1.2 ? "Great Tusks" : "Tusks", slot: "tusks", build: build(
            part("Tusk", .cone, at: Vec3(0.022, 0.043 + 0.012 * size, 0.086), size: Vec3(0.012, 0.032, 0.012) * size, rotation: Vec3(-14, 0, -12),
                 color: color, roughness: 0.4, mirror: true)), color: .fixed)
    }

    static func ears(_ id: String, name: String) -> RacePart {
        RacePart(id: id, name: name, slot: "ears", build: build(
            part("Ear", .cone, at: Vec3(0.05, 0.228, -0.015), size: Vec3(0.058, 0.08, 0.026), rotation: Vec3(0, 0, -24), mirror: true)),
            color: .skin, hiddenByHelmet: true)
    }

    static func tail(_ id: String, name: String, thickness: Float, length: Float) -> RacePart {
        RacePart(id: id, name: name, slot: "tail", bone: "hips", build: build(
            part("Tail", .sweep, at: .zero, size: Vec3(1, 1, 1),
                 path: [Vec3(0, -0.02, -0.09), Vec3(0, -0.14, -0.2) * length, Vec3(0, -0.34, -0.26) * length, Vec3(0, -0.5, -0.2) * length],
                 radius: thickness, radii: [1, 0.85, 0.6, 0.2])), color: .skin)
    }

    static func horns(_ id: String, name: String, curl: Float, color: Vec3) -> RacePart {
        RacePart(id: id, name: name, slot: "horns", build: build(
            part("Horn", .sweep, at: .zero, size: Vec3(1, 1, 1), color: color, roughness: 0.45, mirror: true,
                 path: [Vec3(0.04, 0.2, 0.035), Vec3(0.075, 0.255, -0.015), Vec3(0.09, 0.265 - 0.03 * curl, -0.09), Vec3(0.08, 0.23 - 0.06 * curl, -0.15)],
                 radius: 0.021, radii: [1, 0.75, 0.45, 0.1])), color: .fixed)
    }

    // MARK: Markings

    static func marking(_ id: String, _ name: String, _ color: Vec3, _ strokes: [RaceStroke]) -> RaceMarking {
        RaceMarking(id: id, name: name, color: color, strokes: strokes)
    }

    static let warPaint = marking("warPaint", "War Paint", Vec3(0.75, 0.12, 0.1), [RaceStroke(center: Vec3(0, 0.126, 0.072), radius: Vec3(0.085, 0.011, 0.05))])
    static let browMark = marking("browMark", "Brow Mark", Vec3(0.2, 0.3, 0.75), [RaceStroke(center: Vec3(0, 0.168, 0.084), radius: Vec3(0.009, 0.024, 0.03))])
    static let cheekLines = marking("cheekLines", "Cheek Lines", Vec3(0.2, 0.25, 0.6),
                                    [RaceStroke(center: Vec3(0.05, 0.088, 0.06), radius: Vec3(0.006, 0.028, 0.04), mirror: true)])
    static let freckles = marking("freckles", "Freckles", Vec3(0.55, 0.33, 0.2), [
        RaceStroke(center: Vec3(0.03, 0.1, 0.09), radius: Vec3(repeating: 0.004), mirror: true),
        RaceStroke(center: Vec3(0.045, 0.095, 0.08), radius: Vec3(repeating: 0.0035), mirror: true),
        RaceStroke(center: Vec3(0.022, 0.09, 0.096), radius: Vec3(repeating: 0.0033), mirror: true),
        RaceStroke(center: Vec3(0.012, 0.104, 0.1), radius: Vec3(repeating: 0.003), mirror: true),
        RaceStroke(center: Vec3(0.052, 0.108, 0.072), radius: Vec3(repeating: 0.0035), mirror: true),
    ])
    static let stripes = marking("stripes", "Stripes", Vec3(0.2, 0.14, 0.1), [
        RaceStroke(center: Vec3(0, 0.19, 0.085), radius: Vec3(0.008, 0.035, 0.05)),
        RaceStroke(center: Vec3(0.03, 0.185, 0.08), radius: Vec3(0.006, 0.03, 0.05), mirror: true),
        RaceStroke(center: Vec3(0.062, 0.1, 0.05), radius: Vec3(0.03, 0.005, 0.04), mirror: true),
        RaceStroke(center: Vec3(0.062, 0.085, 0.045), radius: Vec3(0.028, 0.0045, 0.04), mirror: true),
    ])
    static let scales = marking("scales", "Scales", Vec3(0.3, 0.12, 0.1), [
        RaceStroke(center: Vec3(0.05, 0.14, 0.06), radius: Vec3(0.02, 0.035, 0.04), mirror: true),
        RaceStroke(center: Vec3(0, 0.2, 0.06), radius: Vec3(0.03, 0.03, 0.05)),
        RaceStroke(bone: "neck", center: Vec3(0, 0.02, 0.04), radius: Vec3(0.04, 0.05, 0.04)),
    ])
    static let clanMark = marking("clanMark", "Clan Mark", Vec3(0.15, 0.3, 0.55), [
        RaceStroke(center: Vec3(0, 0.165, 0.085), radius: Vec3(0.03, 0.008, 0.03)),
        RaceStroke(center: Vec3(0, 0.15, 0.09), radius: Vec3(0.007, 0.02, 0.03)),
    ])

    // MARK: Races

    static func preset(_ name: String, body: Int, skin: Vec3, hair: String, hairColor: Vec3, eyes: Vec3, facialHair: String = "",
                       parts: [String: String] = [:], markings: [String] = [], sliders: [String: Float] = [:]) -> RacePreset {
        RacePreset(name: name, appearance: CharacterAppearance(race: "", body: body, sliders: sliders, skin: skin, hair: hair, hairColor: hairColor,
                                                               eyeColor: eyes, facialHair: facialHair, parts: parts, markings: markings))
    }

    static func make(_ id: String) -> RaceDefinition {
        // Stylized faces: larger eyes than the template everywhere.
        func body(_ name: String, _ p: CharacterProportions, _ face: [String: Float]) -> RaceBodyType {
            var f = face
            f["eyes"] = f["eyes"] ?? 1.18
            return RaceBodyType(name: name, proportions: p, face: f)
        }
        switch id {
        case "human":
            let skin = [c(0.96, 0.8, 0.69), c(0.89, 0.68, 0.55), c(0.78, 0.57, 0.42), c(0.63, 0.44, 0.31), c(0.45, 0.3, 0.21), c(0.32, 0.21, 0.15)]
            let hair = [c(0.16, 0.1, 0.07), c(0.05, 0.04, 0.04), c(0.45, 0.3, 0.15), c(0.85, 0.7, 0.4), c(0.6, 0.22, 0.1), c(0.72, 0.72, 0.72)]
            let eyes = [c(0.3, 0.45, 0.65), c(0.35, 0.22, 0.12), c(0.3, 0.5, 0.3), c(0.45, 0.4, 0.3)]
            return RaceDefinition(
                name: "Human", description: "Adaptable folk of the river kingdoms.",
                bodyTypes: [body("Broad", CharacterProportions(height: 1, head: 1.08, width: 1.08), [:]),
                            body("Slender", CharacterProportions(height: 0.95, head: 1.1, width: 0.9, legs: 1.03, neck: 1.05), ["jaw": 0.9, "nose": 0.9])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.3, 0.42, 0.62), legs: c(0.32, 0.27, 0.22), accent: c(0.25, 0.17, 0.11)),
                parts: hairParts() + facialHairParts(), markings: [freckles],
                presets: [preset("Farmhand", body: 0, skin: skin[1], hair: "short", hairColor: hair[0], eyes: eyes[1], facialHair: "beard"),
                          preset("Sailor", body: 0, skin: skin[4], hair: "buzz", hairColor: hair[1], eyes: eyes[1], facialHair: "stubble"),
                          preset("Scholar", body: 1, skin: skin[0], hair: "bun", hairColor: hair[4], eyes: eyes[2], markings: ["freckles"]),
                          preset("Ranger", body: 1, skin: skin[3], hair: "ponytail", hairColor: hair[0], eyes: eyes[3])])
        case "elf":
            let skin = [c(0.97, 0.88, 0.8), c(0.93, 0.8, 0.66), c(0.8, 0.77, 0.88), c(0.62, 0.55, 0.7)]
            let hair = [c(0.9, 0.9, 0.94), c(0.93, 0.8, 0.5), c(0.12, 0.12, 0.2), c(0.55, 0.2, 0.12)]
            let eyes = [c(0.55, 0.35, 0.75), c(0.2, 0.6, 0.6), c(0.8, 0.65, 0.25)]
            return RaceDefinition(
                name: "Elf", description: "Long-lived, tall and fine-boned, with swept ears.",
                bodyTypes: [body("Broad", CharacterProportions(height: 1.06, head: 1.0, torso: 1.02, width: 0.94, legs: 1.08, neck: 1.12),
                                 ["ears": 1.25, "earTips": 0.9, "jaw": 0.92, "eyes": 1.25]),
                            body("Slender", CharacterProportions(height: 1.02, head: 1.02, width: 0.84, legs: 1.1, neck: 1.15),
                                 ["ears": 1.2, "earTips": 1.0, "jaw": 0.85, "nose": 0.85, "eyes": 1.3])],
                sliders: ["earTips": RaceRange(0.5, 1.4)],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.26, 0.5, 0.36), legs: c(0.42, 0.38, 0.3), accent: c(0.35, 0.3, 0.22)),
                parts: hairParts(), markings: [browMark, cheekLines],
                presets: [preset("Warden", body: 0, skin: skin[1], hair: "long", hairColor: hair[1], eyes: eyes[1]),
                          preset("Moonborn", body: 0, skin: skin[3], hair: "short", hairColor: hair[0], eyes: eyes[0], markings: ["browMark"]),
                          preset("Seer", body: 1, skin: skin[0], hair: "long", hairColor: hair[0], eyes: eyes[0], markings: ["cheekLines"]),
                          preset("Archer", body: 1, skin: skin[2], hair: "ponytail", hairColor: hair[2], eyes: eyes[2])])
        case "dwarf":
            let skin = [c(0.9, 0.7, 0.58), c(0.8, 0.58, 0.45), c(0.62, 0.42, 0.3), c(0.48, 0.33, 0.24)]
            let hair = [c(0.62, 0.24, 0.1), c(0.8, 0.45, 0.2), c(0.08, 0.06, 0.05), c(0.82, 0.8, 0.76), c(0.35, 0.22, 0.12)]
            let eyes = [c(0.35, 0.22, 0.12), c(0.3, 0.45, 0.6), c(0.4, 0.42, 0.45)]
            return RaceDefinition(
                name: "Dwarf", description: "Stout miners and smiths of the deep halls.",
                bodyTypes: [body("Broad", CharacterProportions(height: 0.78, head: 1.16, torso: 1.06, width: 1.38, arms: 0.95, legs: 0.76),
                                 ["jaw": 1.2, "nose": 1.3]),
                            body("Slender", CharacterProportions(height: 0.75, head: 1.18, torso: 1.02, width: 1.22, arms: 0.95, legs: 0.78),
                                 ["jaw": 1.05, "nose": 1.15, "eyes": 1.25])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.55, 0.22, 0.16), legs: c(0.3, 0.26, 0.22), accent: c(0.2, 0.14, 0.1)),
                parts: hairParts() + facialHairParts(big: true), markings: [clanMark],
                presets: [preset("Smith", body: 0, skin: skin[1], hair: "short", hairColor: hair[0], eyes: eyes[0], facialHair: "greatBeard"),
                          preset("Miner", body: 0, skin: skin[2], hair: "buzz", hairColor: hair[2], eyes: eyes[2], facialHair: "beard", markings: ["clanMark"]),
                          preset("Brewer", body: 1, skin: skin[0], hair: "bun", hairColor: hair[1], eyes: eyes[1]),
                          preset("Runecarver", body: 1, skin: skin[3], hair: "ponytail", hairColor: hair[3], eyes: eyes[0], markings: ["clanMark"])])
        case "orc":
            let skin = [c(0.42, 0.58, 0.3), c(0.35, 0.48, 0.25), c(0.52, 0.56, 0.36), c(0.4, 0.44, 0.32), c(0.55, 0.45, 0.35)]
            let hair = [c(0.06, 0.05, 0.05), c(0.25, 0.18, 0.12), c(0.7, 0.68, 0.64)]
            let eyes = [c(0.75, 0.25, 0.1), c(0.85, 0.7, 0.2), c(0.35, 0.22, 0.12)]
            return RaceDefinition(
                name: "Orc", description: "Broad-shouldered clans of the steppe.",
                bodyTypes: [body("Broad", CharacterProportions(height: 1.08, head: 1.04, torso: 1.08, width: 1.36, arms: 1.08, neck: 1.15),
                                 ["jaw": 1.3, "nose": 1.18, "earTips": 0.45, "eyes": 1.08]),
                            body("Slender", CharacterProportions(height: 1.0, head: 1.06, torso: 1.02, width: 1.15, arms: 1.05, neck: 1.08),
                                 ["jaw": 1.15, "nose": 1.1, "earTips": 0.5])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.45, 0.32, 0.2), legs: c(0.22, 0.2, 0.18), accent: c(0.18, 0.12, 0.08)),
                parts: hairParts() + [tusks("tusks", size: 1), tusks("greatTusks", size: 1.6)], markings: [warPaint],
                presets: [preset("Warlord", body: 0, skin: skin[0], hair: "mohawk", hairColor: hair[0], eyes: eyes[0], parts: ["tusks": "greatTusks"],
                                 markings: ["warPaint"]),
                          preset("Hunter", body: 0, skin: skin[3], hair: "ponytail", hairColor: hair[1], eyes: eyes[1], parts: ["tusks": "tusks"]),
                          preset("Shaman", body: 1, skin: skin[1], hair: "long", hairColor: hair[2], eyes: eyes[1], parts: ["tusks": "tusks"],
                                 markings: ["warPaint"]),
                          preset("Scout", body: 1, skin: skin[4], hair: "bun", hairColor: hair[0], eyes: eyes[2], parts: ["tusks": "tusks"])])
        case "halfling":
            let skin = [c(0.95, 0.78, 0.65), c(0.86, 0.64, 0.5), c(0.68, 0.48, 0.34), c(0.5, 0.34, 0.24)]
            let hair = [c(0.4, 0.24, 0.12), c(0.7, 0.4, 0.18), c(0.2, 0.13, 0.08), c(0.88, 0.75, 0.48)]
            let eyes = [c(0.35, 0.25, 0.15), c(0.3, 0.5, 0.35), c(0.35, 0.5, 0.7)]
            return RaceDefinition(
                name: "Halfling", description: "Small, round-faced hill folk.",
                bodyTypes: [body("Broad", CharacterProportions(height: 0.66, head: 1.3, width: 1.14, arms: 0.96, legs: 0.86),
                                 ["eyes": 1.35, "ears": 1.18, "earTips": 0.35, "nose": 0.95]),
                            body("Slender", CharacterProportions(height: 0.64, head: 1.32, width: 1.0, arms: 0.96, legs: 0.9),
                                 ["eyes": 1.4, "ears": 1.15, "earTips": 0.4, "nose": 0.85, "jaw": 0.9])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.75, 0.6, 0.3), legs: c(0.35, 0.45, 0.3), accent: c(0.4, 0.28, 0.18)),
                parts: hairParts(curly: true) + facialHairParts(), markings: [freckles],
                presets: [preset("Burrower", body: 0, skin: skin[1], hair: "curly", hairColor: hair[0], eyes: eyes[0], markings: ["freckles"]),
                          preset("Cook", body: 0, skin: skin[2], hair: "short", hairColor: hair[2], eyes: eyes[1], facialHair: "mustache"),
                          preset("Gardener", body: 1, skin: skin[0], hair: "curly", hairColor: hair[1], eyes: eyes[2], markings: ["freckles"]),
                          preset("Courier", body: 1, skin: skin[3], hair: "ponytail", hairColor: hair[3], eyes: eyes[0])])
        case "troll":
            let skin = [c(0.35, 0.55, 0.7), c(0.3, 0.62, 0.6), c(0.45, 0.5, 0.66), c(0.55, 0.45, 0.66)]
            let hair = [c(0.82, 0.25, 0.15), c(0.9, 0.9, 0.88), c(0.25, 0.6, 0.3), c(0.12, 0.1, 0.14)]
            let eyes = [c(0.95, 0.8, 0.2), c(0.95, 0.45, 0.15)]
            return RaceDefinition(
                name: "Troll", description: "Lanky jungle tribes with long arms and great tusks.",
                bodyTypes: [body("Broad", CharacterProportions(height: 1.12, head: 0.98, torso: 1.04, width: 1.12, arms: 1.22, legs: 1.04, neck: 1.2),
                                 ["ears": 1.35, "earTips": 1.0, "nose": 1.4, "jaw": 1.1, "eyes": 1.1]),
                            body("Slender", CharacterProportions(height: 1.06, head: 1.0, width: 0.98, arms: 1.2, legs: 1.06, neck: 1.18),
                                 ["ears": 1.3, "earTips": 1.0, "nose": 1.3, "jaw": 0.95])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.7, 0.5, 0.25), legs: c(0.35, 0.22, 0.3), accent: c(0.3, 0.2, 0.12)),
                parts: hairParts() + [tusks("tusks", size: 1.3), tusks("greatTusks", size: 2.0)], markings: [cheekLines, warPaint],
                presets: [preset("Witch Doctor", body: 0, skin: skin[0], hair: "mohawk", hairColor: hair[0], eyes: eyes[0], parts: ["tusks": "greatTusks"],
                                 markings: ["cheekLines"]),
                          preset("Headhunter", body: 0, skin: skin[1], hair: "ponytail", hairColor: hair[2], eyes: eyes[1], parts: ["tusks": "tusks"]),
                          preset("Oracle", body: 1, skin: skin[3], hair: "long", hairColor: hair[1], eyes: eyes[0], parts: ["tusks": "tusks"],
                                 markings: ["warPaint"]),
                          preset("Runner", body: 1, skin: skin[2], hair: "mohawk", hairColor: hair[3], eyes: eyes[1], parts: ["tusks": "tusks"])])
        case "beastkin":
            let skin = [c(0.85, 0.62, 0.35), c(0.6, 0.58, 0.56), c(0.92, 0.9, 0.86), c(0.24, 0.21, 0.2), c(0.9, 0.5, 0.2)]
            let hair = [c(0.95, 0.92, 0.85), c(0.3, 0.22, 0.15), c(0.15, 0.13, 0.12), c(0.85, 0.45, 0.18)]
            let eyes = [c(0.9, 0.65, 0.15), c(0.35, 0.75, 0.35), c(0.45, 0.65, 0.85)]
            return RaceDefinition(
                name: "Beastkin", description: "Feline wanderers with tall ears and long tails.",
                bodyTypes: [body("Broad", CharacterProportions(height: 1.0, head: 1.1, width: 1.05, legs: 1.04), ["eyes": 1.3, "nose": 0.8, "ears": 0.7]),
                            body("Slender", CharacterProportions(height: 0.96, head: 1.12, width: 0.88, legs: 1.06, neck: 1.06),
                                 ["eyes": 1.35, "nose": 0.75, "ears": 0.7, "jaw": 0.85])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.55, 0.2, 0.3), legs: c(0.3, 0.3, 0.35), accent: c(0.22, 0.18, 0.16)),
                parts: hairParts() + [ears("catEars", name: "Cat Ears"), tail("tail", name: "Tail", thickness: 0.026, length: 1),
                                      tail("bushyTail", name: "Bushy Tail", thickness: 0.045, length: 0.9)],
                markings: [stripes],
                presets: [preset("Prowler", body: 0, skin: skin[0], hair: "short", hairColor: hair[1], eyes: eyes[0],
                                 parts: ["ears": "catEars", "tail": "tail"], markings: ["stripes"]),
                          preset("Snowpelt", body: 0, skin: skin[2], hair: "buzz", hairColor: hair[0], eyes: eyes[2], parts: ["ears": "catEars", "tail": "bushyTail"]),
                          preset("Ember", body: 1, skin: skin[4], hair: "long", hairColor: hair[3], eyes: eyes[1], parts: ["ears": "catEars", "tail": "tail"],
                                 markings: ["stripes"]),
                          preset("Shade", body: 1, skin: skin[3], hair: "bun", hairColor: hair[2], eyes: eyes[0], parts: ["ears": "catEars", "tail": "tail"])])
        default:  // draconid
            let skin = [c(0.7, 0.25, 0.18), c(0.72, 0.5, 0.25), c(0.2, 0.55, 0.5), c(0.24, 0.22, 0.28), c(0.85, 0.8, 0.65)]
            let hair = [c(0.1, 0.08, 0.08), c(0.85, 0.7, 0.3)]
            let eyes = [c(0.95, 0.75, 0.15), c(0.9, 0.35, 0.1), c(0.4, 0.9, 0.8)]
            return RaceDefinition(
                name: "Draconid", description: "Horned, scaled descendants of dragons.",
                bodyTypes: [body("Broad", CharacterProportions(height: 1.1, head: 1.02, torso: 1.06, width: 1.24, arms: 1.04, neck: 1.18),
                                 ["ears": 0.6, "nose": 0.8, "jaw": 1.15, "eyes": 1.12]),
                            body("Slender", CharacterProportions(height: 1.04, head: 1.04, width: 1.02, arms: 1.02, legs: 1.04, neck: 1.2),
                                 ["ears": 0.6, "nose": 0.75, "jaw": 0.95])],
                skinTones: skin, hairColors: hair, eyeColors: eyes,
                outfit: CharacterColors(body: c(0.2, 0.2, 0.25), legs: c(0.45, 0.35, 0.2), accent: c(0.15, 0.12, 0.1)),
                parts: [RacePart(id: "crest", name: "Crest", slot: "hair", build: build(
                            part("Crest", .sweep, at: .zero, size: Vec3(1, 1, 1),
                                 path: [Vec3(0, 0.215, 0.07), Vec3(0, 0.26, 0.0), Vec3(0, 0.25, -0.07), Vec3(0, 0.19, -0.13)],
                                 radius: 0.014, radii: [0.5, 1, 1, 0.4])))]
                    + [horns("swept", name: "Swept Horns", curl: 0, color: c(0.25, 0.2, 0.18)), horns("ram", name: "Curled Horns", curl: 1, color: c(0.85, 0.8, 0.68)),
                       tail("tail", name: "Tail", thickness: 0.06, length: 1.3)],
                markings: [scales],
                presets: [preset("Flamescale", body: 0, skin: skin[0], hair: "", hairColor: hair[0], eyes: eyes[0], parts: ["horns": "swept", "tail": "tail"],
                                 markings: ["scales"]),
                          preset("Bronzeclaw", body: 0, skin: skin[1], hair: "crest", hairColor: hair[0], eyes: eyes[1], parts: ["horns": "ram", "tail": "tail"]),
                          preset("Tidescale", body: 1, skin: skin[2], hair: "", hairColor: hair[0], eyes: eyes[2], parts: ["horns": "swept", "tail": "tail"],
                                 markings: ["scales"]),
                          preset("Ashwing", body: 1, skin: skin[3], hair: "crest", hairColor: hair[1], eyes: eyes[0], parts: ["horns": "ram", "tail": "tail"])])
        }
    }
}
