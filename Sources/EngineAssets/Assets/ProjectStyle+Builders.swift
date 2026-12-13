#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGameplay
import EnginePhysics
import EngineScene

// The fields each builder's file type styles (Roadmap 9C, ProjectStyle.swift): colors with their
// palette category, roughness, metalness, edge wear, texel density and pixel art settings. Paths
// are the files' own keys, so a fix can be written into the file as it is. The importers call
// `ImportContext.applyProjectStyle(to:)` with these, the style check calls `styleIssues`. The
// procedural texture's is in EngineMeshBuild (ProceduralTexture.swift's module).

extension MeshBuild: ProjectStyled {
    /// Parts without a `material`: color (a look part's default color is the look's own and is
    /// left alone), roughness (a look part's default is the look's), metalness, a look part's wear,
    /// a `worldUV` texture's repeats. A part's category is its look's name, else "metal" for metal parts.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        let defaults = MeshBuildPart()
        for i in parts.indices where parts[i].material.trimmingCharacters(in: .whitespaces).isEmpty {
            let part = parts[i]
            let look = part.look.flatMap { $0.isEmpty ? nil : $0 } ?? (part.skin != nil ? "skin" : part.eye != nil ? "eye" : nil)
            let path: StylePath = ["parts", .index(i)]
            if look == nil || part.color != defaults.color {
                visitor.color(&parts[i].color, at: path + "color", category: look ?? (part.metallic >= 0.5 ? "metal" : nil))
            }
            if look == nil || part.roughness != defaults.roughness { visitor.roughness(&parts[i].roughness, at: path + "roughness") }
            visitor.metalness(&parts[i].metallic, at: path + "metallic")
            if part.look.map({ !$0.isEmpty }) == true { visitor.edgeWear(&parts[i].wear, at: path + "wear") }
            visitor.textureScale(&parts[i].textureScale, texture: part.texture, worldUV: part.worldUV, at: path + "textureScale")
        }
    }
}

extension MaterialAsset: ProjectStyled {
    /// Plain (not graph) materials: an untextured base color, and PBR roughness and metalness.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        guard graph == nil else { return }
        if texture == nil { visitor.linearColor(&baseColor, at: ["baseColor"], category: metallic >= 0.5 ? "metal" : nil) }
        guard shading == .pbr else { return }
        visitor.roughness(&roughness, at: ["roughness"])
        visitor.metalness(&metallic, at: ["metallic"])
    }
}

extension CharacterBuild: ProjectStyled {
    /// The region colors set in the file (category: the region), attachments' recolors.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        func region(_ color: inout Vec3?, _ name: String) {
            guard var value = color else { return }
            visitor.color(&value, at: ["colors", .key(name)], category: name)
            color = value
        }
        region(&colors.skin, "skin")
        region(&colors.body, "body")
        region(&colors.legs, "legs")
        region(&colors.accent, "accent")
        region(&colors.eyes, "eyes")
        for i in attachments.indices {
            if var color = attachments[i].color {
                visitor.color(&color, at: ["attachments", .index(i), "color"])
                attachments[i].color = color
            }
            for name in attachments[i].partColors.keys.sorted() {
                var color = attachments[i].partColors[name]!
                visitor.color(&color, at: ["attachments", .index(i), "partColors", .key(name)])
                attachments[i].partColors[name] = color
            }
        }
    }
}

extension GroomBuild: ProjectStyled {
    /// Root and tip colors (category "hair").
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        visitor.color(&rootColor, at: ["rootColor"], category: "hair")
        visitor.color(&tipColor, at: ["tipColor"], category: "hair")
    }
}

extension ClothProfile: ProjectStyled {
    /// Color (category "cloth") and roughness.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        if texture.trimmingCharacters(in: .whitespaces).isEmpty { visitor.color(&color, at: ["color"], category: "cloth") }
        visitor.roughness(&roughness, at: ["roughness"])
    }

    public static func decodeForStyle(_ data: Data) throws -> ClothProfile { try decode(data) }
}

extension PixelSprite: ProjectStyled {
    /// Pixels per unit, the pivot on whole pixels and, with `paletteLock`, the palette.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        visitor.pixelPalette(&palette, at: ["palette"])
        visitor.pixelsPerUnit(&pixelsPerUnit, at: ["pixelsPerUnit"])
        visitor.pixelPivot(&pivot, width: width, height: height, at: ["pivot"])
    }
}

extension Tilemap: ProjectStyled {
    /// Pixels per unit.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        visitor.pixelsPerUnit(&pixelsPerUnit, at: ["pixelsPerUnit"])
    }
}

extension Terrain: ProjectStyled {
    /// Untextured layers' colors (category "terrain") and the baked albedo's size (texel density).
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        for i in layers.indices where layers[i].texture.trimmingCharacters(in: .whitespaces).isEmpty
            && layers[i].material.trimmingCharacters(in: .whitespaces).isEmpty {
            visitor.color(&layers[i].color, at: ["layers", .index(i), "color"], category: "terrain")
        }
        visitor.textureSide(&albedoSize, covering: max(size.x, size.y), at: ["albedoSize"])
    }
}

extension WaterProfile: ProjectStyled {
    /// Deep and shallow colors (linear), only with a "water" palette or a color range.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        visitor.linearColor(&color, at: ["color"], category: "water", fallsBack: false)
        visitor.linearColor(&shallowColor, at: ["shallowColor"], category: "water", fallsBack: false)
    }

    public static func decodeForStyle(_ data: Data) throws -> WaterProfile { try decode(data) }
}

extension WeatherProfile: ProjectStyled {
    /// Each type's fog and dust colors (linear), only with a "sky" palette or a color range.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        for i in types.indices {
            visitor.linearColor(&types[i].fogColor, at: ["types", .index(i), "fogColor"], category: "sky", fallsBack: false)
            visitor.linearColor(&types[i].dustColor, at: ["types", .index(i), "dustColor"], category: "sky", fallsBack: false)
        }
    }

    public static func decodeForStyle(_ data: Data) throws -> WeatherProfile { try decode(data) }
}

extension PathBuild: ProjectStyled {
    /// Profiles without a material, and built-in-shape pieces: color, roughness, metalness.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        for i in profiles.indices where profiles[i].material.trimmingCharacters(in: .whitespaces).isEmpty {
            let path: StylePath = ["profiles", .index(i)]
            visitor.color(&profiles[i].color, at: path + "color", category: profiles[i].metallic >= 0.5 ? "metal" : nil)
            visitor.roughness(&profiles[i].roughness, at: path + "roughness")
            visitor.metalness(&profiles[i].metallic, at: path + "metallic")
        }
        for i in pieces.indices where pieces[i].asset.trimmingCharacters(in: .whitespaces).isEmpty {
            let path: StylePath = ["pieces", .index(i)]
            visitor.color(&pieces[i].color, at: path + "color", category: pieces[i].metallic >= 0.5 ? "metal" : nil)
            visitor.roughness(&pieces[i].roughness, at: path + "roughness")
            visitor.metalness(&pieces[i].metallic, at: path + "metallic")
        }
    }
}
