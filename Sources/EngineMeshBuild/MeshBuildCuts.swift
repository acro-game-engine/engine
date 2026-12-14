#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Exact cuts outside sculpts: a mesh part's children with `blend: "subtract"` or `"intersect"`
// are cut out of it (or kept only where they overlap it) with exact mesh booleans
// (MeshBuildCSG.swift), instead of being drawn. Panel lines, recesses, vents, bolt holes, a
// window in a bevelled wall, a groove round a box.
//
// ```json
// {"name": "Wall", "shape": "box", "size": [2, 2.4, 0.2], "position": [0, 1.2, 0], "bevel": 0.02},
// {"name": "Window", "shape": "box", "parent": "Wall", "size": [0.8, 1, 0.4], "blend": "subtract"},
// {"name": "Vent", "shape": "box", "parent": "Wall", "size": [0.3, 0.03, 0.06], "position": [0, -0.8, -0.1],
//  "blend": "subtract", "repeat": {"count": 4, "offset": [0, 0.06, 0]}, "color": [0.1, 0.1, 0.1]}
// ```
//
// Why children with `blend` rather than a list of part names: it is the sculpt's vocabulary
// (blend add / subtract / intersect), the cutter is placed in the part's own space so it moves,
// mirrors and repeats with it, `mirror` / `repeat` on a cutter make rows of vents with no names to
// keep in step, and nothing has to be drawn and hidden again. The difference from a sculpt is
// the result: a sculpt melts its children on a grid (smooth, organic, approximate); a cut keeps
// the part's own mesh, shading, UVs and look and only adds crisp new faces where the cutters go.
//
// - Which children cut: a child of a part with a mesh (not a group, sculpt, foliage or decal,
//   and not itself inside a sculpt) whose `blend` is subtract or intersect. Cuts apply in file
//   order (mirror / repeat copies right after their source); runs of subtracting cutters are
//   joined first (the ones whose boxes overlap with a union, the others as they are), so a row of
//   vents is one cut. A cutter's own cutting children cut it first. A cutter is drawn as nothing;
//   its other children hang from it as usual.
// - Cutters must be closed solids (planes, ribbons, flat text and foliage are left out with a
//   warning). A part whose mesh isn't closed (a plane) is only trimmed: the cutter's inside is
//   removed, and no walls are added.
// - Looks: the walls a cutter makes take the cutter's look when it sets any look field (as a
//   sculpt's subtracted child paints its hole), else the part's. A part with several looks is
//   drawn as one node per look ("<part>/<cutter>" under the part), as sculpts are
//   (`MeshBuildSculptPieces`); edge wear finds its edges on the whole cut mesh, so the rims of
//   cuts wear like any other convex edge.
// - Normals and UVs: the part's faces keep theirs (split faces interpolate them); walls get the
//   cutter's, facing into the hole. With `worldUV` every face is projected again.
// - Budget: a part and its cutters together may have `cutTriangleBudget` triangles; past it the
//   cuts are left out with a warning. Results are cached by their inputs.

/// A cut part's mesh with each triangle's look group (0: the part's own look).
struct MeshBuildCutMesh: Sendable {
    var geometry: MeshGeometry
    var tags: [Int32]
    /// Per look group: the cutter (index into `cutChildren`) whose look it is; nil for the part's.
    var lookSources: [Int?]

    var presentGroups: [Int] {
        var seen = [Bool](repeating: false, count: lookSources.count)
        for t in tags where Int(t) < seen.count { seen[Int(t)] = true }
        return seen.indices.filter { seen[$0] }
    }

    /// The triangles of `group` with their own vertices.
    func submesh(_ group: Int) -> MeshGeometry {
        var result = MeshGeometry(vertices: [], indices: [])
        var remap = [Int32](repeating: -1, count: geometry.vertices.count)
        for t in tags.indices where Int(tags[t]) == group {
            for k in 0..<3 {
                let v = Int(geometry.indices[t * 3 + k])
                if remap[v] < 0 {
                    remap[v] = Int32(result.vertices.count)
                    result.append(vertex: geometry.vertices[v], from: geometry, v)
                }
                result.indices.append(UInt32(remap[v]))
            }
        }
        return result
    }
}

extension MeshBuildPart {
    /// Triangles a part and its cutters may have together before the cuts are left out.
    public static let cutTriangleBudget = 24_000

    /// Whether a part can be cut (it has a mesh of its own that isn't leaves or a decal).
    var isCuttable: Bool { ![.group, .sculpt, .foliage, .decal].contains(shape) }

    /// The part's mesh with its `cutChildren` cut out (see the notes at the top of this file),
    /// with each triangle's look group. Cached by its inputs.
    func cutMesh(warnings: inout [String]) -> MeshBuildCutMesh? {
        let key = "cut|\(self)"
        if let cached = MeshBuildCutCache.shared.value(for: key) {
            warnings += cached.warnings
            return cached.mesh
        }
        var produced: [String] = []
        let mesh = makeCutMesh(warnings: &produced)
        MeshBuildCutCache.shared.store(key, (mesh, produced))
        warnings += produced
        return mesh
    }

    private func makeCutMesh(warnings: inout [String]) -> MeshBuildCutMesh? {
        var base = self
        base.cutChildren = []
        guard let g = base.geometry(warnings: &warnings), !g.indices.isEmpty else { return nil }
        // Look groups: the part's own, then one per distinct look of the cutters that set one.
        var lookSources: [Int?] = [nil]
        var groupOf: [String: Int32] = [lookFieldsKey: 0]
        var cutterGroups: [Int32] = []
        for (k, child) in cutChildren.enumerated() {
            guard child.part.setsLookFields else {
                cutterGroups.append(0)
                continue
            }
            let lookKey = child.part.lookFieldsKey
            if let g = groupOf[lookKey] {
                cutterGroups.append(g)
            } else {
                let g = Int32(lookSources.count)
                groupOf[lookKey] = g
                lookSources.append(k)
                cutterGroups.append(g)
            }
        }
        let plain = MeshBuildCutMesh(geometry: g, tags: [Int32](repeating: 0, count: g.indices.count / 3), lookSources: lookSources)
        // The cutters' meshes in this part's space.
        var cutters: [(solid: MeshCSGSolid, blend: MeshBuildBlend, name: String)] = []
        var triangles = g.indices.count / 3
        for (k, child) in cutChildren.enumerated() {
            let cutter = child.part
            let name = cutter.name
            if let smooth = cutter.smooth, smooth != 0 {
                warnings.append("cutter '\(name)': smooth only melts sculpt children; an exact cut is always sharp (bevel the cutter to round it)")
            }
            switch cutter.shape {
            case .group, .sculpt:
                continue
            case .plane, .foliage, .decal:
                warnings.append("cutter '\(name)' is a \(cutter.shape.rawValue), which has no inside, so it can't cut; it is left out (use a thin box)")
                continue
            default:
                break
            }
            var cutterWarnings: [String] = []
            guard let cg = cutter.geometry(warnings: &cutterWarnings), !cg.indices.isEmpty else {
                warnings.append("cutter '\(name)' has no mesh, so it cuts nothing")
                continue
            }
            warnings += cutterWarnings.filter { !cutter.fieldWarnings.contains($0) }.map { "cutter '\(name)': \($0)" }
            let solid = MeshCSGSolid(cg, rotation: child.rotation, translation: child.position, tag: cutterGroups[k])
            guard MeshCSGSolid(cg).mesh().openEdges == 0 else {
                warnings.append("cutter '\(name)' isn't a closed solid (\(cutter.shape == .text ? "flat text" : "its surface has holes")), "
                                + "so it can't cut; it is left out")
                continue
            }
            triangles += cg.indices.count / 3
            cutters.append((solid, cutter.blend ?? .subtract, name))
        }
        guard !cutters.isEmpty else { return plain }
        guard triangles <= Self.cutTriangleBudget else {
            warnings.append("the part and its cutters have \(triangles) triangles, more than the \(Self.cutTriangleBudget) exact cuts allow; "
                            + "the cuts are left out (lower segments or bevels, or make it a sculpt with subtracted children)")
            return plain
        }
        let target = MeshCSGSolid(g)
        // A part without an inside (a plane, an open sweep) is only trimmed: no walls.
        let closed = target.mesh().openEdges == 0
        var solid = target
        var pending: MeshCSGSolid?
        func flush() {
            guard let cut = pending else { return }
            solid = MeshCSG.subtract(solid, cut, walls: closed)
            pending = nil
        }
        for cutter in cutters {
            switch cutter.blend {
            case .subtract, .add:
                guard let joined = pending else {
                    pending = cutter.solid
                    continue
                }
                // Cutters whose boxes overlap are joined exactly; apart, their faces are simply put together.
                let lo = cutter.solid.lo, hi = cutter.solid.hi, plo = joined.lo, phi = joined.hi
                let overlaps = lo.x <= phi.x && lo.y <= phi.y && lo.z <= phi.z && plo.x <= hi.x && plo.y <= hi.y && plo.z <= hi.z
                pending = overlaps ? MeshCSG.union(joined, cutter.solid)
                    : MeshCSGSolid(polygons: joined.polygons + cutter.solid.polygons, painted: joined.painted)
            case .intersect:
                flush()
                solid = closed ? MeshCSG.intersect(solid, cutter.solid) : MeshCSG.trim(solid, keepingInside: cutter.solid)
            }
        }
        flush()
        var (geometry, tags, open) = solid.mesh()
        guard !geometry.indices.isEmpty else {
            warnings.append("the cuts remove the whole part; nothing is left to draw")
            return MeshBuildCutMesh(geometry: geometry, tags: [], lookSources: lookSources)
        }
        if closed && open > 0 {
            warnings.append("the cuts left \(open) open edges in the surface; move cutters whose faces almost touch the part's faces "
                            + "so they clearly overlap or clearly miss")
        }
        if worldUV { geometry = Self.worldProjectedUVs(geometry) }
        if g.paint != nil, geometry.paint == nil { geometry.paint = [VertexPaint](repeating: .none, count: geometry.vertices.count) }
        return MeshBuildCutMesh(geometry: geometry, tags: tags, lookSources: lookSources)
    }

    /// UVs projected along each vertex's main normal axis in meters (as `worldUV` does).
    static func worldProjectedUVs(_ geometry: MeshGeometry) -> MeshGeometry {
        var g = geometry
        for i in g.vertices.indices {
            let p = g.vertices[i].position, n = g.vertices[i].normal
            let a = Vec3(abs(n.x), abs(n.y), abs(n.z))
            if a.x >= a.y && a.x >= a.z {
                g.vertices[i].uv = Vec2(n.x > 0 ? -p.z : p.z, -p.y)
            } else if a.y >= a.z {
                g.vertices[i].uv = Vec2(p.x, n.y > 0 ? p.z : -p.z)
            } else {
                g.vertices[i].uv = Vec2(n.z > 0 ? p.x : -p.x, -p.y)
            }
        }
        return g
    }
}

extension MeshCSG {
    /// `a` without what is inside `b`; with `walls` false, no faces are added (trimming an open surface).
    static func subtract(_ a: MeshCSGSolid, _ b: MeshCSGSolid, walls: Bool) -> MeshCSGSolid {
        if walls { return subtract(a, b) }
        guard !a.polygons.isEmpty, !b.polygons.isEmpty else { return a }
        let eps = epsilon(pointwiseMin(a.lo, b.lo), pointwiseMax(a.hi, b.hi))
        return MeshCSGSolid(polygons: Tree(b.polygons, epsilon: eps).clip(a.polygons), painted: a.painted)
    }

    /// The parts of `a`'s faces inside `b` (trimming an open surface to a closed one).
    static func trim(_ a: MeshCSGSolid, keepingInside b: MeshCSGSolid) -> MeshCSGSolid {
        guard !a.polygons.isEmpty, !b.polygons.isEmpty else { return MeshCSGSolid(polygons: [], painted: a.painted) }
        let eps = epsilon(pointwiseMin(a.lo, b.lo), pointwiseMax(a.hi, b.hi))
        return MeshCSGSolid(polygons: Tree(b.polygons, epsilon: eps).inverted.clip(a.polygons), painted: a.painted)
    }
}

// MARK: - Gathering

extension MeshBuildSculpting {
    /// The steps after gathering sculpts: cuts (`gatheringCuts`), then foliage and decal targets,
    /// which see the cut meshes.
    func finishingGather(sources: [String]?) -> MeshBuildSculpting {
        var out = gatheringCuts(sources: sources)
        out.build = out.build.attachingFoliageTargets(sources: sources).attachingDecalTargets(sources: sources)
        return out
    }

    /// Gives each cuttable part its cutting children (`cutChildren`) and marks those children as
    /// drawing nothing (in `sculpted`, with `sculptOf` and `cutOf` naming the part they cut).
    func gatheringCuts(sources: [String]?) -> MeshBuildSculpting {
        let parts = build.parts
        guard parts.contains(where: { $0.blend == .subtract || $0.blend == .intersect }) else { return self }
        var firstIndex: [String: Int] = [:]
        for (i, part) in parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
        func parent(of i: Int) -> Int? {
            guard !parts[i].parent.isEmpty, let p = firstIndex[parts[i].parent], p != i else { return nil }
            var seen: Set<Int> = [i], up: Int? = p
            while let u = up {
                if !seen.insert(u).inserted { return nil }
                let name = parts[u].parent
                up = name.isEmpty ? nil : firstIndex[name]
            }
            return p
        }
        let parents = parts.indices.map(parent(of:))
        func depth(_ i: Int) -> Int {
            var d = 0, up = parents[i]
            while let u = up, d <= parts.count {
                d += 1
                up = parents[u]
            }
            return d
        }
        // Copies come after the file's parts: order them right after their source, as sculpts do.
        var order: [Int] = Array(parts.indices)
        if let sources, sources.count == parts.count {
            let fileIndex = Dictionary(parts.enumerated().map { ($0.element.name, $0.offset) }, uniquingKeysWith: { a, _ in a })
            order.sort { a, b in
                let sa = fileIndex[sources[a]] ?? a, sb = fileIndex[sources[b]] ?? b
                return sa != sb ? sa < sb : a < b
            }
        }
        var cuttersOf: [Int: [Int]] = [:]
        for i in order where !sculpted.contains(i) {
            guard let blend = parts[i].blend, blend != .add, let p = parents[i], !sculpted.contains(p), parts[p].isCuttable else { continue }
            cuttersOf[p, default: []].append(i)
        }
        guard !cuttersOf.isEmpty else { return self }
        var out = self
        // Deepest targets first, so a cutter that is cut itself is finished before it cuts.
        let targets = cuttersOf.keys.sorted { a, b in
            let da = depth(a), db = depth(b)
            return da != db ? da > db : a < b
        }
        for p in targets {
            let cutters = cuttersOf[p]!
            out.build.parts[p].cutChildren = cutters.map { c in
                MeshBuildSculptChild(part: out.build.parts[c], position: parts[c].position, rotation: Quat(eulerDegrees: parts[c].rotation))
            }
            for c in cutters {
                out.sculpted.insert(c)
                out.sculptOf[parts[c].name] = parts[p].name
                out.cutOf[parts[c].name] = parts[p].name
            }
        }
        return out
    }
}

// MARK: - Look pieces

extension MeshBuildSculptPieces {
    /// Cut parts whose cutters paint the walls in looks of their own: the part keeps its own
    /// look's triangles and each other look becomes a node "<part>/<cutter>" under it (see the
    /// notes at the top of this file). Both find edge wear on the whole cut mesh.
    mutating func splittingCutLooks() {
        var names = Set(build.parts.map(\.name))
        for i in build.parts.indices where !sculpted.contains(i) && pieceOf[i] == nil && sculptWarnings[i] == nil {
            let part = build.parts[i]
            guard !part.cutChildren.isEmpty, part.shape != .sculpt else { continue }
            var warnings = part.fieldWarnings
            guard let mesh = part.cutMesh(warnings: &warnings) else { continue }
            let present = mesh.presentGroups
            guard present.count > 1 || present.first.map({ $0 != 0 }) == true else { continue }
            sculptWarnings[i] = warnings
            meshes[i] = mesh.submesh(0)
            fullMeshes[i] = mesh.geometry
            for g in present where g != 0 {
                guard let k = mesh.lookSources[g] else { continue }
                let cutter = part.cutChildren[k].part
                var name = "\(part.name)/\(cutter.name)", n = 2
                while names.contains(name) {
                    name = "\(part.name)/\(cutter.name) \(n)"
                    n += 1
                }
                names.insert(name)
                var piece = part.withLookFields(of: cutter)
                piece.name = name
                piece.shape = .group
                piece.parent = part.name
                (piece.position, piece.rotation, piece.size, piece.mirror, piece.repetition) = (.zero, .zero, Vec3(1, 1, 1), nil, nil)
                (piece.deform, piece.subdivide, piece.cutChildren, piece.reflection) = (nil, nil, [], Vec3(1, 1, 1))
                let index = build.parts.count
                build.parts.append(piece)
                meshes[index] = mesh.submesh(g)
                fullMeshes[index] = mesh.geometry
                pieceOf[index] = i
                owners[name] = part.cutChildren.map(\.part).filter { $0.setsLookFields && $0.lookFieldsKey == cutter.lookFieldsKey }.map(\.name)
            }
        }
    }
}

// MARK: - Cache

/// Recent cut meshes by their inputs (the importer, checks, decals and the editor ask for the same ones often).
final class MeshBuildCutCache: @unchecked Sendable {
    static let shared = MeshBuildCutCache()
    static let capacity = 48

    private let lock = NSLock()
    private var entries: [String: (mesh: MeshBuildCutMesh?, warnings: [String])] = [:]
    private var order: [String] = []

    func value(for key: String) -> (mesh: MeshBuildCutMesh?, warnings: [String])? {
        lock.lock()
        defer { lock.unlock() }
        guard let value = entries[key] else { return nil }
        order.removeAll { $0 == key }
        order.append(key)
        return value
    }

    func store(_ key: String, _ value: (mesh: MeshBuildCutMesh?, warnings: [String])) {
        lock.lock()
        defer { lock.unlock() }
        if entries[key] == nil { order.append(key) }
        entries[key] = value
        while order.count > Self.capacity { entries[order.removeFirst()] = nil }
    }
}
