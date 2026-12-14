import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Hard-surface detail: exact cuts (MeshBuildCSG.swift, MeshBuildCuts.swift), text
// (MeshBuildText.swift) and decals (MeshBuildDecals.swift), checked on the CPU geometry.

/// Signed volume of a closed mesh (positive when it faces outward).
private func volume(_ g: MeshGeometry) -> Float {
    var v: Float = 0
    for t in stride(from: 0, to: g.indices.count - 2, by: 3) {
        let a = g.vertices[Int(g.indices[t])].position, b = g.vertices[Int(g.indices[t + 1])].position
        let c = g.vertices[Int(g.indices[t + 2])].position
        v += dot(a, cross(b, c)) / 6
    }
    return v
}

/// Edges (by position) without exactly one face on each side.
private func openEdges(_ g: MeshGeometry) -> Int {
    MeshCSGSolid(g).mesh().openEdges
}

/// Triangles whose winding disagrees with their vertex normals.
private func flippedTriangles(_ g: MeshGeometry) -> Int {
    var count = 0
    for t in stride(from: 0, to: g.indices.count - 2, by: 3) {
        let v = (0..<3).map { g.vertices[Int(g.indices[t + $0])] }
        let n = cross(v[1].position - v[0].position, v[2].position - v[0].position)
        guard length(n) > 1e-10 else { continue }
        if dot(n, v[0].normal + v[1].normal + v[2].normal) <= 0 { count += 1 }
    }
    return count
}

private func geometry(_ build: MeshBuild, _ name: String, warnings: inout [String]) -> MeshGeometry? {
    let expansion = build.expansion()
    let gathered = expansion.build.gatheringSculpts(sources: expansion.sources).build
    return gathered.parts.first { $0.name == name }?.geometry(warnings: &warnings)
}

private func cutter(_ name: String, _ shape: MeshBuildShape = .box, parent: String, position: Vec3 = .zero, rotation: Vec3 = .zero,
                    size: Vec3, blend: MeshBuildBlend = .subtract) -> MeshBuildPart {
    var part = MeshBuildPart(name: name, shape: shape, parent: parent, position: position, rotation: rotation, size: size)
    part.blend = blend
    return part
}

@MainActor private func importBuild(_ build: MeshBuild, _ body: (AssetDatabase, AssetID) throws -> Void) throws {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildHardSurfaceTests-\(UUID().uuidString)", isDirectory: true)
    let project = try Project.create(at: url, name: "HardSurface")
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

@Suite(.serialized) struct MeshBuildHardSurfaceTests {
    // MARK: Cuts

    @Test func aHoleThroughABoxIsClosedWithTheRightVolume() throws {
        let build = MeshBuild(parts: [
            MeshBuildPart(name: "Block", shape: .box, size: Vec3(1, 1, 1)),
            cutter("Hole", .box, parent: "Block", size: Vec3(0.3, 0.4, 2)),
        ])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Block", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        #expect(openEdges(g) == 0)
        #expect(abs(volume(g) - (1 - 0.3 * 0.4)) < 1e-4, "\(volume(g))")
        #expect(flippedTriangles(g) == 0, "the hole's walls face into it")
        // The walls are new faces with hard normals: some vertex at x = 0.15 has a normal along -X.
        #expect(g.vertices.contains { abs($0.position.x - 0.15) < 1e-5 && $0.normal.x < -0.99 })
        // The cutter draws nothing and the part list stays the same for the checks.
        #expect(build.placedParts().map(\.name) == ["Block"])
    }

    @Test func aGrooveRoundABevelledBoxKeepsItsShadingAndVolume() throws {
        var box = MeshBuildPart(name: "Crate", shape: .box, size: Vec3(1, 0.6, 0.8))
        box.bevel = 0.04
        var whole: [String] = []
        let uncut = try #require(box.geometry(warnings: &whole))
        let build = MeshBuild(parts: [box, cutter("Groove", parent: "Crate", size: Vec3(1.2, 0.02, 1.2))])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Crate", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        #expect(openEdges(g) == 0)
        #expect(flippedTriangles(g) == 0)
        // A 2 cm groove all round, as deep as the cutter reaches: it removes the 1.2 x 1.2 band outside the box's
        // flat sides (the box is 1 x 0.8 inside the bevels), so the volume falls by at most the band's slab.
        let removed = volume(uncut) - volume(g)
        #expect(removed > 0 && removed < 1 * 0.02 * 0.8 + 0.001, "\(removed)")
    }

    @Test func aRowOfVentsIsOneCutAndDeterministic() throws {
        var vent = cutter("Vent", parent: "Panel", position: Vec3(0, -0.2, -0.05), size: Vec3(0.4, 0.04, 0.06))
        vent.repetition = MeshBuildRepeat(count: 5, offset: Vec3(0, 0.1, 0))
        let build = MeshBuild(parts: [MeshBuildPart(name: "Panel", shape: .box, size: Vec3(0.6, 0.6, 0.1)), vent])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Panel", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        #expect(openEdges(g) == 0)
        // Each slot is 0.4 x 0.04 and 0.03 deep (the cutter's back half is in the panel).
        #expect(abs(volume(g) - (0.6 * 0.6 * 0.1 - 5 * 0.4 * 0.04 * 0.03)) < 1e-4, "\(volume(g))")
        var again: [String] = []
        let parts = build.expansion()
        let gathered = parts.build.gatheringSculpts(sources: parts.sources).build.parts[0]
        let h = try #require(MeshCSGSolidCheck.recompute(gathered, warnings: &again))
        #expect(h.vertices == g.vertices && h.indices == g.indices, "the same inputs give the same mesh")
    }

    @Test func intersectKeepsTheOverlapAndPlanesAreTrimmed() throws {
        let build = MeshBuild(parts: [
            MeshBuildPart(name: "Cube", shape: .box, size: Vec3(1, 1, 1)),
            cutter("Ball", .sphere, parent: "Cube", size: Vec3(1.3, 1.3, 1.3), blend: .intersect),
        ])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Cube", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        #expect(openEdges(g) == 0)
        let v = volume(g)
        #expect(v > 0.75 && v < 1, "between the ball's volume and the cube's: \(v)")
        // A plane is trimmed: the hole is open, with no walls.
        let trimmed = MeshBuild(parts: [
            MeshBuildPart(name: "Sheet", shape: .plane, size: Vec3(1, 1, 1)),
            cutter("Bore", .cylinder, parent: "Sheet", size: Vec3(0.4, 1, 0.4)),
        ])
        let sheet = try #require(geometry(trimmed, "Sheet", warnings: &warnings))
        var area: Float = 0
        for t in stride(from: 0, to: sheet.indices.count, by: 3) {
            let a = sheet.vertices[Int(sheet.indices[t])].position, b = sheet.vertices[Int(sheet.indices[t + 1])].position
            let c = sheet.vertices[Int(sheet.indices[t + 2])].position
            area += length(cross(b - a, c - a)) / 2
        }
        #expect(abs(area - (1 - Float.pi * 0.04)) < 0.02, "\(area)")
        #expect(sheet.vertices.allSatisfy { abs($0.position.y) < 1e-5 }, "no walls")
    }

    @MainActor @Test func cuttersWithoutAnInsideWarnAndWallsTakeTheCuttersLook() throws {
        var paint = cutter("Slot", parent: "Plate", size: Vec3(0.2, 0.2, 0.4))
        paint.color = Vec3(0.1, 0.1, 0.1)
        let flat = MeshBuildPart(name: "Flat", shape: .plane, parent: "Plate")
        var flatCutter = flat
        flatCutter.blend = .subtract
        let build = MeshBuild(parts: [MeshBuildPart(name: "Plate", shape: .box, size: Vec3(1, 1, 0.2)), paint, flatCutter])
        var warnings: [String] = []
        _ = geometry(build, "Plate", warnings: &warnings)
        #expect(warnings.contains { $0.contains("cutter 'Flat' is a plane") }, "\(warnings)")
        #expect(build.sculptWarnings().contains { $0.contains("cutter 'Flat'") })
        try importBuild(build) { database, id in
            let record = try #require(database.record(id))
            #expect(record.importError == nil)
            let prefab = try #require(database.prefab(AssetReference(id)))
            let plate = try #require(node("Plate", in: prefab.roots))
            #expect(plate.mesh != nil, "the plate keeps its own look's faces")
            let walls = try #require(node("Plate/Slot", in: plate.children))
            let mesh = try #require(walls.mesh.flatMap { database.mesh($0) })
            #expect(walls.material.flatMap { database.material($0) }.map { $0.baseColor.x < 0.05 } == true, "the slot's dark color")
            #expect(!mesh.indices.isEmpty && mesh.vertices.allSatisfy { abs($0.position.x) <= 0.1 + 1e-4 })
            #expect(node("Slot", in: prefab.roots)?.mesh == nil, "a cutter draws nothing")
        }
    }

    // MARK: Text

    @Test func textGlyphsHaveTheirHeightCountAndHoles() throws {
        var label = MeshBuildPart(name: "Label", shape: .text)
        label.text = "HOB"
        label.height = 0.1
        label.depth = 0.02
        var warnings: [String] = []
        let g = try #require(label.geometry(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        let b = g.bounds
        #expect(abs(b.halfExtent.y * 2 - 0.1) < 0.006, "cap height: \(b.halfExtent.y * 2)")
        #expect(abs(b.halfExtent.z * 2 - 0.02) < 1e-4)
        #expect(abs(b.center.x) < 0.005 && abs(b.center.y) < 0.005, "centered on the origin")
        #expect(openEdges(g) == 0)
        #expect(volume(g) > 0 && flippedTriangles(g) == 0)
        // Reads from the front: the H (first letter) is at +X.
        let layout = try #require(label.textLayout(height: 0.1, warnings: &warnings))
        #expect(layout.glyphs.count == 3)
        #expect(MeshBuildTextLayout.shapes(layout.glyphs[1]).first?.holes.count == 1, "O has a hole")
        #expect(MeshBuildTextLayout.shapes(layout.glyphs[2]).first?.holes.count == 2, "B has two")
        let front = g.vertices.filter { $0.normal.z < -0.99 }
        #expect(!front.isEmpty && front.allSatisfy { abs($0.position.z + 0.01) < 1e-5 }, "the front face faces -Z")
        // Two lines, left aligned: they start at the origin and are as tall as two lines.
        label.text = "AB\nC"
        label.align = .left
        let two = try #require(label.geometry(warnings: &warnings)).bounds
        #expect(abs((two.center.x + two.halfExtent.x)) < 0.01, "left: from x = 0 toward -X (the reader's right): \(two)")
        #expect(two.halfExtent.y * 2 > 0.2)
        // Flat text has one face toward -Z.
        label.depth = 0
        let flat = try #require(label.geometry(warnings: &warnings))
        #expect(flat.vertices.allSatisfy { $0.position.z == 0 && $0.normal.z == -1 } && flippedTriangles(flat) == 0)
    }

    @Test func engravedTextIsAClosedCut() throws {
        var letters = MeshBuildPart(name: "Serial", shape: .text, parent: "Plate", position: Vec3(0, 0, -0.05))
        letters.text = "A1"
        letters.height = 0.1
        letters.depth = 0.02
        letters.blend = .subtract
        let build = MeshBuild(parts: [MeshBuildPart(name: "Plate", shape: .box, size: Vec3(0.4, 0.2, 0.1)), letters])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Plate", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        #expect(openEdges(g) == 0)
        let v = volume(g)
        #expect(v < 0.4 * 0.2 * 0.1 - 1e-5 && v > 0.4 * 0.2 * 0.1 * 0.9, "\(v)")
    }

    // MARK: Decals

    @Test func decalsConformToCurvedSurfacesAndClipWhereTheyEnd() throws {
        var drum = MeshBuildPart(name: "Drum", shape: .cylinder, position: Vec3(0, 0.5, 0), size: Vec3(0.6, 1, 0.6))
        drum.segments = 32
        var stripe = MeshBuildPart(name: "Band", shape: .decal, parent: "Drum", position: Vec3(0, 0.1, 0))
        stripe.decal = MeshBuildDecal(size: Vec2(0.8, 0.2), shape: .stripe, offset: 0.002)
        let build = MeshBuild(parts: [drum, stripe])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Band", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        // Every vertex and every triangle's middle is about `offset` off the drum (in the drum's space: the decal's parent).
        var drumWarnings: [String] = []
        let drumMesh = try #require(drum.geometry(warnings: &drumWarnings))
        let surface = try #require(MeshSurfaceBVH(drumMesh))
        let offset = Vec3(0, 0.1, 0)
        for v in g.vertices {
            let d = try #require(surface.closestPoint(to: v.position + offset)).distance
            #expect(abs(d - 0.002) < 0.0012, "vertex \(v.position): \(d)")
        }
        for t in stride(from: 0, to: g.indices.count, by: 3) {
            let m = (0..<3).map { g.vertices[Int(g.indices[t + $0])].position }.reduce(Vec3.zero, +) / 3
            let d = try #require(surface.closestPoint(to: m + offset)).distance
            #expect(d > 0.0005 && d < 0.0035, "triangle middle \(m): \(d)")
        }
        // Wider than the drum: clipped where the drum turns away (no point beyond its sides).
        #expect(g.vertices.allSatisfy { abs($0.position.x) < 0.31 } && g.bounds.halfExtent.x > 0.25)
        #expect(g.vertices.allSatisfy { $0.position.z < 0 && $0.normal.z < 0 }, "on the front, facing out")
        #expect(flippedTriangles(g) == 0)
        // Stripes alternate in its texture.
        let image = try #require(build.expansion().build.parts[1].decalImage(warnings: &warnings))
        let row = image.height / 2
        let alphas = (0..<image.width).map { image.pixels[(row * image.width + $0) * 4 + 3] }
        #expect(alphas.contains(255) && alphas.contains(0))
    }

    @MainActor @Test func decalsLandOnBoxesAndPaintText() throws {
        var number = MeshBuildPart(name: "Number", shape: .decal, position: Vec3(0, 0.5, -1), color: Vec3(1, 1, 1))
        number.on = ["Door"]
        number.text = "27"
        number.decal = MeshBuildDecal(size: Vec2(0.4, 0.3))
        let build = MeshBuild(parts: [MeshBuildPart(name: "Door", shape: .box, position: Vec3(0, 0.5, 0), size: Vec3(1, 1, 0.1)), number])
        var warnings: [String] = []
        let g = try #require(geometry(build, "Number", warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        // The door's front is at z = -0.05 in the model; the decal (at z = -1) lands 1 mm in front of it.
        #expect(g.vertices.allSatisfy { abs($0.position.z - (0.95 - 0.001)) < 1e-4 }, "\(g.bounds)")
        let image = try #require(build.parts[1].decalImage(warnings: &warnings))
        let covered = stride(from: 3, to: image.pixels.count, by: 4).filter { image.pixels[$0] > 128 }.count
        #expect(covered > image.width * image.height / 20 && covered < image.width * image.height / 2, "\(covered)")
        // A decal over nothing warns; spatial checks don't see decals as parts that float.
        var lost = build
        lost.parts[1].position = Vec3(3, 3, -1)
        var lostWarnings: [String] = []
        #expect(geometry(lost, "Number", warnings: &lostWarnings) == nil)
        #expect(lostWarnings.contains { $0.contains("lands on no surface") }, "\(lostWarnings)")
        try importBuild(build) { database, id in
            let record = try #require(database.record(id))
            #expect(record.importError == nil)
            let prefab = try #require(database.prefab(AssetReference(id)))
            let decal = try #require(node("Number", in: prefab.roots)?.material.flatMap { database.material($0) })
            #expect(decal.alphaMode == .blend && decal.texture != nil, "the decal is blended with its text texture")
        }
    }
}

/// Recomputes a cut part's mesh without the cache (determinism).
private enum MeshCSGSolidCheck {
    static func recompute(_ part: MeshBuildPart, warnings: inout [String]) -> MeshGeometry? {
        var marked = part
        marked.name += " (fresh)"  // a different cache key
        return marked.cutMesh(warnings: &warnings)?.geometry
    }
}
