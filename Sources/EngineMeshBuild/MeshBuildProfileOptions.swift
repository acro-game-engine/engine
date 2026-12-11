#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Profile shape options (all optional; parts without these keys build exactly as before):
//
// - Extrude `holes`: outlines [[x, y], ...] inside the profile (either winding; size multiplies them
//   like the profile): window frames, gears with a bore, washers, letters such as O, A and B, wrench
//   heads. Each hole is joined to the outline by a cut so the caps are one ear-clipped polygon; its
//   walls face into the hole. A hole that crosses the outline or another hole, or isn't inside, is
//   left out with a warning.
// - Extrude `bevel` (m): the front and back edges (outline and holes) are rounded with a quarter round
//   of that radius, or cut flat at 45° with `chamfer: true`, like a box's bevel; it is clamped to half
//   the depth, and to what the outline's narrowest parts allow (with a warning). Corners stay mitred.
// - Lathe `angle` (degrees, 0-360): a partial revolution from +Z toward +X (a quarter-cut cake, an
//   arch, a half pipe, a cutaway); the two cut faces are capped with the profile.
// - Lathe `wall` (m): a shell that thick inside the profile (pots, cups, bowls, bells, lamp shades):
//   the profile is the outside, an inner wall follows it inward, a rim joins them at open ends and a
//   profile ending on the axis gets a floor that thick. Works with `angle` (a cutaway pot).

extension MeshBuildPart {
    /// Problems with the profile options a shape ignores (cheap: no mesh is built).
    var profileOptionWarnings: [String] {
        var warnings: [String] = []
        let name = shape.rawValue
        if shape != .extrude {
            let unused = [("holes", holes != nil), ("chamfer", chamfer != nil)].filter(\.1).map(\.0)
            if !unused.isEmpty { warnings.append("\(unused.joined(separator: ", ")) only shape extrude parts; this \(name) ignores it") }
        }
        if shape != .lathe {
            let unused = [("angle", angle != nil), ("wall", wall != nil)].filter(\.1).map(\.0)
            if !unused.isEmpty { warnings.append("\(unused.joined(separator: ", ")) only shape lathe parts; this \(name) ignores it") }
        }
        if shape == .extrude, chamfer == true, (bevel ?? 0) <= 0 {
            warnings.append("chamfer cuts an extrude's bevel; this extrude has no bevel, so it has no effect")
        }
        return warnings
    }

    /// Whether an extrude or lathe uses the options (else it is built exactly as before).
    var usesProfileOptions: Bool {
        switch shape {
        case .extrude: !(holes ?? []).isEmpty || (bevel ?? 0) > 0
        case .lathe: angle != nil || wall != nil
        default: false
        }
    }
}

// MARK: - Extrude with holes and bevel

extension MeshGeometry {
    /// An extrude (see `extrude(profile:depth:)`) with `holes` and a `bevel` on its front and back
    /// edges. Nil (with a warning) when the outline can't be built.
    static func extrude(profile raw: [Vec2], holes rawHoles: [[Vec2]], depth: Float, bevel rawBevel: Float, chamfer: Bool,
                        segments: Int, sharpAngle: Float = profileSharpAngle, warnings: inout [String]) -> MeshGeometry? {
        var outlineWarnings: [String] = []
        guard let outer = closedOutline(raw, shape: "extrude", warnings: &outlineWarnings) else {
            warnings += outlineWarnings.map { $0 + "; nothing was built" }
            return nil
        }
        warnings += outlineWarnings
        guard depth > 0 else {
            warnings.append("an extrude needs a depth: size.z is 0; nothing was built")
            return nil
        }
        // Holes: inside the outline, not touching it or each other; wound clockwise.
        var holes: [[Vec2]] = []
        for (i, rawHole) in rawHoles.enumerated() {
            var reasons: [String] = []
            guard let ccw = closedOutline(rawHole, shape: "extrude hole", warnings: &reasons) else {
                warnings.append("extrude hole \(i + 1): " + reasons.joined(separator: "; ") + "; it was left out")
                continue
            }
            if !ccw.allSatisfy({ pointInPolygon($0, outer) }) || loopsTouch(ccw, outer) {
                warnings.append("extrude hole \(i + 1) isn't inside the profile (or touches its edge); it was left out")
                continue
            }
            if holes.contains(where: { loopsTouch(ccw, $0) || pointInPolygon(ccw[0], $0) || pointInPolygon($0[0], ccw) }) {
                warnings.append("extrude hole \(i + 1) overlaps another hole; it was left out")
                continue
            }
            holes.append(Array(ccw.reversed()))
        }
        guard let triangles = triangulate(outer: outer, holes: holes) else {
            warnings.append("the extrude profile with its holes couldn't be triangulated; nothing was built")
            return nil
        }
        let loops = [outer] + holes
        let all = loops.flatMap { $0 }

        // The bevel: as wide as asked, but no wider than the outline allows.
        let hz = depth / 2
        var bevel = rawBevel.isFinite ? min(max(rawBevel, 0), hz) : 0
        let miters = loops.map(miterVectors)
        // The caps are the loops inset by the bevel, triangulated again (cuts to holes may land
        // elsewhere); the inset loops must keep their winding and stay apart.
        func insetCaps(_ b: Float) -> [(Int, Int, Int)]? {
            guard b > 0 else { return triangles }
            let inset = zip(loops, miters).map { loop, m in zip(loop, m).map { $0 - $1 * b } }
            for (loop, original) in zip(inset, loops) {
                if (doubleSignedArea(loop) > 0) != (doubleSignedArea(original) > 0) || polygonSelfIntersects(loop) { return nil }
            }
            for i in inset.indices {
                for j in inset.indices where j > i { if loopsTouch(inset[i], inset[j]) { return nil } }
                if i > 0, !pointInPolygon(inset[i][0], inset[0]) { return nil }
            }
            return triangulate(outer: inset[0], holes: Array(inset.dropFirst()))
        }
        func fits(_ b: Float) -> Bool { insetCaps(b) != nil }
        if bevel > 0, !fits(bevel) {
            var b = bevel
            for _ in 0..<8 where !fits(b) { b /= 2 }
            let asked = bevel
            bevel = fits(b) ? b : 0
            warnings.append(String(format: "extrude bevel %.3g m is too wide for the outline's narrowest parts; %.3g m was used", asked, bevel))
        }

        var g = MeshGeometry(vertices: [], indices: [])
        let lo = outer.reduce(Vec2(repeating: .infinity)) { pointwiseMin($0, $1) }
        let hi = outer.reduce(Vec2(repeating: -.infinity)) { pointwiseMax($0, $1) }
        let size = pointwiseMax(hi - lo, Vec2(1e-6, 1e-6))
        let insetPoints = zip(loops, miters).flatMap { loop, m in zip(loop, m).map { $0 - $1 * bevel } }
        let capTriangles = insetCaps(bevel) ?? triangles
        // Caps: the front faces +Z, the back -Z (reversed, U mirrored), inset by the bevel.
        for front in [true, false] {
            let base = UInt32(g.vertices.count)
            for (p, q) in zip(all, insetPoints) {
                let t = (p - lo) / size
                g.vertices.append(MeshVertex(position: Vec3(q.x, q.y, front ? hz : -hz), normal: Vec3(0, 0, front ? 1 : -1),
                                             uv: Vec2(front ? t.x : 1 - t.x, 1 - t.y)))
            }
            for (a, b, c) in capTriangles {
                g.indices += front ? [base + UInt32(a), base + UInt32(b), base + UInt32(c)]
                                   : [base + UInt32(a), base + UInt32(c), base + UInt32(b)]
            }
        }
        // The side's rows front to back: (inset, z, normal across, normal along Z); a new segment at each hard row.
        typealias Row = (d: Float, z: Float, nx: Float, nz: Float)
        var segmentsOfRows: [[Row]] = []
        if bevel > 0 {
            if chamfer {
                let k = Float(0.5).squareRoot()
                segmentsOfRows.append([(-bevel, hz, k, k), (0, hz - bevel, k, k)])
            } else {
                let steps = max(segments / 4, 2)
                segmentsOfRows.append((0...steps).map { i in
                    let a = Float(i) / Float(steps) * .pi / 2
                    return (-bevel * (1 - sinf(a)), hz - bevel * (1 - cosf(a)), sinf(a), cosf(a))
                })
            }
        }
        if hz - bevel > 1e-7 { segmentsOfRows.append([(0, hz - bevel, 1, 0), (0, -hz + bevel, 1, 0)]) }
        if bevel > 0 {
            // The back mirrors the front.
            segmentsOfRows.append(segmentsOfRows[0].reversed().map { ($0.d, -$0.z, $0.nx, -$0.nz) })
        }
        let cosSharp = cosf(sharpAngle * .pi / 180)
        for (loop, miter) in zip(loops, miters) {
            let n = loop.count
            let edgeNormals: [Vec2] = (0..<n).map { i in
                let d = loop[(i + 1) % n] - loop[i]
                let l = (d.x * d.x + d.y * d.y).squareRoot()
                return l > 0 ? Vec2(d.y, -d.x) / l : Vec2(0, 1)
            }
            let cornerNormals: [Vec2?] = (0..<n).map { i in
                let a = edgeNormals[(i + n - 1) % n], b = edgeNormals[i]
                guard a.x * b.x + a.y * b.y >= cosSharp else { return nil }
                let s = a + b, l = (s.x * s.x + s.y * s.y).squareRoot()
                return l > 0 ? s / l : a
            }
            var along: [Float] = [0]
            for i in 0..<n { let d = loop[(i + 1) % n] - loop[i]; along.append(along[i] + (d.x * d.x + d.y * d.y).squareRoot()) }
            let perimeter = max(along[n], 1e-6)
            for i in 0..<n {
                let j = (i + 1) % n
                let na = cornerNormals[i] ?? edgeNormals[i], nb = cornerNormals[j] ?? edgeNormals[i]
                let ua = along[i] / perimeter, ub = along[i + 1] / perimeter
                for rows in segmentsOfRows {
                    for r in 0..<rows.count - 1 {
                        let r0 = rows[r], r1 = rows[r + 1]
                        func vertex(_ k: Int, _ n2: Vec2, _ row: Row, _ u: Float) -> MeshVertex {
                            let p = loop[k] + miter[k] * row.d
                            return MeshVertex(position: Vec3(p.x, p.y, row.z), normal: normalize(Vec3(n2.x * row.nx, n2.y * row.nx, row.nz)),
                                              uv: Vec2(u, (hz - row.z) / depth))
                        }
                        let base = UInt32(g.vertices.count)
                        g.vertices += [vertex(i, na, r0, ua), vertex(i, na, r1, ua), vertex(j, nb, r1, ub), vertex(j, nb, r0, ub)]
                        g.indices += [base, base + 1, base + 2, base, base + 2, base + 3]
                    }
                }
            }
        }
        return g
    }

    /// Per corner of a closed loop, the offset that moves both its edges one meter out (to the
    /// right of the direction of travel), capped at 4 m for very sharp corners.
    static func miterVectors(_ loop: [Vec2]) -> [Vec2] {
        let n = loop.count
        let normals: [Vec2] = (0..<n).map { i in
            let d = loop[(i + 1) % n] - loop[i]
            let l = (d.x * d.x + d.y * d.y).squareRoot()
            return l > 0 ? Vec2(d.y, -d.x) / l : .zero
        }
        return (0..<n).map { i in
            let a = normals[(i + n - 1) % n], b = normals[i]
            let s = a + b
            let denominator = 1 + a.x * b.x + a.y * b.y
            guard denominator > 1e-4 else { return a }
            var m = s / denominator
            let l = (m.x * m.x + m.y * m.y).squareRoot()
            if l > 4 { m = m * (4 / l) }
            return m
        }
    }

    /// Whether `p` is inside the closed polygon (even-odd).
    static func pointInPolygon(_ p: Vec2, _ polygon: [Vec2]) -> Bool {
        var inside = false
        var j = polygon.count - 1
        for i in polygon.indices {
            let a = polygon[i], b = polygon[j]
            if (a.y > p.y) != (b.y > p.y), p.x < (b.x - a.x) * (p.y - a.y) / (b.y - a.y) + a.x { inside.toggle() }
            j = i
        }
        return inside
    }

    /// Whether an edge of one closed loop touches or crosses an edge of the other.
    static func loopsTouch(_ a: [Vec2], _ b: [Vec2]) -> Bool {
        for i in a.indices {
            for j in b.indices where segmentsTouch(a[i], a[(i + 1) % a.count], b[j], b[(j + 1) % b.count], strict: false) { return true }
        }
        return false
    }

    /// Whether segments pq and rs meet; `strict` ignores meetings at their end points.
    static func segmentsTouch(_ p: Vec2, _ q: Vec2, _ r: Vec2, _ s: Vec2, strict: Bool) -> Bool {
        func orient(_ a: Vec2, _ b: Vec2, _ c: Vec2) -> Float { (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x) }
        let scale = max(abs(p.x), abs(p.y), abs(q.x), abs(q.y), abs(r.x), abs(r.y), abs(s.x), abs(s.y), 1e-3)
        let eps = 1e-9 * scale * scale
        let o1 = orient(p, q, r), o2 = orient(p, q, s), o3 = orient(r, s, p), o4 = orient(r, s, q)
        if ((o1 > eps && o2 < -eps) || (o1 < -eps && o2 > eps)) && ((o3 > eps && o4 < -eps) || (o3 < -eps && o4 > eps)) { return true }
        if strict { return false }
        func on(_ a: Vec2, _ b: Vec2, _ c: Vec2) -> Bool {
            c.x >= min(a.x, b.x) - 1e-7 && c.x <= max(a.x, b.x) + 1e-7 && c.y >= min(a.y, b.y) - 1e-7 && c.y <= max(a.y, b.y) + 1e-7
        }
        return (abs(o1) <= eps && on(p, q, r)) || (abs(o2) <= eps && on(p, q, s)) || (abs(o3) <= eps && on(r, s, p))
            || (abs(o4) <= eps && on(r, s, q))
    }

    /// Triangles (counter-clockwise, indices into `outer` followed by each hole) filling the
    /// counter-clockwise `outer` minus the clockwise `holes`: each hole is joined to the outline by
    /// a cut to the nearest corner it can see, then the joined polygon is ear-clipped.
    static func triangulate(outer: [Vec2], holes: [[Vec2]]) -> [(Int, Int, Int)]? {
        guard !holes.isEmpty else { return earClip(outer).map { closingTJunctions($0, outer) } }
        var all = outer
        var holeIndices: [[Int]] = []
        for hole in holes {
            holeIndices.append(Array(all.count..<all.count + hole.count))
            all += hole
        }
        var polygon = Array(outer.indices)
        // Rightmost holes first, as usual for bridging.
        let order = holes.indices.sorted { holes[$0].map(\.x).max()! > holes[$1].map(\.x).max()! }
        var merged = Set<Int>()
        for h in order {
            let indices = holeIndices[h]
            let start = indices.max { all[$0].x < all[$1].x }!
            let m = all[start]
            // Edges the cut must not cross: the joined polygon's and the holes' not yet joined.
            var edges: [(Vec2, Vec2)] = (0..<polygon.count).map { (all[polygon[$0]], all[polygon[($0 + 1) % polygon.count]]) }
            for other in holes.indices where other != h && !merged.contains(other) {
                let loop = holeIndices[other]
                edges += (0..<loop.count).map { (all[loop[$0]], all[loop[($0 + 1) % loop.count]]) }
            }
            edges += (0..<indices.count).map { (all[indices[$0]], all[indices[($0 + 1) % indices.count]]) }
            let candidates = polygon.indices.sorted { length(all[polygon[$0]] - m) < length(all[polygon[$1]] - m) }
            var chosen: Int?
            for k in candidates {
                let p = all[polygon[k]]
                guard length(p - m) > 1e-9 else { continue }
                let blocked = edges.contains { a, b in
                    // Edges that end at the cut's ends don't block it.
                    if a == p || b == p || a == m || b == m { return false }
                    return segmentsTouch(m, p, a, b, strict: false)
                }
                guard !blocked else { continue }
                let middle = (m + p) / 2
                guard pointInPolygon(middle, outer), !holes.contains(where: { pointInPolygon(middle, $0) }) else { continue }
                // The cut must leave the corner into the polygon's inside (between its two edges).
                let prev = all[polygon[(k + polygon.count - 1) % polygon.count]], next = all[polygon[(k + 1) % polygon.count]]
                if !insideCorner(prev, p, next, toward: m) { continue }
                chosen = k
                break
            }
            guard let k = chosen else { return nil }
            let s = indices.firstIndex(of: start)!
            let loop = (0...indices.count).map { indices[(s + $0) % indices.count] }  // around the hole, back to its start
            polygon.insert(contentsOf: loop + [polygon[k]], at: k + 1)
            merged.insert(h)
        }
        let points = polygon.map { all[$0] }
        return earClip(points).map { closingTJunctions($0.map { (polygon[$0.0], polygon[$0.1], polygon[$0.2]) }, all) }
    }

    /// `triangles` with every edge that runs through another of `points` (a corner ear clipping
    /// dropped because it was in line with its neighbors, such as the far end of a cut) split there,
    /// so the caps meet the side walls corner to corner.
    static func closingTJunctions(_ triangles: [(Int, Int, Int)], _ points: [Vec2]) -> [(Int, Int, Int)] {
        let lo = points.reduce(Vec2(repeating: .infinity)) { pointwiseMin($0, $1) }
        let hi = points.reduce(Vec2(repeating: -.infinity)) { pointwiseMax($0, $1) }
        let scale = max(hi.x - lo.x, hi.y - lo.y, 1e-6)
        var result = triangles
        var t = 0
        while t < result.count {
            let corners = [result[t].0, result[t].1, result[t].2]
            var split = false
            edges: for e in 0..<3 {
                let a = corners[e], b = corners[(e + 1) % 3], c = corners[(e + 2) % 3]
                let pa = points[a], pb = points[b], d = pb - pa
                let l2 = d.x * d.x + d.y * d.y
                guard l2 > 0 else { continue }
                for v in points.indices {
                    let q = points[v]
                    if q == pa || q == pb { continue }
                    let w = q - pa
                    let along = (w.x * d.x + w.y * d.y) / l2
                    guard along > 1e-6 && along < 1 - 1e-6, abs(w.x * d.y - w.y * d.x) / l2.squareRoot() < 1e-6 * scale else { continue }
                    result[t] = (a, v, c)
                    result.append((v, b, c))
                    split = true
                    break edges
                }
            }
            if !split { t += 1 }
        }
        return result
    }

    /// Whether a ray from corner `b` (between edges a→b and b→c of a counter-clockwise polygon) toward `target` starts inside.
    private static func insideCorner(_ a: Vec2, _ b: Vec2, _ c: Vec2, toward target: Vec2) -> Bool {
        func cross(_ u: Vec2, _ v: Vec2) -> Float { u.x * v.y - u.y * v.x }
        let d = target - b, e1 = b - a, e2 = c - b
        let convex = cross(e1, e2) >= 0
        let leftOfIn = cross(e1, d) >= 0, leftOfOut = cross(e2, d) >= 0
        return convex ? (leftOfIn && leftOfOut) : (leftOfIn || leftOfOut)
    }
}

// MARK: - Lathe with an angle and a wall

extension MeshGeometry {
    /// A lathe (see `lathe(profile:)`) turned `angle` degrees with capped cut faces, and/or a shell
    /// `wall` meters thick inside its profile. Nil (with a warning) when the profile can't be built.
    static func lathe(profile raw: [Vec2], segments: Int, angle rawAngle: Float?, wall rawWall: Float?,
                      sharpAngle: Float = profileSharpAngle, warnings: inout [String]) -> MeshGeometry? {
        var points = cleanProfile(raw, shape: "lathe", warnings: &warnings)
        if points.contains(where: { $0.x < 0 }) {
            if points.contains(where: { $0.x < -1e-5 }) { warnings.append("lathe profile: radii below 0 were treated as 0") }
            points = cleanProfile(points.map { Vec2(max($0.x, 0), $0.y) }, shape: "lathe", warnings: &warnings)
        }
        guard points.count >= 2 else {
            warnings.append("a lathe needs a profile of at least 2 [radius, height] points (it has \(points.count)); nothing was built")
            return nil
        }
        // The solid's outline, closed along the axis, counter-clockwise in (radius, height).
        var solid = points
        if solid[0].x > 0 { solid.insert(Vec2(0, solid[0].y), at: 0) }
        if solid[solid.count - 1].x > 0 { solid.append(Vec2(0, solid[solid.count - 1].y)) }
        let extent = solid.reduce(Float(0)) { max($0, abs($1.x), abs($1.y)) }
        let area = doubleSignedArea(solid)
        guard abs(area) > 1e-9 * max(extent * extent, 1e-6) else {
            warnings.append("the lathe profile encloses no area (all on the axis or on one line); nothing was built")
            return nil
        }
        if area < 0 { solid.reverse(); points.reverse() }

        var degrees: Float = 360
        if let rawAngle {
            if !rawAngle.isFinite || rawAngle <= 0 {
                warnings.append("lathe angle must be degrees above 0 (up to 360); a whole turn was built")
            } else {
                degrees = min(rawAngle, 360)
            }
        }
        var polygon = solid
        if let rawWall {
            if !rawWall.isFinite || rawWall <= 0 {
                warnings.append("lathe wall must be meters above 0; the lathe was built solid")
            } else if let shell = shellOutline(points, wall: rawWall, warnings: &warnings) {
                polygon = shell
            }
        }
        let around = degrees >= 360 ? segments : max(Int((Float(segments) * degrees / 360).rounded(.up)), 1)
        return revolve(polygon, degrees: degrees, steps: around, sharpAngle: sharpAngle, warnings: &warnings)
    }

    /// The outline of a shell `wall` thick inside the open `profile` (counter-clockwise when closed
    /// along the axis): the profile, then its inward offset back. Nil (with a warning) if the
    /// offset crosses itself.
    static func shellOutline(_ profile: [Vec2], wall: Float, warnings: inout [String]) -> [Vec2]? {
        let n = profile.count
        let normals: [Vec2] = (0..<n - 1).map { i in
            let d = profile[i + 1] - profile[i]
            let l = (d.x * d.x + d.y * d.y).squareRoot()
            return l > 0 ? Vec2(d.y, -d.x) / l : .zero
        }
        var inner: [Vec2] = []
        var thin = false
        for i in 0..<n {
            let a = i > 0 ? normals[i - 1] : normals[0], b = i < n - 1 ? normals[i] : normals[n - 2]
            let denominator = 1 + a.x * b.x + a.y * b.y
            var m = denominator > 1e-4 ? (a + b) / denominator : a
            let l = (m.x * m.x + m.y * m.y).squareRoot()
            if l > 4 { m = m * (4 / l) }
            var q = profile[i] - m * wall
            if q.x < 0 {
                if q.x < -1e-5 && profile[i].x > 1e-6 { thin = true }
                q.x = 0
            }
            inner.append(q)
        }
        if thin { warnings.append("lathe wall: the wall is thicker than the profile's radius in places; the inside was kept on the axis there") }
        var shell = profile + inner.reversed()
        // Repeated points (a wall end on the axis meeting the profile's) would make zero-length edges.
        var cleaned: [Vec2] = []
        for p in shell where cleaned.last.map({ length(p - $0) > 1e-7 }) ?? true { cleaned.append(p) }
        if cleaned.count > 1, length(cleaned[0] - cleaned[cleaned.count - 1]) <= 1e-7 { cleaned.removeLast() }
        shell = cleaned
        guard shell.count >= 3, doubleSignedArea(shell) > 0, !polygonSelfIntersects(shell) else {
            warnings.append("lathe wall \(wall) m is too thick for the profile's bends (the inside crosses itself); the lathe was built solid")
            return nil
        }
        return shell
    }

    /// The counter-clockwise (radius, height) `polygon` turned `degrees` about Y from +Z toward +X in
    /// `steps`; edges on the axis draw nothing, bends sharper than `sharpAngle` stay hard, and a
    /// partial turn's two cut faces are capped.
    static func revolve(_ polygon: [Vec2], degrees: Float, steps: Int, sharpAngle: Float, warnings: inout [String]) -> MeshGeometry? {
        let n = polygon.count
        let onAxis: [Bool] = (0..<n).map { polygon[$0].x <= 1e-7 && polygon[($0 + 1) % n].x <= 1e-7 }
        let normals: [Vec2] = (0..<n).map { i in
            let d = polygon[(i + 1) % n] - polygon[i]
            let l = (d.x * d.x + d.y * d.y).squareRoot()
            return l > 0 ? Vec2(d.y, -d.x) / l : .zero
        }
        let cosSharp = cosf(sharpAngle * .pi / 180)
        func smooth(_ a: Int, _ b: Int) -> Vec2? {
            guard !onAxis[a] && !onAxis[b] else { return nil }
            let u = normals[a], v = normals[b]
            guard u.x * v.x + u.y * v.y >= cosSharp else { return nil }
            let s = u + v, l = (s.x * s.x + s.y * s.y).squareRoot()
            return l > 0 ? s / l : u
        }
        var arc: [Float] = [0]
        for i in 0..<n { arc.append(arc[i] + length(polygon[(i + 1) % n] - polygon[i])) }
        let total = max(arc[n], 1e-6)
        let radians = degrees * .pi / 180
        func phi(_ s: Int) -> Float { Float(s) / Float(steps) * radians }
        var g = MeshGeometry(vertices: [], indices: [])
        for i in 0..<n where !onAxis[i] {
            let a = polygon[i], b = polygon[(i + 1) % n]
            let na = smooth((i + n - 1) % n, i) ?? normals[i], nb = smooth(i, (i + 1) % n) ?? normals[i]
            let base = UInt32(g.vertices.count)
            for s in 0...steps {
                let p = phi(s), sp = sinf(p), cp = cosf(p)
                for (q, nq, v) in [(a, na, 1 - arc[i] / total), (b, nb, 1 - arc[i + 1] / total)] {
                    g.vertices.append(MeshVertex(position: Vec3(q.x * sp, q.y, q.x * cp), normal: Vec3(nq.x * sp, nq.y, nq.x * cp),
                                                 uv: Vec2(p / (2 * .pi), v)))
                }
            }
            for s in 0..<UInt32(steps) {
                let qa = base + s * 2, qb = qa + 1, qd = qa + 2, qc = qa + 3  // a and b at this step, then at the next
                if a.x > 1e-7 { g.indices += [qa, qd, qc] }
                if b.x > 1e-7 { g.indices += [qa, qc, qb] }
            }
        }
        guard degrees < 360 else { return g }
        guard let triangles = earClip(polygon) else {
            warnings.append("lathe angle: the cut faces couldn't be filled; they were left open")
            return g
        }
        let lo = polygon.reduce(Vec2(repeating: .infinity)) { pointwiseMin($0, $1) }
        let hi = polygon.reduce(Vec2(repeating: -.infinity)) { pointwiseMax($0, $1) }
        let extent = pointwiseMax(hi - lo, Vec2(1e-6, 1e-6))
        for start in [true, false] {
            let p = phi(start ? 0 : steps), sp = sinf(p), cp = cosf(p)
            // Out of the solid: back against the turn at the start, along it at the end.
            let normal = start ? Vec3(-cp, 0, sp) : Vec3(cp, 0, -sp)
            let base = UInt32(g.vertices.count)
            for q in polygon {
                let t = (q - lo) / extent
                g.vertices.append(MeshVertex(position: Vec3(q.x * sp, q.y, q.x * cp), normal: normal, uv: Vec2(start ? 1 - t.x : t.x, 1 - t.y)))
            }
            // A counter-clockwise outline faces back against the turn.
            for (a, b, c) in triangles {
                g.indices += start ? [base + UInt32(a), base + UInt32(b), base + UInt32(c)]
                                   : [base + UInt32(a), base + UInt32(c), base + UInt32(b)]
            }
        }
        return g
    }
}

private func length(_ v: Vec2) -> Float { (v.x * v.x + v.y * v.y).squareRoot() }
