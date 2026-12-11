import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// The shape options: loft spines and section turns, sweep up hints and twist, extrude holes and
// bevels, lathe angles and walls (MeshBuildCurveOptions.swift, MeshBuildProfileOptions.swift).

private func weldedIDs(_ g: MeshGeometry) -> [Int] {
    var ids: [SIMD3<Int>: Int] = [:]
    return g.vertices.map { v in
        let key = SIMD3<Int>(Int((v.position.x * 1e4).rounded()), Int((v.position.y * 1e4).rounded()), Int((v.position.z * 1e4).rounded()))
        if let id = ids[key] { return id }
        ids[key] = ids.count
        return ids.count - 1
    }
}

/// Closed and consistently wound once seams are welded: every directed edge once, its reverse once.
private func isClosedManifold(_ g: MeshGeometry) -> Bool {
    let ids = weldedIDs(g)
    var edges: [SIMD2<Int>: Int] = [:]
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let a = ids[Int(g.indices[t])], b = ids[Int(g.indices[t + 1])], c = ids[Int(g.indices[t + 2])]
        guard a != b, b != c, a != c else { continue }
        for (p, q) in [(a, b), (b, c), (c, a)] { edges[SIMD2(p, q), default: 0] += 1 }
    }
    return !edges.isEmpty && edges.allSatisfy { edge, count in count == 1 && edges[SIMD2(edge.y, edge.x)] == 1 }
}

private func signedVolume(_ g: MeshGeometry) -> Float {
    var v: Float = 0
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let a = g.vertices[Int(g.indices[t])].position, b = g.vertices[Int(g.indices[t + 1])].position
        let c = g.vertices[Int(g.indices[t + 2])].position
        v += dot(a, cross(b, c)) / 6
    }
    return v
}

/// No triangle's face normal points against its corners' normals; normals are unit length.
private func normalsMatchWinding(_ g: MeshGeometry) -> Bool {
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let v = (0..<3).map { g.vertices[Int(g.indices[t + $0])] }
        let n = cross(v[1].position - v[0].position, v[2].position - v[0].position)
        guard length(n) > 1e-9 else { continue }
        if v.contains(where: { dot($0.normal, normalize(n)) < -0.2 }) { return false }
    }
    return g.vertices.allSatisfy { abs(length($0.normal) - 1) < 1e-3 }
}

private func expectSolid(_ g: MeshGeometry?, _ label: String, sourceLocation: SourceLocation = #_sourceLocation) {
    guard let g else { Issue.record("\(label): no mesh", sourceLocation: sourceLocation); return }
    #expect(!g.indices.isEmpty && g.indices.count % 3 == 0, "\(label): triangles", sourceLocation: sourceLocation)
    #expect(isClosedManifold(g), "\(label): closed", sourceLocation: sourceLocation)
    #expect(signedVolume(g) > 0, "\(label): faces point out", sourceLocation: sourceLocation)
    #expect(normalsMatchWinding(g), "\(label): normals follow the winding", sourceLocation: sourceLocation)
}

private func near(_ a: Float, _ b: Float, _ tolerance: Float = 1e-3) -> Bool { abs(a - b) <= tolerance }

/// The extent of the vertices that pass `filter`.
private func extent(_ g: MeshGeometry, where filter: (Vec3) -> Bool) -> Vec3 {
    let points = g.vertices.map(\.position).filter(filter)
    let lo = points.reduce(Vec3(repeating: .infinity)) { pointwiseMin($0, $1) }
    let hi = points.reduce(Vec3(repeating: -.infinity)) { pointwiseMax($0, $1) }
    return hi - lo
}

private func loft(_ sections: [MeshBuildSection], path: [Vec3]? = nil, twist: Float? = nil, straight: Bool? = nil) -> MeshBuildPart {
    var part = MeshBuildPart(name: "Loft", shape: .loft, segments: 24, path: path, straight: straight, sections: sections)
    if let twist { part.twist = .total(twist) }
    return part
}

private func section(_ at: Float, _ size: Vec2, rotate: Float? = nil) -> MeshBuildSection {
    var s = MeshBuildSection(at: at, size: size)
    s.rotate = rotate
    return s
}

@Suite struct MeshBuildShapeOptionsTests {
    // MARK: Loft spines and turns

    @Test func loftAlongACurvedPathFollowsIt() throws {
        // A banana: a thin end, a fat middle and a stubby tip along a curve in the XY plane.
        let path = [Vec3(0, 0, 0), Vec3(0.06, 0.1, 0), Vec3(0.07, 0.18, 0), Vec3(0.03, 0.26, 0)]
        var warnings: [String] = []
        let part = loft([section(0, Vec2(0.012, 0.012)), section(0.2, Vec2(0.035, 0.035)), section(0.8, Vec2(0.038, 0.034)),
                         section(1, Vec2(0.01, 0.01))], path: path)
        let g = try #require(part.geometry(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        expectSolid(g, "banana")
        // It reaches both ends of the path and bulges out past the chord toward +x like the path.
        let b = g.bounds
        #expect(near(b.lo.y, 0, 0.012) && near(b.hi.y, 0.26, 0.012))
        #expect(b.hi.x > 0.07 && b.hi.x < 0.1)
        #expect(abs(b.hi.z) < 0.03)
        // Each ring stays the section's size across the path (not squashed by the bend).
        let middle = g.vertices.map(\.position).filter { abs($0.y - 0.13) < 0.004 }
        #expect(!middle.isEmpty)
        let zs = middle.map(\.z)
        #expect(near(zs.max()! - zs.min()!, 0.036, 0.004))
    }

    @Test func aVerticalSpineMatchesAnAxisYLoft() throws {
        let sections = [section(0, Vec2(0.4, 0.2)), section(1, Vec2(0.2, 0.1))]
        let straight = try #require(loft(sections).geometry())
        let spined = try #require(loft(sections, path: [Vec3(0, 0, 0), Vec3(0, 1, 0)]).geometry())
        expectSolid(spined, "vertical spine")
        let a = straight.bounds, b = spined.bounds
        #expect(length(a.lo - b.lo) < 1e-3 && length(a.hi - b.hi) < 1e-3, "\(a) vs \(b)")
        // The section's across is still X at the base.
        let base = extent(spined) { $0.y < 1e-4 }
        #expect(near(base.x, 0.4) && near(base.z, 0.2))
    }

    @Test func loftSpineIsAFractionAndTheSectionsKeepTheirSizesAlongIt() throws {
        // A quarter circle from +x round to +y, 1 m radius: the middle section sits at 45°.
        let path = (0...8).map { k -> Vec3 in
            let a = Float(k) / 8 * .pi / 2
            return Vec3(cosf(a), sinf(a), 0)
        }
        let g = try #require(loft([section(0, Vec2(0.1, 0.1)), section(0.5, Vec2(0.3, 0.3)), section(1, Vec2(0.1, 0.1))], path: path).geometry())
        expectSolid(g, "arc loft")
        let mid = Vec3(cosf(.pi / 4), sinf(.pi / 4), 0)
        let around = g.vertices.map(\.position).filter { abs(dot($0 - mid, normalize(Vec3(-1, 1, 0)))) < 0.01 }
        let farthest = around.map { length($0 - mid) }.max() ?? 0
        #expect(near(farthest, 0.15, 0.01), "a round 0.3 section is 0.15 across from the spine: \(farthest)")
    }

    @Test func sectionRotateAndTwistTurnTheSkin() throws {
        let flat = Vec2(0.4, 0.1)
        let part = loft([section(0, flat, rotate: 0), section(1, flat, rotate: 90)])
        let g = try #require(part.geometry())
        expectSolid(g, "turned loft")
        let top = extent(g) { $0.y > 1 - 1e-4 }
        #expect(near(top.x, 0.1, 0.01) && near(top.z, 0.4, 0.01), "\(top)")
        // A twist of 90 does the same without a rotate.
        let twisted = try #require(loft([section(0, flat), section(1, flat)], twist: 90).geometry())
        let top2 = extent(twisted) { $0.y > 1 - 1e-4 }
        #expect(near(top2.x, 0.1, 0.01) && near(top2.z, 0.4, 0.01), "\(top2)")
        // Halfway, the twist has turned it 45°: a diagonal.
        let middle = extent(twisted) { abs($0.y - 0.5) < 0.04 }
        #expect(near(middle.x, middle.z, 0.03) && middle.x > 0.25)
        // Straight panels turn too, and a spine with a turn stays solid.
        expectSolid(loft([section(0, flat), section(0.5, flat, rotate: 45), section(1, flat, rotate: 90)], straight: true).geometry(),
                    "straight turned loft")
        expectSolid(loft([section(0, flat), section(1, flat, rotate: 60)], path: [Vec3(0, 0, 0), Vec3(0.2, 0.5, 0), Vec3(0.6, 0.8, 0)])
            .geometry(), "turned spine")
    }

    @Test func loftOptionsWarn() {
        var warnings: [String] = []
        _ = loft([section(0, Vec2(0.2, 0.2)), section(1.5, Vec2(0.2, 0.2))], path: [Vec3(0, 0, 0), Vec3(0, 1, 0)]).geometry(warnings: &warnings)
        #expect(warnings.contains { $0.contains("fraction 0-1") })
        warnings = []
        #expect(loft([section(0, Vec2(0.2, 0.2)), section(1, Vec2(0.2, 0.2))], path: [Vec3(0, 0, 0)]).geometry(warnings: &warnings) == nil)
        #expect(warnings.contains { $0.contains("loft's path needs at least 2") })
        var listTwist = loft([section(0, Vec2(0.2, 0.2)), section(1, Vec2(0.2, 0.2))])
        listTwist.twist = .perPoint([0, 90])
        listTwist.up = Vec3(1, 0, 0)
        let fieldWarnings = listTwist.fieldWarnings
        #expect(fieldWarnings.contains { $0.contains("one number of degrees") })
        #expect(fieldWarnings.contains { $0.contains("up only steers a loft along a path") })
        var rotated = section(1, Vec2(0.2, 0.2))
        rotated.rotate = .nan
        warnings = []
        #expect(loft([section(0, Vec2(0.2, 0.2)), rotated]).geometry(warnings: &warnings) != nil)
        #expect(warnings.contains { $0.contains("rotate must be a number") })
        // A loft's path no longer warns as a sweep-only field.
        #expect(!loft([section(0, Vec2(0.2, 0.2)), section(1, Vec2(0.2, 0.2))], path: [Vec3(0, 0, 0), Vec3(0, 1, 0)]).fieldWarnings
            .contains { $0.contains("only shape sweep") })
    }

    // MARK: Sweep up and twist

    @Test func upHintKeepsTheSectionLevel() {
        // A path that climbs while it turns: rotation-minimizing frames roll the section, the hint keeps it level.
        let points = [Vec3(0, 0, 0), Vec3(1, 0.3, 0), Vec3(1.5, 0.6, 0.8), Vec3(1, 1, 1.6)]
        var samples = MeshGeometry.smoothSamples(points, scales: [1, 1, 1, 1], closed: false)
        MeshGeometry.frame(&samples, closed: false)
        var warnings: [String] = []
        MeshGeometry.orient(&samples, up: Vec3(0, 1, 0), twist: nil, pointCount: 4, closed: false, shape: "sweep", warnings: &warnings)
        #expect(warnings.isEmpty)
        for s in samples {
            let expected = normalize(Vec3(0, 1, 0) - s.tangent * s.tangent.y)
            #expect(dot(s.up, expected) > 0.999)
            #expect(abs(s.right.y) < 1e-3, "the section's across stays horizontal")
        }
        // A path straight along the hint carries the frame through instead of failing.
        var vertical = MeshGeometry.smoothSamples([Vec3(0, 0, 0), Vec3(0, 1, 0), Vec3(0.5, 1.5, 0)], scales: [1, 1, 1], closed: false)
        MeshGeometry.frame(&vertical, closed: false)
        MeshGeometry.orient(&vertical, up: Vec3(0, 1, 0), twist: nil, pointCount: 3, closed: false, shape: "sweep", warnings: &warnings)
        #expect(vertical.allSatisfy { abs(length($0.up) - 1) < 1e-4 && abs(dot($0.up, $0.tangent)) < 1e-3 })
        let rail = MeshBuildPart(name: "Rail", shape: .sweep, profile: [Vec2(-0.03, -0.01), Vec2(0.03, -0.01), Vec2(0.03, 0.01), Vec2(-0.03, 0.01)],
                                 path: points)
        var hinted = rail
        hinted.up = Vec3(0, 1, 0)
        expectSolid(hinted.geometry(), "rail with up")
        var zero = rail
        zero.up = Vec3(0, 0, 0)
        warnings = []
        _ = zero.geometry(warnings: &warnings)
        #expect(warnings.contains { $0.contains("up must be a direction") })
    }

    @Test func sweepTwistTurnsTheSection() throws {
        let profile = [Vec2(-0.1, -0.02), Vec2(0.1, -0.02), Vec2(0.1, 0.02), Vec2(-0.1, 0.02)]
        var strip = MeshBuildPart(name: "Strip", shape: .sweep, profile: profile, path: [Vec3(0, 0, 0), Vec3(0, 0.5, 0), Vec3(0, 1, 0)])
        let plain = try #require(strip.geometry())
        let start = extent(plain) { $0.y < 1e-4 }, end = extent(plain) { $0.y > 1 - 1e-4 }
        #expect(near(start.x, 0.2) && near(end.x, 0.2))
        strip.twist = .total(90)
        let twisted = try #require(strip.geometry())
        expectSolid(twisted, "twisted strip")
        let end2 = extent(twisted) { $0.y > 1 - 1e-4 }
        #expect(near(end2.x, 0.04, 0.005) && near(end2.z, 0.2, 0.005), "\(end2)")
        // Per point: turned at the middle point, back at the end.
        strip.twist = .perPoint([0, 90, 0])
        let wobble = try #require(strip.geometry())
        let mid = extent(wobble) { abs($0.y - 0.5) < 1e-3 }, end3 = extent(wobble) { $0.y > 1 - 1e-4 }
        #expect(near(mid.z, 0.2, 0.01) && near(end3.x, 0.2, 0.005), "\(mid) \(end3)")
        // Ribbons twist too.
        var ribbon = MeshBuildPart(name: "Ribbon", shape: .sweep, path: [Vec3(0, 0, 0), Vec3(0, 1, 0)])
        ribbon.ribbon = 0.2
        ribbon.twist = .total(90)
        let r = try #require(ribbon.geometry())
        let rEnd = extent(r) { $0.y > 1 - 1e-4 }
        #expect(rEnd.x < 0.01 && near(rEnd.z, 0.2, 0.005), "\(rEnd)")
    }

    @Test func twistWarnings() {
        var ring = MeshBuildPart(name: "Ring", shape: .sweep, profile: [Vec2(-0.02, -0.01), Vec2(0.02, -0.01), Vec2(0.02, 0.01), Vec2(-0.02, 0.01)],
                                 path: [Vec3(0.5, 0, 0), Vec3(0, 0, 0.5), Vec3(-0.5, 0, 0), Vec3(0, 0, -0.5)], closed: true)
        ring.twist = .total(90)
        var warnings: [String] = []
        _ = ring.geometry(warnings: &warnings)
        #expect(warnings.contains { $0.contains("whole turns") })
        ring.twist = .total(360)
        warnings = []
        expectSolid(ring.geometry(warnings: &warnings), "twisted ring")
        #expect(warnings.isEmpty, "\(warnings)")
        ring.twist = .perPoint([0, 45])
        warnings = []
        _ = ring.geometry(warnings: &warnings)
        #expect(warnings.contains { $0.contains("2 values for 4 path points") })
        var box = MeshBuildPart(name: "Box")
        box.twist = .total(10)
        box.up = Vec3(0, 1, 0)
        #expect(box.fieldWarnings.contains { $0.contains("up, twist only steers sweep and loft") })
    }

    // MARK: Extrude holes and bevel

    private static let square: [Vec2] = [Vec2(0, 0), Vec2(1, 0), Vec2(1, 1), Vec2(0, 1)]

    private func extrude(_ profile: [Vec2], holes: [[Vec2]]? = nil, depth: Float = 0.2, bevel: Float? = nil, chamfer: Bool? = nil) -> MeshBuildPart {
        var part = MeshBuildPart(name: "Slab", shape: .extrude, size: Vec3(1, 1, depth), bevel: bevel, profile: profile)
        part.holes = holes
        part.chamfer = chamfer
        return part
    }

    @Test func extrudeHolesCutThrough() throws {
        let window = [Vec2(0.25, 0.25), Vec2(0.75, 0.25), Vec2(0.75, 0.75), Vec2(0.25, 0.75)]
        var warnings: [String] = []
        let g = try #require(extrude(Self.square, holes: [window]).geometry(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        expectSolid(g, "frame")
        #expect(near(signedVolume(g), 0.75 * 0.2))
        // Two panes, one written clockwise; and a round bore in a gear-like outline.
        let left = [Vec2(0.1, 0.1), Vec2(0.45, 0.1), Vec2(0.45, 0.9), Vec2(0.1, 0.9)]
        let right = [Vec2(0.55, 0.1), Vec2(0.9, 0.1), Vec2(0.9, 0.9), Vec2(0.55, 0.9)].reversed()
        let two = try #require(extrude(Self.square, holes: [left, Array(right)]).geometry())
        expectSolid(two, "two panes")
        #expect(near(signedVolume(two), (1 - 2 * 0.35 * 0.8) * 0.2))
        let gear: [Vec2] = (0..<48).map { k in
            let a = Float(k) / 48 * 2 * .pi
            let r: Float = k % 4 < 2 ? 0.5 : 0.42
            return Vec2(cosf(a), sinf(a)) * r
        }
        let bore: [Vec2] = (0..<16).map { k in Vec2(cosf(Float(k) / 16 * 2 * .pi), sinf(Float(k) / 16 * 2 * .pi)) * 0.12 }
        expectSolid(extrude(gear, holes: [bore]).geometry(), "gear")
        // Holes near the left of a concave outline.
        let ell = [Vec2(0, 0), Vec2(1, 0), Vec2(1, 0.3), Vec2(0.3, 0.3), Vec2(0.3, 1), Vec2(0, 1)]
        expectSolid(extrude(ell, holes: [[Vec2(0.1, 0.5), Vec2(0.2, 0.5), Vec2(0.2, 0.8), Vec2(0.1, 0.8)],
                                         [Vec2(0.5, 0.1), Vec2(0.8, 0.1), Vec2(0.8, 0.2), Vec2(0.5, 0.2)]]).geometry(), "holed L")
    }

    @Test func badHolesWarnAndAreLeftOut() throws {
        var warnings: [String] = []
        let outside = [Vec2(2, 2), Vec2(3, 2), Vec2(3, 3)]
        let crossing = [Vec2(0.5, 0.5), Vec2(1.5, 0.5), Vec2(1.5, 0.7)]
        let ok = [Vec2(0.1, 0.1), Vec2(0.3, 0.1), Vec2(0.3, 0.3), Vec2(0.1, 0.3)]
        let overlapping = [Vec2(0.2, 0.2), Vec2(0.4, 0.2), Vec2(0.4, 0.4), Vec2(0.2, 0.4)]
        let line = [Vec2(0.5, 0.5), Vec2(0.6, 0.6), Vec2(0.7, 0.7)]
        let g = try #require(extrude(Self.square, holes: [outside, crossing, ok, overlapping, line]).geometry(warnings: &warnings))
        expectSolid(g, "one good hole")
        #expect(near(signedVolume(g), (1 - 0.04) * 0.2))
        #expect(warnings.contains { $0.contains("hole 1 isn't inside") })
        #expect(warnings.contains { $0.contains("hole 2 isn't inside") })
        #expect(warnings.contains { $0.contains("hole 4 overlaps another hole") })
        #expect(warnings.contains { $0.contains("hole 5") && $0.contains("no area") })
        // holes on another shape warn.
        var box = MeshBuildPart(name: "Box")
        box.holes = [ok]
        box.chamfer = true
        #expect(box.fieldWarnings.contains { $0.contains("holes, chamfer only shape extrude") })
    }

    @Test func extrudeBevelRoundsTheEdges() throws {
        var warnings: [String] = []
        let rounded = try #require(extrude(Self.square, bevel: 0.05).geometry(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        expectSolid(rounded, "rounded slab")
        let b = rounded.bounds
        #expect(near(b.lo.x, 0) && near(b.hi.x, 1) && near(b.lo.z, -0.1) && near(b.hi.z, 0.1))
        // A quarter round off each of the 8 long edges (4 front, 4 back), mitred at the corners.
        let full: Float = 0.2
        #expect(signedVolume(rounded) < full && signedVolume(rounded) > full - 8 * 0.05 * 0.05 * 1.05)
        // The front face is inset by the bevel.
        let front = extent(rounded) { $0.z > 0.1 - 1e-5 }
        #expect(near(front.x, 0.9, 1e-3))
        let chamfered = try #require(extrude(Self.square, bevel: 0.05, chamfer: true).geometry())
        expectSolid(chamfered, "chamfered slab")
        #expect(signedVolume(chamfered) < signedVolume(rounded))
        // With holes, the bevel rounds the holes' edges as well.
        let frame = try #require(extrude(Self.square, holes: [[Vec2(0.3, 0.3), Vec2(0.7, 0.3), Vec2(0.7, 0.7), Vec2(0.3, 0.7)]], bevel: 0.03)
            .geometry(warnings: &warnings))
        expectSolid(frame, "bevelled frame")
        let hole = extent(frame) { $0.z > 0.1 - 1e-5 && $0.x > 0.2 && $0.x < 0.8 && $0.y > 0.2 && $0.y < 0.8 }
        #expect(near(hole.x, 0.46, 2e-3), "the hole's front opening is wider by the bevel: \(hole)")
        #expect(warnings.isEmpty, "\(warnings)")
        // A bevel deeper than half the depth is clamped; one wider than a thin outline is reduced with a warning.
        expectSolid(extrude(Self.square, depth: 0.04, bevel: 0.5).geometry(), "clamped bevel")
        let thin = [Vec2(0, 0), Vec2(1, 0), Vec2(1, 0.02), Vec2(0, 0.02)]
        warnings = []
        expectSolid(extrude(thin, bevel: 0.08).geometry(warnings: &warnings), "thin bevelled")
        #expect(warnings.contains { $0.contains("too wide for the outline") })
        #expect(!MeshBuildPart(name: "E", shape: .extrude, bevel: 0.01, profile: Self.square).fieldWarnings.contains { $0.contains("bevel only") })
    }

    // MARK: Lathe angle and wall

    private func lathe(_ profile: [Vec2], angle: Float? = nil, wall: Float? = nil, segments: Int = 48) -> MeshBuildPart {
        var part = MeshBuildPart(name: "Lathe", shape: .lathe, segments: segments, profile: profile)
        part.angle = angle
        part.wall = wall
        return part
    }

    @Test func partialLatheIsCapped() throws {
        let drum = [Vec2(0, 0), Vec2(0.5, 0), Vec2(0.5, 1), Vec2(0, 1)]
        let full = try #require(lathe(drum).geometry())
        var warnings: [String] = []
        let quarter = try #require(lathe(drum, angle: 90).geometry(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        expectSolid(quarter, "quarter drum")
        #expect(near(signedVolume(quarter), signedVolume(full) / 4, 2e-3))
        // From +Z toward +X: a quarter in x ≥ 0, z ≥ 0.
        let b = quarter.bounds
        #expect(b.lo.x > -1e-4 && b.lo.z > -1e-4 && near(b.hi.x, 0.5) && near(b.hi.z, 0.5))
        // A vase cut open on three quarters.
        expectSolid(lathe([Vec2(0, 0), Vec2(0.2, 0), Vec2(0.26, 0.3), Vec2(0.12, 0.6), Vec2(0.16, 0.7)], angle: 270).geometry(), "cutaway vase")
        // Profiles off the axis (a ring) cut too.
        expectSolid(lathe([Vec2(0.3, 0), Vec2(0.5, 0), Vec2(0.5, 0.2), Vec2(0.3, 0.2)], angle: 180).geometry(), "half ring")
        warnings = []
        expectSolid(lathe(drum, angle: -10).geometry(warnings: &warnings), "a bad angle builds whole")
        #expect(warnings.contains { $0.contains("angle must be degrees") })
    }

    @Test func latheWallMakesAShell() throws {
        // A cup: flat bottom from the axis, straight side, open top.
        let cup = [Vec2(0, 0), Vec2(0.3, 0), Vec2(0.3, 0.5)]
        var warnings: [String] = []
        let g = try #require(lathe(cup, wall: 0.02, segments: 64).geometry(warnings: &warnings))
        #expect(warnings.isEmpty, "\(warnings)")
        expectSolid(g, "cup")
        let expected = Float.pi * (0.3 * 0.3 * 0.5 - 0.28 * 0.28 * 0.48)
        #expect(abs(signedVolume(g) - expected) < expected * 0.03, "\(signedVolume(g)) vs \(expected)")
        // The inside floor is the wall's thickness up.
        let inside = g.vertices.map(\.position).filter { length(Vec2($0.x, $0.z)) < 0.2 && $0.y > 0.001 }
        #expect(near(inside.map(\.y).min() ?? 0, 0.02))
        // A vase with a curved wall, cut away to show it; a lampshade open at both ends.
        let vase = [Vec2(0, 0), Vec2(0.2, 0), Vec2(0.26, 0.3), Vec2(0.12, 0.6), Vec2(0.16, 0.7)]
        expectSolid(lathe(vase, wall: 0.015).geometry(), "vase shell")
        expectSolid(lathe(vase, angle: 270, wall: 0.015).geometry(), "cutaway vase shell")
        expectSolid(lathe([Vec2(0.25, 0), Vec2(0.1, 0.3)], wall: 0.01).geometry(), "lampshade")
        // Written top to bottom it is the same shell.
        let reversed = try #require(lathe(cup.reversed(), wall: 0.02, segments: 64).geometry())
        #expect(near(signedVolume(reversed), signedVolume(g), 1e-4))
        warnings = []
        expectSolid(lathe(cup, wall: 0.4).geometry(warnings: &warnings), "too thick: solid")
        #expect(warnings.contains { $0.contains("too thick") || $0.contains("thicker than") })
        warnings = []
        _ = lathe(cup, wall: -1).geometry(warnings: &warnings)
        #expect(warnings.contains { $0.contains("wall must be meters") })
        var box = MeshBuildPart(name: "Box")
        box.wall = 0.1
        box.angle = 90
        #expect(box.fieldWarnings.contains { $0.contains("angle, wall only shape lathe") })
    }

    // MARK: Sculpts, files and the importer

    @Test func optionsWorkAsSculptChildren() throws {
        var pot = lathe([Vec2(0, 0), Vec2(0.2, 0), Vec2(0.22, 0.3)], wall: 0.02, segments: 32)
        pot.parent = "Sculpt"
        var plate = extrude(Self.square.map { $0 - Vec2(0.5, 0.5) }, holes: [[Vec2(-0.1, -0.1), Vec2(0.1, -0.1), Vec2(0.1, 0.1), Vec2(-0.1, 0.1)]],
                            depth: 0.05, bevel: 0.01)
        plate.name = "Plate"
        plate.parent = "Sculpt"
        plate.position = Vec3(0, 0.45, 0)
        var horn = loft([section(0, Vec2(0.1, 0.1)), section(1, Vec2(0.01, 0.01))], path: [Vec3(0, 0, 0), Vec3(0.1, 0.2, 0), Vec3(0.3, 0.25, 0)])
        horn.name = "Horn"
        horn.parent = "Sculpt"
        horn.position = Vec3(0.2, 0.1, 0)
        #expect(pot.needsMeshField && plate.needsMeshField && horn.needsMeshField)
        #expect(!lathe([Vec2(0, 0), Vec2(0.2, 0), Vec2(0.22, 0.3)]).needsMeshField)
        var root = MeshBuildPart(name: "Sculpt", shape: .sculpt)
        root.resolution = 48
        let gathered = MeshBuild(parts: [root, pot, plate, horn]).gatheringSculpts()
        var warnings: [String] = []
        let g = try #require(gathered.build.parts[0].geometry(warnings: &warnings))
        #expect(!g.indices.isEmpty)
        #expect(warnings.isEmpty, "\(warnings)")
        // The pot is hollow: the sculpt's surface has points inside the pot's outer radius above its floor.
        #expect(g.vertices.contains { length(Vec2($0.position.x, $0.position.z)) < 0.17 && $0.position.y > 0.1 && $0.position.y < 0.25 })
    }

    @Test func optionsRoundTripAndStayOutOfOldFiles() throws {
        let plain = MeshBuild(parts: [MeshBuildPart(name: "Crate"), loft([section(0, Vec2(1, 1)), section(1, Vec2(1, 1))])])
        let plainJSON = String(decoding: try plain.fileData(), as: UTF8.self)
        for key in ["up", "twist", "holes", "chamfer", "angle", "wall", "rotate"] {
            #expect(!plainJSON.contains("\"\(key)\""), "\(key) isn't written by default")
        }
        var sweep = MeshBuildPart(name: "S", shape: .sweep, path: [Vec3(0, 0, 0), Vec3(0, 1, 0)])
        sweep.up = Vec3(1, 0, 0)
        sweep.twist = .perPoint([0, 30])
        var l = loft([section(0, Vec2(1, 1), rotate: 15), section(1, Vec2(1, 1))], path: [Vec3(0, 0, 0), Vec3(1, 1, 0)], twist: 45)
        l.up = Vec3(0, 0, 1)
        var e = extrude(Self.square, holes: [[Vec2(0.4, 0.4), Vec2(0.6, 0.4), Vec2(0.5, 0.6)]], bevel: 0.02, chamfer: true)
        e.name = "E"
        let la = lathe([Vec2(0, 0), Vec2(1, 1)], angle: 180, wall: 0.05)
        let build = MeshBuild(parts: [sweep, l, e, la])
        let data = try build.fileData()
        #expect(try AssetJSON.decoder().decode(MeshBuild.self, from: data) == build)
        #expect(try JSONDecoder().decode(MeshBuild.self, from: JSONEncoder().encode(build)) == build)
        let lenient = try AssetJSON.decoder().decode(MeshBuild.self, from: Data(#"""
            {"parts": [
              {"shape": "sweep", "twist": 90, "up": "sky"},
              {"shape": "loft", "sections": [{"at": 0, "rotate": "x"}, {"at": 1, "rotate": 30}]},
              {"shape": "lathe", "angle": "half", "wall": 0.01}
            ]}
            """#.utf8))
        #expect(lenient.parts[0].twist == .total(90) && lenient.parts[0].up == nil)
        #expect(lenient.parts[1].sections?.map { $0.rotate } == [nil, 30])
        #expect(lenient.parts[2].angle == nil && lenient.parts[2].wall == 0.01)
        #expect(MeshBuildImporter().version >= 15)
    }
}

private func length(_ v: Vec2) -> Float { (v.x * v.x + v.y * v.y).squareRoot() }

private extension Bounds {
    var lo: Vec3 { center - halfExtent }
    var hi: Vec3 { center + halfExtent }
}
