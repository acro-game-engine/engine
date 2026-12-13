#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineAssets

/// Imports `.cloth` files (a `ClothProfile` as JSON, EnginePhysics/Cloth/ClothProfile.swift):
/// - `mesh/cloth`: the generated sheet (`ClothGarment.mesh`; none for the `mesh` shape, which
///   simulates the mesh of the entity it is put on);
/// - `material/cloth`: a double-sided material in `color` (and `texture`);
/// - `prefab/<file name>`: a preview: a flag or banner on a pole, a cape or skirt on a capsule
///   mannequin (colliding with it), with a `Cloth` naming this file, to place and look at.
/// Problems (`ClothProfile.validationWarnings`, a missing texture) are warnings.
public struct ClothImporter: AssetImporter {
    public init() {}

    public var name: String { BuiltInImporterName.cloth }
    public var fileExtensions: [String] { ["cloth"] }
    public var version: Int { 2 }  // 2: the project style (Roadmap 9C)

    public func importAsset(_ context: inout ImportContext, settings: NoImportSettings) throws -> ImportedAsset {
        var profile: ClothProfile
        do { profile = try ClothProfile.decode(context.data()) } catch {
            throw AssetError.unreadable("not a cloth: \(error)")
        }
        context.applyProjectStyle(to: &profile)
        for warning in profile.validationWarnings() { context.warn(warning) }
        let stem = context.assetPath.pathLastComponent.pathDeletingExtension
        var asset = ImportedAsset()
        var namer = SubAssetNamer()

        let color = profile.linearColor
        var material = MaterialAsset(shading: .pbr, baseColor: Vec4(color.x, color.y, color.z, 1), metallic: 0,
                                     roughness: min(max(profile.roughness.isFinite ? profile.roughness : 0.85, 0), 1), doubleSided: true)
        if let texture = GroomImporter.texture(profile.texture, label: "texture", &context) { material.texture = texture.reference }
        let materialID = namer.id(kind: "material", name: "cloth", index: 0)
        precondition(materialID == ClothResolver.materialSubAsset)
        asset.add(materialID, name: "cloth", .material(material))

        // The sheet (a panel stands in for a `mesh` shape in the preview).
        var sheetProfile = profile
        if profile.shape == .mesh {
            sheetProfile.shape = .panel
            context.warn("shape 'mesh' simulates the mesh of the entity it is put on; the preview shows a panel")
        }
        guard let sheet = ClothGarment.mesh(sheetProfile) else { throw AssetError.unreadable("no cloth mesh") }
        let meshID = namer.id(kind: "mesh", name: "cloth", index: 0)
        precondition(meshID == ClothResolver.meshSubAsset)
        asset.add(meshID, name: "cloth", .mesh(sheet))

        // The preview: the sheet with a Cloth naming this file, on a pole or a mannequin.
        let size = profile.clampedSize
        var nodes: [PrefabNode] = []
        var cloth = Cloth(cloth: AssetReference(context.reference(meshID).asset).description)
        var sheetTransform = Transform()
        let propMaterialID = namer.id(kind: "material", name: "prop", index: 0)
        asset.add(propMaterialID, name: "prop", .material(MaterialAsset(shading: .pbr, baseColor: Vec4(0.42, 0.36, 0.3, 1), roughness: 0.8)))
        switch sheetProfile.shape {
        case .panel:
            let height = size.y + 1.6
            let poleID = namer.id(kind: "mesh", name: "pole", index: 0)
            let horizontal = profile.pin == .top || profile.pin == .corners
            if horizontal {
                // A banner under a crossbar between two posts.
                let barID = namer.id(kind: "mesh", name: "bar", index: 0)
                asset.add(poleID, name: "pole", .mesh(.cylinder(radius: 0.03, height: height, segments: 12)))
                asset.add(barID, name: "bar", .mesh(.cylinder(radius: 0.025, height: size.x + 0.3, segments: 12)))
                for (i, x) in [Float(-0.1), size.x + 0.1].enumerated() {
                    nodes.append(PrefabNode(name: "Post \(i + 1)", transform: Transform(position: Vec3(x - size.x / 2, height / 2, 0)),
                                            mesh: context.reference(poleID), material: context.reference(propMaterialID)))
                }
                nodes.append(PrefabNode(name: "Bar", transform: Transform(position: Vec3(0, height - 0.05, 0),
                                                                          rotation: Quat(angle: .pi / 2, axis: Vec3(0, 0, 1))),
                                        mesh: context.reference(barID), material: context.reference(propMaterialID)))
                sheetTransform.position = Vec3(-size.x / 2, height - 0.08, 0)
            } else {
                asset.add(poleID, name: "pole", .mesh(.cylinder(radius: 0.035, height: height + 0.2, segments: 12)))
                nodes.append(PrefabNode(name: "Pole", transform: Transform(position: Vec3(-0.04, (height + 0.2) / 2, 0)),
                                        mesh: context.reference(poleID), material: context.reference(propMaterialID)))
                sheetTransform.position = Vec3(0, height, 0)
                // A flag on the right of its pole mirrors its sheet's pins onto the pole.
                if profile.pin == .right { sheetTransform.position.x = -size.x - 0.08 }
            }
        case .cape, .skirt:
            // A capsule mannequin 1.8 m tall; the cloth keeps out of it.
            let bodyID = namer.id(kind: "mesh", name: "mannequin", index: 0)
            let radius: Float = 0.17
            asset.add(bodyID, name: "mannequin", .mesh(.capsule(radius: radius, height: 1.8, segments: 24, rings: 8)))
            nodes.append(PrefabNode(name: "Mannequin", transform: Transform(position: Vec3(0, 0.9, 0)), mesh: context.reference(bodyID),
                                    material: context.reference(propMaterialID)))
            if sheetProfile.shape == .cape {
                sheetTransform.position = Vec3(0, 1.45, -radius * 0.6)
                cloth.colliders = [ClothBodyCollider(center: Vec3(0, -1.3, radius * 0.6), radius: radius, end: Vec3(0, 0.05, radius * 0.6)),
                                   ClothBodyCollider(center: Vec3(0, 0, radius * 0.6), radius: radius * 1.25)]
            } else {
                sheetTransform.position = Vec3(0, 1.0, 0)
                let waist = size.x / (2 * .pi)
                cloth.colliders = [ClothBodyCollider(center: Vec3(-0.09, -0.05, 0), radius: max(waist * 0.55, 0.07), end: Vec3(-0.09, -0.9, 0)),
                                   ClothBodyCollider(center: Vec3(0.09, -0.05, 0), radius: max(waist * 0.55, 0.07), end: Vec3(0.09, -0.9, 0))]
                if waist > radius * 0.9 {
                    cloth.colliders.append(ClothBodyCollider(center: .zero, radius: waist * 0.95))
                }
            }
        case .mesh:
            break
        }
        var node = PrefabNode(name: "Cloth", transform: sheetTransform, mesh: context.reference(meshID), material: context.reference(materialID))
        node.cloth = cloth
        nodes.append(node)
        let prefab = namer.id(kind: "prefab", name: stem, index: 0)
        asset.add(prefab, name: stem, .prefab(PrefabAsset(roots: [PrefabNode(name: stem, children: nodes)])))
        asset.main = prefab
        return asset
    }
}
