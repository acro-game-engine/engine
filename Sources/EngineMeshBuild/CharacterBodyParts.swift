#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineAssets

// Types shared by every character body: how a body part looks and one mesh of a skinned body.

/// How a body part looks: its color from the region's (times `tint`) or fixed, its roughness, and
/// which shading it gets: plain PBR, the skin preset (`MaterialAsset.skin`: subsurface scattering,
/// two specular lobes, pores) or the eye preset (`MaterialAsset.eye`, the region color as the iris).
public struct CharacterPartLook: Equatable, Sendable {
    public enum Kind: String, Sendable { case plain, skin, eye }

    public var tint: Vec3
    /// A fixed display (sRGB) color instead of the region's.
    public var color: Vec3?
    public var roughness: Float
    public var kind: Kind

    public init(tint: Vec3 = Vec3(1, 1, 1), color: Vec3? = nil, roughness: Float = 0.75, kind: Kind = .plain) {
        self.tint = tint
        self.color = color
        self.roughness = roughness
        self.kind = kind
    }

    /// The linear base color, given the region's display (sRGB) color.
    public func baseColor(region: Vec3) -> Vec4 {
        let c = MeshBuildColor.linear(fromSRGB: color ?? pointwiseMin(region * tint, Vec3(repeating: 1)))
        return Vec4(c.x, c.y, c.z, 1)
    }

    /// A material asset of this look over `region`'s (sRGB) color.
    public func material(region: Vec3) -> MaterialAsset {
        let base = baseColor(region: region)
        switch kind {
        case .plain:
            return MaterialAsset(shading: .pbr, baseColor: base, metallic: 0, roughness: roughness)
        case .skin:
            var m = MaterialAsset.skin()
            m.baseColor = base
            m.roughness = roughness
            return m
        case .eye:
            return MaterialAsset.eye(iris: Vec3(base.x, base.y, base.z))
        }
    }

    /// A run-time material of this look over `region`'s color (scenes that register meshes directly).
    public func runtimeMaterial(region: Vec3) -> Material { material(region: region).material(texture: nil) }
}

/// One mesh of a character's body: `name` is its region's name for the main parts ("skin",
/// "body", "legs", "accent", "eyes") or a sub-part ("lips", "nails", "shoe.sole").
public struct CharacterBodyPart: Sendable {
    public var name: String
    public var region: CharacterRegion
    public var geometry: MeshGeometry
    public var look: CharacterPartLook

    public init(name: String, region: CharacterRegion, geometry: MeshGeometry, look: CharacterPartLook) {
        self.name = name
        self.region = region
        self.geometry = geometry
        self.look = look
    }
}


extension CharacterRig {
    /// The humanoid's scalp: the top of its head sphere above the hairline (high over the forehead,
    /// past the temples at the sides, low at the nape), 1.5 mm out, in the head bone's space; nil
    /// for other templates. Hair caps and grooms grow on it.
    public var humanScalp: MeshGeometry? {
        guard template == .humanoid, let head = index(of: "head"),
              let sphere = segments.first(where: { $0.bone == head && $0.region == .skin && $0.shape == .sphere }) else { return nil }
        let center = (sphere.from + sphere.to) * 0.5 - bones[head].position
        let radii = Vec3(sphere.radius.x, (sphere.to.y - sphere.from.y) * 0.5, sphere.radius.y) + Vec3(repeating: 0.0015)
        let rings = 20, slices = 36
        var vertices: [MeshVertex] = []
        var indices: [UInt32] = []
        for r in 0...rings {
            for k in 0...slices {
                let phi = Float(k) / Float(slices) * 2 * .pi
                let limit = 0.95 + 1.0 * (1 - cosf(phi)) / 2
                let theta = Float(r) / Float(rings) * limit
                let d = Vec3(sinf(theta) * sinf(phi), cosf(theta), sinf(theta) * cosf(phi))
                vertices.append(MeshVertex(position: center + d * radii, normal: normalize(d / radii),
                                           uv: Vec2(Float(k) / Float(slices), Float(r) / Float(rings))))
            }
        }
        for r in 0..<rings {
            for k in 0..<slices {
                let a = UInt32(r * (slices + 1) + k), b = a + 1, c = a + UInt32(slices + 1), d = c + 1
                indices += [a, c, b, b, c, d]
            }
        }
        return MeshGeometry(vertices: vertices, indices: indices)
    }

    /// Seconds the body took to build beyond the shapes per bone: always 0.
    public var humanBuildSeconds: Double { 0 }

    /// Where the head's features are, in the head bone's space (scaled with the head and the
    /// height): for fitting hair colliders and attachments.
    public var humanHead: (cranium: Vec3, craniumRadii: Vec3, eyeHeight: Float, ear: Vec3, chin: Vec3) {
        let s = proportions.head * proportions.height
        return (Vec3(0, 0.148, -0.018) * s, Vec3(0.075, 0.096, 0.097) * s, 0.124 * s, Vec3(0.074, 0.105, -0.02) * s, Vec3(0, 0.0, 0.085) * s)
    }
}
