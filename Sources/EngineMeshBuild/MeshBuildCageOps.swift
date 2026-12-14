#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene
import EngineAssets

// Operations on a subdivision cage (MeshBuildCage.swift), so a cage can be grown and shaped by
// naming what to change instead of writing point and face index lists: the `meshBuild.cage`
// tool and the Mesh Builder's cage rows both call `MeshBuildCageEdit.apply(_:)`.
//
// ```json
// [{"op": "extrude", "select": {"group": "Wrist"}, "distance": 0.09, "steps": 2, "scale": 0.9, "as": "Palm"},
//  {"op": "insertLoop", "edge": [12, 13], "at": 0.2},
//  {"op": "move", "select": {"nearest": [0.3, 1.2, 0]}, "by": [0, 0.02, 0], "falloff": 0.06}]
// ```
//
// - Selections (MeshBuildCageSelection.swift) pick points or faces by index, by named group,
//   by where they are (box, sphere, `where` {"y": {">": 1.5}}, a plane's side, nearest a point),
//   by which way they face, as an edge loop or ring, or the last operation's result; they
//   combine with union / intersect / subtract and grow / shrink by rings of neighbours.
// - Groups: the part's `pointGroups` and `faceGroups` ({name: [indices]}) are remapped by every
//   operation, so they stay valid; an operation's `as` writes its result to a group of that name.
//   Pieces of a split face stay in its face groups; a point made between two points of a point
//   group joins it; other new points and faces join only the `as` group.
// - Topology (MeshBuildCageOps+Topology.swift): extrude, inset, insertLoop, bevel (supporting
//   loops), crease, corner, delete, bridge. Shape (MeshBuildCageOps+Shape.swift): move, scale,
//   rotate (soft `falloff`), relax (Taubin smoothing), flatten, projectTo.
// - A welded mirror cage (`mirror` with `weld`): points on the mirror plane stay on it, edges
//   on the plane are where the half continues into its mirror image (extrude makes no wall
//   there, inset and bridge don't treat it as a border), and centers and normals of a selection
//   touching the plane are taken from the whole, mirrored selection.
// - After each operation: faces collapsed to fewer than 3 points are dropped, new points that
//   land on another point are merged, points no face uses any more are removed, faces wound
//   against their neighbours are flipped, creases on edges that are gone are dropped, each
//   with a warning; faces without area and edges with 3+ faces are reported.

/// What a cage operation does (see `MeshBuildCageOp`).
public enum MeshBuildCageOpKind: String, Codable, CaseIterable, Sendable {
    case select, group, ungroup, extrude, inset, insertLoop, bevel, crease, corner, delete, bridge, move, scale, rotate, relax,
         flatten, projectTo
}

/// One operation on a cage. Which fields matter depends on `op`; the rest are ignored.
public struct MeshBuildCageOp: Codable, Equatable, Sendable {
    public var op: MeshBuildCageOpKind
    /// What it works on.
    public var select: MeshBuildCageSelection?
    /// A group name to write the result to (points to `pointGroups`, faces to `faceGroups`).
    public var group: String?
    /// extrude: meters (a list: one per step).
    public var distance: MeshBuildCageNumbers?
    /// extrude: rings to make (default 1, or the length of `distance` / `scale`).
    public var steps: Int?
    /// extrude: each step's size against the one before, across the direction (a list: one per step).
    public var scale: MeshBuildCageNumbers?
    /// extrude: "normal" (the faces' average, default), "each" (every point along its own normal), a name or [x, y, z].
    public var direction: MeshBuildCageDirection?
    /// extrude: meters added to each step's move ([x, y, z]), to lean or curve a limb.
    public var offset: Vec3?
    /// inset: meters in from the border; flatten: 0-1 of the way (default 1).
    public var amount: Float?
    /// inset: meters to push the inset faces out (negative: in).
    public var depth: Float?
    /// inset: each face on its own instead of the selection's border.
    public var individual: Bool?
    /// insertLoop: an edge [a, b] of the ring to cut.
    public var edge: [Int]?
    /// insertLoop: where to cut each ring edge, 0-1 from a toward b (a list: several loops).
    public var at: MeshBuildCageNumbers?
    /// insertLoop: loops spread evenly (when `at` is unset).
    public var cuts: Int?
    /// bevel: meters from the edges to the supporting loops.
    public var width: Float?
    /// crease: 0-10 (default 10, sharp for good; 0 removes the crease).
    public var sharpness: Float?
    /// corner: make the points corner points (default true) or not.
    public var on: Bool?
    /// bridge: the other border.
    public var with: MeshBuildCageSelection?
    /// bridge: rings of faces across (default 1).
    public var segments: Int?
    /// bridge: turns the pairing of the two borders' points by this many points.
    public var twist: Int?
    /// move: meters [x, y, z]; scale: a factor or [x, y, z].
    public var by: MeshBuildCageNumbers?
    /// move: where the selection's center goes.
    public var to: Vec3?
    /// scale / rotate: the pivot (default the selection's center).
    public var about: Vec3?
    /// rotate: [x, y, z] degrees (about X, then Y, then Z), or one angle about `axis`.
    public var degrees: MeshBuildCageNumbers?
    /// rotate: the axis for a single angle (default "y").
    public var axis: MeshBuildCageDirection?
    /// move / scale / rotate: meters over which points around the selection follow it less and less.
    public var falloff: Float?
    /// relax: rounds of smoothing (default 4).
    public var iterations: Int?
    /// relax: 0-1 of the way to the neighbours' average per round (default 0.5).
    public var strength: Float?
    /// flatten / projectTo: the plane (flatten's default: the selection's best fit).
    public var plane: MeshBuildCagePlane?
    /// projectTo: a sphere to push the points onto.
    public var sphere: MeshBuildCageSphere?
    /// ungroup: the groups to remove.
    public var names: [String]?

    private enum CodingKeys: String, CodingKey {
        case op, select
        case group = "as"
        case distance, steps, scale, direction, offset, amount, depth, individual, edge, at, cuts, width, sharpness, on, with,
             segments, twist, by, to, about, degrees, axis, falloff, iterations, strength, plane, sphere, names
    }

    public init(_ op: MeshBuildCageOpKind, select: MeshBuildCageSelection? = nil, as group: String? = nil) {
        self.op = op
        self.select = select
        self.group = group
    }
}

/// A number or a list of numbers.
public struct MeshBuildCageNumbers: Codable, Equatable, Sendable, ExpressibleByFloatLiteral, ExpressibleByArrayLiteral,
    ExpressibleByIntegerLiteral {
    public var values: [Float]

    public init(_ values: [Float]) { self.values = values }
    public init(floatLiteral value: Float) { values = [value] }
    public init(integerLiteral value: Int) { values = [Float(value)] }
    public init(arrayLiteral elements: Float...) { values = elements }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let v = try? c.decode(Float.self) {
            values = [v]
        } else {
            values = try c.decode([Float].self)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        if values.count == 1 { try c.encode(values[0]) } else { try c.encode(values) }
    }

    /// [x, y, z] from three values, or one value on every axis.
    var vector: Vec3? {
        values.count == 3 ? Vec3(values[0], values[1], values[2]) : values.count == 1 ? Vec3(repeating: values[0]) : nil
    }
}

/// A direction: a name ("front" is -Z, "back" +Z, "up" +Y, "down" -Y, "right" +X, "left" -X,
/// "x", "-x"…; extrude also takes "normal" and "each") or [x, y, z].
public enum MeshBuildCageDirection: Codable, Equatable, Sendable {
    case named(String)
    case vector(Vec3)

    public init(from decoder: any Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let name = try? c.decode(String.self) {
            self = .named(name)
        } else {
            self = .vector(try c.decode(Vec3.self))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.singleValueContainer()
        switch self {
        case .named(let name): try c.encode(name)
        case .vector(let v): try c.encode(v)
        }
    }

    static let names: [String: Vec3] = [
        "front": Vec3(0, 0, -1), "back": Vec3(0, 0, 1), "up": Vec3(0, 1, 0), "down": Vec3(0, -1, 0), "right": Vec3(1, 0, 0),
        "left": Vec3(-1, 0, 0), "x": Vec3(1, 0, 0), "y": Vec3(0, 1, 0), "z": Vec3(0, 0, 1), "-x": Vec3(-1, 0, 0),
        "-y": Vec3(0, -1, 0), "-z": Vec3(0, 0, -1), "+x": Vec3(1, 0, 0), "+y": Vec3(0, 1, 0), "+z": Vec3(0, 0, 1),
    ]

    /// The unit vector, nil for "normal" / "each"; throws for unknown names and zero vectors.
    func unit() throws -> Vec3? {
        switch self {
        case .named(let name):
            if name == "normal" || name == "each" { return nil }
            guard let v = Self.names[name.lowercased()] else {
                throw MeshBuildCageOpError("unknown direction '\(name)': use front, back, up, down, left, right, x, -x, y, -y, z, -z or [x, y, z]")
            }
            return v
        case .vector(let v):
            let l = length(v)
            guard l > 1e-9, l.isFinite else { throw MeshBuildCageOpError("a direction needs a non-zero [x, y, z]") }
            return v / l
        }
    }
}

/// A plane: through `point` (default the origin), facing `normal`.
public struct MeshBuildCagePlane: Codable, Equatable, Sendable {
    public var point: Vec3?
    public var normal: MeshBuildCageDirection

    public init(point: Vec3? = nil, normal: MeshBuildCageDirection) {
        self.point = point
        self.normal = normal
    }
}

/// A sphere: `center` (default the origin) and `radius` meters.
public struct MeshBuildCageSphere: Codable, Equatable, Sendable {
    public var center: Vec3?
    public var radius: Float

    public init(center: Vec3? = nil, radius: Float) {
        self.center = center
        self.radius = radius
    }
}

/// The points and faces an operation made or changed (indices after it).
public struct MeshBuildCageElements: Codable, Equatable, Sendable {
    public var points: [Int]
    public var faces: [Int]

    public init(points: [Int] = [], faces: [Int] = []) {
        self.points = points
        self.faces = faces
    }
}

/// What one operation did.
public struct MeshBuildCageOpResult: Codable, Equatable, Sendable {
    public var op: String
    /// Points it made or moved (extrude: the end ring; delete: the hole's border), after it.
    public var points: [Int]
    /// Faces it made or changed (extrude: the end faces; inset: the inner faces; bridge: the new faces).
    public var faces: [Int]
    /// Points and faces it removed (delete, merges, collapsed faces).
    public var removedPoints: Int?
    public var removedFaces: Int?
    public var warnings: [String]
}

/// Why an operation couldn't be done (nothing is changed).
public struct MeshBuildCageOpError: Error, CustomStringConvertible, Sendable {
    public var message: String
    public init(_ message: String) { self.message = message }
    public var description: String { message }
}

/// A plane a welded cage is mirrored across, in the cage's point space: dot(normal, p) + offset = 0.
public struct MeshBuildCageSeam: Equatable, Sendable {
    public var normal: Vec3
    public var offset: Float
    public var axis: MeshBuildAxis

    public init(normal: Vec3, offset: Float, axis: MeshBuildAxis) {
        self.normal = normal
        self.offset = offset
        self.axis = axis
    }

    func distance(_ p: Vec3) -> Float { dot(normal, p) + offset }
    func project(_ p: Vec3) -> Vec3 { p - normal * distance(p) }
    func reflect(_ p: Vec3) -> Vec3 { p - normal * (2 * distance(p)) }
}

/// A cage being edited by operations: its points and faces as the file writes them, creases,
/// corner points, groups and the mirror planes it is welded across.
public struct MeshBuildCageEdit: Equatable, Sendable {
    public var points: [Vec3]
    public var faces: [[Int]]
    public var creases: [MeshBuildCrease]
    public var cornerPoints: [Int]
    public var pointGroups: [String: [Int]]
    public var faceGroups: [String: [Int]]
    /// Welded mirror planes: points on them stay on them.
    public var seams: [MeshBuildCageSeam]
    /// The last operation's result (selection `"last"`).
    public var last = MeshBuildCageElements()

    public init(points: [Vec3], faces: [[Int]], creases: [MeshBuildCrease] = [], cornerPoints: [Int] = [],
                pointGroups: [String: [Int]] = [:], faceGroups: [String: [Int]] = [:], seams: [MeshBuildCageSeam] = []) {
        self.points = points
        self.faces = faces
        self.creases = creases
        self.cornerPoints = cornerPoints
        self.pointGroups = pointGroups
        self.faceGroups = faceGroups
        self.seams = seams
    }

    /// The cage of a `cage` part (a `from` start written out), nil for other shapes. Points are as
    /// the file writes them (part space when `size` is [1, 1, 1]).
    public init?(part: MeshBuildPart) {
        guard part.shape == .cage else { return nil }
        let part = part.materializingCage()
        self.init(points: part.points ?? [], faces: part.faces ?? [], creases: part.creases ?? [], cornerPoints: part.cornerPoints ?? [],
                  pointGroups: part.pointGroups ?? [:], faceGroups: part.faceGroups ?? [:])
        if part.weldsMirror {
            var drawn = part
            drawn.cageWeldAxes = part.mirror?.axes ?? []
            let s = Vec3(abs(part.size.x), abs(part.size.y), abs(part.size.z))
            seams = zip(drawn.cageWeldPlanes, drawn.cageWeldAxes).compactMap { plane, axis in
                // dot(n, p * s) + o = 0 in the file's points.
                let n = plane.normal * s
                let l = length(n)
                return l > 1e-9 ? MeshBuildCageSeam(normal: n / l, offset: plane.offset / l, axis: axis) : nil
            }
        }
    }

    /// `part` with this cage written into it (a `from` start is written out first).
    public func applied(to part: MeshBuildPart) -> MeshBuildPart {
        var part = part.materializingCage()
        part.points = points.map { MeshBuildCage.tidy($0) }
        part.faces = faces
        part.creases = creases.isEmpty ? nil : creases
        part.cornerPoints = cornerPoints.isEmpty ? nil : cornerPoints.sorted()
        part.pointGroups = pointGroups.isEmpty ? nil : pointGroups.mapValues { $0.sorted() }
        part.faceGroups = faceGroups.isEmpty ? nil : faceGroups.mapValues { $0.sorted() }
        return part
    }

    /// Applies `op`. Throws (changing nothing) when it can't be done.
    @discardableResult
    public mutating func apply(_ op: MeshBuildCageOp) throws -> MeshBuildCageOpResult {
        var work = try MeshBuildCageWork(self)
        try work.run(op)
        let result = work.finish(op)
        self = work.edit
        return result
    }

    /// Applies `ops` in order; all or nothing (the error names the failing op's index).
    @discardableResult
    public mutating func apply(_ ops: [MeshBuildCageOp]) throws -> [MeshBuildCageOpResult] {
        var copy = self
        var results: [MeshBuildCageOpResult] = []
        for (i, op) in ops.enumerated() {
            do {
                results.append(try copy.apply(op))
            } catch let error as MeshBuildCageOpError {
                throw MeshBuildCageOpError("ops[\(i)] (\(op.op.rawValue)): \(error.message)")
            }
        }
        self = copy
        return results
    }

    /// The points (or faces) `selection` names, sorted.
    public func select(_ selection: MeshBuildCageSelection, faces: Bool = false) throws -> [Int] {
        let work = try MeshBuildCageWork(self)
        return try work.resolve(selection, faces ? .faces : .points).sorted()
    }

    /// Whether every edge has two faces, except edges on a welded mirror plane (closed once welded).
    public var isClosed: Bool {
        guard let work = try? MeshBuildCageWork(self) else { return false }
        let users = work.edgeFaces()
        return !faces.isEmpty && users.allSatisfy { key, faces in
            faces.count == 2 || (faces.count == 1 && work.isSeamEdge(MeshBuildCageWork.unkey(key)))
        }
    }
}

extension MeshBuildPart {
    /// Problems with a cage's `pointGroups` / `faceGroups` (indices out of range).
    var cageGroupWarnings: [String] {
        guard shape == .cage else { return [] }
        let pointCount = points?.count ?? MeshBuildCage.start(from ?? MeshBuildCageStart()).points.count
        let faceCount = faces?.count ?? MeshBuildCage.start(from ?? MeshBuildCageStart()).faces.count
        var warnings: [String] = []
        for (name, list) in (pointGroups ?? [:]).sorted(by: { $0.key < $1.key }) where list.contains(where: { $0 < 0 || $0 >= pointCount }) {
            warnings.append("pointGroups '\(name)' names points that aren't in the cage (0...\(pointCount - 1))")
        }
        for (name, list) in (faceGroups ?? [:]).sorted(by: { $0.key < $1.key }) where list.contains(where: { $0 < 0 || $0 >= faceCount }) {
            warnings.append("faceGroups '\(name)' names faces that aren't in the cage (0...\(faceCount - 1))")
        }
        return warnings
    }
}

// MARK: - The working state of one operation

/// One operation's working copy of the cage, with what it needs to keep groups, seams and its
/// result valid while points and faces are added, merged and removed.
struct MeshBuildCageWork {
    var edit: MeshBuildCageEdit
    /// For each face, the face it was before the operation (nil: new).
    var faceOrigin: [Int?]
    /// For each point, the seams (indices into `edit.seams`) it is on.
    var seamOf: [[Int]]
    /// Points the operation made or moved (merged with points they land on).
    var touched = Set<Int>()
    var resultPoints: [Int] = []
    var resultFaces: [Int] = []
    var removedPoints = 0
    var removedFaces = 0
    var warnings: [String] = []
    /// Points some face used before the operation.
    var usedBefore: [Bool]
    /// Faces' normals before the operation (by index), to notice faces turned over.
    var tolerance: Float

    init(_ edit: MeshBuildCageEdit) throws {
        self.edit = edit
        let n = edit.points.count
        guard edit.points.allSatisfy({ $0.x.isFinite && $0.y.isFinite && $0.z.isFinite }) else {
            throw MeshBuildCageOpError("the cage's points must be numbers")
        }
        for (f, face) in edit.faces.enumerated() where face.count < 3 || face.contains(where: { $0 < 0 || $0 >= n }) {
            throw MeshBuildCageOpError("face \(f) \(face) isn't a list of 3+ point indices 0...\(n - 1): fix the cage first")
        }
        faceOrigin = edit.faces.indices.map { $0 }
        var used = [Bool](repeating: false, count: n)
        for face in edit.faces { for i in face { used[i] = true } }
        usedBefore = used
        let extent = n > 0 ? Bounds(enclosing: edit.points).halfExtent.max() * 2 : 1
        tolerance = max(extent * 1e-4, 1e-5)
        let seams = edit.seams, tolerance = tolerance
        seamOf = edit.points.map { p in seams.indices.filter { abs(seams[$0].distance(p)) <= tolerance } }
    }

    var points: [Vec3] {
        get { edit.points }
        set { edit.points = newValue }
    }
    var faces: [[Int]] {
        get { edit.faces }
        set { edit.faces = newValue }
    }

    // MARK: Topology helpers

    static func key(_ a: Int, _ b: Int) -> UInt64 { UInt64(UInt32(min(a, b))) << 32 | UInt64(UInt32(max(a, b))) }
    static func unkey(_ k: UInt64) -> (Int, Int) { (Int(k >> 32), Int(k & 0xFFFF_FFFF)) }

    /// Edge → the faces using it.
    func edgeFaces() -> [UInt64: [Int]] {
        var out: [UInt64: [Int]] = [:]
        for (f, face) in faces.enumerated() {
            for k in face.indices { out[Self.key(face[k], face[(k + 1) % face.count]), default: []].append(f) }
        }
        return out
    }

    /// Each point's neighbours along edges.
    func neighbours() -> [Set<Int>] {
        var out = [Set<Int>](repeating: [], count: points.count)
        for face in faces {
            for k in face.indices {
                let a = face[k], b = face[(k + 1) % face.count]
                out[a].insert(b)
                out[b].insert(a)
            }
        }
        return out
    }

    /// Faces each point is a corner of.
    func pointFaces() -> [[Int]] {
        var out = [[Int]](repeating: [], count: points.count)
        for (f, face) in faces.enumerated() { for i in face { out[i].append(f) } }
        return out
    }

    /// Newell normal (length: twice the area).
    func faceNormal(_ f: Int) -> Vec3 {
        let face = faces[f]
        var n = Vec3.zero
        for k in face.indices {
            let a = points[face[k]], b = points[face[(k + 1) % face.count]]
            n += Vec3((a.y - b.y) * (a.z + b.z), (a.z - b.z) * (a.x + b.x), (a.x - b.x) * (a.y + b.y))
        }
        return n
    }

    func faceCenter(_ f: Int) -> Vec3 {
        faces[f].reduce(Vec3.zero) { $0 + points[$1] } / Float(max(faces[f].count, 1))
    }

    /// Unit normals of the points (area-weighted face normals around them; on a seam, mirrored too).
    func pointNormals() -> [Vec3] {
        var sums = [Vec3](repeating: .zero, count: points.count)
        for f in faces.indices {
            let n = faceNormal(f)
            for i in faces[f] { sums[i] += n }
        }
        return sums.indices.map { i in
            var n = sums[i]
            for s in seamOf[i] { n -= edit.seams[s].normal * dot(edit.seams[s].normal, n) }
            let l = length(n)
            return l > 1e-12 ? n / l : Vec3(0, 1, 0)
        }
    }

    /// Seams both points are on.
    func sharedSeams(_ a: Int, _ b: Int) -> [Int] { seamOf[a].filter { seamOf[b].contains($0) } }

    /// An edge on a welded mirror plane with one face: the half continues into its mirror image there.
    func isSeamEdge(_ e: (Int, Int), users: Int? = nil) -> Bool {
        !sharedSeams(e.0, e.1).isEmpty && (users ?? 1) == 1
    }

    /// The center of `ids`' points; on a seam when the selection touches one (its mirror image
    /// is selected too).
    func center(_ ids: some Collection<Int>) -> Vec3 {
        guard !ids.isEmpty else { return .zero }
        var c = ids.reduce(Vec3.zero) { $0 + points[$1] } / Float(ids.count)
        for s in Set(ids.flatMap { seamOf[$0] }) { c = edit.seams[s].project(c) }
        return c
    }

    /// A vector with its part across the seams `ids` touch removed (the mirrored selection's sum).
    func symmetric(_ v: Vec3, touching ids: some Collection<Int>) -> Vec3 {
        var v = v
        for s in Set(ids.flatMap { seamOf[$0] }) { v -= edit.seams[s].normal * dot(edit.seams[s].normal, v) }
        return v
    }

    // MARK: Editing helpers

    /// Adds a point made from `sources` (it is on the seams they all share).
    @discardableResult
    mutating func addPoint(_ p: Vec3, from sources: [Int]) -> Int {
        var seams = sources.first.map { seamOf[$0] } ?? []
        for s in sources.dropFirst() { seams = seams.filter { seamOf[s].contains($0) } }
        points.append(p)
        seamOf.append(seams)
        usedBefore.append(false)
        touched.insert(points.count - 1)
        return points.count - 1
    }

    @discardableResult
    mutating func addFace(_ face: [Int], origin: Int?) -> Int {
        faces.append(face)
        faceOrigin.append(origin)
        return faces.count - 1
    }

    /// Moves point `i` (it is merged with a point it lands on, and kept on its seams).
    mutating func move(_ i: Int, to p: Vec3) {
        points[i] = p
        touched.insert(i)
    }

    /// Joins new point `p` to the point groups holding all of `between`.
    mutating func joinGroups(_ p: Int, between: [Int]) {
        for (name, list) in edit.pointGroups where between.allSatisfy({ list.contains($0) }) {
            edit.pointGroups[name] = list + [p]
        }
    }

    /// Renumbers points: `target[i]` is the point `i` becomes (itself, another it merges into,
    /// or -1: removed). Faces, creases, corners, groups and the result follow.
    mutating func remapPoints(_ target: [Int]) {
        var newIndex = [Int](repeating: -1, count: points.count)
        var kept: [Vec3] = [], keptSeams: [[Int]] = [], keptUsed: [Bool] = []
        for i in points.indices where target[i] == i {
            newIndex[i] = kept.count
            kept.append(points[i])
            keptSeams.append(seamOf[i])
            keptUsed.append(usedBefore[i])
        }
        func map(_ i: Int) -> Int {
            var j = i, guardCount = 0
            while target[j] != j && target[j] >= 0 && guardCount < 64 { j = target[j]; guardCount += 1 }
            return target[j] < 0 ? -1 : newIndex[j]
        }
        removedPoints += points.count - kept.count
        faces = faces.map { $0.map(map) }
        var creases: [MeshBuildCrease] = []
        for c in edit.creases {
            let a = map(c.a), b = map(c.b)
            if a >= 0 && b >= 0 && a != b { creases.append(MeshBuildCrease(a, b, c.sharpness)) }
        }
        edit.creases = creases
        edit.cornerPoints = Array(Set(edit.cornerPoints.map(map).filter { $0 >= 0 })).sorted()
        edit.pointGroups = edit.pointGroups.mapValues { Array(Set($0.map(map).filter { $0 >= 0 })).sorted() }
        resultPoints = Array(Set(resultPoints.map(map).filter { $0 >= 0 })).sorted()
        touched = Set(touched.map(map).filter { $0 >= 0 })
        points = kept
        seamOf = keptSeams
        usedBefore = keptUsed
    }

    /// Keeps the faces where `keep` is true.
    mutating func keepFaces(_ keep: [Bool]) {
        var newIndex = [Int](repeating: -1, count: faces.count)
        var kept: [[Int]] = [], origins: [Int?] = []
        for f in faces.indices where keep[f] {
            newIndex[f] = kept.count
            kept.append(faces[f])
            origins.append(faceOrigin[f])
        }
        removedFaces += faces.count - kept.count
        resultFaces = resultFaces.map { newIndex[$0] }.filter { $0 >= 0 }
        faces = kept
        faceOrigin = origins
    }

    // MARK: Running

    mutating func run(_ op: MeshBuildCageOp) throws {
        switch op.op {
        case .select, .group:
            let s = try require(op.select, "select")
            if op.op == .group, op.group?.isEmpty ?? true { throw MeshBuildCageOpError("group needs a name in \"as\"") }
            // The points named and the corners of the faces named (the group is written by `finish`).
            let faceIDs = try resolve(s, .faces)
            resultPoints = try resolve(s, .points).union(pointsOf(faces: faceIDs)).sorted()
            resultFaces = faceIDs.sorted()
            guard op.op == .group else { break }
            guard !resultPoints.isEmpty || !resultFaces.isEmpty else { throw MeshBuildCageOpError("the selection is empty") }
        case .ungroup:
            let names = op.names ?? op.group.map { [$0] } ?? []
            guard !names.isEmpty else { throw MeshBuildCageOpError("ungroup needs `names`") }
            for name in names {
                guard edit.pointGroups[name] != nil || edit.faceGroups[name] != nil else {
                    throw MeshBuildCageOpError("no group named '\(name)'\(groupList)")
                }
                edit.pointGroups[name] = nil
                edit.faceGroups[name] = nil
            }
        case .extrude: try extrude(op)
        case .inset: try inset(op)
        case .insertLoop: try insertLoop(op)
        case .bevel: try bevel(op)
        case .crease: try crease(op)
        case .corner:
            let ids = try selectedPoints(op)
            let on = op.on ?? true
            var corners = Set(edit.cornerPoints)
            for i in ids { if on { corners.insert(i) } else { corners.remove(i) } }
            edit.cornerPoints = corners.sorted()
            resultPoints = ids.sorted()
        case .delete: try delete(op)
        case .bridge: try bridge(op)
        case .move: try moveOp(op)
        case .scale: try scaleOp(op)
        case .rotate: try rotateOp(op)
        case .relax: try relax(op)
        case .flatten, .projectTo: try flatten(op)
        }
    }

    func require<T>(_ value: T?, _ field: String) throws -> T {
        guard let value else { throw MeshBuildCageOpError("needs `\(field)`") }
        return value
    }

    var groupList: String {
        let names = Set(edit.pointGroups.keys).union(edit.faceGroups.keys).sorted()
        return names.isEmpty ? " (the cage has no groups)" : " (groups: \(names.joined(separator: ", ")))"
    }

    /// The op's selected points (all points when it has no selection and `allByDefault`).
    func selectedPoints(_ op: MeshBuildCageOp, allByDefault: Bool = false) throws -> Set<Int> {
        guard let s = op.select else {
            if allByDefault { return Set(points.indices) }
            throw MeshBuildCageOpError("needs `select`")
        }
        let ids = try resolve(s, .points)
        guard !ids.isEmpty else { throw MeshBuildCageOpError("the selection is empty") }
        return ids
    }

    func selectedFaces(_ op: MeshBuildCageOp) throws -> Set<Int> {
        let ids = try resolve(try require(op.select, "select"), .faces)
        guard !ids.isEmpty else { throw MeshBuildCageOpError("the selection has no faces (faces are selected when all their points are)") }
        return ids
    }

    // MARK: Finishing

    /// Cleans up after the operation (see the notes at the top of the file), remaps face groups,
    /// writes the `as` group and returns the result.
    mutating func finish(_ op: MeshBuildCageOp) -> MeshBuildCageOpResult {
        collapseFaces()
        mergeTouchedPoints()
        // Points the operation left unused.
        var used = [Bool](repeating: false, count: points.count)
        for face in faces { for i in face { used[i] = true } }
        let orphaned = points.indices.filter { !used[$0] && (usedBefore[$0] || touched.contains($0)) }
        if !orphaned.isEmpty {
            var target = Array(points.indices)
            for i in orphaned { target[i] = -1 }
            remapPoints(target)
        }
        // Seam points stay on their planes.
        for i in points.indices { for s in seamOf[i] { points[i] = edit.seams[s].project(points[i]) } }
        // Winding.
        var cage = MeshBuildCage(points: points, faces: faces)
        var orientWarnings: [String] = []
        cage.orient(warnings: &orientWarnings)
        if cage.faces != faces {
            faces = cage.faces
            warnings += orientWarnings
        }
        reportProblems()
        // Creases only on edges that still exist, once each.
        let users = edgeFaces()
        var seen = Set<UInt64>()
        edit.creases = edit.creases.filter { c in
            let k = Self.key(c.a, c.b)
            return users[k] != nil && seen.insert(k).inserted
        }
        // Face groups follow the faces they were.
        let newOf: [Int: [Int]] = Dictionary(grouping: faces.indices.filter { faceOrigin[$0] != nil }, by: { faceOrigin[$0]! })
        edit.faceGroups = edit.faceGroups.mapValues { list in list.flatMap { newOf[$0] ?? [] }.sorted() }
        resultPoints = Array(Set(resultPoints)).sorted()
        resultFaces = Array(Set(resultFaces)).sorted()
        if let name = op.group, !name.isEmpty, op.op != .ungroup {
            if !resultPoints.isEmpty { edit.pointGroups[name] = resultPoints }
            if !resultFaces.isEmpty { edit.faceGroups[name] = resultFaces }
            if resultPoints.isEmpty && resultFaces.isEmpty { warnings.append("the result is empty, so group '\(name)' wasn't written") }
        }
        edit.last = MeshBuildCageElements(points: resultPoints, faces: resultFaces)
        return MeshBuildCageOpResult(op: op.op.rawValue, points: resultPoints, faces: resultFaces,
                                     removedPoints: removedPoints > 0 ? removedPoints : nil,
                                     removedFaces: removedFaces > 0 ? removedFaces : nil, warnings: warnings)
    }

    /// Drops repeated points from faces and faces left with fewer than 3.
    mutating func collapseFaces() {
        var keep = [Bool](repeating: true, count: faces.count)
        var collapsed = 0
        for f in faces.indices {
            var face: [Int] = []
            for i in faces[f] where face.last != i { face.append(i) }
            while face.count > 1 && face.first == face.last { face.removeLast() }
            if Set(face).count != face.count || face.count < 3 {
                keep[f] = false
                collapsed += 1
            } else {
                faces[f] = face
            }
        }
        if collapsed > 0 {
            warnings.append("\(collapsed) face\(collapsed == 1 ? "" : "s") collapsed to fewer than 3 points and \(collapsed == 1 ? "was" : "were") removed")
            keepFaces(keep)
        }
    }

    /// Merges points the operation made or moved with points they land on.
    mutating func mergeTouchedPoints() {
        guard !touched.isEmpty else { return }
        let extent = Bounds(enclosing: points).halfExtent.max() * 2
        let eps = max(extent * 1e-5, 1e-7)
        func cell(_ p: Vec3) -> SIMD3<Int> { SIMD3(Int((p.x / eps).rounded(.down)), Int((p.y / eps).rounded(.down)), Int((p.z / eps).rounded(.down))) }
        var grid: [SIMD3<Int>: [Int]] = [:]
        for i in points.indices { grid[cell(points[i]), default: []].append(i) }
        var target = Array(points.indices)
        var merged = 0
        for i in touched.sorted() where target[i] == i {
            let c = cell(points[i])
            var best: Int?
            for dx in -1...1 { for dy in -1...1 { for dz in -1...1 {
                for j in grid[c &+ SIMD3(dx, dy, dz)] ?? [] where j != i && target[j] == j && length(points[j] - points[i]) <= eps {
                    if best == nil || j < best! { best = j }
                }
            } } }
            if let best, best < i || !touched.contains(best) {
                target[i] = best
                merged += 1
            }
        }
        guard merged > 0 else { return }
        warnings.append("\(merged) point\(merged == 1 ? "" : "s") landed on another point and \(merged == 1 ? "was" : "were") merged")
        remapPoints(target)
        collapseFaces()
    }

    /// Warnings about faces without area, edges with 3+ faces and faces lying in a mirror plane.
    mutating func reportProblems() {
        let extent = points.isEmpty ? 1 : Bounds(enclosing: points).halfExtent.max() * 2
        let minArea = (extent * 1e-4) * (extent * 1e-4)
        let flat = faces.indices.filter { length(faceNormal($0)) / 2 < minArea }
        if !flat.isEmpty { warnings.append("faces \(MeshBuildCage.list(flat)) have no area (their points are in a line or in one place)") }
        let nonManifold = edgeFaces().filter { $0.value.count > 2 }.keys.map(Self.unkey).sorted { $0 < $1 }
        if !nonManifold.isEmpty {
            warnings.append("edges \(nonManifold.prefix(6).map { "[\($0.0), \($0.1)]" }.joined(separator: ", ")) have 3 or more faces")
        }
        if !edit.seams.isEmpty {
            let inPlane = faces.indices.filter { f in edit.seams.indices.contains { s in faces[f].allSatisfy { seamOf[$0].contains(s) } } }
            if !inPlane.isEmpty {
                warnings.append("faces \(MeshBuildCage.list(inPlane)) lie in the mirror plane; welding drops them")
            }
        }
    }
}
