import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Mesh build skin, lips and eye looks (MeshBuildSkinLooks.swift): inline settings for the engine's
// skin and eye shading.

private func makeProject() throws -> Project {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildSkinLookTests-\(UUID().uuidString)", isDirectory: true)
    return try Project.create(at: url, name: "MeshBuildSkinLook")
}

@MainActor private func importBuild(_ build: MeshBuild, _ body: (AssetDatabase, AssetID) throws -> Void) throws {
    let project = try makeProject()
    defer { try? FileManager.default.removeItem(at: project.root) }
    let database = AssetDatabase(project: project)
    let id = try database.createMeshBuild(build, at: "Models/model.meshbuild")
    database.refreshAsync()
    database.waitForAll()
    try body(database, id)
}

private func node(_ name: String, in nodes: [PrefabNode]) -> PrefabNode? {
    for n in nodes {
        if n.name == name { return n }
        if let found = node(name, in: n.children) { return found }
    }
    return nil
}

private func decodePart(_ json: String) throws -> MeshBuildPart {
    try AssetJSON.decoder().decode(MeshBuildPart.self, from: Data(json.utf8))
}

@Suite(.serialized) struct MeshBuildSkinLookTests {
    @Test func partsWithoutSkinOrEyeEncodeAsBefore() throws {
        let part = try decodePart(#"{"name":"Box","look":"wood","color":[0.5,0.4,0.3]}"#)
        #expect(part.skin == nil && part.eye == nil && part.surfaceLook == nil)
        let text = String(decoding: try AssetJSON.encode(MeshBuild(parts: [part])), as: UTF8.self)
        #expect(!text.contains("\"skin\"") && !text.contains("\"eye\""))
    }

    @Test func skinAndEyeBlocksRoundTripAndAreLenient() throws {
        let part = try decodePart(#"{"name":"Face","look":"skin","skin":{"tone":"tan","subsurface":0.6,"pores":"lots","style":"stylized"}}"#)
        #expect(part.skin?.tone == "tan" && part.skin?.subsurface == 0.6 && part.skin?.pores == nil, "a wrong type reads as unset")
        let eye = try decodePart(#"{"name":"Eye","shape":"sphere","look":"eye","eye":{"iris":[0.3,0.2,0.1],"pupilSize":0.4}}"#)
        #expect(eye.eye?.iris?.color == Vec3(0.3, 0.2, 0.1) && eye.eye?.pupilSize == 0.4)
        let named = try decodePart(#"{"name":"Eye","shape":"sphere","eye":{"iris":"brown"}}"#)
        #expect(named.eye?.iris?.name == "brown" && named.surfaceLook == .eye, "an eye block alone implies the eye look")
        let data = try AssetJSON.encode(MeshBuild(parts: [part, eye, named]))
        let back = try AssetJSON.decoder().decode(MeshBuild.self, from: data)
        #expect(back.parts == [part, eye, named])
    }

    @Test func lookNamesAndWarnings() throws {
        #expect(MeshBuildSurfaceLook.named("Skin") == .skin && MeshBuildSurfaceLook.named("lip") == .lips
                && MeshBuildSurfaceLook.named("eyeball") == .eye)
        let skin = try decodePart(#"{"name":"Face","look":"skin"}"#)
        #expect(skin.lookWarnings.isEmpty, "skin is a known look: \(skin.lookWarnings)")
        let bad = try decodePart(#"{"name":"Face","look":"skin","skin":{"tone":"purple","subsurface":5,"style":"anime"}}"#)
        #expect(bad.lookWarnings.contains { $0.contains("unknown skin tone 'purple'") })
        #expect(bad.lookWarnings.contains { $0.contains("skin subsurface must be between") })
        #expect(bad.lookWarnings.contains { $0.contains("unknown skin style 'anime'") })
        let boxEye = try decodePart(#"{"name":"Eye","shape":"box","look":"eye"}"#)
        #expect(boxEye.lookWarnings.contains { $0.contains("needs a sphere part") })
        let unknown = try decodePart(#"{"name":"X","look":"plasma"}"#)
        #expect(unknown.lookWarnings.contains { $0.contains("skin, lips, eye") }, "the unknown-look warning lists them")
    }

    @Test func skinPresetsFillTheSkinBlocks() throws {
        let realistic = try decodePart(#"{"name":"Face","look":"skin"}"#)
        let m = realistic.surfaceMaterial(.skin, texture: nil)
        #expect(m.subsurface?.strength == 1 && m.subsurface?.radius == 0.008)
        #expect(m.detailNormal != nil && m.specularLobes != nil && m.metallic == 0 && m.roughness == 0.5)
        let tone = MeshBuildColor.linear(fromSRGB: SkinTone.light.sRGB)
        #expect(abs(m.baseColor.x - tone.x) < 1e-5, "the default color is the tone's")
        #expect(m.material(texture: nil).usesSkinShading)

        let stylized = try decodePart(#"{"name":"Face","look":"skin","color":[0.9,0.7,0.6],"skin":{"style":"stylized"}}"#)
        let s = stylized.surfaceMaterial(.skin, texture: nil)
        #expect((s.subsurface?.strength ?? 1) < 0.5 && s.detailNormal == nil, "soft: little subsurface, no pores")
        let c = MeshBuildColor.linear(fromSRGB: Vec3(0.9, 0.7, 0.6))
        #expect(abs(s.baseColor.y - c.y) < 1e-5, "a set color wins over the tone")

        let lips = try decodePart(#"{"name":"Lip","look":"lips","skin":{"roughness":0.3,"subsurface":0.8}}"#)
        let l = lips.surfaceMaterial(.lips, texture: nil)
        #expect(l.roughness == 0.3 && l.subsurface?.strength == 0.8)
        #expect(l.baseColor.y < m.baseColor.y && l.baseColor.x <= m.baseColor.x, "lips are a rose tint of the tone")
    }

    @Test func eyePartsGetTheEyeballLayoutLookingDownMinusZ() throws {
        var part = try decodePart(#"{"name":"Eye","shape":"sphere","look":"eye","size":[0.024,0.024,0.024],"eye":{"iris":"hazel"}}"#)
        let m = part.surfaceMaterial(.eye, texture: nil)
        #expect(m.eye?.irisColor == MaterialEye.hazel && m.baseColor == Vec4(1, 1, 1, 1) && m.subsurface == nil)
        for reflection in [Vec3(1, 1, 1), Vec3(-1, 1, 1)] {
            part.reflection = reflection
            let g = try #require(part.geometry())
            // The front pole (iris center, uv 0.5, 0.5) is the most -Z vertex.
            let front = try #require(g.vertices.min { $0.position.z < $1.position.z })
            #expect(abs(front.uv.x - 0.5) < 1e-3 && abs(front.uv.y - 0.5) < 1e-3 && front.position.z < -0.0119)
            // Every tangent is the eye's +X: with +Y up and the gaze -Z, that is the part's -X (a mirror
            // copy keeps a right-handed frame rather than a reflected one).
            #expect(g.vertices.allSatisfy { $0.tangent == Vec4(-1, 0, 0, 1) })
            // u grows along the eye's +X (the part's -X), v up.
            let right = try #require(g.vertices.filter { $0.position.z < 0 }.min { $0.position.x < $1.position.x })
            let top = try #require(g.vertices.filter { $0.position.z < 0 }.max { $0.position.y < $1.position.y })
            #expect(right.uv.x > 0.9 && top.uv.y > 0.9)
            // Triangles wind counter-clockwise from outside.
            var outward = 0
            for t in stride(from: 0, to: g.indices.count, by: 3) {
                let a = g.vertices[Int(g.indices[t])].position, b = g.vertices[Int(g.indices[t + 1])].position
                let c = g.vertices[Int(g.indices[t + 2])].position
                if dot(cross(b - a, c - a), a + b + c) > 0 { outward += 1 }
            }
            #expect(outward == g.indices.count / 3)
        }
    }

    @MainActor @Test func importGivesSkinAndEyeMaterialsAndLeavesOtherPartsAlone() throws {
        let face = MeshBuildPart(name: "Face", shape: .sphere, position: Vec3(0, 0.5, 0), size: Vec3(0.2, 0.25, 0.2), look: "skin")
        var eye = MeshBuildPart(name: "Eye Left", shape: .sphere, parent: "Face", position: Vec3(-0.03, 0.02, -0.09),
                                size: Vec3(0.024, 0.024, 0.024), mirror: [.x], look: "eye")
        eye.eye = MeshBuildEye(iris: MeshBuildEyeColor(name: "brown"))
        let plain = MeshBuildPart(name: "Plinth", position: Vec3(0, 0.1, 0), size: Vec3(0.3, 0.2, 0.3))
        try importBuild(MeshBuild(parts: [face, eye, plain], ao: true)) { database, id in
            let warnings = database.reimport(id).warnings
            #expect(warnings.isEmpty, "\(warnings)")
            let prefab = try #require(database.prefab(AssetReference(id)))
            let skin = try #require(node("Face", in: prefab.roots)?.material.flatMap { database.material($0)?.material(texture: nil) })
            #expect(skin.usesSkinShading && skin.subsurface != nil && skin.eye == nil)
            for name in ["Eye Left", "Eye Right"] {
                let m = try #require(node(name, in: prefab.roots)?.material.flatMap { database.material($0) }?.material(texture: nil), "\(name)")
                #expect(m.usesSkinShading && m.eye?.irisColor == MaterialEye.brown, "\(name)")
                let mesh = try #require(node(name, in: prefab.roots)?.mesh.flatMap { database.mesh($0) })
                #expect(mesh.vertices.allSatisfy { abs($0.tangent.x + 1) < 1e-4 }, "\(name): the eye's frame survives the occlusion bake")
            }
            let box = try #require(node("Plinth", in: prefab.roots)?.material.flatMap { database.material($0) }?.material(texture: nil))
            #expect(!box.usesSkinShading)
        }
    }
}
