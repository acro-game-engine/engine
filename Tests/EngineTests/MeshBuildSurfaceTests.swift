import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Surface queries on a mesh build's placed parts (MeshBuildSurface.swift): placement, rays,
// closest points, sections, gaps and overlaps, and mesh topology.

private func close(_ a: Vec3, _ b: Vec3, _ tolerance: Float = 0.002) -> Bool { length(a - b) <= tolerance }

@Suite struct MeshBuildSurfaceTests {
    @Test func placedPartsFollowTheImporter() throws {
        // A group turned 90° about z carries its child; a mirrored copy and a sculpt's child.
        let build = MeshBuild(parts: [
            MeshBuildPart(name: "Hinge", shape: .group, position: Vec3(0, 1, 0), rotation: Vec3(0, 0, 90)),
            MeshBuildPart(name: "Bar Left", shape: .box, parent: "Hinge", position: Vec3(1, 0, 0), size: Vec3(2, 0.2, 0.2)),
            MeshBuildPart(name: "Peg", shape: .box, position: Vec3(1, 0, 0), size: Vec3(0.1, 0.1, 0.1)),
            MeshBuildPart(name: "Blob", shape: .sculpt),
            MeshBuildPart(name: "Core", shape: .sphere, parent: "Blob"),
        ])
        var mirrored = build
        mirrored.parts[2].mirror = [.x]
        let placed = mirrored.placedParts()
        #expect(placed.map(\.name) == ["Hinge", "Bar Left", "Peg", "Blob", "Peg (mirror x)"], "\(placed.map(\.name))")
        #expect(placed[0].geometry == nil && placed[3].geometry != nil, "a group has no mesh; a sculpt is one")
        let surface = MeshBuildSurface(placed: placed)
        #expect(surface.parts.map(\.name) == ["Bar Left", "Peg", "Blob", "Peg (mirror x)"] && surface.groups.map(\.name) == ["Hinge"])
        let bar = try #require(surface.parts.first { $0.name == "Bar Left" }?.mesh)
        #expect(close(bar.lo, Vec3(-0.1, 1, -0.1)) && close(bar.hi, Vec3(0.1, 3, 0.1)), "turned upright by the hinge")
        #expect(surface.parts[3].index == 4 && close(surface.parts[3].mesh.lo, Vec3(-1.05, -0.05, -0.05)))
    }

    @Test func raysClosestPointsAndInside() throws {
        let surface = MeshBuildSurface(MeshBuild(parts: [MeshBuildPart(name: "Box", shape: .box, position: Vec3(0, 0.5, 0))]))
        let mesh = surface.parts[0].mesh
        #expect(mesh.triangles.count == 12 && abs(mesh.surfaceArea - 6) < 1e-4)
        let hits = surface.raycast(from: Vec3(-2, 0.5, 0), direction: Vec3(3, 0, 0))
        #expect(hits.count == 2 && close(hits[0].point, Vec3(-0.5, 0.5, 0)) && hits[0].entering && !hits[1].entering)
        #expect(close(hits[0].normal, Vec3(-1, 0, 0), 1e-5) && abs(hits[1].distance - 2.5) < 1e-4)
        #expect(surface.raycast(from: Vec3(-2, 3, 0), direction: Vec3(1, 0, 0)).isEmpty)
        let c = try #require(surface.closestPoint(to: Vec3(0.2, 0.5, 0.1)))
        #expect(close(c.point, Vec3(0.5, 0.5, 0.1)) && abs(c.distance - 0.3) < 1e-4, "from inside: the nearest face")
        #expect(mesh.contains(Vec3(0.1, 0.2, -0.3)) && !mesh.contains(Vec3(0.6, 0.5, 0)))
        let seen = try #require(surface.surfacePoint(part: 0, toViewer: Vec3(0, 1, 0), through: Vec3(0.3, 7, -0.2)))
        #expect(close(seen.point, Vec3(0.3, 1, -0.2)) && close(seen.normal, Vec3(0, 1, 0), 1e-5))
        #expect(surface.surfacePoint(part: 0, toViewer: Vec3(0, 1, 0), through: Vec3(3, 0, 0)) == nil)
        let report = mesh.edgeReport()
        #expect(report.open == 0 && report.nonManifold == 0 && surface.isClosed(0))
        let wall = try #require(surface.thinnestWall(0))
        #expect(abs(wall.thickness - 1) < 1e-3)
    }

    @Test func sectionsGapsAndOverlaps() throws {
        let build = MeshBuild(parts: [
            MeshBuildPart(name: "A", shape: .box, position: Vec3(0, 0.5, 0)),
            MeshBuildPart(name: "B", shape: .box, position: Vec3(1.2, 0.5, 0), rotation: Vec3(0, 45, 0), size: Vec3(0.2, 1, 0.2)),
            MeshBuildPart(name: "C", shape: .cylinder, position: Vec3(0, 1, 0), size: Vec3(0.4, 0.6, 0.4)),
        ])
        let surface = MeshBuildSurface(build)
        // A at x 0.5; B's nearest edge at 1.2 - 0.1 * sqrt(2).
        let gap = surface.proximity(0, 1)
        #expect(abs(gap.distance - (0.7 - 0.1 * Float(2).squareRoot())) < 1e-3 && !gap.crossing && gap.depth == 0)
        #expect(abs(gap.pointA.x - 0.5) < 1e-4 && abs(gap.pointB.x - (1.2 - 0.1 * Float(2).squareRoot())) < 1e-4)
        // C sinks halfway into A: half its surface inside, 0.3 m at most (its bottom's middle).
        let sunk = surface.proximity(2, 0)
        #expect(sunk.crossing && abs(sunk.insideA - 0.5) < 0.12 && abs(sunk.depth - 0.3) < 0.02 && sunk.deepestPart == 0, "\(sunk)")
        // A cut across y at 0.5: A's square and B's turned square; C isn't there.
        let cut = surface.section(axis: 1, at: 0.5)
        #expect(cut.map(\.name) == ["A", "B"] && cut.allSatisfy { $0.closed == [true] && $0.polylines[0].count == 4 })
        #expect(close(cut[1].hi - cut[1].lo, Vec3(0.2 * Float(2).squareRoot(), 0, 0.2 * Float(2).squareRoot())))
        // Triangle helpers.
        #expect(MeshSurfaceBVH.trianglesCross(Vec3(-1, 0, -1), Vec3(1, 0, -1), Vec3(0, 0, 1), Vec3(0, -1, 0), Vec3(0, 1, 0), Vec3(0.2, 0, 0.3)))
        #expect(!MeshSurfaceBVH.trianglesCross(Vec3(-1, 0, -1), Vec3(1, 0, -1), Vec3(0, 0, 1), Vec3(0, 1, 0), Vec3(0, 2, 0), Vec3(1, 1, 0)))
        let d = MeshSurfaceBVH.triangleDistance(Vec3(0, 0, 0), Vec3(1, 0, 0), Vec3(0, 1, 0), Vec3(0, 0, 0.5), Vec3(1, 0, 0.5), Vec3(0, 1, 0.5))
        #expect(abs(d.distance - 0.5) < 1e-5)
    }
}
