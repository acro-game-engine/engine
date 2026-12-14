#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene
import EngineAssets

// Selections of a cage's points or faces for the cage operations (MeshBuildCageOps.swift).
//
// ```json
// {"group": "Hand", "facing": {"direction": "front", "within": 40}}
// {"where": {"y": {">": 1.4}, "x": [0.1, 0.3]}, "subtract": [{"group": "Thumb"}], "grow": 1}
// {"loop": [12, 13]}   "last"   "Thumb Tip"   [4, 5, 6]
// ```
//
// Every key present must hold (they intersect); then `union` adds, `intersect` keeps what
// each listed selection also has, `subtract` removes, and `grow` / `shrink` add or peel rings of
// neighbours. A string is a group name ("all": everything, "last": the previous operation's
// result); a list of numbers is point indices. Whether an operation wants points or faces, the
// selection converts: faces give their points, points give the faces whose points are all
// selected. Positions are the points themselves and the faces' centers; directions are the
// faces' normals and the points' (the average of the faces around them).

/// Which points or faces of a cage an operation works on.
public struct MeshBuildCageSelection: Codable, Equatable, Sendable {
    /// Everything.
    public var all: Bool?
    /// The previous operation's result.
    public var last: Bool?
    public var points: [Int]?
    public var faces: [Int]?
    /// Edges [[a, b], ...]: their points, the faces beside them.
    public var edges: [[Int]]?
    /// Named groups (`pointGroups` / `faceGroups`).
    public var group: [String]?
    public var box: MeshBuildCageBox?
    public var sphere: MeshBuildCageSphere?
    /// Ranges per axis: {"y": {">": 1.5}}, {"x": [0.1, 0.3]}, {"x": 0} (on x = 0).
    public var whereAxes: [String: MeshBuildCageRange]?
    /// The side of a plane its normal points to.
    public var plane: MeshBuildCagePlane?
    /// Facing within `within` degrees of a direction.
    public var facing: MeshBuildCageFacing?
    /// The `count` points or faces nearest a point.
    public var nearest: MeshBuildCageNearest?
    /// The edge loop through edge [a, b] (along quads, stopping where a point doesn't have 4 edges).
    public var loop: [Int]?
    /// The edge ring through edge [a, b] (the edges across a strip of quads).
    public var ring: [Int]?
    /// Points and faces on the cage's open border (not a welded mirror plane).
    public var boundary: Bool?
    public var union: [MeshBuildCageSelection]?
    public var intersect: [MeshBuildCageSelection]?
    public var subtract: [MeshBuildCageSelection]?
    /// Rings of neighbours to add.
    public var grow: Int?
    /// Rings to peel off its border.
    public var shrink: Int?

    public init(all: Bool? = nil, last: Bool? = nil, points: [Int]? = nil, faces: [Int]? = nil, edges: [[Int]]? = nil,
                group: [String]? = nil, box: MeshBuildCageBox? = nil, sphere: MeshBuildCageSphere? = nil,
                whereAxes: [String: MeshBuildCageRange]? = nil, plane: MeshBuildCagePlane? = nil, facing: MeshBuildCageFacing? = nil,
                nearest: MeshBuildCageNearest? = nil, loop: [Int]? = nil, ring: [Int]? = nil, boundary: Bool? = nil,
                union: [MeshBuildCageSelection]? = nil, intersect: [MeshBuildCageSelection]? = nil,
                subtract: [MeshBuildCageSelection]? = nil, grow: Int? = nil, shrink: Int? = nil) {
        self.all = all
        self.last = last
        self.points = points
        self.faces = faces
        self.edges = edges
        self.group = group
        self.box = box
        self.sphere = sphere
        self.whereAxes = whereAxes
        self.plane = plane
        self.facing = facing
        self.nearest = nearest
        self.loop = loop
        self.ring = ring
        self.boundary = boundary
        self.union = union
        self.intersect = intersect
        self.subtract = subtract
        self.grow = grow
        self.shrink = shrink
    }

    /// A group by name.
    public static func named(_ name: String) -> MeshBuildCageSelection { MeshBuildCageSelection(group: [name]) }

    private enum CodingKeys: String, CodingKey {
        case all, last, points, faces, edges, group, box, sphere, plane, facing, nearest, loop, ring, boundary, union, intersect,
             subtract, grow, shrink
        case whereAxes = "where"
    }

    public init(from decoder: any Decoder) throws {
        if let c = try? decoder.singleValueContainer() {
            if let name = try? c.decode(String.self) {
                switch name {
                case "all": self.init(all: true)
                case "last": self.init(last: true)
                default: self.init(group: [name])
                }
                return
            }
            if let list = try? c.decode([Int].self) {
                self.init(points: list)
                return
            }
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        var group = try? c.decodeIfPresent([String].self, forKey: .group)
        if group == nil, let name = try c.decodeIfPresent(String.self, forKey: .group) { group = [name] }
        self.init(all: try c.decodeIfPresent(Bool.self, forKey: .all), last: try c.decodeIfPresent(Bool.self, forKey: .last),
                  points: try c.decodeIfPresent([Int].self, forKey: .points), faces: try c.decodeIfPresent([Int].self, forKey: .faces),
                  edges: try c.decodeIfPresent([[Int]].self, forKey: .edges),
                  group: group,
                  box: try c.decodeIfPresent(MeshBuildCageBox.self, forKey: .box),
                  sphere: try c.decodeIfPresent(MeshBuildCageSphere.self, forKey: .sphere),
                  whereAxes: try c.decodeIfPresent([String: MeshBuildCageRange].self, forKey: .whereAxes),
                  plane: try c.decodeIfPresent(MeshBuildCagePlane.self, forKey: .plane),
                  facing: try c.decodeIfPresent(MeshBuildCageFacing.self, forKey: .facing),
                  nearest: try c.decodeIfPresent(MeshBuildCageNearest.self, forKey: .nearest),
                  loop: try c.decodeIfPresent([Int].self, forKey: .loop), ring: try c.decodeIfPresent([Int].self, forKey: .ring),
                  boundary: try c.decodeIfPresent(Bool.self, forKey: .boundary),
                  union: try c.decodeIfPresent([MeshBuildCageSelection].self, forKey: .union),
                  intersect: try c.decodeIfPresent([MeshBuildCageSelection].self, forKey: .intersect),
                  subtract: try c.decodeIfPresent([MeshBuildCageSelection].self, forKey: .subtract),
                  grow: try c.decodeIfPresent(Int.self, forKey: .grow), shrink: try c.decodeIfPresent(Int.self, forKey: .shrink))
    }
}

/// A box: `min` and `max`, or `center` and `size`.
public struct MeshBuildCageBox: Codable, Equatable, Sendable {
    public var min: Vec3?
    public var max: Vec3?
    public var center: Vec3?
    public var size: Vec3?

    public init(min: Vec3? = nil, max: Vec3? = nil, center: Vec3? = nil, size: Vec3? = nil) {
        self.min = min
        self.max = max
        self.center = center
        self.size = size
    }

    func bounds() throws -> (Vec3, Vec3) {
        if let lo = min, let hi = max { return (pointwiseMin(lo, hi), pointwiseMax(lo, hi)) }
        if let center, let size { let h = Vec3(Swift.abs(size.x), Swift.abs(size.y), Swift.abs(size.z)) / 2; return (center - h, center + h) }
        throw MeshBuildCageOpError("a box needs min and max, or center and size")
    }
}

/// Faces (or points) whose normal is within `within` degrees (default 45) of `direction`.
public struct MeshBuildCageFacing: Codable, Equatable, Sendable {
    public var direction: MeshBuildCageDirection
    public var within: Float?

    public init(_ direction: MeshBuildCageDirection, within: Float? = nil) {
        self.direction = direction
        self.within = within
    }

    private enum CodingKeys: String, CodingKey { case direction, within }

    /// Also a bare direction: "front" or [x, y, z].
    public init(from decoder: any Decoder) throws {
        if let c = try? decoder.singleValueContainer(), let direction = try? c.decode(MeshBuildCageDirection.self) {
            self.init(direction)
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(try c.decode(MeshBuildCageDirection.self, forKey: .direction), within: try c.decodeIfPresent(Float.self, forKey: .within))
    }
}

/// The `count` (default 1) points or faces nearest `point`. Also written as a bare [x, y, z].
public struct MeshBuildCageNearest: Codable, Equatable, Sendable {
    public var point: Vec3
    public var count: Int?

    public init(_ point: Vec3, count: Int? = nil) {
        self.point = point
        self.count = count
    }

    private enum CodingKeys: String, CodingKey { case point, count }

    public init(from decoder: any Decoder) throws {
        if let c = try? decoder.singleValueContainer(), let p = try? c.decode(Vec3.self) {
            self.init(p)
            return
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(try c.decode(Vec3.self, forKey: .point), count: try c.decodeIfPresent(Int.self, forKey: .count))
    }
}

/// A range of one coordinate: {">": a, "<=": b}, [low, high], or a number (equal, within 0.1 mm).
public struct MeshBuildCageRange: Codable, Equatable, Sendable {
    public var above: Float?
    public var atLeast: Float?
    public var below: Float?
    public var atMost: Float?

    public init(above: Float? = nil, atLeast: Float? = nil, below: Float? = nil, atMost: Float? = nil) {
        self.above = above
        self.atLeast = atLeast
        self.below = below
        self.atMost = atMost
    }

    private enum CodingKeys: String, CodingKey {
        case above = ">"
        case atLeast = ">="
        case below = "<"
        case atMost = "<="
    }

    public init(from decoder: any Decoder) throws {
        if let c = try? decoder.singleValueContainer() {
            if let v = try? c.decode(Float.self) {
                self.init(atLeast: v - 1e-4, atMost: v + 1e-4)
                return
            }
            if let v = try? c.decode([Float].self) {
                guard v.count == 2 else { throw DecodingError.dataCorruptedError(in: c, debugDescription: "a range is [low, high]") }
                self.init(atLeast: Swift.min(v[0], v[1]), atMost: Swift.max(v[0], v[1]))
                return
            }
        }
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(above: try c.decodeIfPresent(Float.self, forKey: .above), atLeast: try c.decodeIfPresent(Float.self, forKey: .atLeast),
                  below: try c.decodeIfPresent(Float.self, forKey: .below), atMost: try c.decodeIfPresent(Float.self, forKey: .atMost))
    }

    func contains(_ v: Float) -> Bool {
        if let above, !(v > above) { return false }
        if let atLeast, !(v >= atLeast) { return false }
        if let below, !(v < below) { return false }
        if let atMost, !(v <= atMost) { return false }
        return true
    }
}

// MARK: - Resolving

enum MeshBuildCageElementKind { case points, faces }

extension MeshBuildCageWork {
    /// The points or faces `s` names.
    func resolve(_ s: MeshBuildCageSelection, _ kind: MeshBuildCageElementKind) throws -> Set<Int> {
        let universe = Set(kind == .points ? Array(points.indices) : Array(faces.indices))
        var filters: [Set<Int>] = []
        var context = SelectionContext(self)
        if s.all == true { filters.append(universe) }
        if s.last == true {
            let last = edit.last
            filters.append(kind == .points
                ? (last.points.isEmpty ? pointsOf(faces: Set(last.faces)) : Set(last.points).filter { $0 < points.count })
                : (last.faces.isEmpty ? facesOf(points: Set(last.points)) : Set(last.faces).filter { $0 < faces.count }))
        }
        if let list = s.points {
            if let bad = list.first(where: { $0 < 0 || $0 >= points.count }) {
                throw MeshBuildCageOpError("point \(bad) isn't in the cage (0...\(points.count - 1))")
            }
            filters.append(kind == .points ? Set(list) : facesOf(points: Set(list)))
        }
        if let list = s.faces {
            if let bad = list.first(where: { $0 < 0 || $0 >= faces.count }) {
                throw MeshBuildCageOpError("face \(bad) isn't in the cage (0...\(faces.count - 1))")
            }
            filters.append(kind == .faces ? Set(list) : pointsOf(faces: Set(list)))
        }
        if let names = s.group {
            var set = Set<Int>()
            for name in names {
                let pg = edit.pointGroups[name], fg = edit.faceGroups[name]
                guard pg != nil || fg != nil else { throw MeshBuildCageOpError("no group named '\(name)'\(groupList)") }
                if kind == .points {
                    set.formUnion(pg.map { Set($0.filter { $0 >= 0 && $0 < points.count }) } ?? pointsOf(faces: Set(fg ?? [])))
                } else {
                    set.formUnion(fg.map { Set($0.filter { $0 >= 0 && $0 < faces.count }) } ?? facesOf(points: Set(pg ?? [])))
                }
            }
            filters.append(set)
        }
        if let list = s.edges {
            let edges = try list.map { e -> (Int, Int) in
                guard e.count == 2 else { throw MeshBuildCageOpError("an edge is [a, b]") }
                try context.checkEdge(e[0], e[1])
                return (e[0], e[1])
            }
            filters.append(elements(ofEdges: edges, kind, context: &context))
        }
        if let e = s.loop {
            guard e.count == 2 else { throw MeshBuildCageOpError("loop is an edge [a, b]") }
            let loop = try edgeLoop(e[0], e[1], context: &context)
            filters.append(elements(ofEdges: loop.edges, kind, context: &context))
        }
        if let e = s.ring {
            guard e.count == 2 else { throw MeshBuildCageOpError("ring is an edge [a, b]") }
            let ring = try edgeRing(e[0], e[1], context: &context)
            filters.append(kind == .points ? Set(ring.rungs.flatMap { [$0.0, $0.1] }) : Set(ring.faces))
        }
        if s.boundary == true {
            let edges = context.edgeFaces.filter { $0.value.count == 1 && !isSeamEdge(Self.unkey($0.key)) }.keys.map(Self.unkey)
            filters.append(kind == .points ? Set(edges.flatMap { [$0.0, $0.1] }) : Set(edges.compactMap { context.edgeFaces[Self.key($0.0, $0.1)]?.first }))
        }
        let position: (Int) -> Vec3 = kind == .points ? { points[$0] } : { faceCenter($0) }
        if let box = s.box {
            let (lo, hi) = try box.bounds()
            filters.append(universe.filter { let p = position($0); return all(p .>= lo - 1e-6) && all(p .<= hi + 1e-6) })
        }
        if let sphere = s.sphere {
            let c = sphere.center ?? .zero
            filters.append(universe.filter { length(position($0) - c) <= sphere.radius + 1e-6 })
        }
        if let ranges = s.whereAxes {
            var set = universe
            for (axis, range) in ranges {
                guard let a = ["x": 0, "y": 1, "z": 2][axis.lowercased()] else {
                    throw MeshBuildCageOpError("where takes x, y and z, not '\(axis)'")
                }
                set = set.filter { range.contains(position($0)[a]) }
            }
            filters.append(set)
        }
        if let plane = s.plane {
            guard let n = try plane.normal.unit() else { throw MeshBuildCageOpError("a plane needs a normal direction") }
            let p0 = plane.point ?? .zero
            filters.append(universe.filter { dot(position($0) - p0, n) >= -1e-6 })
        }
        if let facing = s.facing {
            guard let dir = try facing.direction.unit() else { throw MeshBuildCageOpError("facing needs a direction") }
            let limit = cosf(min(max(facing.within ?? 45, 0), 180) * .pi / 180) - 1e-5
            if kind == .points {
                let normals = pointNormals()
                filters.append(universe.filter { dot(normals[$0], dir) >= limit })
            } else {
                filters.append(universe.filter { f in
                    let n = faceNormal(f)
                    let l = length(n)
                    return l > 0 && dot(n / l, dir) >= limit
                })
            }
        }
        let combines = s.union != nil || s.intersect != nil || s.subtract != nil || s.grow != nil || s.shrink != nil
        guard !filters.isEmpty || combines || s.nearest != nil else {
            throw MeshBuildCageOpError("the selection names nothing (give points, faces, group, box, where, facing, loop, … or \"all\")")
        }
        var result: Set<Int> = filters.isEmpty ? (s.union != nil ? [] : universe) : filters.dropFirst().reduce(filters[0]) { $0.intersection($1) }
        // The nearest among what the other keys select.
        if let nearest = s.nearest {
            let count = max(nearest.count ?? 1, 1)
            let ranked = result.sorted { length(position($0) - nearest.point) < length(position($1) - nearest.point) }
            result = Set(ranked.prefix(count))
        }
        for other in s.union ?? [] { result.formUnion(try resolve(other, kind)) }
        for other in s.intersect ?? [] { result.formIntersection(try resolve(other, kind)) }
        for other in s.subtract ?? [] { result.subtract(try resolve(other, kind)) }
        if let n = s.grow, n > 0 { result = grow(result, kind, rings: n, context: &context) }
        if let n = s.shrink, n > 0 { result = shrink(result, kind, rings: n, context: &context) }
        return result
    }

    /// Lazily built adjacency for one resolve.
    struct SelectionContext {
        let work: MeshBuildCageWork
        lazy var edgeFaces: [UInt64: [Int]] = work.edgeFaces()
        lazy var neighbours: [Set<Int>] = work.neighbours()
        lazy var pointFaces: [[Int]] = work.pointFaces()

        init(_ work: MeshBuildCageWork) { self.work = work }

        mutating func checkEdge(_ a: Int, _ b: Int) throws {
            guard a >= 0, b >= 0, a < work.points.count, b < work.points.count, edgeFaces[MeshBuildCageWork.key(a, b)] != nil else {
                throw MeshBuildCageOpError("[\(a), \(b)] isn't an edge of the cage")
            }
        }
    }

    func pointsOf(faces ids: Set<Int>) -> Set<Int> { Set(ids.filter { $0 < faces.count }.flatMap { faces[$0] }) }

    func facesOf(points ids: Set<Int>) -> Set<Int> { Set(faces.indices.filter { faces[$0].allSatisfy(ids.contains) }) }

    func elements(ofEdges edges: [(Int, Int)], _ kind: MeshBuildCageElementKind, context: inout SelectionContext) -> Set<Int> {
        if kind == .points { return Set(edges.flatMap { [$0.0, $0.1] }) }
        return Set(edges.flatMap { context.edgeFaces[Self.key($0.0, $0.1)] ?? [] })
    }

    func grow(_ set: Set<Int>, _ kind: MeshBuildCageElementKind, rings: Int, context: inout SelectionContext) -> Set<Int> {
        var set = set
        for _ in 0..<min(rings, 1000) {
            var next = set
            if kind == .points {
                for i in set { next.formUnion(context.neighbours[i]) }
            } else {
                for f in set { for i in faces[f] { next.formUnion(context.pointFaces[i]) } }
            }
            if next == set { break }
            set = next
        }
        return set
    }

    func shrink(_ set: Set<Int>, _ kind: MeshBuildCageElementKind, rings: Int, context: inout SelectionContext) -> Set<Int> {
        var set = set
        for _ in 0..<min(rings, 1000) {
            let current = set
            if kind == .points {
                set = current.filter { context.neighbours[$0].isSubset(of: current) }
            } else {
                set = current.filter { f in faces[f].allSatisfy { context.pointFaces[$0].allSatisfy(current.contains) } }
            }
            if set == current || set.isEmpty { break }
        }
        return set
    }

    // MARK: Loops and rings

    /// The edge loop through edge (a, b): it continues straight through points with 4 edges
    /// (along the open border through border points), both ways, until it closes or stops.
    func edgeLoop(_ a: Int, _ b: Int, context: inout SelectionContext) throws -> (points: [Int], edges: [(Int, Int)], closed: Bool) {
        try context.checkEdge(a, b)
        let users = context.edgeFaces
        let nbrs = context.neighbours
        func isBorder(_ p: Int, _ q: Int) -> Bool { users[Self.key(p, q)]?.count == 1 }
        func next(_ p: Int, _ q: Int) -> Int? {
            if isBorder(p, q) {
                let options = nbrs[q].filter { $0 != p && isBorder(q, $0) }
                return options.count == 1 ? options.first : nil
            }
            guard nbrs[q].count == 4, let fs = users[Self.key(p, q)], fs.count == 2 else { return nil }
            var excluded: Set<Int> = [p]
            for f in fs {
                let face = faces[f]
                guard let i = face.firstIndex(of: q) else { continue }
                excluded.insert(face[(i + 1) % face.count])
                excluded.insert(face[(i + face.count - 1) % face.count])
            }
            let rest = nbrs[q].subtracting(excluded)
            return rest.count == 1 ? rest.first : nil
        }
        var forward = [a, b]
        var closed = false
        var seen: Set<Int> = [a, b]
        while forward.count < points.count + 2, let n = next(forward[forward.count - 2], forward[forward.count - 1]) {
            if n == a { closed = true; break }
            guard seen.insert(n).inserted else { break }
            forward.append(n)
        }
        var chain = forward
        if !closed {
            var backward = [b, a]
            while backward.count < points.count + 2, let n = next(backward[backward.count - 2], backward[backward.count - 1]) {
                guard seen.insert(n).inserted else { break }
                backward.append(n)
            }
            chain = backward.dropFirst(2).reversed() + forward
        }
        var edges: [(Int, Int)] = (0..<(chain.count - 1)).map { (chain[$0], chain[$0 + 1]) }
        if closed { edges.append((chain[chain.count - 1], chain[0])) }
        return (chain, edges, closed)
    }

    /// The edge ring through edge (a, b): rungs across a strip of quads, each oriented so its
    /// first point is on a's side; and the quads crossed.
    func edgeRing(_ a: Int, _ b: Int, context: inout SelectionContext) throws -> (rungs: [(Int, Int)], faces: [Int], closed: Bool) {
        try context.checkEdge(a, b)
        let users = context.edgeFaces
        let start = Self.key(a, b)
        var visited = Set<Int>()
        func walk(from face: Int) -> (rungs: [(Int, Int)], faces: [Int], closed: Bool) {
            var cur = (a, b), f = face
            var rungs: [(Int, Int)] = [], crossed: [Int] = []
            while faces[f].count == 4, visited.insert(f).inserted {
                let q = faces[f]
                guard let ia = q.firstIndex(of: cur.0), let ib = q.firstIndex(of: cur.1) else { break }
                let na = q[(ia + 1) % 4] == cur.1 ? q[(ia + 3) % 4] : q[(ia + 1) % 4]
                let nb = q[(ib + 1) % 4] == cur.0 ? q[(ib + 3) % 4] : q[(ib + 1) % 4]
                crossed.append(f)
                if Self.key(na, nb) == start { return (rungs, crossed, true) }
                rungs.append((na, nb))
                guard let next = users[Self.key(na, nb)], next.count == 2 else { break }
                f = next[0] == f ? next[1] : next[0]
                cur = (na, nb)
            }
            return (rungs, crossed, false)
        }
        let around = users[start] ?? []
        let forward = walk(from: around[0])
        if forward.closed { return ([(a, b)] + forward.rungs, forward.faces, true) }
        var rungs = [(a, b)] + forward.rungs, crossed = forward.faces
        if around.count == 2 {
            let backward = walk(from: around[1])
            rungs = backward.rungs.reversed() + rungs
            crossed = backward.faces.reversed() + crossed
        }
        return (rungs, crossed, false)
    }
}
