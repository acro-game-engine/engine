#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineAssets

// The cage operations that change faces (MeshBuildCageOps.swift): extrude, inset, insertLoop,
// bevel, crease, delete and bridge.
//
// - extrude and inset detach the selected faces along their border: each border point gets a
//   copy, the faces move onto the copies and a quad joins each border edge to its copy (winding
//   follows the faces, so the result stays counter-clockwise from outside). Points inside the
//   selection have no copy; they move with it. Border edges on a welded mirror plane get no
//   quad (the mirror image continues the selection there).
// - insertLoop and bevel split edges and then the faces they cross: a quad split on two opposite
//   edges (the same number of cuts) becomes a ladder of quads, a quad split on two neighbouring
//   edges once each (a bevel's corner) becomes three quads round a new inner point, and any
//   other face takes the new points into its outline (an n-gon, which subdivision handles).

extension MeshBuildCageWork {
    // MARK: Detaching a region

    /// The border edges of `region` (directed as its faces run them), without edges on a welded
    /// mirror plane.
    func border(of region: Set<Int>, users: [UInt64: [Int]]) -> [(Int, Int, face: Int)] {
        var out: [(Int, Int, face: Int)] = []
        for f in region.sorted() {
            let face = faces[f]
            for k in face.indices {
                let a = face[k], b = face[(k + 1) % face.count]
                let around = users[Self.key(a, b)] ?? []
                if around.filter(region.contains).count >= 2 { continue }
                if around.count == 1 && isSeamEdge((a, b)) { continue }
                out.append((a, b, f))
            }
        }
        return out
    }

    /// Gives `region`'s border points copies, moves its faces onto them and joins each border
    /// edge to its copy with a quad. Returns point → copy.
    @discardableResult
    mutating func detach(_ region: Set<Int>) -> [Int: Int] {
        let edges = border(of: region, users: edgeFaces())
        var copies: [Int: Int] = [:]
        for e in edges {
            for p in [e.0, e.1] where copies[p] == nil { copies[p] = addPoint(points[p], from: [p]) }
        }
        for f in region { faces[f] = faces[f].map { copies[$0] ?? $0 } }
        for e in edges { addFace([e.0, e.1, copies[e.1]!, copies[e.0]!], origin: nil) }
        return copies
    }

    /// The selection's average normal (unit; mirrored with it across seams it touches).
    func averageNormal(_ region: Set<Int>) -> Vec3? {
        let sum = symmetric(region.reduce(Vec3.zero) { $0 + faceNormal($1) }, touching: pointsOf(faces: region))
        let l = length(sum)
        return l > 1e-12 ? sum / l : nil
    }

    // MARK: Extrude

    mutating func extrude(_ op: MeshBuildCageOp) throws {
        let region = try selectedFaces(op)
        let distances = try require(op.distance, "distance (meters)").values
        let scales = op.scale?.values ?? [1]
        let steps = min(max(op.steps ?? max(distances.count, scales.count), 1), 64)
        guard distances.allSatisfy(\.isFinite), scales.allSatisfy({ $0.isFinite && $0 >= 0 }) else {
            throw MeshBuildCageOpError("distance must be numbers and scale numbers 0 or more")
        }
        func value(_ list: [Float], _ step: Int, spread: Bool) -> Float {
            list.count == 1 ? (spread ? list[0] / Float(steps) : list[0]) : list[min(step, list.count - 1)]
        }
        let fixed = try op.direction?.unit()
        let each: Bool
        if case .named(let name)? = op.direction, name == "each" { each = true } else { each = false }
        let offset = op.offset ?? .zero
        var ring: Set<Int> = []
        for step in 0..<steps {
            let d = value(distances, step, spread: true), s = value(scales, step, spread: false)
            guard let normal = averageNormal(region) else { throw MeshBuildCageOpError("the faces have no area, so no normal to extrude along") }
            let dir = fixed ?? normal
            detach(region)
            let normals = each ? pointNormals() : []  // the walls are flat yet, so these are the faces
            ring = pointsOf(faces: region)
            let c = center(ring) + dir * d + offset
            for p in ring {
                var v = points[p] + (each ? normals[p] : dir) * d + offset
                let q = v - c
                let along = dir * dot(q, dir)
                v = c + along + (q - along) * s
                move(p, to: v)
            }
        }
        if !(op.scale?.values.allSatisfy { $0 > 0 } ?? true) {
            warnings.append("scale 0 closes the end into a point")
        }
        resultFaces = region.sorted()
        resultPoints = ring.sorted()
    }

    // MARK: Inset

    mutating func inset(_ op: MeshBuildCageOp) throws {
        let region = try selectedFaces(op)
        let amount = try require(op.amount, "amount (meters)")
        guard amount.isFinite, amount >= 0 else { throw MeshBuildCageOpError("amount must be 0 or more meters") }
        let parts: [Set<Int>] = op.individual == true ? region.sorted().map { [$0] } : [region]
        let before = Dictionary(uniqueKeysWithValues: region.map { ($0, faceNormal($0)) })
        var inner: Set<Int> = [], turned: Set<Int> = []
        for part in parts {
            let edges = border(of: part, users: edgeFaces())
            guard !edges.isEmpty else {
                throw MeshBuildCageOpError("the faces have no border to inset from (a closed surface: use individual: true)")
            }
            // Each border point moves in along the average of its border edges' inward directions,
            // longer at corners so the new border stays `amount` from each edge.
            var inward: [Int: [Vec3]] = [:]
            for e in edges {
                let n = faceNormal(e.face)
                let edge = points[e.1] - points[e.0]
                let u = cross(n, edge)
                let l = length(u)
                guard l > 1e-12 else { continue }
                inward[e.0, default: []].append(u / l)
                inward[e.1, default: []].append(u / l)
            }
            let copies = detach(part)
            for (p, copy) in copies {
                let dirs = inward[p] ?? []
                var u = symmetric(dirs.reduce(Vec3.zero, +), touching: [p])
                let l = length(u)
                guard l > 1e-9 else { continue }
                u /= l
                let cosine = max(dirs.map { dot($0, u) }.min() ?? 1, 0.25)
                move(copy, to: points[p] + u * (amount / cosine))
            }
            // Too wide: the new border runs backwards (past the middle).
            if edges.contains(where: { e in
                guard let ca = copies[e.0], let cb = copies[e.1] else { return false }
                return dot(points[cb] - points[ca], points[e.1] - points[e.0]) <= 0
            }) {
                turned.formUnion(part)
            }
            if let depth = op.depth, depth != 0, let normal = averageNormal(part) {
                for p in pointsOf(faces: part) { move(p, to: points[p] + normal * depth) }
            }
            inner.formUnion(pointsOf(faces: part))
        }
        let flipped = turned.union(region.filter { f in before[f].map { dot($0, faceNormal(f)) < 0 } ?? false })
        if !flipped.isEmpty {
            warnings.append("inset \(amount) m is wider than faces \(MeshBuildCage.list(flipped.sorted())): they turned over (use a smaller amount)")
        }
        resultFaces = region.sorted()
        resultPoints = inner.sorted()
    }

    // MARK: Splitting edges

    /// Cuts on one edge: fractions from `a` toward `b`.
    struct EdgeCut {
        var a: Int
        var b: Int
        var at: [Float]
    }

    /// Splits each edge at its fractions and then the faces around them (see the notes at the top).
    /// Returns the new points.
    @discardableResult
    mutating func split(_ cuts: [EdgeCut]) -> [Int] {
        var along: [UInt64: (a: Int, points: [Int])] = [:]
        var made: [Int] = []
        for cut in cuts {
            let k = Self.key(cut.a, cut.b)
            guard along[k] == nil else { continue }  // callers give each edge once
            let fractions = Array(Set(cut.at.map { min(max($0, 0.001), 0.999) })).sorted()
            let pa = points[cut.a], pb = points[cut.b]
            var list: [Int] = []
            for t in fractions {
                let p = addPoint(pa + (pb - pa) * t, from: [cut.a, cut.b])
                joinGroups(p, between: [cut.a, cut.b])
                list.append(p)
            }
            along[k] = (cut.a, list)
            made += list
        }
        guard !along.isEmpty else { return [] }
        // Creases on split edges become a crease on each piece.
        var creases: [MeshBuildCrease] = []
        for c in edit.creases {
            guard let s = along[Self.key(c.a, c.b)] else { creases.append(c); continue }
            let chain = (s.a == c.a ? [c.a] + s.points + [c.b] : [c.a] + s.points.reversed() + [c.b])
            for k in 0..<(chain.count - 1) { creases.append(MeshBuildCrease(chain[k], chain[k + 1], c.sharpness)) }
        }
        edit.creases = creases
        for f in 0..<faces.count {
            let face = faces[f]
            let n = face.count
            func inner(_ k: Int) -> [Int] {
                guard let s = along[Self.key(face[k], face[(k + 1) % n])] else { return [] }
                return s.a == face[k] ? s.points : s.points.reversed()
            }
            let split = (0..<n).filter { !inner($0).isEmpty }
            guard !split.isEmpty else { continue }
            var pieces: [[Int]] = []
            if n == 4 && split.count == 2 && split[1] - split[0] == 2 && inner(split[0]).count == inner(split[1]).count {
                let k = split[0]
                let q0 = face[k], q1 = face[(k + 1) % 4], q2 = face[(k + 2) % 4], q3 = face[(k + 3) % 4]
                let m = [q0] + inner(k) + [q1]
                let o = [q3] + inner((k + 2) % 4).reversed() + [q2]
                for j in 0..<(m.count - 1) { pieces.append([m[j], m[j + 1], o[j + 1], o[j]]) }
            } else if n == 4 && split.count == 2 && inner(split[0]).count == 1 && inner(split[1]).count == 1
                        && (split[1] - split[0] == 1 || split[1] - split[0] == 3) {
                // Two neighbouring edges cut once: three quads round a new point by the far corner.
                let k = split[1] - split[0] == 1 ? split[0] : split[1]
                let q1 = face[k], q2 = face[(k + 1) % 4], q3 = face[(k + 2) % 4], q0 = face[(k + 3) % 4]
                let m = inner(k)[0], o = inner((k + 1) % 4)[0]
                let x = addPoint(points[q0] + (points[m] - points[q1]) + (points[o] - points[q3]), from: [m, o])
                made.append(x)
                pieces = [[q0, q1, m, x], [x, m, q2, o], [q0, x, o, q3]]
            } else {
                pieces = [(0..<n).flatMap { [face[$0]] + inner($0) }]
            }
            faces[f] = pieces[0]
            for piece in pieces.dropFirst() { addFace(piece, origin: faceOrigin[f]) }
        }
        return made
    }

    // MARK: Insert loop

    mutating func insertLoop(_ op: MeshBuildCageOp) throws {
        var edge = op.edge
        if edge == nil, let s = op.select {
            if let ring = s.ring { edge = ring } else { edge = try selectedEdges(s).first.map { [$0.0, $0.1] } }
        }
        guard let edge, edge.count == 2 else {
            throw MeshBuildCageOpError("insertLoop needs `edge` [a, b] (or a selection naming an edge): an edge of the ring of quads to cut across")
        }
        var context = SelectionContext(self)
        let ring = try edgeRing(edge[0], edge[1], context: &context)
        let fractions: [Float]
        if let at = op.at?.values, !at.isEmpty {
            fractions = at
        } else {
            let cuts = min(max(op.cuts ?? 1, 1), 16)
            fractions = (1...cuts).map { Float($0) / Float(cuts + 1) }
        }
        guard fractions.allSatisfy({ $0 > 0 && $0 < 1 }) else { throw MeshBuildCageOpError("at must be between 0 and 1") }
        if ring.rungs.count == 1 {
            warnings.append("the faces beside [\(edge[0]), \(edge[1])] aren't quads, so only that edge was split")
        }
        resultPoints = split(ring.rungs.map { EdgeCut(a: $0.0, b: $0.1, at: fractions) })
    }

    // MARK: Bevel

    /// The edges a selection names: loop / ring / edges as given, else the edges between selected points.
    func selectedEdges(_ s: MeshBuildCageSelection) throws -> [(Int, Int)] {
        var context = SelectionContext(self)
        var explicit: [(Int, Int)]? = nil
        if let e = s.loop, e.count == 2 { explicit = (explicit ?? []) + (try edgeLoop(e[0], e[1], context: &context).edges) }
        if let e = s.ring, e.count == 2 { explicit = (explicit ?? []) + (try edgeRing(e[0], e[1], context: &context).rungs) }
        if let list = s.edges {
            for e in list {
                guard e.count == 2 else { throw MeshBuildCageOpError("an edge is [a, b]") }
                try context.checkEdge(e[0], e[1])
                explicit = (explicit ?? []) + [(e[0], e[1])]
            }
        }
        let others = MeshBuildCageSelection(all: s.all, last: s.last, points: s.points, faces: s.faces, group: s.group, box: s.box,
                                            sphere: s.sphere, whereAxes: s.whereAxes, plane: s.plane, facing: s.facing,
                                            nearest: s.nearest, boundary: s.boundary, union: s.union, intersect: s.intersect,
                                            subtract: s.subtract, grow: s.grow, shrink: s.shrink)
        let hasOthers = others != MeshBuildCageSelection()
        if let explicit, !hasOthers { return explicit }
        let ids = try resolve(hasOthers ? others : s, .points)
        let between = context.edgeFaces.keys.map(Self.unkey).filter { ids.contains($0.0) && ids.contains($0.1) }
        guard let explicit else { return between.sorted { $0 < $1 } }
        let keys = Set(between.map { Self.key($0.0, $0.1) })
        return explicit.filter { keys.contains(Self.key($0.0, $0.1)) }
    }

    mutating func bevel(_ op: MeshBuildCageOp) throws {
        let edges = try selectedEdges(try require(op.select, "select (the edges: loop, edges or points)"))
        guard !edges.isEmpty else { throw MeshBuildCageOpError("the selection has no edges") }
        let width = try require(op.width, "width (meters)")
        guard width.isFinite, width > 0 else { throw MeshBuildCageOpError("width must be more than 0 meters") }
        let users = edgeFaces()
        let selected = Set(edges.map { Self.key($0.0, $0.1) })
        // Rungs: the edges leaving the selected edges across the quads beside them.
        var fractions: [UInt64: (a: Int, b: Int, at: [Float])] = [:]
        var clamped = false
        for (a, b) in edges {
            for f in users[Self.key(a, b)] ?? [] where faces[f].count == 4 {
                let q = faces[f]
                for p in [a, b] {
                    guard let i = q.firstIndex(of: p) else { continue }
                    let other = p == a ? b : a
                    let across = q[(i + 1) % 4] == other ? q[(i + 3) % 4] : q[(i + 1) % 4]
                    let k = Self.key(p, across)
                    guard !selected.contains(k) else { continue }
                    let len = length(points[across] - points[p])
                    guard len > 1e-9 else { continue }
                    var t = width / len
                    if t > 0.45 { t = 0.45; clamped = true }
                    if var entry = fractions[k] {
                        let local = entry.a == p ? t : 1 - t
                        if !entry.at.contains(where: { abs($0 - local) < 1e-4 }) { entry.at.append(local) }
                        fractions[k] = entry
                    } else {
                        fractions[k] = (p, across, [t])
                    }
                }
            }
        }
        guard !fractions.isEmpty else { throw MeshBuildCageOpError("no quads beside the edges to put supporting loops in") }
        if clamped { warnings.append("width \(width) m is more than 45% of some edges across; those loops were put at 45%") }
        resultPoints = split(fractions.values.map { EdgeCut(a: $0.a, b: $0.b, at: $0.at) })
    }

    // MARK: Crease

    mutating func crease(_ op: MeshBuildCageOp) throws {
        let edges = try selectedEdges(try require(op.select, "select (the edges: loop, ring, edges or points)"))
        guard !edges.isEmpty else { throw MeshBuildCageOpError("the selection has no edges") }
        let sharpness = op.sharpness ?? MeshBuildCrease.infinite
        guard sharpness.isFinite, sharpness >= 0, sharpness <= MeshBuildCrease.infinite else {
            throw MeshBuildCageOpError("sharpness must be 0...10")
        }
        let keys = Set(edges.map { Self.key($0.0, $0.1) })
        edit.creases.removeAll { keys.contains(Self.key($0.a, $0.b)) }
        if sharpness > 0 { edit.creases += edges.map { MeshBuildCrease($0.0, $0.1, sharpness) } }
        resultPoints = Array(Set(edges.flatMap { [$0.0, $0.1] })).sorted()
    }

    // MARK: Delete

    mutating func delete(_ op: MeshBuildCageOp) throws {
        let region = try selectedFaces(op)
        guard region.count < faces.count else { throw MeshBuildCageOpError("that would delete every face") }
        let rim = pointsOf(faces: region)
        keepFaces(faces.indices.map { !region.contains($0) })
        let still = Set(faces.flatMap { $0 })
        resultPoints = rim.filter(still.contains).sorted()
    }

    // MARK: Bridge

    /// The open border through a selection's points: ordered as the faces run it (a cycle, or
    /// a chain between two mirror-plane points).
    func borderLoop(_ s: MeshBuildCageSelection, users: [UInt64: [Int]]) throws -> (points: [Int], closed: Bool) {
        let ids = try resolve(s, .points)
        var next: [Int: Int] = [:], previous: [Int: Int] = [:]
        for face in faces {
            for k in face.indices {
                let a = face[k], b = face[(k + 1) % face.count]
                guard users[Self.key(a, b)]?.count == 1, !isSeamEdge((a, b)) else { continue }
                next[a] = b
                previous[b] = a
            }
        }
        guard let start = ids.sorted().first(where: { next[$0] != nil || previous[$0] != nil }) else {
            throw MeshBuildCageOpError("the selection isn't on an open border (delete faces to open one)")
        }
        var chain = [start], seen: Set<Int> = [start]
        var p = start
        while let n = next[p], n != start, seen.insert(n).inserted { chain.append(n); p = n }
        if next[p] == start { return (chain, true) }
        p = start
        while let b = previous[p], seen.insert(b).inserted { chain.insert(b, at: 0); p = b }
        return (chain, false)
    }

    mutating func bridge(_ op: MeshBuildCageOp) throws {
        let users = edgeFaces()
        let a = try borderLoop(try require(op.select, "select (a point on the first border)"), users: users)
        let b = try borderLoop(try require(op.with, "with (a point on the other border)"), users: users)
        guard Set(a.points).isDisjoint(with: b.points) else { throw MeshBuildCageOpError("select and with name the same border") }
        guard a.closed == b.closed else { throw MeshBuildCageOpError("one border is closed and the other ends on the mirror plane") }
        guard a.points.count == b.points.count else {
            throw MeshBuildCageOpError("the borders have \(a.points.count) and \(b.points.count) points: they need the same number (insertLoop adds some)")
        }
        let n = a.points.count
        guard n >= (a.closed ? 3 : 2) else { throw MeshBuildCageOpError("the borders are too short to bridge") }
        // a_i pairs with b_(s - i): the borders run opposite ways round the bridge.
        var shift = n - 1
        if a.closed {
            let ca = center(a.points), cb = center(b.points)
            var best = Float.infinity
            for s in 0..<n {
                var cost: Float = 0
                for i in 0..<n {
                    let d = (points[a.points[i]] - ca) - (points[b.points[((s - i) % n + n) % n]] - cb)
                    cost += dot(d, d)
                }
                if cost < best { best = cost; shift = s }
            }
            shift += op.twist ?? 0
        } else if op.twist != nil {
            warnings.append("twist only turns closed borders; ignored")
        }
        let partner = a.points.indices.map { b.points[((shift - $0) % n + n) % n] }
        let segments = min(max(op.segments ?? 1, 1), 32)
        var rows: [[Int]] = [a.points]
        for r in 1..<segments {
            let t = Float(r) / Float(segments)
            rows.append((0..<n).map { i in
                let p = addPoint(points[a.points[i]] + (points[partner[i]] - points[a.points[i]]) * t, from: [a.points[i], partner[i]])
                resultPoints.append(p)
                return p
            })
        }
        rows.append(partner)
        for r in 0..<segments {
            for i in 0..<(a.closed ? n : n - 1) {
                let j = (i + 1) % n
                resultFaces.append(addFace([rows[r][j], rows[r][i], rows[r + 1][i], rows[r + 1][j]], origin: nil))
            }
        }
        resultPoints += a.points + b.points
    }
}
