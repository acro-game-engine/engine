import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Mesh build paint (MeshBuildPaint.swift): soft spots and cage point strokes carried to the
// surface as vertex paint, multiplied into the material's colour (skin too).

private func decodePart(_ json: String) throws -> MeshBuildPart {
    try AssetJSON.decoder().decode(MeshBuildPart.self, from: Data(json.utf8))
}

private extension SIMD4 where Scalar == Float {
    var xyz: Vec3 { Vec3(x, y, z) }
}

/// The part as the importer builds it: a welded mirrored cage has its weld axes set by the expansion.
private func expanded(_ part: MeshBuildPart) -> MeshBuildPart {
    MeshBuild(parts: [part]).expansion().build.parts[0]
}

private func node(_ name: String, in nodes: [PrefabNode]) -> PrefabNode? {
    for n in nodes {
        if n.name == name { return n }
        if let found = node(name, in: n.children) { return found }
    }
    return nil
}

/// The welded test cage: a half box (x >= 0, seam points at x = 0) mirrored across x.
private let halfBoxCage = #"""
{"name":"Face","shape":"cage","mirror":"x","levels":2,"look":"skin",
 "points":[[0,0,0],[0.5,0,0],[0.5,0,0.5],[0,0,0.5],[0,0.5,0],[0.5,0.5,0],[0.5,0.5,0.5],[0,0.5,0.5]],
 "faces":[[0,1,2,3],[4,7,6,5],[0,4,5,1],[1,5,6,2],[2,6,7,3]]
"""#

@Suite struct MeshBuildPaintTests {
    @Test func partsWithoutPaintBuildAsBefore() throws {
        let cage = try decodePart(halfBoxCage + "}")
        #expect(cage.paint == nil)
        let g = try #require(cage.geometry())
        #expect(g.paint == nil, "no paint stream without paint")
        let text = String(decoding: try AssetJSON.encode(MeshBuild(parts: [cage])), as: UTF8.self)
        #expect(!text.contains("\"paint\""))
        // A paint list with nothing usable changes nothing either.
        let empty = try decodePart(#"{"name":"Ball","shape":"sphere","paint":[{"center":[0,0,0]}]}"#)
        #expect(empty.geometry()?.paint == nil)
        #expect(empty.fieldWarnings.contains { $0.contains("has no color") })
    }

    @Test func strokesRoundTripAndAreLenient() throws {
        let part = try decodePart(#"""
            {"name":"Ball","shape":"sphere","paint":[
              {"center":[0,0.5,0],"radius":0.2,"color":[1,0.8,0.8],"mode":"multiply","strength":0.5},
              {"center":[0,0,0],"radius":[0.1,0.2,0.3],"falloff":0.5,"color":[0.2,0.1,0.1],"roughness":"x"},
              {"points":[1,2],"color":[0.5,0.5,0.5]}]}
            """#)
        let paint = try #require(part.paint)
        #expect(paint.count == 3)
        #expect(paint[0].radius == MeshBuildPaintRadius(0.2) && paint[0].mode == "multiply" && paint[0].strength == 0.5)
        #expect(paint[1].radius?.value == Vec3(0.1, 0.2, 0.3) && paint[1].roughness == nil, "a wrong type reads as unset")
        #expect(paint[2].points == [1, 2])
        let data = try AssetJSON.encode(MeshBuild(parts: [part]))
        let text = String(decoding: data, as: UTF8.self)
        #expect(text.contains("\"radius\":0.2") || text.contains("\"radius\" : 0.2"), "a single radius is written back as one number")
        #expect(try AssetJSON.decoder().decode(MeshBuild.self, from: data).parts == [part])
    }

    @Test func spotsFadeFromTheirCenterAndMixTowardTheColor() throws {
        let part = try decodePart(#"""
            {"name":"Ball","shape":"sphere","size":[1,1,1],"segments":48,"color":[0.5,0.5,0.5],
             "paint":[{"center":[0,0.5,0],"radius":0.3,"color":[0.9,0.1,0.1]}]}
            """#)
        let g = try #require(part.geometry())
        let paint = try #require(g.paint)
        #expect(paint.count == g.vertices.count)
        let base = MeshBuildColor.linear(fromSRGB: Vec3(0.5, 0.5, 0.5))
        let red = MeshBuildColor.linear(fromSRGB: Vec3(0.9, 0.1, 0.1))
        let top = try #require(g.vertices.indices.max { g.vertices[$0].position.y < g.vertices[$1].position.y })
        let shown = base * paint[top].color.xyz
        #expect(length(shown - red) < 1e-3, "the middle of a full-strength mix spot is the colour: \(shown)")
        for (v, vertex) in g.vertices.enumerated() where vertex.position.y < 0.15 {
            #expect(paint[v].color == Vec4(1, 1, 1, 1), "outside the radius nothing changes")
        }
        // Halfway out, partly painted.
        let mid = g.vertices.indices.filter { abs(length(g.vertices[$0].position - Vec3(0, 0.5, 0)) - 0.15) < 0.03 }
        #expect(!mid.isEmpty && mid.allSatisfy { paint[$0].color.y < 1 && paint[$0].color.y > red.y / base.y })
    }

    @Test func multiplyIsToneIndependentAndRoughnessScales() throws {
        let part = try decodePart(#"""
            {"name":"Face","shape":"sphere","look":"skin","skin":{"tone":"deep"},
             "paint":[{"center":[0,0,-0.5],"radius":0.4,"falloff":0,"color":[1,0.5,0.5],"mode":"multiply","roughness":0.5}]}
            """#)
        let g = try #require(part.geometry())
        let paint = try #require(g.paint)
        let front = try #require(g.vertices.indices.min { g.vertices[$0].position.z < g.vertices[$1].position.z })
        let expected = MeshBuildColor.linear(fromSRGB: Vec3(1, 0.5, 0.5))
        #expect(length(paint[front].color.xyz - expected) < 1e-4, "multiply paints the colour itself as the factor")
        #expect(abs(paint[front].surface.x - 0.5) < 1e-4, "roughness factor")
        #expect(paint[front].surface.y == 1 && paint[front].surface.z == 1, "metallic and emission untouched")
    }

    @Test func mixOnSkinUsesTheToneAsTheBase() throws {
        let part = try decodePart(#"{"name":"Face","shape":"sphere","look":"lips","paint":[{"center":[0,0,0],"radius":2,"falloff":0,"color":[0.6,0.4,0.4]}]}"#)
        let g = try #require(part.geometry())
        let material = part.surfaceMaterial(.lips, texture: nil)
        let shown = material.baseColor.xyz * (g.paint?.first?.color.xyz ?? .zero)
        #expect(length(shown - MeshBuildColor.linear(fromSRGB: Vec3(0.6, 0.4, 0.4))) < 1e-3, "\(shown)")
    }

    @Test func cagePointsPaintBothWeldedHalvesSmoothly() throws {
        // Point 6 is the outer top front corner (0.5, 0.5, 0.5); its mirror image is at x = -0.5.
        let part = try decodePart(halfBoxCage + #","paint":[{"points":[6],"color":[0.2,0.2,0.8],"mode":"multiply"}]}"#)
        #expect(part.fieldWarnings.isEmpty, "\(part.fieldWarnings)")
        let g = try #require(expanded(part).geometry())
        let paint = try #require(g.paint)
        func blueness(near p: Vec3) -> Float {
            let v = g.vertices.indices.min { length(g.vertices[$0].position - p) < length(g.vertices[$1].position - p) }!
            return 1 - paint[v].color.x
        }
        let right = blueness(near: Vec3(0.5, 0.5, 0.5)), left = blueness(near: Vec3(-0.5, 0.5, 0.5))
        #expect(right > 0.1 && abs(right - left) < 1e-4, "both halves: \(right) \(left)")
        #expect(blueness(near: Vec3(0, 0, 0)) < right * 0.1, "far from the point, (nearly) untouched")
        // A smooth fade: weights between the corner and the far side.
        let partial = paint.filter { $0.color.x < 0.999 && $0.color.x > MeshBuildColor.linear(fromSRGB: Vec3(0.2, 0.2, 0.8)).x + 0.01 }
        #expect(partial.count > 4)
    }

    @Test func spotsOnWeldedCagesMirror() throws {
        // A spot on the surface of the +x half (the smooth surface lies inside the cage).
        let plain = try #require(expanded(try decodePart(halfBoxCage + "}")).geometry())
        let on = try #require(plain.vertices.filter { $0.position.x > 0.1 }.max { $0.position.z < $1.position.z }).position
        let part = try decodePart(halfBoxCage + #","paint":[{"center":[\#(on.x),\#(on.y),\#(on.z)],"radius":0.15,"color":[1,0.6,0.6],"mode":"multiply"}]}"#)
        let g = try #require(expanded(part).geometry())
        let paint = try #require(g.paint)
        func tint(near p: Vec3) -> Float {
            let v = g.vertices.indices.min { length(g.vertices[$0].position - p) < length(g.vertices[$1].position - p) }!
            return paint[v].color.y
        }
        let mirrored = Vec3(-on.x, on.y, on.z)
        #expect(tint(near: on) < 0.5 && abs(tint(near: on) - tint(near: mirrored)) < 1e-4, "\(tint(near: on)) \(tint(near: mirrored))")
    }

    @Test func warnings() throws {
        let bad = try decodePart(#"""
            {"name":"Box","paint":[{"points":[0],"color":[1,0,0]},{"center":[0,0,0],"color":[1,0,0],"mode":"screen","strength":2,"radius":-1},
             {"color":[1,1,1]}]}
            """#)
        let w = bad.fieldWarnings
        #expect(w.contains { $0.contains("points only paint cage parts") })
        #expect(w.contains { $0.contains("unknown mode 'screen'") })
        #expect(w.contains { $0.contains("strength must be 0...1") })
        #expect(w.contains { $0.contains("radius must be above 0") })
        #expect(w.contains { $0.contains("needs a center") })
        let cage = try decodePart(halfBoxCage + #","paint":[{"points":[99],"color":[1,0,0]}]}"#)
        #expect(cage.fieldWarnings.contains { $0.contains("aren't points of the cage") })
        let sculpt = try decodePart(#"{"name":"S","shape":"sculpt","paint":[{"center":[0,0,0],"color":[1,0,0]}]}"#)
        #expect(sculpt.fieldWarnings.contains { $0.contains("not drawn on sculpt parts") })
    }

    @MainActor @Test func importCarriesPaintIntoTheMesh() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildPaintTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "MeshBuildPaint")
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        var face = try decodePart(halfBoxCage + #","paint":[{"center":[0.3,0.3,0.4],"radius":0.3,"color":[1,0.8,0.8],"mode":"multiply"}]}"#)
        face.position = Vec3(0, 0.1, 0)
        let plain = MeshBuildPart(name: "Plinth", position: Vec3(0, 0.05, 0), size: Vec3(1.2, 0.1, 1.2))
        let id = try database.createMeshBuild(MeshBuild(parts: [face, plain], ao: true), at: "Models/model.meshbuild")
        database.refreshAsync()
        database.waitForAll()
        let warnings = database.reimport(id).warnings
        #expect(warnings.isEmpty, "\(warnings)")
        let prefab = try #require(database.prefab(AssetReference(id)))
        let mesh = try #require(node("Face", in: prefab.roots)?.mesh.flatMap { database.mesh($0) })
        #expect(mesh.paint?.count == mesh.vertices.count && mesh.paint!.contains { $0.color.y < 0.9 })
        let material = try #require(node("Face", in: prefab.roots)?.material.flatMap { database.material($0)?.material(texture: nil) })
        #expect(material.usesSkinShading)
        let box = try #require(node("Plinth", in: prefab.roots)?.mesh.flatMap { database.mesh($0) })
        #expect(box.paint == nil)
    }
}
