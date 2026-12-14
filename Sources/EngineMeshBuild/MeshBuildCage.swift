#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics
import EngineScene
import EngineAssets

// Shape `cage`: a low-poly cage of `points` and `faces` smoothed into a surface by Catmull-Clark
// subdivision (MeshBuildCageSubdivision.swift), with `creases` for hard or semi-hard edges. The
// gap between primitives (too simple for organic or softly-designed shapes) and sculpts (heavy
// and blobby): car bodies, controller shells, creature heads and torsos.
//
// ```json
// {"name": "Body", "shape": "cage", "levels": 2, "mirror": "x",
//  "points": [[0,0,0], [0.5,0,0], ...], "faces": [[0,1,5,4], ...],
//  "creases": [[0, 1, 3]], "cornerPoints": [7]}
// ```
//
// - `points` [[x, y, z]]: meters in the part's space, used as written (`size` multiplies them,
//   like a profile's; leave it [1, 1, 1]). Meters rather than 0-1 of a box, so a cage reads like
//   the model it shapes and edits move points by real distances.
// - `faces` [[i, j, k, l], ...]: point indices, counter-clockwise seen from outside; quads are best,
//   triangles and n-gons work (each becomes quads after one level). Faces that disagree with
//   their neighbours' winding are flipped (with a warning), and a closed cage turned inside out
//   is turned back.
// - `creases` [[a, b, sharpness]]: the edge between points a and b stays sharp for `sharpness`
//   levels (0-10; 10, or [a, b], is sharp for good; fractions blend, so 0.5 is a soft crease;
//   DeRose et al. 1998, OpenSubdiv's uniform rule). `cornerPoints` [i]: points that stay pointed.
// - `levels` 0-4 (default 2): each level makes 4x the faces. The result is moved onto the limit
//   surface (where infinite levels would put it) with its exact normals, so level 2 already
//   looks smooth. Normals are hard across edges that are still sharp after the last level.
// - Open cages: edges with one face are boundaries, sharpened like OpenSubdiv's
//   VTX_BOUNDARY_EDGE_ONLY (the boundary is a smooth curve through the cage's boundary; make a
//   boundary corner pointed with `cornerPoints`). Edges of 3+ faces are sharp too.
// - `from` ("box" | "sphere" | "cylinder" | "plane", or {shape, segments}): a ready-made cage
//   filling `size`, used while `points` is unset; the editing tools write its points and faces
//   into the file (`MeshBuild.materializingCages()`), so they can be moved.
// - `mirror` on a cage welds it to its mirror image (`weld`, default true): points on the mirror
//   plane are shared, faces lying in it are dropped, and the two halves smooth as one surface.
//   Model half a cage on one side of x = 0 with its seam points at x = 0. A welded cage makes no
//   mirror copies, so its children aren't mirrored with it (give them their own `mirror`: a
//   car body's wheels, a head's ears). `weld: false` draws two separate cages, children copied.
// - Triangles are capped at `maxCageTriangles` per part: levels drop (with a warning) until it fits.
//
// Rigging: `MeshBuildPart.cageMesh(warnings:)` returns the cage that was smoothed (`cage`,
// welded), `pointSources` (each welded point's file point and mirror), the stencils of each level,
// and for every output vertex the final-level point it shows, so weights painted on cage points
// carry to the smooth mesh (`weights(ofVertex:)`).

extension MeshBuildPart {
    /// What the tool docs say about cages (the editor's `meshBuild.docs` topic "cage", EditorBuildersMesh/MeshBuildDocs.swift).
    public static let cageDoc = """
        Cages (subdivision surfaces): shape `cage` is a low-poly cage smoothed by Catmull-Clark subdivision, for organic \
        or soft hard-surface forms primitives can't make (car bodies, controller shells, creature heads, torsos). \
        `points` [[x,y,z],...] meters as written (size multiplies them: leave size [1,1,1]); `faces` [[i,j,k,l],...] point \
        indices counter-clockwise seen from outside (quads best; triangles and n-gons work; wrong windings are fixed with a \
        warning); `creases` [[a,b,sharpness]] keep the edge a-b sharp for that many levels (0-10, 10 or [a,b] = sharp for \
        good, fractions = softer: OpenSubdiv semi-sharp rules); `cornerPoints` [i] stay pointed; `levels` 0-4 (default 2, \
        each 4x the faces; the result is put on the limit surface, so 2 is smooth). The surface shrinks inside the cage \
        (a cube cage gives a rounded blob): add edge loops near an edge (a second ring of points close to it) or a crease \
        to tighten it. Open cages (edges with one face) are allowed: the border becomes a smooth curve; sculpt children \
        must be closed. Start from `from`: "box"|"sphere"|"cylinder"|"plane" or {"shape":"box","segments":[x,y,z]} \
        (sphere: a box grid pushed onto the ellipsoid; cylinder segments [around, along]; plane [x, z]) filling size; \
        the tools write its points and faces into the file (size becomes [1,1,1]), so read them back with meshBuild.get \
        and move points. Symmetry: give a cage mirror "x" and model the half with x >= 0, its seam points exactly at x = 0 \
        and no faces on the seam: it welds to its mirror image into one smooth surface and makes no copies, so its \
        children aren't mirrored with it (give them their own mirror; weld:false keeps two cages and copies children). \
        Grow and shape a cage with meshBuild.cage operations (extrude, inset, insertLoop, bevel, crease, delete, bridge, \
        move/scale/rotate with falloff, relax, flatten) on selections and named pointGroups / faceGroups {name: [indices]}, \
        which the operations keep valid, instead of writing index lists. \
        Over \(MeshBuildPart.maxCageTriangles) triangles, levels drop with a warning. deform, looks, wear, mirror, repeat \
        and sculpt children work. A soft pebble: {"shape":"cage","from":{"shape":"sphere","segments":[2,2,2]},\
        "size":[0.4,0.25,0.3],"levels":2}. A rounded slab with a hard top rim: 8 cube points [[-.5,0,-.3],[.5,0,-.3],\
        [.5,0,.3],[-.5,0,.3],[-.5,.2,-.3],[.5,.2,-.3],[.5,.2,.3],[-.5,.2,.3]], faces [[0,1,2,3],[4,7,6,5],[0,4,5,1],\
        [1,5,6,2],[2,6,7,3],[3,7,4,0]], creases [[4,5],[5,6],[6,7],[7,4]].
        """

    /// The most triangles a cage part makes.
    public static let maxCageTriangles = 60_000
    /// Subdivision levels a cage takes.
    public static let cageLevelRange = 0...4
    public static let defaultCageLevels = 2

    /// The cage's subdivision level (clamped).
    public var cageLevels: Int { min(max(levels ?? Self.defaultCageLevels, Self.cageLevelRange.lowerBound), Self.cageLevelRange.upperBound) }

    /// Cheap checks of the cage keys (no mesh is built).
    var cageFieldWarnings: [String] {
        var warnings: [String] = []
        if shape != .cage {
            let set = [points != nil ? "points" : nil, faces != nil ? "faces" : nil, creases != nil ? "creases" : nil,
                       levels != nil ? "levels" : nil, cornerPoints != nil ? "cornerPoints" : nil, from != nil ? "from" : nil,
                       weld != nil ? "weld" : nil, pointGroups != nil ? "pointGroups" : nil,
                       faceGroups != nil ? "faceGroups" : nil].compactMap { $0 }
            if !set.isEmpty { warnings.append("\(set.joined(separator: ", ")) only matter for cage parts; this \(shape.rawValue) ignores it") }
            return warnings
        }
        if let levels, !Self.cageLevelRange.contains(levels) {
            warnings.append("levels must be 0...4; \(cageLevels) was used")
        }
        if weld != nil && mirror == nil { warnings.append("weld only matters with mirror; it is ignored") }
        warnings += cageGroupWarnings  // MeshBuildCageOps.swift
        return warnings
    }

    /// Whether the part is a cage that welds to its mirror image instead of copying it.
    public var weldsMirror: Bool { shape == .cage && mirror != nil && (weld ?? true) }

    // MARK: The cage

    /// The cage as the file describes it (points from `from` while `points` is unset), in meters
    /// with `size` applied, before welding. Nil when it has no points.
    public var fileCage: MeshBuildCage? {
        let s = Vec3(abs(size.x), abs(size.y), abs(size.z))
        if let points {
            return MeshBuildCage(points: points.map { $0 * s }, faces: faces ?? [], creases: creases ?? [], cornerPoints: cornerPoints ?? [])
        }
        let start = MeshBuildCage.start(from ?? MeshBuildCageStart())
        return MeshBuildCage(points: start.points.map { $0 * s }, faces: start.faces, creases: creases ?? [],
                             cornerPoints: cornerPoints ?? [])
    }

    /// The part with `from` written out as `points` and `faces` (meters, `size` reset to [1, 1, 1]);
    /// unchanged unless it is a cage without points.
    public func materializingCage() -> MeshBuildPart {
        guard shape == .cage, points == nil, let cage = fileCage else { return self }
        var part = self
        part.points = cage.points.map { MeshBuildCage.tidy($0) }
        part.faces = cage.faces
        part.from = nil
        part.size = Vec3(1, 1, 1)
        return part
    }

    /// The planes the cage is welded across, in its mesh space before `reflection`: (normal, offset)
    /// with dot(normal, p) + offset = 0 the parent's mirror plane.
    public var cageWeldPlanes: [(normal: Vec3, offset: Float)] {
        let turn = Quat(eulerDegrees: rotation).conjugate
        return cageWeldAxes.map { axis in
            var n = turn * axis.unit
            n *= reflection
            let l = length(n)
            return (l > 0 ? n / l : axis.unit, position[axis.index])
        }
    }

    /// The cage's smooth mesh with what a rigging pass needs, nil (with a warning) when there is
    /// nothing to build. Cached by its inputs.
    public func cageMesh(warnings: inout [String]) -> MeshBuildCageMesh? {
        guard shape == .cage else { return nil }
        let planes = cageWeldPlanes
        let key = "\(String(describing: points))|\(String(describing: faces))|\(String(describing: creases))|\(cageLevels)|"
            + "\(String(describing: cornerPoints))|\(String(describing: from))|\(size)|\(planes.map { "\($0.normal)\($0.offset)" })"
        if let cached = MeshBuildCageCache.shared.value(for: key) {
            warnings += cached.warnings
            return cached.mesh
        }
        var produced: [String] = []
        let mesh = buildCageMesh(planes: planes, warnings: &produced)
        MeshBuildCageCache.shared.store(key, (mesh, produced))
        warnings += produced
        return mesh
    }

    private func buildCageMesh(planes: [(normal: Vec3, offset: Float)], warnings: inout [String]) -> MeshBuildCageMesh? {
        guard var cage = fileCage else { return nil }
        guard cage.points.allSatisfy({ $0.x.isFinite && $0.y.isFinite && $0.z.isFinite }) else {
            warnings.append("cage points must be numbers; nothing was built")
            return nil
        }
        cage.validate(warnings: &warnings)
        guard !cage.faces.isEmpty else {
            warnings.append("a cage needs faces (lists of 3+ point indices); nothing was built")
            return nil
        }
        var sources = cage.points.indices.map { MeshBuildCagePointSource(point: $0, mirror: []) }
        for (k, plane) in planes.enumerated() {
            cage.weld(across: plane.normal, offset: plane.offset, axis: cageWeldAxes[k], sources: &sources, warnings: &warnings)
        }
        cage.orient(warnings: &warnings)
        var level = cageLevels
        while level > 0 && cage.triangleCount(levels: level) > Self.maxCageTriangles { level -= 1 }
        if level < cageLevels {
            warnings.append("levels \(cageLevels) would make \(cage.triangleCount(levels: cageLevels)) triangles, over the "
                            + "\(Self.maxCageTriangles) budget; built at levels \(level) (use fewer cage faces)")
        }
        return MeshBuildCageMesh(cage: cage, pointSources: sources, levels: level)
    }

    /// The cage's mesh in its own space (nil with a warning when it can't be built).
    func cageGeometry(warnings: inout [String]) -> MeshGeometry? {
        cageMesh(warnings: &warnings)?.geometry
    }
}

extension MeshBuild {
    /// Every cage's `from` written out as points and faces (see `MeshBuildPart.materializingCage()`),
    /// so tools and the editor can show and move them.
    public func materializingCages() -> MeshBuild {
        guard parts.contains(where: { $0.shape == .cage && $0.points == nil }) else { return self }
        var build = self
        build.parts = parts.map { $0.materializingCage() }
        return build
    }
}

// MARK: - Cage data

/// Where a welded cage point comes from: a file point and the mirror axes it was reflected across.
public struct MeshBuildCagePointSource: Equatable, Sendable {
    public var point: Int
    public var mirror: [MeshBuildAxis]
}

/// A cage: points (meters in the part's space), faces, creases and corner points.
public struct MeshBuildCage: Equatable, Sendable {
    public var points: [Vec3]
    public var faces: [[Int]]
    public var creases: [MeshBuildCrease]
    public var cornerPoints: [Int]

    public init(points: [Vec3], faces: [[Int]], creases: [MeshBuildCrease] = [], cornerPoints: [Int] = []) {
        self.points = points
        self.faces = faces
        self.creases = creases
        self.cornerPoints = cornerPoints
    }

    /// Its edges, each once, as point index pairs (lower first), in face order.
    public var edges: [(Int, Int)] {
        var seen = Set<Int>(), out: [(Int, Int)] = []
        for face in faces where face.count >= 2 {
            for k in face.indices {
                let a = face[k], b = face[(k + 1) % face.count]
                let lo = min(a, b), hi = max(a, b)
                if seen.insert(lo &* 1_000_003 &+ hi).inserted { out.append((lo, hi)) }
            }
        }
        return out
    }

    static func tidy(_ v: Vec3) -> Vec3 {
        func f(_ x: Float) -> Float {
            let r = (x * 1e5).rounded() / 1e5
            return r == 0 ? 0 : r
        }
        return Vec3(f(v.x), f(v.y), f(v.z))
    }

    /// Triangles after `levels` levels.
    func triangleCount(levels: Int) -> Int {
        if levels == 0 { return faces.reduce(0) { $0 + max($1.count - 2, 0) } }
        let quads = faces.reduce(0) { $0 + $1.count }
        return quads * (1 << (2 * (levels - 1))) * 2
    }

    /// Drops faces with bad indices, too few or repeated points, creases on edges that don't
    /// exist and corner points out of range, with a warning each.
    mutating func validate(warnings: inout [String]) {
        let n = points.count
        var dropped: [Int] = []
        var kept: [[Int]] = []
        for (i, face) in faces.enumerated() {
            if face.count < 3 || face.contains(where: { $0 < 0 || $0 >= n }) || Set(face).count != face.count {
                dropped.append(i)
            } else {
                kept.append(face)
            }
        }
        if !dropped.isEmpty {
            warnings.append("cage faces \(Self.list(dropped)) were left out: a face needs 3+ different point indices 0...\(n - 1)")
        }
        faces = kept
        let edgeSet = Set(edges.map { $0.0 &* 1_000_003 &+ $0.1 })
        var badCreases: [String] = []
        var goodCreases: [MeshBuildCrease] = []
        var clamped = false
        for c in creases {
            let lo = min(c.a, c.b), hi = max(c.a, c.b)
            guard edgeSet.contains(lo &* 1_000_003 &+ hi) else { badCreases.append("[\(c.a), \(c.b)]"); continue }
            var c = c
            if !c.sharpness.isFinite || c.sharpness < 0 || c.sharpness > MeshBuildCrease.infinite {
                clamped = true
                c.sharpness = c.sharpness.isFinite ? min(max(c.sharpness, 0), MeshBuildCrease.infinite) : MeshBuildCrease.infinite
            }
            goodCreases.append(c)
        }
        if !badCreases.isEmpty {
            warnings.append("creases \(badCreases.prefix(8).joined(separator: ", "))\(badCreases.count > 8 ? "…" : "") aren't edges "
                            + "of any face; they were ignored")
        }
        if clamped { warnings.append("crease sharpness must be 0...10; it was clamped") }
        creases = goodCreases
        let badCorners = cornerPoints.filter { $0 < 0 || $0 >= n }
        if !badCorners.isEmpty { warnings.append("cornerPoints \(Self.list(badCorners)) aren't points of the cage; they were ignored") }
        cornerPoints = cornerPoints.filter { $0 >= 0 && $0 < n }
    }

    static func list(_ values: [Int]) -> String {
        values.prefix(8).map(String.init).joined(separator: ", ") + (values.count > 8 ? "…" : "")
    }

    /// Joins the cage with its mirror image across the plane dot(normal, p) + offset = 0: points
    /// on it are shared (snapped onto it), faces lying in it are dropped, the copy's faces are
    /// reversed, creases and corners are copied.
    mutating func weld(across normal: Vec3, offset: Float, axis: MeshBuildAxis, sources: inout [MeshBuildCagePointSource],
                       warnings: inout [String]) {
        let b = Bounds(enclosing: points)
        let extent = max(b.halfExtent.x, b.halfExtent.y, b.halfExtent.z) * 2
        let tolerance = max(extent * 1e-4, 1e-5)
        let distance = points.map { dot(normal, $0) + offset }
        let onPlane = distance.map { abs($0) <= tolerance }
        let positive = distance.filter { $0 > tolerance }.count, negative = distance.filter { $0 < -tolerance }.count
        if positive > 0 && negative > 0 {
            warnings.append("the cage has points on both sides of its \(axis.rawValue) mirror plane (\(min(positive, negative)) on the "
                            + "smaller side), so the welded halves overlap: model one half, seam points on the plane")
        }
        for i in points.indices where onPlane[i] { points[i] -= normal * distance[i] }
        // Faces in the plane would be inside the welded surface.
        let inPlane = faces.indices.filter { faces[$0].allSatisfy { onPlane[$0] } }
        if !inPlane.isEmpty { faces = faces.indices.filter { !inPlane.contains($0) }.map { faces[$0] } }
        let n = points.count
        var mirrorOf = Array(0..<n)
        for i in 0..<n where !onPlane[i] {
            mirrorOf[i] = points.count
            points.append(points[i] - normal * (2 * (dot(normal, points[i]) + offset)))
            var source = sources[i]
            source.mirror = MeshBuildAxis.allCases.filter { source.mirror.contains($0) != ($0 == axis) }
            sources.append(source)
        }
        guard mirrorOf != Array(0..<n) else { return }  // all on the plane: nothing to mirror
        faces += faces.map { Array($0.reversed().map { mirrorOf[$0] }) }
        var seen = Set(creases.map { min($0.a, $0.b) &* 1_000_003 &+ max($0.a, $0.b) })
        for c in creases {
            let a = mirrorOf[c.a], b = mirrorOf[c.b]
            if seen.insert(min(a, b) &* 1_000_003 &+ max(a, b)).inserted { creases.append(MeshBuildCrease(a, b, c.sharpness)) }
        }
        cornerPoints += cornerPoints.map { mirrorOf[$0] }.filter { !cornerPoints.contains($0) }
    }

    /// Makes neighbouring faces wind the same way (flipping the later ones, with a warning) and
    /// turns closed pieces that face inward the right way out.
    mutating func orient(warnings: inout [String]) {
        let count = faces.count
        // Directed edge (a→b) → faces using it.
        var edgeFaces: [UInt64: [Int]] = [:]
        func key(_ a: Int, _ b: Int) -> UInt64 { UInt64(UInt32(min(a, b))) << 32 | UInt64(UInt32(max(a, b))) }
        for (f, face) in faces.enumerated() {
            for k in face.indices { edgeFaces[key(face[k], face[(k + 1) % face.count]), default: []].append(f) }
        }
        func direction(_ f: Int, _ a: Int, _ b: Int) -> Bool {
            let face = faces[f]
            for k in face.indices where face[k] == a && face[(k + 1) % face.count] == b { return true }
            return false
        }
        var visited = [Bool](repeating: false, count: count)
        var flipped: [Int] = []
        for seed in 0..<count where !visited[seed] {
            var component: [Int] = [seed]
            visited[seed] = true
            var queue = [seed], head = 0
            var closed = true
            while head < queue.count {
                let f = queue[head]
                head += 1
                let face = faces[f]
                for k in face.indices {
                    let a = face[k], b = face[(k + 1) % face.count]
                    let users = edgeFaces[key(a, b)] ?? []
                    if users.count < 2 { closed = false }
                    guard users.count == 2 else { continue }  // boundaries and non-manifold edges: no neighbour to agree with
                    let g = users[0] == f ? users[1] : users[0]
                    guard !visited[g] else { continue }
                    visited[g] = true
                    // A neighbour agrees when it runs the shared edge the other way (b→a).
                    if direction(g, a, b) {
                        faces[g].reverse()
                        flipped.append(g)
                    }
                    queue.append(g)
                    component.append(g)
                }
            }
            guard closed else { continue }
            // Signed volume: negative means the piece faces inward.
            var volume: Float = 0
            for f in component {
                let face = faces[f]
                for k in 1..<(face.count - 1) {
                    volume += dot(points[face[0]], cross(points[face[k]], points[face[k + 1]]))
                }
            }
            if volume < 0 {
                for f in component { faces[f].reverse() }  // written clockwise throughout: turned out silently
            }
        }
        if !flipped.isEmpty {
            warnings.append("cage faces \(Self.list(flipped.sorted())) were wound the other way from their neighbours and were flipped "
                            + "(list a face's points counter-clockwise seen from outside)")
        }
    }

    // MARK: Ready-made cages

    /// The ready-made cage `start` in the unit box [-0.5, 0.5]³ (a plane at y = 0).
    public static func start(_ start: MeshBuildCageStart) -> MeshBuildCage {
        func segs(_ i: Int, _ fallback: Int, _ range: ClosedRange<Int> = 1...16) -> Int {
            let s = start.segments ?? []
            let v = s.isEmpty ? fallback : i < s.count ? s[i] : s[s.count - 1]
            return min(max(v, range.lowerBound), range.upperBound)
        }
        switch start.shape {
        case .box, .sphere:
            var cage = box(segs(0, 2), segs(1, 2), segs(2, 2))
            if start.shape == .sphere {
                // Push the grid onto the sphere (even spacing in angle per face, then normalized).
                cage.points = cage.points.map { p in
                    let q = Vec3(tanf(p.x * .pi / 2), tanf(p.y * .pi / 2), tanf(p.z * .pi / 2))
                    let l = length(q)
                    return l > 0 ? q / l * 0.5 : p
                }
            }
            return cage
        case .cylinder:
            let around = segs(0, 8, 3...64), along = segs(1, 1, 1...32)
            var points: [Vec3] = [], faces: [[Int]] = []
            for j in 0...along {
                let y = Float(j) / Float(along) - 0.5
                for i in 0..<around {
                    let a = Float(i) / Float(around) * 2 * .pi
                    points.append(Vec3(sinf(a) * 0.5, y, cosf(a) * 0.5))
                }
            }
            for j in 0..<along {
                for i in 0..<around {
                    let a = j * around + i, b = j * around + (i + 1) % around
                    faces.append([a, b, b + around, a + around])
                }
            }
            faces.append((0..<around).reversed().map { $0 })  // bottom, facing down
            faces.append((0..<around).map { along * around + $0 })  // top, facing up
            return MeshBuildCage(points: points, faces: faces)
        case .plane:
            let nx = segs(0, 2), nz = segs(1, 2)
            var points: [Vec3] = [], faces: [[Int]] = []
            for k in 0...nz {
                for i in 0...nx { points.append(Vec3(Float(i) / Float(nx) - 0.5, 0, Float(k) / Float(nz) - 0.5)) }
            }
            for k in 0..<nz {
                for i in 0..<nx {
                    let a = k * (nx + 1) + i
                    faces.append([a, a + nx + 1, a + nx + 2, a + 1])  // counter-clockwise seen from above
                }
            }
            return MeshBuildCage(points: points, faces: faces)
        }
    }

    /// A box grid on the unit cube's surface, nx × ny × nz segments, faces outward.
    static func box(_ nx: Int, _ ny: Int, _ nz: Int) -> MeshBuildCage {
        var index: [Int: Int] = [:]
        var points: [Vec3] = []
        func point(_ i: Int, _ j: Int, _ k: Int) -> Int {
            let key = (i * 1024 + j) * 1024 + k
            if let existing = index[key] { return existing }
            index[key] = points.count
            points.append(Vec3(Float(i) / Float(nx) - 0.5, Float(j) / Float(ny) - 0.5, Float(k) / Float(nz) - 0.5))
            return points.count - 1
        }
        var faces: [[Int]] = []
        // Each side: a grid over two axes at the low or high end of the third, wound outward.
        for axis in 0..<3 {
            let (u, v) = axis == 0 ? (1, 2) : axis == 1 ? (2, 0) : (0, 1)  // u × v = +axis
            let counts = [nx, ny, nz]
            for high in [false, true] {
                for a in 0..<counts[u] {
                    for b in 0..<counts[v] {
                        func corner(_ du: Int, _ dv: Int) -> Int {
                            var c = [0, 0, 0]
                            c[axis] = high ? counts[axis] : 0
                            c[u] = a + du
                            c[v] = b + dv
                            return point(c[0], c[1], c[2])
                        }
                        let quad = [corner(0, 0), corner(1, 0), corner(1, 1), corner(0, 1)]
                        faces.append(high ? quad : quad.reversed())
                    }
                }
            }
        }
        return MeshBuildCage(points: points, faces: faces)
    }
}

// MARK: - The smooth mesh

/// A cage smoothed: the triangle mesh and what a rigging pass needs to carry cage weights to it.
public struct MeshBuildCageMesh: Sendable {
    /// The cage that was smoothed (welded with its mirror image, faces oriented), meters in the part's space.
    public var cage: MeshBuildCage
    /// For each point of `cage`, the file point it comes from and its mirror.
    public var pointSources: [MeshBuildCagePointSource]
    /// The levels it was built at (the budget can lower them).
    public var levels: Int
    /// Rows making each level's points from the one before (`levels` of them), then the limit rows.
    public var stencils: [MeshBuildCageStencil]
    /// The mesh: smooth normals from the limit surface, hard across sharp edges, box UVs in meters.
    public var geometry: MeshGeometry
    /// For each vertex of `geometry`, the final-level point it shows.
    public var vertexPoints: [Int32]

    init(cage: MeshBuildCage, pointSources: [MeshBuildCagePointSource], levels: Int) {
        self.cage = cage
        self.pointSources = pointSources
        self.levels = levels
        let cornerSet = Set(cage.cornerPoints)
        var sharpness: [UInt64: Float] = [:]
        for c in cage.creases {
            let key = MeshBuildCageLevel.key(Int32(c.a), Int32(c.b))
            sharpness[key] = max(c.sharpness, sharpness[key] ?? 0)
        }
        var faceStart: [Int32] = [0], faceVerts: [Int32] = []
        for face in cage.faces {
            faceVerts += face.map { Int32($0) }
            faceStart.append(Int32(faceVerts.count))
        }
        var level = MeshBuildCageLevel(vertexCount: cage.points.count, faceStart: faceStart, faceVerts: faceVerts,
                                       vertexSharpness: cage.points.indices.map { cornerSet.contains($0) ? MeshBuildCrease.infinite : 0 }) {
            sharpness[$0] ?? 0
        }
        var points = cage.points
        var stencils: [MeshBuildCageStencil] = []
        for _ in 0..<levels {
            let (next, stencil) = level.refined()
            points = stencil.apply(points)
            stencils.append(stencil)
            level = next
        }
        var limit = points
        if levels > 0 {
            let stencil = level.limitStencil()
            limit = stencil.apply(points)
            stencils.append(stencil)
        }
        self.stencils = stencils
        (geometry, vertexPoints) = Self.mesh(level: level, controlPoints: points, limit: limit, smoothLimit: levels > 0)
    }

    /// The weights of the cage's points (indices into `cage.points`) that make vertex `v` of `geometry`.
    public func weights(ofVertex v: Int) -> [(point: Int, weight: Float)] {
        var row: [Int: Float] = [Int(vertexPoints[v]): 1]
        for stencil in stencils.reversed() {
            var next: [Int: Float] = [:]
            for (i, w) in row {
                for (j, u) in stencil.row(i) { next[j, default: 0] += w * u }
            }
            row = next
        }
        return row.filter { abs($0.value) > 1e-7 }.sorted { $0.key < $1.key }.map { ($0.key, $0.value) }
    }

    /// Triangles with a vertex per (point, smooth sector, box projection side).
    private static func mesh(level: MeshBuildCageLevel, controlPoints: [Vec3], limit: [Vec3], smoothLimit: Bool)
        -> (MeshGeometry, [Int32]) {
        let F = level.faceCount
        // Face normals (Newell; |n| = twice the area) on the limit points.
        var faceNormal = [Vec3](repeating: .zero, count: F)
        for f in 0..<F {
            let verts = level.face(f)
            var n = Vec3.zero
            let s = verts.startIndex
            for k in 0..<verts.count {
                let a = limit[Int(verts[s + k])], b = limit[Int(verts[s + (k + 1) % verts.count])]
                n += Vec3((a.y - b.y) * (a.z + b.z), (a.z - b.z) * (a.x + b.x), (a.x - b.x) * (a.y + b.y))
            }
            faceNormal[f] = n
        }
        // Sectors: faces around a point joined across its smooth edges (union-find per point).
        var sectorOf: [UInt64: Int32] = [:]  // (point, face) → sector root face
        var normals: [UInt64: Vec3] = [:]  // (point, root) → normal
        func key(_ v: Int, _ f: Int32) -> UInt64 { UInt64(v) << 32 | UInt64(UInt32(bitPattern: f)) }
        for v in 0..<level.vertexCount {
            let faces = level.vertexFaces[v]
            guard !faces.isEmpty else { continue }
            var parent = [Int32: Int32]()
            for f in faces { parent[f] = f }
            func find(_ f: Int32) -> Int32 {
                var r = f
                while let p = parent[r], p != r { r = p }
                return r
            }
            var sharpCount = 0
            for e in level.vertexEdges[v] {
                if level.effectiveSharpness(Int(e)) > 0 { sharpCount += 1; continue }
                let users = level.edgeFaces[Int(e)]
                guard users.count == 2 else { continue }
                let a = find(users[0]), b = find(users[1])
                if a != b { parent[max(a, b)] = min(a, b) }
            }
            var sums: [Int32: Vec3] = [:]
            for f in faces {
                let r = find(f)
                sectorOf[key(v, f)] = r
                sums[r, default: .zero] += faceNormal[Int(f)]
            }
            let isSmooth = sharpCount <= 1 && level.vertexSharpness[v] <= 0 && sums.count == 1
            for (r, sum) in sums {
                var n = sum
                if smoothLimit, isSmooth, let limitNormal = level.limitNormal(v, points: controlPoints) {
                    n = dot(limitNormal, sum) < 0 ? -limitNormal : limitNormal
                }
                let l = length(n)
                normals[key(v, r)] = l > 1e-20 ? n / l : Vec3(0, 1, 0)
            }
        }
        // Vertices per (point, sector, projection side); box UVs in meters like the look mapping's.
        var vertexOf: [UInt64: UInt32] = [:]
        var vertices: [MeshVertex] = [], sources: [Int32] = [], indices: [UInt32] = []
        vertices.reserveCapacity(level.vertexCount + level.vertexCount / 4)
        func uv(_ p: Vec3, side: Int) -> Vec2 {
            switch side {
            case 0: Vec2(p.z, -p.y)
            case 1: Vec2(p.x, p.z)
            default: Vec2(p.x, -p.y)
            }
        }
        for f in 0..<F {
            let verts = Array(level.face(f))
            let fn = faceNormal[f]
            let a = Vec3(abs(fn.x), abs(fn.y), abs(fn.z))
            let side = a.x >= a.y && a.x >= a.z ? 0 : a.y >= a.z ? 1 : 2
            let ids: [UInt32] = verts.map { v in
                let sector = sectorOf[key(Int(v), Int32(f))] ?? Int32(f)
                let k = (UInt64(UInt32(v)) << 34) | (UInt64(UInt32(bitPattern: sector)) << 2) | UInt64(side)
                if let existing = vertexOf[k] { return existing }
                let id = UInt32(vertices.count)
                vertexOf[k] = id
                let p = limit[Int(v)]
                vertices.append(MeshVertex(position: p, normal: normals[key(Int(v), sector)] ?? Vec3(0, 1, 0), uv: uv(p, side: side)))
                sources.append(v)
                return id
            }
            if ids.count == 4 {
                // Split along the shorter diagonal.
                let d02 = length(limit[Int(verts[0])] - limit[Int(verts[2])]), d13 = length(limit[Int(verts[1])] - limit[Int(verts[3])])
                indices += d02 <= d13 ? [ids[0], ids[1], ids[2], ids[0], ids[2], ids[3]] : [ids[0], ids[1], ids[3], ids[1], ids[2], ids[3]]
            } else {
                for k in 1..<(ids.count - 1) { indices += [ids[0], ids[k], ids[k + 1]] }
            }
        }
        return (MeshGeometry(vertices: vertices, indices: indices), sources)
    }
}

/// Recently built cage meshes by their inputs (checks, bounds and the importer ask for the same
/// part's mesh several times).
final class MeshBuildCageCache: @unchecked Sendable {
    static let shared = MeshBuildCageCache()
    static let capacity = 32

    private let lock = NSLock()
    private var entries: [String: (mesh: MeshBuildCageMesh?, warnings: [String])] = [:]
    private var order: [String] = []

    func value(for key: String) -> (mesh: MeshBuildCageMesh?, warnings: [String])? {
        lock.lock()
        defer { lock.unlock() }
        guard let value = entries[key] else { return nil }
        order.removeAll { $0 == key }
        order.append(key)
        return value
    }

    func store(_ key: String, _ value: (mesh: MeshBuildCageMesh?, warnings: [String])) {
        lock.lock()
        defer { lock.unlock() }
        if entries[key] == nil { order.append(key) }
        entries[key] = value
        while order.count > Self.capacity { entries[order.removeFirst()] = nil }
    }
}
