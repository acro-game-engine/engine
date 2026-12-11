import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Subdivision cages (MeshBuildCage.swift, MeshBuildCageSubdivision.swift). Float results are
// checked with tolerances, never digests.

private func cageWelded(_ g: MeshGeometry) -> [Int] {
    var ids: [SIMD3<Int>: Int] = [:]
    return g.vertices.map { v in
        let key = SIMD3<Int>(Int((v.position.x * 1e4).rounded()), Int((v.position.y * 1e4).rounded()), Int((v.position.z * 1e4).rounded()))
        if let id = ids[key] { return id }
        ids[key] = ids.count
        return ids.count - 1
    }
}

private func cageIsClosedManifold(_ g: MeshGeometry) -> Bool {
    let ids = cageWelded(g)
    var edges: [SIMD2<Int>: Int] = [:]
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let a = ids[Int(g.indices[t])], b = ids[Int(g.indices[t + 1])], c = ids[Int(g.indices[t + 2])]
        guard a != b, b != c, a != c else { continue }
        for (p, q) in [(a, b), (b, c), (c, a)] { edges[SIMD2(p, q), default: 0] += 1 }
    }
    return !edges.isEmpty && edges.allSatisfy { edge, count in count == 1 && edges[SIMD2(edge.y, edge.x)] == 1 }
}

private func cageVolume(_ g: MeshGeometry) -> Float {
    var v: Float = 0
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let a = g.vertices[Int(g.indices[t])].position, b = g.vertices[Int(g.indices[t + 1])].position
        let c = g.vertices[Int(g.indices[t + 2])].position
        v += dot(a, cross(b, c)) / 6
    }
    return v
}

/// A unit cube cage [-0.5, 0.5]³, faces outward.
private let cubePoints: [Vec3] = [
    Vec3(-0.5, -0.5, -0.5), Vec3(0.5, -0.5, -0.5), Vec3(0.5, -0.5, 0.5), Vec3(-0.5, -0.5, 0.5),
    Vec3(-0.5, 0.5, -0.5), Vec3(0.5, 0.5, -0.5), Vec3(0.5, 0.5, 0.5), Vec3(-0.5, 0.5, 0.5),
]
private let cubeFaces: [[Int]] = [[0, 1, 2, 3], [4, 7, 6, 5], [0, 4, 5, 1], [1, 5, 6, 2], [2, 6, 7, 3], [3, 7, 4, 0]]

private func cubePart(levels: Int = 2, creases: [MeshBuildCrease]? = nil) -> MeshBuildPart {
    var part = MeshBuildPart(name: "MeshBuildCageTests Cube", shape: .cage)
    part.points = cubePoints
    part.faces = cubeFaces
    part.creases = creases
    part.levels = levels
    return part
}

private func allCubeEdges(_ sharpness: Float) -> [MeshBuildCrease] {
    MeshBuildCage(points: cubePoints, faces: cubeFaces).edges.map { MeshBuildCrease($0.0, $0.1, sharpness) }
}

@Suite struct MeshBuildCageTests {
    @Test func cubeCageFirstLevelMatchesCatmullClark() throws {
        var warnings: [String] = []
        let mesh = try #require(cubePart(levels: 1).cageMesh(warnings: &warnings))
        #expect(warnings.isEmpty)
        // Corner of a cube after one step: (Q + 2R) / 3 with Q = 1/6, R = 1/3 per axis -> 5/18.
        let first = mesh.stencils[0].apply(cubePoints)
        #expect(abs(first[6].x - 5 / 18) < 1e-5 && abs(first[6].y - 5 / 18) < 1e-5 && abs(first[6].z - 5 / 18) < 1e-5)
        // Edge points: (v0 + v1 + f0 + f1) / 4; the +x+y edge (5-6): ((.5,.5,-.5)+(.5,.5,.5)+(.5,0,0)+(0,.5,0))/4.
        let level = MeshBuildCageLevel(vertexCount: 8, faceStart: [0, 4, 8, 12, 16, 20, 24], faceVerts: cubeFaces.flatMap { $0.map(Int32.init) },
                                       vertexSharpness: [Float](repeating: 0, count: 8)) { _ in 0 }
        let e = (0..<level.edgeA.count).first { Set([level.edgeA[$0], level.edgeB[$0]]) == Set([5, 6]) }!
        let p = first[8 + e]
        #expect(abs(p.x - 0.375) < 1e-5 && abs(p.y - 0.375) < 1e-5 && abs(p.z) < 1e-5)
    }

    @Test func smoothCubeIsClosedOutwardAndInsideTheCage() throws {
        var warnings: [String] = []
        let g = try #require(cubePart().geometry(warnings: &warnings))
        #expect(warnings.isEmpty)
        #expect(cageIsClosedManifold(g))
        #expect(cageVolume(g) > 0.3 && cageVolume(g) < 1)
        let b = g.bounds
        #expect(b.halfExtent.x < 0.5 && b.halfExtent.x > 0.3)
        #expect(abs(b.center.x) < 1e-4 && abs(b.center.y) < 1e-4)
        // 6 faces x 4 quads x 4 (level 2) x 2 triangles.
        #expect(g.indices.count / 3 == 6 * 4 * 4 * 2)
        // Smooth normals point away from the center.
        for v in g.vertices { #expect(dot(v.normal, v.position) > 0) }
    }

    @Test func sharpCreasesKeepTheCube() throws {
        let g = try #require(cubePart(levels: 3, creases: allCubeEdges(10)).geometry())
        let b = g.bounds
        #expect(abs(b.halfExtent.x - 0.5) < 1e-5 && abs(b.halfExtent.y - 0.5) < 1e-5)
        // Flat faces with hard normals: every normal is an axis.
        for v in g.vertices { #expect(max(abs(v.normal.x), abs(v.normal.y), abs(v.normal.z)) > 0.999) }
        #expect(cageIsClosedManifold(g))
    }

    @Test func semiSharpCreasesGrowWithSharpness() throws {
        var volumes: [Float] = []
        for s: Float in [0, 0.5, 1, 2, 10] {
            let g = try #require(cubePart(levels: 3, creases: allCubeEdges(s)).geometry())
            volumes.append(cageVolume(g))
        }
        for k in 1..<volumes.count { #expect(volumes[k] > volumes[k - 1] + 1e-4) }
        #expect(abs(volumes.last! - 1) < 1e-3)
    }

    @Test func openPlaneUsesBoundaryRules() throws {
        var part = MeshBuildPart(name: "MeshBuildCageTests Plane", shape: .cage, size: Vec3(2, 1, 2))
        part.from = MeshBuildCageStart(.plane, segments: [3, 3])
        var warnings: [String] = []
        let g = try #require(part.geometry(warnings: &warnings))
        #expect(warnings.isEmpty)
        let b = g.bounds
        // The boundary is a smooth curve through the boundary points: the edge midpoints reach the side, corners round in.
        #expect(abs(b.halfExtent.x - 1) < 1e-4 && b.halfExtent.y < 1e-5)
        for v in g.vertices { #expect(v.normal.y > 0.999) }
        let corner = g.vertices.map(\.position).max { $0.x + $0.z < $1.x + $1.z }!
        #expect(corner.x < 0.99 && corner.z < 0.99)
        // Corner points stay put.
        part.cornerPoints = [0, 3, 12, 15]
        let pinned = try #require(part.geometry())
        let far = pinned.vertices.map(\.position).max { $0.x + $0.z < $1.x + $1.z }!
        #expect(abs(far.x - 1) < 1e-4 && abs(far.z - 1) < 1e-4)
    }

    @Test func stencilsRebuildEveryVertexFromTheCage() throws {
        var warnings: [String] = []
        var part = cubePart(levels: 2, creases: [MeshBuildCrease(4, 5, 1.5)])
        part.cornerPoints = [2]
        let mesh = try #require(part.cageMesh(warnings: &warnings))
        for v in stride(from: 0, to: mesh.geometry.vertices.count, by: 7) {
            let weights = mesh.weights(ofVertex: v)
            #expect(abs(weights.reduce(0) { $0 + $1.weight } - 1) < 1e-4)
            let p = weights.reduce(Vec3.zero) { $0 + mesh.cage.points[$1.point] * $1.weight }
            #expect(length(p - mesh.geometry.vertices[v].position) < 1e-4)
        }
        // The cage's corner point is point 2 at every level, and stays where it is.
        let corner = mesh.geometry.vertices.indices.first { mesh.vertexPoints[$0] == 2 }!
        #expect(length(mesh.geometry.vertices[corner].position - cubePoints[2]) < 1e-5)
    }

    @Test func wrongWindingsAreFixed() throws {
        var part = cubePart()
        part.faces![2].reverse()
        var warnings: [String] = []
        let g = try #require(part.geometry(warnings: &warnings))
        #expect(warnings.contains { $0.contains("flipped") })
        #expect(cageIsClosedManifold(g) && cageVolume(g) > 0)
        // A cage written clockwise throughout is turned out without a warning.
        var inside = cubePart()
        inside.faces = cubeFaces.map { $0.reversed() }
        var none: [String] = []
        let h = try #require(inside.geometry(warnings: &none))
        #expect(none.isEmpty && cageVolume(h) > 0)
    }

    @Test func badIndicesAndCreasesWarn() throws {
        var part = cubePart()
        part.faces = cubeFaces + [[0, 1, 99], [3, 3, 2]]
        part.creases = [MeshBuildCrease(0, 6, 2), MeshBuildCrease(0, 1, 40)]
        part.cornerPoints = [50]
        part.levels = 9
        var warnings: [String] = []
        _ = try #require(part.geometry(warnings: &warnings))
        #expect(warnings.contains { $0.contains("faces 6, 7") })
        #expect(warnings.contains { $0.contains("aren't edges") })
        #expect(warnings.contains { $0.contains("clamped") })
        #expect(warnings.contains { $0.contains("cornerPoints 50") })
        #expect(warnings.contains { $0.contains("levels must be 0...4") })
        var empty = MeshBuildPart(name: "MeshBuildCageTests Empty", shape: .cage)
        empty.points = cubePoints
        empty.faces = []
        var none: [String] = []
        #expect(empty.geometry(warnings: &none) == nil && none.contains { $0.contains("needs faces") })
    }

    @Test func triangleBudgetLowersLevels() throws {
        var part = MeshBuildPart(name: "MeshBuildCageTests Dense", shape: .cage)
        part.from = MeshBuildCageStart(.box, segments: [6, 6, 6])
        part.levels = 4
        var warnings: [String] = []
        let g = try #require(part.geometry(warnings: &warnings))
        #expect(warnings.contains { $0.contains("budget") && $0.contains("levels 3") })
        #expect(g.indices.count / 3 <= MeshBuildPart.maxCageTriangles)
    }

    @Test func mirroredCageWeldsAtTheSeam() throws {
        // The +x half of a 2 x 1 x 1 box grid, open at x = 0.
        let full = MeshBuildCage.box(2, 1, 1)
        let keep = full.points.indices.filter { full.points[$0].x > -1e-6 }
        let remap = Dictionary(uniqueKeysWithValues: keep.enumerated().map { ($0.element, $0.offset) })
        var half = MeshBuildPart(name: "MeshBuildCageTests Half", shape: .cage, position: Vec3(0, 0.5, 0))
        half.points = keep.map { full.points[$0] }
        half.faces = full.faces.filter { $0.allSatisfy { remap[$0] != nil } }.map { $0.map { remap[$0]! } }
        half.mirror = [.x]
        var whole = MeshBuildPart(name: "MeshBuildCageTests Whole", shape: .cage, position: Vec3(0, 0.5, 0))
        whole.points = full.points
        whole.faces = full.faces

        let build = MeshBuild(parts: [half, whole])
        let expanded = build.expansion()
        #expect(expanded.copies.isEmpty)
        let welded = try #require(expanded.build.parts.first { $0.name == half.name })
        var warnings: [String] = []
        let g = try #require(welded.geometry(warnings: &warnings))
        #expect(warnings.isEmpty)
        let reference = try #require(whole.geometry())
        #expect(cageIsClosedManifold(g))
        #expect(g.indices.count == reference.indices.count)
        #expect(length(g.bounds.halfExtent - reference.bounds.halfExtent) < 1e-4)
        #expect(abs(cageVolume(g) - cageVolume(reference)) < 1e-4)
        // weld: false keeps two open halves.
        var separate = half
        separate.weld = false
        let copies = MeshBuild(parts: [separate]).expansion().build.parts
        #expect(copies.allSatisfy { $0.shape == .cage })
        #expect(!cageIsClosedManifold(try #require(copies[0].geometry())))
    }

    @Test func weldFollowsAnOffsetParentPlane() throws {
        // A half sitting at x = 0.3 in its parent, rotated 90° about y: the parent's x = 0 plane is the part's z = 0.3 plane.
        var part = MeshBuildPart(name: "MeshBuildCageTests Offset", shape: .cage, position: Vec3(0.3, 0.5, 0), rotation: Vec3(0, 90, 0))
        part.cageWeldAxes = [.x]
        let plane = try #require(part.cageWeldPlanes.first)
        let local = Vec3(0, 0, 0.3)
        let world = Quat(eulerDegrees: part.rotation) * local + part.position
        #expect(abs(world.x - (dot(plane.normal, local) + plane.offset)) < 1e-5)
    }

    @Test func fromStartsAndMaterializing() throws {
        for shape in MeshBuildCageStart.Shape.allCases {
            var part = MeshBuildPart(name: "MeshBuildCageTests \(shape.rawValue)", shape: .cage, size: Vec3(0.8, 0.4, 0.6))
            part.from = MeshBuildCageStart(shape)
            var warnings: [String] = []
            let g = try #require(part.geometry(warnings: &warnings))
            #expect(warnings.isEmpty, "\(shape): \(warnings)")
            if shape != .plane { #expect(cageIsClosedManifold(g) && cageVolume(g) > 0, "\(shape)") }
            let solid = MeshBuild(parts: [part]).materializingCages().parts[0]
            #expect(solid.from == nil && solid.points != nil && solid.size == Vec3(1, 1, 1))
            let h = try #require(solid.geometry())
            #expect(length(h.bounds.halfExtent - g.bounds.halfExtent) < 1e-4)
        }
    }

    @Test func fileKeysRoundTripAndOldFilesDontChange() throws {
        let old = #"{"name":"Box","shape":"box","size":[1,2,3]}"#
        let part = try JSONDecoder().decode(MeshBuildPart.self, from: Data(old.utf8))
        let text = String(decoding: try JSONEncoder().encode(part), as: UTF8.self)
        for key in ["points", "faces", "creases", "levels", "cornerPoints", "from", "weld"] { #expect(!text.contains("\"\(key)\"")) }
        let json = #"{"shape":"cage","points":[[0,0,0],[1,0,0],[0,1,0]],"faces":[[0,1,2]],"creases":[[0,1],[1,2,0.5]],"levels":3,"cornerPoints":[2],"from":{"shape":"cylinder","segments":[6,2]},"weld":false}"#
        let cage = try JSONDecoder().decode(MeshBuildPart.self, from: Data(json.utf8))
        #expect(cage.creases == [MeshBuildCrease(0, 1, 10), MeshBuildCrease(1, 2, 0.5)])
        #expect(cage.from == MeshBuildCageStart(.cylinder, segments: [6, 2]) && cage.levels == 3 && cage.weld == false)
        let again = try JSONDecoder().decode(MeshBuildPart.self, from: JSONEncoder().encode(cage))
        #expect(again == cage)
        let short = try JSONDecoder().decode(MeshBuildPart.self, from: Data(#"{"shape":"cage","from":"sphere"}"#.utf8))
        #expect(short.from == MeshBuildCageStart(.sphere))
        #expect(String(decoding: try JSONEncoder().encode(short.from), as: UTF8.self) == "\"sphere\"")
    }

    @Test func composesWithDeformLooksAndSculpts() throws {
        var bent = cubePart()
        bent.size = Vec3(0.3, 1, 0.3)
        bent.deform = [.bend(.x, 40)]
        let straight = try #require(cubePart().geometry())
        let g = try #require(bent.geometry())
        #expect(g.bounds.center.x > straight.bounds.center.x + 0.01)
        bent.look = "paintedMetal"
        #expect(bent.triplanarMapping != nil)
        // A closed cage melts into a sculpt; an open one is left out with a warning.
        var sculpt = MeshBuildPart(name: "MeshBuildCageTests Sculpt", shape: .sculpt, position: Vec3(0, 0.5, 0))
        sculpt.resolution = 24
        var child = cubePart()
        child.parent = sculpt.name
        var open = MeshBuildPart(name: "MeshBuildCageTests Sheet", shape: .cage, parent: sculpt.name)
        open.from = MeshBuildCageStart(.plane)
        let gathered = MeshBuild(parts: [sculpt, child, open]).gatheringSculpts()
        let s = try #require(gathered.build.parts.first { $0.name == sculpt.name })
        var warnings: [String] = []
        let mesh = try #require(s.geometry(warnings: &warnings))
        #expect(mesh.bounds.halfExtent.x > 0.3)
        #expect(warnings.contains { $0.contains("open cage") })
    }
}
