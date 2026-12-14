import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineMeshBuild

// Cage operations and selections (MeshBuildCageOps.swift, MeshBuildCageSelection.swift).

private func cube(_ segments: Int = 1) -> MeshBuildCageEdit {
    let c = MeshBuildCage.box(segments, segments, segments)
    return MeshBuildCageEdit(points: c.points, faces: c.faces)
}

private func op(_ json: String) throws -> MeshBuildCageOp {
    try JSONDecoder().decode(MeshBuildCageOp.self, from: Data(json.utf8))
}

/// Signed volume (positive: faces wound counter-clockwise from outside).
private func volume(_ e: MeshBuildCageEdit) -> Float {
    var v: Float = 0
    for face in e.faces {
        for k in 1..<(face.count - 1) { v += dot(e.points[face[0]], cross(e.points[face[k]], e.points[face[k + 1]])) / 6 }
    }
    return v
}

private func faceCenter(_ e: MeshBuildCageEdit, _ f: Int) -> Vec3 {
    e.faces[f].reduce(Vec3.zero) { $0 + e.points[$1] } / Float(e.faces[f].count)
}

/// The +x half of a box grid, open at x = 0, welded across x.
private func halfBox() -> MeshBuildPart {
    let full = MeshBuildCage.box(2, 2, 2)
    let keep = full.points.indices.filter { full.points[$0].x > -1e-6 }
    let remap = Dictionary(uniqueKeysWithValues: keep.enumerated().map { ($0.element, $0.offset) })
    var part = MeshBuildPart(name: "Half", shape: .cage)
    part.points = keep.map { full.points[$0] }
    part.faces = full.faces.filter { f in f.allSatisfy { remap[$0] != nil } && !f.allSatisfy { abs(full.points[$0].x) < 1e-6 } }
        .map { $0.map { remap[$0]! } }
    part.mirror = [.x]
    return part
}

@Suite struct MeshBuildCageOpsTests {
    @Test func selections() throws {
        let e = cube(2)  // 26 points, 24 faces
        #expect(e.points.count == 26 && e.faces.count == 24)
        #expect(try e.select(MeshBuildCageSelection(facing: MeshBuildCageFacing(.named("up"))), faces: true).count == 4)
        #expect(try e.select(MeshBuildCageSelection(whereAxes: ["y": MeshBuildCageRange(above: 0.4)])).count == 9)
        #expect(try e.select(try JSONDecoder().decode(MeshBuildCageSelection.self, from: Data(#"{"where": {"y": 0.5}}"#.utf8))).count == 9)
        // Faces from points: only faces whose points are all selected.
        #expect(try e.select(MeshBuildCageSelection(whereAxes: ["y": MeshBuildCageRange(above: 0.4)]), faces: true).count == 4)
        let top = try e.select(MeshBuildCageSelection(whereAxes: ["y": MeshBuildCageRange(above: 0.4)]))
        // An edge loop round the middle: 8 points.
        let mid = e.points.indices.filter { abs(e.points[$0].y) < 1e-6 && abs(e.points[$0].z + 0.5) < 1e-6 }.sorted { e.points[$0].x < e.points[$1].x }
        let loop = try e.select(MeshBuildCageSelection(loop: [mid[0], mid[1]]))
        #expect(loop.count == 8 && loop.allSatisfy { abs(e.points[$0].y) < 1e-6 })
        // The ring across that edge: 8 vertical-ish rungs crossing it? It is a ring of quads round the box.
        let ring = try e.select(MeshBuildCageSelection(ring: [mid[0], mid[1]]), faces: true)
        #expect(ring.count == 8)
        // Combining, growing, nearest, shorthands.
        let s = MeshBuildCageSelection(points: top, subtract: [MeshBuildCageSelection(nearest: MeshBuildCageNearest(Vec3(0, 0.5, 0)))])
        #expect(try e.select(s).count == 8)
        #expect(try e.select(MeshBuildCageSelection(nearest: MeshBuildCageNearest(Vec3(0, 0.6, 0)), grow: 1)).count == 5)
        #expect(try e.select(MeshBuildCageSelection(points: top, shrink: 1)).count == 1)
        #expect(try e.select(MeshBuildCageSelection(box: MeshBuildCageBox(center: Vec3(0.5, 0.5, 0.5), size: Vec3(0.2, 0.2, 0.2)))).count == 1)
        #expect(try e.select(MeshBuildCageSelection(sphere: MeshBuildCageSphere(center: .zero, radius: 0.51))).count == 6)
        #expect(try e.select(MeshBuildCageSelection(plane: MeshBuildCagePlane(point: Vec3(0.4, 0, 0), normal: .named("right")))).count == 9)
        let shorthand = try JSONDecoder().decode([MeshBuildCageSelection].self, from: Data(#"["all", [1, 2], "Top"]"#.utf8))
        #expect(shorthand[0].all == true && shorthand[1].points == [1, 2] && shorthand[2].group == ["Top"])
        #expect(throws: MeshBuildCageOpError.self) { try e.select(.named("Missing")) }
        #expect(throws: MeshBuildCageOpError.self) { try e.select(MeshBuildCageSelection(loop: [0, 25])) }
    }

    @Test func extrudeGrowsTaperedRings() throws {
        var e = cube()
        let result = try e.apply(try op(#"{"op": "extrude", "select": {"facing": "up"}, "distance": 1, "steps": 2, "scale": 0.5, "as": "Top"}"#))
        #expect(result.warnings.isEmpty, "\(result.warnings)")
        #expect(e.points.count == 16 && e.faces.count == 14)
        #expect(e.isClosed && volume(e) > 1)
        let top = try #require(e.faceGroups["Top"]?.first)
        #expect(abs(faceCenter(e, top).y - 1.5) < 1e-5)
        let ring = e.faces[top].map { e.points[$0] }
        #expect(abs(ring.map(\.x).max()! - 0.125) < 1e-5)  // 0.5 → 0.25 → 0.125 half widths
        #expect(e.pointGroups["Top"]?.count == 4)
        // Per-step lists and a sideways offset.
        var f = cube()
        try f.apply(try op(#"{"op": "extrude", "select": {"facing": "right"}, "distance": [0.2, 0.3], "scale": [1, 0.8], "offset": [0, 0.1, 0]}"#))
        #expect(f.points.count == 16 && f.isClosed && volume(f) > 1)
        #expect(abs(f.points.map(\.x).max()! - 1.0) < 1e-5)
        #expect(abs(f.points.map(\.y).max()! - 0.6) < 1e-4)
        // Each point along its own normal.
        var each = cube()
        try each.apply(try op(#"{"op": "extrude", "select": {"facing": "up"}, "distance": 0.1, "direction": "each"}"#))
        #expect(each.isClosed && abs(each.points.map(\.y).max()! - 0.6) < 1e-5)
        // scale 0 closes it into a point: the end face collapses and the walls become triangles.
        var g = cube()
        let tip = try g.apply(try op(#"{"op": "extrude", "select": {"facing": "up"}, "distance": 0.5, "scale": 0}"#))
        #expect(g.points.count == 9 && g.faces.count == 9 && g.isClosed && volume(g) > 1)
        #expect(tip.warnings.contains { $0.contains("merged") })
    }

    @Test func insetAndDelete() throws {
        var e = cube()
        try e.apply(try op(#"{"op": "inset", "select": {"facing": "up"}, "amount": 0.1, "depth": -0.05, "as": "Inner"}"#))
        #expect(e.points.count == 12 && e.faces.count == 10 && e.isClosed && volume(e) > 0.9)
        let inner = try #require(e.faceGroups["Inner"]?.first)
        #expect(e.faces[inner].allSatisfy { abs(e.points[$0].x) < 0.41 && abs(e.points[$0].y - 0.45) < 1e-5 })
        // Individual insets on two neighbouring faces.
        var f = cube(2)
        try f.apply(try op(#"{"op": "inset", "select": {"facing": "up"}, "amount": 0.05, "individual": true}"#))
        #expect(f.faces.count == 24 + 16 && f.isClosed)
        // Too wide: turned over.
        var g = cube()
        let wide = try g.apply(try op(#"{"op": "inset", "select": {"facing": "up"}, "amount": 0.7}"#))
        #expect(wide.warnings.contains { $0.contains("turned over") })
        // Delete opens a hole and reports its border.
        var h = cube(2)
        let hole = try h.apply(try op(#"{"op": "delete", "select": {"facing": "front"}, "as": "Rim"}"#))
        #expect(h.faces.count == 20 && h.points.count == 25 && !h.isClosed)
        #expect(hole.points.count == 8 && h.pointGroups["Rim"]?.count == 8)
        #expect(throws: MeshBuildCageOpError.self) { try h.apply(try op(#"{"op": "delete", "select": "all"}"#)) }
    }

    @Test func insertLoopBevelAndCrease() throws {
        var e = cube()
        // A vertical edge: the ring runs round the four sides.
        let edge = e.faces.flatMap { f in f.indices.map { (f[$0], f[($0 + 1) % f.count]) } }
            .first { abs(e.points[$0.0].x - e.points[$0.1].x) < 1e-6 && abs(e.points[$0.0].z - e.points[$0.1].z) < 1e-6 }!
        let r = try e.apply(try op(#"{"op": "insertLoop", "edge": [\#(edge.0), \#(edge.1)], "at": 0.25, "as": "Cut"}"#))
        #expect(r.points.count == 4 && e.points.count == 12 && e.faces.count == 10 && e.isClosed && r.warnings.isEmpty)
        let ys = Set(r.points.map { e.points[$0].y })
        #expect(ys.count == 1)
        // Several evenly spread loops.
        var f = cube()
        try f.apply(try op(#"{"op": "insertLoop", "edge": [\#(edge.0), \#(edge.1)], "cuts": 3}"#))
        #expect(f.points.count == 20 && f.faces.count == 18 && f.isClosed)
        // Bevel the top rim of a 2-segment cube: supporting loops on both sides, corner quads on top.
        var g = cube(2)
        let rim = g.points.indices.filter { abs(g.points[$0].y - 0.5) < 1e-6 && (abs(abs(g.points[$0].x) - 0.5) < 1e-6 || abs(abs(g.points[$0].z) - 0.5) < 1e-6) }
        let creased = try g.apply(MeshBuildCageOp(.crease, select: MeshBuildCageSelection(points: rim)))
        #expect(g.creases.count == 8 && creased.points.count == 8)
        let bevel = try g.apply(MeshBuildCageOp(.bevel, select: MeshBuildCageSelection(points: rim)).with { $0.width = 0.05 })
        #expect(bevel.warnings.isEmpty, "\(bevel.warnings)")
        #expect(g.isClosed && volume(g) > 0.99)
        #expect(g.points.filter { abs($0.y - 0.45) < 1e-5 }.count == 8)  // the loop under the rim
        #expect(g.points.filter { abs($0.y - 0.5) < 1e-5 && abs(abs($0.x) - 0.45) < 1e-5 && abs(abs($0.z) - 0.45) < 1e-5 }.count == 4)
        #expect(g.creases.count == 8)  // the rim's creases stay on the rim
        // Remove creases with sharpness 0.
        try g.apply(MeshBuildCageOp(.crease, select: MeshBuildCageSelection(points: rim)).with { $0.sharpness = 0 })
        #expect(g.creases.isEmpty)
    }

    @Test func bridgeJoinsTwoHoles() throws {
        // A tube of two rings of quads: delete the middle ring, then bridge the two ends back.
        var start = MeshBuildCage.start(MeshBuildCageStart(.cylinder, segments: [8, 3]))
        start.points = start.points.map { $0 * Vec3(1, 3, 1) }
        var e = MeshBuildCageEdit(points: start.points, faces: start.faces)
        let before = e.faces.count
        try e.apply(try op(#"{"op": "delete", "select": {"where": {"y": [-0.4, 0.4]}}}"#))
        #expect(e.faces.count == before - 8 && !e.isClosed)
        let low = try #require(e.points.indices.first { abs(e.points[$0].y + 0.5) < 1e-5 })
        let high = try #require(e.points.indices.first { abs(e.points[$0].y - 0.5) < 1e-5 })
        let r = try e.apply(try op(#"{"op": "bridge", "select": [\#(low)], "with": [\#(high)], "segments": 2, "as": "Bridge"}"#))
        #expect(r.warnings.isEmpty, "\(r.warnings)")
        #expect(e.faces.count == before + 8 && e.isClosed && volume(e) > 0)
        #expect(e.faceGroups["Bridge"]?.count == 16)
        // The bridge faces are straight (no twist): each joins points straight above each other.
        let mids = e.points.filter { abs($0.y) < 1e-5 }
        #expect(mids.count == 8 && mids.allSatisfy { abs(($0.x * $0.x + $0.z * $0.z).squareRoot() - 0.5) < 1e-4 })
    }

    @Test func moveScaleRotateRelaxFlatten() throws {
        var e = cube(2)
        let top = try e.select(MeshBuildCageSelection(nearest: MeshBuildCageNearest(Vec3(0, 0.6, 0))))[0]
        let side = try e.select(MeshBuildCageSelection(nearest: MeshBuildCageNearest(Vec3(0.5, 0.5, 0))))[0]
        let far = try e.select(MeshBuildCageSelection(nearest: MeshBuildCageNearest(Vec3(0, -0.6, 0))))[0]
        let moved = try e.apply(try op(#"{"op": "move", "select": [\#(top)], "by": [0, 0.2, 0], "falloff": 0.6}"#))
        #expect(abs(e.points[top].y - 0.7) < 1e-5)
        #expect(e.points[side].y > 0.5 && e.points[side].y < 0.7)  // follows part way
        #expect(e.points[far].y == -0.5 && !moved.points.contains(far))
        try e.apply(try op(#"{"op": "move", "select": [\#(top)], "to": [0, 0.5, 0]}"#))
        #expect(abs(e.points[top].y - 0.5) < 1e-5)
        // Scale the top ring about its center; rotate it a quarter turn.
        let ring = MeshBuildCageSelection(whereAxes: ["y": MeshBuildCageRange(above: 0.45)])
        try e.apply(MeshBuildCageOp(.scale, select: ring).with { $0.by = [2, 1, 2] })
        #expect(abs(e.points.map(\.x).max()! - 1) < 1e-5)
        try e.apply(MeshBuildCageOp(.rotate, select: ring).with { $0.degrees = 45; $0.axis = .named("y") })
        #expect(abs(e.points[side].x - 1) > 0.1)
        // Relax evens a bumped point without shrinking the whole cage much.
        var f = cube(2)
        let bumpedTop = try f.select(MeshBuildCageSelection(nearest: MeshBuildCageNearest(Vec3(0, 0.6, 0))))[0]
        f.points[bumpedTop].y = 1.2
        let volumeBefore = volume(cube(2))
        try f.apply(try op(#"{"op": "relax", "iterations": 6}"#))
        #expect(f.points[bumpedTop].y < 0.9)
        #expect(volume(f) > volumeBefore * 0.6)
        // Flatten onto a plane, and projectTo a sphere.
        var g = cube(2)
        try g.apply(try op(#"{"op": "flatten", "select": {"where": {"y": {">": 0}}}, "plane": {"point": [0, 0.2, 0], "normal": "up"}}"#))
        #expect(g.points.filter { $0.y > 0 }.allSatisfy { abs($0.y - 0.2) < 1e-5 })
        try g.apply(try op(#"{"op": "projectTo", "select": "all", "sphere": {"radius": 1}}"#))
        #expect(g.points.allSatisfy { abs(length($0) - 1) < 1e-4 })
        #expect(throws: MeshBuildCageOpError.self) { try g.apply(try op(#"{"op": "projectTo", "select": "all"}"#)) }
    }

    @Test func groupsFollowEveryOperation() throws {
        var e = cube(2)
        try e.apply(try op(#"{"op": "group", "select": {"facing": "front"}, "as": "Front"}"#))
        try e.apply(try op(#"{"op": "group", "select": {"facing": "back"}, "as": "Back"}"#))
        #expect(e.faceGroups["Front"]?.count == 4 && e.pointGroups["Front"]?.count == 9)
        func centers(_ e: MeshBuildCageEdit, _ name: String) -> [Float] {
            e.faceGroups[name]!.map { f -> Float in let c = faceCenter(e, f); return c.x + c.y * 10 + c.z * 100 }.sorted()
        }
        let backCenters = centers(e, "Back")
        // Deleting faces before them renumbers everything.
        try e.apply(try op(#"{"op": "delete", "select": {"facing": "up"}}"#))
        #expect(centers(e, "Back") == backCenters)
        #expect(e.pointGroups["Front"]!.allSatisfy { abs(e.points[$0].z + 0.5) < 1e-6 })
        // A loop cut across the front splits its faces: the pieces stay in the group, and the new
        // points between two front points join its point group.
        let mid = e.points.indices.filter { abs(e.points[$0].y) < 1e-6 && abs(e.points[$0].z + 0.5) < 1e-6 }.sorted { e.points[$0].x < e.points[$1].x }
        let vertical = try #require(e.points.indices.first { abs(e.points[$0].x - e.points[mid[0]].x) < 1e-6 && abs(e.points[$0].z + 0.5) < 1e-6 && abs(e.points[$0].y + 0.5) < 1e-6 })
        try e.apply(try op(#"{"op": "insertLoop", "edge": [\#(vertical), \#(mid[0])]}"#))
        #expect(e.faceGroups["Front"]?.count == 6)
        #expect(e.pointGroups["Front"]?.count == 12)
        let part = e.applied(to: MeshBuildPart(name: "Box", shape: .cage))
        #expect(part.cageGroupWarnings.isEmpty)
        // The groups round-trip through the file.
        let data = try JSONEncoder().encode(part)
        let back = try JSONDecoder().decode(MeshBuildPart.self, from: data)
        #expect(back.pointGroups == part.pointGroups && back.faceGroups == part.faceGroups)
        try e.apply(try op(#"{"op": "ungroup", "names": ["Front"]}"#))
        #expect(e.pointGroups["Front"] == nil && e.faceGroups["Front"] == nil)
        var bad = part
        bad.faceGroups = ["Broken": [999]]
        #expect(bad.shapeWarnings.contains { $0.contains("Broken") })
    }

    @Test func mirrorSeamPointsStayOnThePlane() throws {
        let part = halfBox()
        var e = try #require(MeshBuildCageEdit(part: part))
        #expect(e.seams.count == 1 && e.isClosed)
        // Extrude the front faces (two of them on the seam): no walls in the mirror plane, the
        // seam points of the new ring stay at x = 0.
        let r = try e.apply(try op(#"{"op": "extrude", "select": {"facing": "front"}, "distance": 0.3, "scale": 0.5, "as": "Snout"}"#))
        #expect(r.warnings.isEmpty, "\(r.warnings)")
        #expect(e.isClosed)
        let snout = e.pointGroups["Snout"]!
        #expect(snout.filter { abs(e.points[$0].x) < 1e-6 }.count == 3)
        #expect(snout.allSatisfy { e.points[$0].x >= -1e-6 && abs(e.points[$0].z + 0.8) < 1e-5 })
        // Scaled about the welded whole's center (x = 0), not the half's.
        #expect(abs(snout.map { e.points[$0].x }.max()! - 0.25) < 1e-5)
        // Move, relax and rotate keep seam points on x = 0.
        try e.apply(try op(#"{"op": "move", "select": "Snout", "by": [0.1, 0.1, 0]}"#))
        try e.apply(try op(#"{"op": "relax", "iterations": 3}"#))
        try e.apply(try op(#"{"op": "rotate", "select": "Snout", "degrees": [0, 20, 0]}"#))
        let seam = e.points.indices.filter { abs(e.points[$0].x) < 1e-4 }
        #expect(seam.count == 8 + 2)
        #expect(seam.allSatisfy { e.points[$0].x == 0 })
        // The welded result builds closed and without warnings.
        var built = e.applied(to: part)
        built.cageWeldAxes = [.x]
        var warnings: [String] = []
        let mesh = try #require(built.cageMesh(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        var uses: [UInt64: Int] = [:]
        for face in mesh.cage.faces {
            for k in face.indices { uses[MeshBuildCageWork.key(face[k], face[(k + 1) % face.count]), default: 0] += 1 }
        }
        #expect(uses.values.allSatisfy { $0 == 2 })
        // An inset of faces on the seam: the seam isn't their border.
        var f = try #require(MeshBuildCageEdit(part: part))
        try f.apply(try op(#"{"op": "inset", "select": {"facing": "up"}, "amount": 0.1}"#))
        #expect(f.isClosed && f.points.indices.filter { abs(f.points[$0].x) < 1e-6 }.count == 8 + 2)
    }

    @Test func allOrNothing() throws {
        var e = cube()
        let ops = [try op(#"{"op": "extrude", "select": {"facing": "up"}, "distance": 0.5}"#),
                   try op(#"{"op": "extrude", "select": "Nope", "distance": 0.5}"#)]
        #expect(throws: MeshBuildCageOpError.self) { try e.apply(ops) }
        #expect(e == cube())
        do {
            try e.apply(ops)
        } catch let error as MeshBuildCageOpError {
            #expect(error.message.hasPrefix("ops[1] (extrude): no group named 'Nope'"))
        }
    }
}

extension MeshBuildCageOp {
    fileprivate func with(_ change: (inout MeshBuildCageOp) -> Void) -> MeshBuildCageOp {
        var copy = self
        change(&copy)
        return copy
    }
}
