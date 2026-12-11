#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene
import EngineAssets

// Skin and eye looks: `look: "skin"`, `"lips"` and `"eye"` switch a part's material to the
// engine's skin and eye shading (MaterialSkin.swift; mesh_skin.frag, skin.glsl) without a
// `.material` asset, with every setting inline and optional (`MeshBuildSkin`, `MeshBuildEye`).
// Unlike the texture looks (MeshBuildLooks.swift) they generate no textures: the shading is
// procedural (subsurface scattering, two specular lobes, pores; a refracted iris, limbal ring,
// veined sclera and wet cornea).
//
// - Skin presets: `realistic` (subsurface 1, 8 mm, pores, two lobes) and `stylized` (subsurface
//   0.35, no pores: soft, not waxy), each for skin and lips (smoother, glossier, finer creases, a
//   rose tint of the tone). Realistic skin has transmission 0.25 (ears and fingers glow when lit
//   from behind; 0.5 makes a backlit nose glow strongly red); lips and stylized skin have none.
// - The eye look on a sphere part replaces its mesh with `MeshGeometry.eyeball`'s layout (the
//   eye shader reads its frame from the UVs and tangents) gazing down the part's -Z, +Y up. Mirror
//   copies are laid out again in their own right-handed frame instead of reflected, so the shader's
//   frame stays valid (an eyeball is symmetric about its gaze).

/// The looks drawn with the engine's skin and eye shading instead of generated textures.
public enum MeshBuildSurfaceLook: String, CaseIterable, Sendable {
    case skin, lips, eye

    public var title: String { rawValue.prefix(1).uppercased() + rawValue.dropFirst() }

    /// The look named `name`, ignoring case, spaces and punctuation, plus a few aliases.
    public static func named(_ name: String) -> MeshBuildSurfaceLook? {
        switch name.lowercased().filter({ $0.isLetter }) {
        case "skin", "flesh": .skin
        case "lips", "lip", "lipskin": .lips
        case "eye", "eyes", "eyeball": .eye
        default: nil
        }
    }

    public static var nameList: String { allCases.map(\.rawValue).joined(separator: ", ") }
}

/// A skin look's preset values (`MeshBuildSkin`'s keys when unset).
public struct MeshBuildSkinPreset: Equatable, Sendable {
    public var subsurface: Float
    public var radius: Float
    public var transmission: Float
    public var roughness: Float
    public var pores: Float
    public var poreScale: Float
    public var sheen: Float

    public static func of(lips: Bool, stylized: Bool) -> MeshBuildSkinPreset {
        switch (lips, stylized) {
        case (false, false): MeshBuildSkinPreset(subsurface: 1, radius: 0.008, transmission: 0.25, roughness: 0.5, pores: 0.1,
                                                 poreScale: 700, sheen: 0.15)
        case (true, false): MeshBuildSkinPreset(subsurface: 1, radius: 0.006, transmission: 0, roughness: 0.4, pores: 0.06,
                                                poreScale: 1400, sheen: 0.25)
        case (false, true): MeshBuildSkinPreset(subsurface: 0.35, radius: 0.01, transmission: 0, roughness: 0.6, pores: 0,
                                                poreScale: 700, sheen: 0.1)
        case (true, true): MeshBuildSkinPreset(subsurface: 0.35, radius: 0.008, transmission: 0, roughness: 0.5, pores: 0,
                                               poreScale: 1400, sheen: 0.15)
        }
    }
}

extension MeshBuildPart {
    /// The part's skin or eye look: `look` names one, or (without a `look`) a `skin` or `eye` block implies it.
    public var surfaceLook: MeshBuildSurfaceLook? {
        if let look, !look.trimmingCharacters(in: .whitespaces).isEmpty { return MeshBuildSurfaceLook.named(look) }
        if skin != nil { return .skin }
        if eye != nil { return .eye }
        return nil
    }

    /// Whether the skin look is the stylized one.
    public var skinIsStylized: Bool {
        guard let style = skin?.style?.lowercased().filter({ $0.isLetter }) else { return false }
        return ["stylized", "stylised", "soft", "toon", "cartoon"].contains(style)
    }

    /// The skin tone named by `skin.tone` (default light).
    var skinTone: SkinTone {
        skin?.tone.flatMap { SkinTone(rawValue: $0.lowercased().trimmingCharacters(in: .whitespaces)) } ?? .light
    }

    /// Problems with the skin and eye fields (empty when fine).
    var surfaceLookWarnings: [String] {
        var warnings: [String] = []
        let surface = surfaceLook
        if surface == .eye, shape != .sphere {
            warnings.append("look 'eye' needs a sphere part (its iris faces the part's -Z); this \(shape.rawValue) draws the eye shading "
                            + "without the eyeball's layout")
        }
        if let skin {
            if surface != .skin && surface != .lips { warnings.append("skin settings are used by look 'skin' or 'lips' only") }
            if let style = skin.style, !["realistic", "realism", "real", "stylized", "stylised", "soft", "toon", "cartoon"]
                .contains(style.lowercased().filter({ $0.isLetter })) {
                warnings.append("unknown skin style '\(style)'; styles: realistic, stylized")
            }
            if let tone = skin.tone, SkinTone(rawValue: tone.lowercased().trimmingCharacters(in: .whitespaces)) == nil {
                warnings.append("unknown skin tone '\(tone)'; tones: \(SkinTone.allCases.map(\.rawValue).joined(separator: ", "))")
            }
            func check(_ value: Float?, _ name: String, _ range: ClosedRange<Float>) {
                if let value, !(value.isFinite && range.contains(value)) {
                    warnings.append("skin \(name) must be between \(range.lowerBound) and \(range.upperBound)")
                }
            }
            check(skin.subsurface, "subsurface", 0...2)
            check(skin.radius, "radius", 0...0.05)
            check(skin.transmission, "transmission", 0...1)
            check(skin.roughness, "roughness", 0...1)
            check(skin.pores, "pores", 0...1)
            check(skin.poreScale, "poreScale", 10...10_000)
            check(skin.sheen, "sheen", 0...1)
        }
        if let eye {
            if surface != .eye { warnings.append("eye settings are used by look 'eye' only") }
            if let name = eye.iris?.name, Self.irisColor(named: name) == nil {
                warnings.append("unknown iris color '\(name)'; colors: blue, green, hazel, brown, grey, or [r, g, b]")
            }
            func check(_ value: Float?, _ name: String, _ range: ClosedRange<Float>) {
                if let value, !(value.isFinite && range.contains(value)) {
                    warnings.append("eye \(name) must be between \(range.lowerBound) and \(range.upperBound)")
                }
            }
            check(eye.irisSize, "irisSize", 0.05...0.95)
            check(eye.pupilSize, "pupilSize", 0.02...0.95)
            check(eye.limbalRing, "limbalRing", 0...1)
            check(eye.veins, "veins", 0...1)
            check(eye.irisDepth, "irisDepth", 0...1)
        }
        return warnings
    }

    /// A named iris color (linear).
    static func irisColor(named name: String) -> Vec3? {
        switch name.lowercased().filter({ $0.isLetter }) {
        case "blue": MaterialEye.blue
        case "green": MaterialEye.green
        case "hazel": MaterialEye.hazel
        case "brown", "dark", "darkbrown": MaterialEye.brown
        case "grey", "gray": MaterialEye.grey
        default: nil
        }
    }

    /// The material of a skin, lips or eye part (no `material` asset): the plain material
    /// (`MeshBuildImporter.material(for:texture:)`, so a `texture`, `glow` and `opacity` still apply)
    /// with the skin or eye blocks filled from the look's preset and the part's settings.
    func surfaceMaterial(_ surface: MeshBuildSurfaceLook, texture: AssetReference?) -> MaterialAsset {
        var material = MeshBuildImporter.material(for: self, texture: texture)
        let defaults = MeshBuildPart()
        func clamped(_ value: Float?, _ fallback: Float, _ range: ClosedRange<Float>) -> Float {
            guard let value, value.isFinite else { return fallback }
            return min(max(value, range.lowerBound), range.upperBound)
        }
        switch surface {
        case .eye:
            let settings = eye ?? MeshBuildEye()
            let iris: Vec3 = settings.iris.flatMap { c in
                c.color.map { MeshBuildColor.linear(fromSRGB: $0) } ?? c.name.flatMap(Self.irisColor(named:))
            } ?? MaterialEye.blue
            let d = MaterialEye()
            material.eye = MaterialEye(irisColor: iris, irisSize: clamped(settings.irisSize, d.irisSize, 0.05...0.95),
                                       pupilSize: clamped(settings.pupilSize, d.pupilSize, 0.02...0.95),
                                       limbalRing: clamped(settings.limbalRing, d.limbalRing, 0...1),
                                       scleraColor: settings.sclera.map { MeshBuildColor.linear(fromSRGB: $0) } ?? d.scleraColor,
                                       veins: clamped(settings.veins, d.veins, 0...1), irisDepth: clamped(settings.irisDepth, d.irisDepth, 0...1))
            // The eye shader draws its own colors; the base color tints them (white unless `color` is set).
            if color == defaults.color { material.baseColor = Vec4(1, 1, 1, material.baseColor.w) }
            material.roughness = 0.05
            material.metallic = 0
        case .skin, .lips:
            let settings = skin ?? MeshBuildSkin()
            let lips = surface == .lips
            let preset = MeshBuildSkinPreset.of(lips: lips, stylized: skinIsStylized)
            if color == defaults.color && texture == nil {
                // The tone's color; lips a rose tint of it.
                let tone = skinTone.sRGB * (lips ? Vec3(0.9, 0.66, 0.66) : Vec3(1, 1, 1))
                let c = MeshBuildColor.linear(fromSRGB: tone)
                material.baseColor = Vec4(c.x, c.y, c.z, material.baseColor.w)
            }
            material.metallic = 0
            material.roughness = clamped(settings.roughness, roughness == defaults.roughness ? preset.roughness : roughness, 0...1)
            material.subsurface = MaterialSubsurface(strength: clamped(settings.subsurface, preset.subsurface, 0...2),
                                                     radius: clamped(settings.radius, preset.radius, 0...0.05),
                                                     falloff: settings.falloff ?? MaterialSubsurface().falloff,
                                                     transmission: clamped(settings.transmission, preset.transmission, 0...1))
            material.specularLobes = MaterialSpecularLobes(mix: clamped(settings.sheen, preset.sheen, 0...1))
            let pores = clamped(settings.pores, preset.pores, 0...1)
            material.detailNormal = pores > 0 ? MaterialDetailNormal(strength: pores,
                                                                     scale: clamped(settings.poreScale, preset.poreScale, 10...10_000)) : nil
        }
        return material
    }

    /// Whether the part's mesh is an eyeball (`look: "eye"` on a sphere).
    var isEyeball: Bool { shape == .sphere && surfaceLook == .eye }

    /// An eye part's mesh: `MeshGeometry.eyeball`'s layout filling `size`, gazing down the part's
    /// -Z (+Y up). A mirror copy (`reflection`) is laid out in its own right-handed frame (gaze and
    /// up reflected), not reflected, so the eye shader's frame (tangent = the eye's +X, uv from the
    /// eye's x, y) stays right-handed.
    func eyeballGeometry() -> MeshGeometry {
        let s = Vec3(abs(size.x), abs(size.y), abs(size.z))
        let segments = min(max(segments, 24), 128)
        let irisSize = min(max(eye?.irisSize ?? MaterialEye().irisSize, 0.05), 0.95)
        let ball = MeshGeometry.eyeball(radius: 0.5, segments: segments, rings: max(segments * 2 / 3, 8), irisSize: irisSize)
        let z = Vec3(0, 0, -reflection.z), y = Vec3(0, reflection.y, 0)
        let x = cross(y, z)
        var g = ball
        for i in g.vertices.indices {
            let v = ball.vertices[i]
            g.vertices[i].position = (x * v.position.x + y * v.position.y + z * v.position.z) * s
            let n = (x * v.normal.x + y * v.normal.y + z * v.normal.z)
            let inverse = Vec3(s.x > 0 ? 1 / s.x : 0, s.y > 0 ? 1 / s.y : 0, s.z > 0 ? 1 / s.z : 0)
            let stretched = n * inverse
            g.vertices[i].normal = length(stretched) > 0 ? normalize(stretched) : n
            g.vertices[i].tangent = Vec4(x, 1)
        }
        return g
    }
}
