#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Relative placement: parts placed by their relation to other parts instead of by absolute
// numbers, worked out on the other parts' built meshes each time the model is built, so they
// follow edits to what they sit on.
//
// ```json
// {"name": "Handle", "shape": "sweep", "parent": "Mug", "path": [[0,0.035,0],[0.035,0,0],[0,-0.035,0]], "radius": 0.007,
//  "attach": {"to": "Mug", "from": "right", "at": [0.5, 0.55], "offset": -0.004}},
// {"name": "Bolt", "shape": "cylinder", "size": [0.02, 0.01, 0.02],
//  "attach": {"to": "Plate", "from": "front", "at": [0.1, 0.9], "align": "normal", "flush": true}},
// {"name": "Lid", "shape": "lathe", "anchors": {"Knob": [0, 0.04, 0]}, ...},
// {"name": "Knob", "shape": "sphere", "attach": "Lid.Knob"},
// {"name": "Rivet", "shape": "sphere", "size": [0.01, 0.01, 0.01], "repeat": {"along": {"part": "Seam", "spacing": 0.05}}},
// {"name": "Stone", "shape": "sphere", "repeat": {"on": {"part": "Wall", "count": 30, "seed": 2, "facing": "front"}}}
// ```
//
// - `attach` {to, from, at | near, align, axis, offset, flush}: the part's center goes on the
//   surface of `to` (default: its parent). `from` is the side it comes from (a side name or a
//   direction [x, y, z] in the model's space, default "top"): the first point of the target seen
//   from there, along a line through `at` (fractions [u, v] 0–1 across the target's box on the
//   two world axes across the view as seen: [x, y] from the front or back, [z, y] from a side,
//   [x, z] from above or below; default the middle) or through `near` (a point in the
//   model's space). `near` without `from` takes the closest surface point. Other parts don't block
//   the line. `offset` moves the part out along the surface normal (negative sinks it in);
//   `flush: true` moves it out until its own nearest point (along the normal) touches the
//   surface, so a bolt sits on a plate instead of halfway in it.
// - Rotation: by default the part keeps its `rotation`. `align: "normal"` turns the part so its
//   `axis` ("y" by default; "x", "z", "-y"…) points along the surface normal (the shortest turn
//   from the model's axes), then applies `rotation` in that turned frame, about the part's own
//   axes: [0, 45, 0] spins a normal-aligned bolt about the normal, [20, 0, 0] tilts it 20° off.
// - The written `position` is replaced (keep it near the result so the file reads well).
// - Anchors: `anchors` {name: [x, y, z] or {position, normal}} names points in a part's own
//   space. `attach: "Lid.Knob"` (or {to: "Lid.Knob"}, or {to: "Lid", at: "Knob"}, or {at: "Knob"}
//   for the parent's anchor) puts the part's center on the anchor; with `align` it turns to the
//   anchor's `normal` (default: the target's surface normal nearest the anchor, else its +Y).
//   Mirror and repeat copies carry their anchors (reflected or turned with them), so
//   "Leg Right.Foot" works.
// - Attachments are worked out before mirror and repeat, on the file's parts in order of what
//   they depend on (an attached target first; a loop warns). A copy of an attached part is a
//   copy of the attached result: a mirrored part attaches mirrored, a repeated one moves with
//   its repeat. A target may be a copy ("Leg 2").
// - `repeat.along` {part | path, count | spacing, from, to, align, up, straight, closed}: copies
//   (the original first) spaced evenly along a sweep's path (`part`; its `size` and placement
//   applied) or along `path` (points in the part's parent space; a smooth curve through them
//   unless `straight`). `from`/`to` are fractions of the length (default 0 and 1); a closed path
//   spreads them all round. `spacing` (meters) instead of `count` fits as many as the length
//   holds. `align: true` turns each copy so its +X runs along the path and its +Y toward `up`
//   (default +Y), then applies `rotation`. The written position is replaced.
// - `repeat.on` {part, count | spacing, seed, align, axis, offset, flush, region, facing}:
//   copies spread evenly over a part's surface (dart throwing on area-weighted samples: no two
//   closer than `spacing`, or for `count`, about as far apart as the area allows), the same
//   spots for the same `seed`. `region` {min, max} (the model's space) and `facing` (a side or
//   direction: within 60° of it) limit where. `align` is "normal" by default here; `offset` and
//   `flush` as for attach.
// - Copies made by along and on are named and behave like other repeat copies ("Rivet 2"…), and
//   they work inside sculpts.
// - The tools' results report the worked-out places (`attached`, `patterns`).

/// Where an attached part went (the tools report these).
public struct MeshBuildAttachment: Codable, Equatable, Sendable {
    public var part: String
    /// The target part (with ".Anchor" for an anchor).
    public var to: String
    /// The part's worked-out position, in its parent's space.
    public var position: Vec3
    /// Its rotation when aligned.
    public var rotation: Vec3?
    /// The surface (or anchor) point, in the model's space.
    public var point: Vec3
    /// The surface normal there, in the model's space.
    public var normal: Vec3
}

/// What a `repeat.along` / `repeat.on` made.
public struct MeshBuildPatternReport: Codable, Equatable, Sendable {
    public var part: String
    /// "along" or "on".
    public var kind: String
    /// Copies in all, the original included.
    public var count: Int
    /// The distance between neighbours, meters (along: along the path; on: the least distance used).
    public var spacing: Float
}

/// A build with its relations worked out (`MeshBuild.resolvingRelations`).
public struct MeshBuildResolved: Sendable {
    /// Attached parts have their position (and rotation) set and no `attach`; parts repeated
    /// along or on have their repeat's `placements` and `count` set.
    public var build: MeshBuild
    public var attached: [MeshBuildAttachment]
    public var patterns: [MeshBuildPatternReport]
    public var warnings: [String]
}

extension MeshBuild {
    /// Whether any part attaches or repeats along a path or over a surface.
    public var hasRelations: Bool {
        parts.contains { $0.attach != nil || $0.repetition?.along != nil || $0.repetition?.on != nil }
    }

    /// The build with every `attach`, `repeat.along` and `repeat.on` worked out (see the notes at
    /// the top of MeshBuildAttach.swift). Includes must be written out first. Cached by input.
    public func resolvingRelations() -> MeshBuildResolved {
        guard hasRelations else { return MeshBuildResolved(build: self, attached: [], patterns: [], warnings: []) }
        if let cached = MeshBuildRelationCache.shared.get(self) { return cached }
        var resolver = MeshBuildRelationResolver(build: self)
        let result = resolver.run()
        MeshBuildRelationCache.shared.put(self, result)
        return result
    }
}

/// The last few resolutions (attachments need meshes, and the tools expand a build several times a call).
private final class MeshBuildRelationCache: @unchecked Sendable {
    static let shared = MeshBuildRelationCache()
    private let lock = NSLock()
    private var entries: [(MeshBuild, MeshBuildResolved)] = []

    func get(_ build: MeshBuild) -> MeshBuildResolved? {
        lock.lock()
        defer { lock.unlock() }
        guard let i = entries.firstIndex(where: { $0.0 == build }) else { return nil }
        let entry = entries.remove(at: i)
        entries.append(entry)
        return entry.1
    }

    func put(_ build: MeshBuild, _ result: MeshBuildResolved) {
        lock.lock()
        defer { lock.unlock() }
        entries.removeAll { $0.0 == build }
        entries.append((build, result))
        if entries.count > 8 { entries.removeFirst() }
    }
}

/// A part's frame in the model's space.
private struct MeshBuildFrame {
    var position: Vec3
    var rotation: Quat
    static let identity = MeshBuildFrame(position: .zero, rotation: .identity)

    func point(_ p: Vec3) -> Vec3 { position + rotation * p }
    func local(_ p: Vec3) -> Vec3 { rotation.inverse * (p - position) }
    var matrix: Mat4 { Mat4(translation: position, rotation: rotation, scale: Vec3(1, 1, 1)) }
}

private struct MeshBuildRelationResolver {
    var build: MeshBuild
    var attached: [MeshBuildAttachment] = []
    var patterns: [MeshBuildPatternReport] = []
    var warnings: [String] = []
    var firstIndex: [String: Int] = [:]

    // Per pass: the build written out without relations, its parts' frames and meshes.
    var expanded = MeshBuild()
    var expandedIndex: [String: Int] = [:]
    var sourceOf: [String] = []
    var frames: [Int: MeshBuildFrame] = [:]
    var surfaces: [Int: MeshSurfaceBVH?] = [:]
    var sculpted: MeshBuildSculpting?

    init(build: MeshBuild) {
        self.build = build
        for (i, part) in build.parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
    }

    mutating func run() -> MeshBuildResolved {
        var pending = build.parts.indices.filter { relates(build.parts[$0]) }
        var done = Set(build.parts.indices).subtracting(pending)
        var deps: [Int: Set<Int>] = [:]
        prepare()
        for i in pending { deps[i] = dependencies(of: i) }
        while !pending.isEmpty {
            let ready = pending.filter { deps[$0]!.isSubset(of: done) }
            guard !ready.isEmpty else {
                for i in pending {
                    warnings.append("part '\(build.parts[i].name)': its attach or repeat depends on itself "
                                    + "(through \(deps[i]!.subtracting(done).map { "'\(build.parts[$0].name)'" }.sorted().joined(separator: ", "))); left as written")
                    clear(i)
                }
                break
            }
            prepare()
            for i in ready { resolve(i) }
            done.formUnion(ready)
            pending.removeAll { ready.contains($0) }
        }
        return MeshBuildResolved(build: build, attached: attached, patterns: patterns, warnings: warnings)
    }

    func relates(_ part: MeshBuildPart) -> Bool {
        part.attach != nil || part.repetition?.along != nil || part.repetition?.on != nil
    }

    /// Takes the relation off part `i` (unresolvable): it stays where it is written.
    mutating func clear(_ i: Int) {
        build.parts[i].attach = nil
        if build.parts[i].repetition?.along != nil || build.parts[i].repetition?.on != nil {
            build.parts[i].repetition?.along = nil
            build.parts[i].repetition?.on = nil
            build.parts[i].repetition?.placements = nil
            build.parts[i].repetition?.count = 1
        }
    }

    // MARK: Dependencies

    func ancestors(_ i: Int) -> [Int] {
        var out: [Int] = [], seen: Set<Int> = [i], up = firstIndex[build.parts[i].parent]
        while let u = up, seen.insert(u).inserted {
            out.append(u)
            up = firstIndex[build.parts[u].parent]
        }
        return out
    }

    func descendants(_ i: Int) -> [Int] {
        var out: [Int] = [], seen: Set<Int> = [i], queue = [build.parts[i].name]
        while let name = queue.popLast() {
            for (k, part) in build.parts.enumerated() where part.parent == name && seen.insert(k).inserted {
                out.append(k)
                queue.append(part.name)
            }
        }
        return out
    }

    /// The file part a name (a part, a copy or "Part.Anchor") stands for.
    func fileIndex(named name: String) -> Int? {
        if let i = firstIndex[name] { return i }
        if let e = expandedIndex[name] { return firstIndex[sourceOf[e]] }
        if let (part, _) = splitAnchor(name) { return fileIndex(named: part) }
        return nil
    }

    func targetNames(of part: MeshBuildPart) -> [String] {
        var names: [String] = []
        if let attach = part.attach { names.append(attach.to.flatMap { $0.isEmpty ? nil : $0 } ?? part.parent) }
        if let along = part.repetition?.along?.part { names.append(along) }
        if let on = part.repetition?.on?.part { names.append(on) }
        return names
    }

    /// The parts with relations that must be worked out before part `i`'s.
    func dependencies(of i: Int) -> Set<Int> {
        var all = Set(ancestors(i))
        for name in targetNames(of: build.parts[i]) {
            guard let t = fileIndex(named: name) else { continue }
            all.insert(t)
            all.formUnion(ancestors(t))
            if build.parts[t].shape == .sculpt { all.formUnion(descendants(t)) }  // a sculpt's surface is its children
        }
        if build.parts[i].attach?.flush == true || build.parts[i].repetition?.on?.flush == true,
           build.parts[i].shape == .group || build.parts[i].shape == .include {
            all.formUnion(descendants(i))  // a group's extent is its children's
        }
        all.remove(i)
        return Set(all.filter { relates(build.parts[$0]) })
    }

    // MARK: Placement of the build as it stands

    /// Writes out the build as it stands (mirror and repeat, without relations) and its frames.
    mutating func prepare() {
        var plain = build
        for i in plain.parts.indices {
            plain.parts[i].attach = nil
            if plain.parts[i].repetition?.placements == nil, plain.parts[i].repetition?.along != nil || plain.parts[i].repetition?.on != nil {
                plain.parts[i].repetition?.along = nil
                plain.parts[i].repetition?.on = nil
                plain.parts[i].repetition?.count = 1
            }
        }
        let expansion = plain.rawExpansion()
        expanded = expansion.build
        sourceOf = expansion.sources
        expandedIndex = [:]
        for (i, part) in expanded.parts.enumerated() where expandedIndex[part.name] == nil { expandedIndex[part.name] = i }
        frames = [:]
        surfaces = [:]
        sculpted = nil
    }

    mutating func frame(_ i: Int, depth: Int = 0) -> MeshBuildFrame {
        if let f = frames[i] { return f }
        let part = expanded.parts[i]
        var f = MeshBuildFrame(position: part.position, rotation: Quat(eulerDegrees: part.rotation))
        if depth < expanded.parts.count, let p = expandedIndex[part.parent], p != i {
            let parent = frame(p, depth: depth + 1)
            f = MeshBuildFrame(position: parent.point(f.position), rotation: parent.rotation * f.rotation)
        }
        frames[i] = f
        return f
    }

    /// The frame of the parent of a part named `parent` (identity for the root).
    mutating func parentFrame(_ parent: String) -> MeshBuildFrame {
        guard !parent.isEmpty, let p = expandedIndex[parent] else { return .identity }
        return frame(p)
    }

    /// Part `i`'s mesh (of the written-out build) in its own space; a sculpt's from its children.
    mutating func geometry(_ i: Int) -> MeshGeometry? {
        let part = expanded.parts[i]
        if part.shape == .sculpt {
            if sculpted == nil { sculpted = expanded.gatheringSculpts(sources: sourceOf) }
            return sculpted!.build.parts[i].geometry()
        }
        return part.geometry()
    }

    /// Part `i`'s triangles in the model's space (nil: no mesh).
    mutating func surface(_ i: Int) -> MeshSurfaceBVH? {
        if let s = surfaces[i] { return s }
        let g = geometry(i)
        let s = g.flatMap { MeshSurfaceBVH($0, matrix: frame(i).matrix) }
        surfaces[i] = s
        return s
    }

    /// The points of part `i`'s mesh and its descendants' in part `i`'s own space (for `flush`).
    mutating func extentPoints(_ i: Int) -> [Vec3] {
        var points: [Vec3] = geometry(i)?.vertices.map(\.position) ?? []
        guard points.isEmpty || expanded.parts[i].shape == .include || expanded.parts[i].shape == .group else { return points }
        let base = frame(i)
        var queue = [expanded.parts[i].name], seen: Set<String> = [expanded.parts[i].name]
        while let name = queue.popLast(), points.count < 200_000 {
            for (k, part) in expanded.parts.enumerated() where part.parent == name && seen.insert(part.name).inserted {
                queue.append(part.name)
                // A sculpt's children are in its mesh.
                if let sculpt = sculpted?.sculptOf[part.name], sculpt != part.name { continue }
                guard let g = geometry(k) else { continue }
                let f = frame(k)
                points += g.vertices.map { base.local(f.point($0.position)) }
            }
        }
        return points
    }

    // MARK: Resolving

    mutating func resolve(_ i: Int) {
        if build.parts[i].attach != nil { resolveAttach(i) }
        if build.parts[i].repetition?.along != nil {
            resolveAlong(i)
        } else if build.parts[i].repetition?.on != nil {
            resolveOn(i)
        }
    }

    /// "Part.Anchor" split into the part and the anchor, when the part exists and the whole name doesn't.
    func splitAnchor(_ name: String) -> (String, String)? {
        guard expandedIndex[name] == nil, let dot = name.lastIndex(of: ".") else { return nil }
        let part = String(name[..<dot]), anchor = String(name[name.index(after: dot)...])
        guard expandedIndex[part] != nil || firstIndex[part] != nil, !anchor.isEmpty else { return nil }
        return (part, anchor)
    }

    func closeNames(to name: String) -> String {
        let names = MeshBuildNames.closest(to: name, in: expanded.parts.map(\.name))
        return names.isEmpty ? "" : " (did you mean \(names.map { "'\($0)'" }.joined(separator: ", "))?)"
    }

    static func axisVector(_ name: String?) -> Vec3? {
        guard let name = name?.lowercased().trimmingCharacters(in: .whitespaces), !name.isEmpty else { return Vec3(0, 1, 0) }
        let sign: Float = name.hasPrefix("-") ? -1 : 1
        switch name.trimmingCharacters(in: CharacterSet(charactersIn: "+-")) {
        case "x": return Vec3(sign, 0, 0)
        case "y": return Vec3(0, sign, 0)
        case "z": return Vec3(0, 0, sign)
        default: return nil
        }
    }

    /// The shortest turn taking unit `a` to unit `b`.
    static func arc(_ a: Vec3, _ b: Vec3) -> Quat {
        let d = dot(a, b)
        if d > 0.999999 { return .identity }
        if d < -0.999999 {
            var perpendicular = cross(a, Vec3(1, 0, 0))
            if length(perpendicular) < 1e-3 { perpendicular = cross(a, Vec3(0, 0, 1)) }
            return Quat(angle: .pi, axis: normalize(perpendicular))
        }
        return Quat(angle: acosf(max(-1, min(1, d))), axis: normalize(cross(a, b)))
    }

    static func tidy(_ v: Vec3, _ scale: Float) -> Vec3 {
        func f(_ x: Float) -> Float {
            let r = (x * scale).rounded() / scale
            return r == 0 ? 0 : r
        }
        return Vec3(f(v.x), f(v.y), f(v.z))
    }

    /// The part `i` placed at `point` (model space) with surface normal `normal`: its position and
    /// rotation in its parent's space. `aligned`: turn `axis` to the normal first.
    mutating func placement(of i: Int, at point: Vec3, normal: Vec3, aligned: Bool, axis: Vec3, offset: Float, flush: Bool)
        -> (position: Vec3, rotation: Vec3, world: Quat) {
        let part = build.parts[i]
        let parent = parentFrame(part.parent)
        let written = Quat(eulerDegrees: part.rotation)
        let world = aligned ? (Self.arc(axis, normal) * written).normalized : parent.rotation * written
        var distance = offset
        if flush, let e = expandedIndex[part.name] {
            // The part's own point furthest toward the surface (its frame turned to `world`).
            var reach: Float = 0
            for p in extentPoints(e) { reach = max(reach, dot(world * p, -normal)) }
            distance += reach
        }
        let center = point + normal * distance
        let local = parent.local(center)
        let rotation = aligned ? (parent.rotation.inverse * world).normalized.eulerDegrees : part.rotation
        return (Self.tidy(local, 1e5), aligned ? Self.tidy(rotation, 1e4) : rotation, world)
    }

    mutating func resolveAttach(_ i: Int) {
        let part = build.parts[i]
        guard let attach = part.attach else { return }
        build.parts[i].attach = nil
        let owner = "part '\(part.name)'"
        var targetName = attach.to.flatMap { $0.isEmpty ? nil : $0 } ?? part.parent
        guard !targetName.isEmpty else {
            warnings.append("\(owner): attach needs `to` (a part's name) or a parent; left as written")
            return
        }
        var anchorName: String?
        if case .anchor(let name) = attach.at { anchorName = name }
        if expandedIndex[targetName] == nil, let (p, a) = splitAnchor(targetName) {
            targetName = p
            anchorName = a
        }
        guard let t = expandedIndex[targetName] else {
            warnings.append("\(owner): attach target '\(targetName)' doesn't exist\(closeNames(to: targetName)); left as written")
            return
        }
        guard targetName != part.name else {
            warnings.append("\(owner): a part can't attach to itself; left as written")
            return
        }
        let target = expanded.parts[t]
        let targetFrame = frame(t)
        let label = anchorName.map { "\(targetName).\($0)" } ?? targetName
        var point: Vec3, normal: Vec3
        if let anchorName {
            guard let anchor = target.anchors?[anchorName] else {
                let known = (target.anchors ?? [:]).keys.sorted()
                warnings.append("\(owner): '\(targetName)' has no anchor '\(anchorName)'"
                                + (known.isEmpty ? " (it has no anchors)" : " (it has \(known.map { "'\($0)'" }.joined(separator: ", ")))")
                                + "; left as written")
                return
            }
            point = targetFrame.point(anchor.position * target.reflection)
            if let n = anchor.normal, length(n) > 1e-9 {
                normal = normalize(targetFrame.rotation * (normalize(n) * target.reflection))
            } else if let mesh = surface(t), let c = mesh.closestPoint(to: point) {
                normal = mesh.normals[c.triangle]
            } else {
                normal = targetFrame.rotation * Vec3(0, 1, 0)
            }
        } else {
            guard let mesh = surface(t) else {
                warnings.append("\(owner): attach target '\(targetName)' has no surface (a group or an empty shape); attach to a part "
                                + "with a mesh, or to one of its anchors; left as written")
                return
            }
            if attach.from == nil, let near = attach.near {
                guard let c = mesh.closestPoint(to: near) else { return }
                point = c.point
                normal = mesh.normals[c.triangle]
            } else {
                guard let toViewer = (attach.from ?? .named("top")).direction else {
                    warnings.append("\(owner): attach `from` isn't a side (front, back, left, right, top, bottom) or a direction [x, y, z]; left as written")
                    return
                }
                var through = (mesh.lo + mesh.hi) / 2
                if let near = attach.near {
                    through = near
                } else {
                    var uv = Vec2(0.5, 0.5)
                    if case .fractions(let f) = attach.at { uv = f }
                    for (k, axis) in Self.acrossAxes(toViewer).enumerated() {
                        through[axis] = mesh.lo[axis] + (mesh.hi[axis] - mesh.lo[axis]) * uv[k]
                    }
                }
                let reach = length(mesh.hi - mesh.lo) + length(through - (mesh.lo + mesh.hi) / 2) + 1
                let origin = through + toViewer * reach
                guard let hit = mesh.firstHit(from: origin, direction: -toViewer, maxDistance: reach * 2) else {
                    let side: String
                    switch attach.from ?? .named("top") {
                    case .named(let name): side = name
                    case .vector(let v): side = "[\(v.x), \(v.y), \(v.z)]"
                    }
                    warnings.append("\(owner): attach misses '\(targetName)': the line from \(side) through "
                                    + "[\(Self.mm(through.x)), \(Self.mm(through.y)), \(Self.mm(through.z))] doesn't meet it "
                                    + "(use `at` fractions 0-1 inside its outline, or `near`); left as written")
                    return
                }
                point = origin - toViewer * hit.t
                normal = mesh.normals[hit.triangle]
            }
        }
        let alignName = attach.align?.lowercased() ?? "none"
        guard alignName == "normal" || alignName == "none" else {
            warnings.append("\(owner): attach align must be \"normal\" or \"none\"; using \"none\"")
            return finishAttach(i, label: label, point: point, normal: normal, aligned: false, attach: attach)
        }
        finishAttach(i, label: label, point: point, normal: normal, aligned: alignName == "normal", attach: attach)
    }

    private mutating func finishAttach(_ i: Int, label: String, point: Vec3, normal: Vec3, aligned: Bool, attach: MeshBuildAttach) {
        guard let axis = Self.axisVector(attach.axis) else {
            warnings.append("part '\(build.parts[i].name)': attach axis must be x, y, z, -x, -y or -z; left as written")
            return
        }
        let placed = placement(of: i, at: point, normal: normal, aligned: aligned, axis: axis, offset: attach.offset ?? 0,
                               flush: attach.flush ?? false)
        build.parts[i].position = placed.position
        build.parts[i].rotation = placed.rotation
        attached.append(MeshBuildAttachment(part: build.parts[i].name, to: label, position: placed.position,
                                            rotation: aligned ? placed.rotation : nil, point: Self.tidy(point, 1e3),
                                            normal: Self.tidy(normal, 1e3)))
    }

    static func mm(_ x: Float) -> Float { (x * 1000).rounded() / 1000 }

    /// The two world axes across a view along `d`, as seen: [x, y] from the front or back, [z, y]
    /// from a side, [x, z] from above or below.
    static func acrossAxes(_ d: Vec3) -> [Int] {
        let a = Vec3(abs(d.x), abs(d.y), abs(d.z))
        let main = a.x >= a.y && a.x >= a.z ? 0 : a.y >= a.z ? 1 : 2
        return main == 0 ? [2, 1] : main == 1 ? [0, 2] : [0, 1]
    }

    // MARK: Along a path

    mutating func resolveAlong(_ i: Int) {
        let part = build.parts[i]
        guard var repetition = part.repetition, let along = repetition.along else { return }
        let owner = "part '\(part.name)'"
        let parent = parentFrame(part.parent)
        var points: [Vec3], closed: Bool, straight: Bool
        if let name = along.part {
            guard let s = expandedIndex[name] else {
                warnings.append("\(owner): repeat along part '\(name)' doesn't exist\(closeNames(to: name)); not repeated")
                return clear(i)
            }
            let sweep = expanded.parts[s]
            guard let path = sweep.path, path.count >= 2, sweep.shape == .sweep || sweep.shape == .loft else {
                warnings.append("\(owner): repeat along '\(name)' needs a sweep (or a loft with a path); not repeated")
                return clear(i)
            }
            let f = frame(s)
            points = path.map { parent.local(f.point($0 * sweep.size * sweep.reflection)) }
            closed = sweep.closed ?? false
            straight = sweep.straight ?? false
        } else if let path = along.path, path.count >= 2 {
            points = path
            closed = along.closed ?? false
            straight = along.straight ?? false
        } else {
            warnings.append("\(owner): repeat along needs `part` (a sweep) or a `path` of at least 2 points; not repeated")
            return clear(i)
        }
        let line = Self.polyline(points, closed: closed, straight: straight)
        var lengths: [Float] = [0]
        for k in 1..<line.count { lengths.append(lengths[k - 1] + length(line[k] - line[k - 1])) }
        let total = lengths.last ?? 0
        guard total > 1e-6 else {
            warnings.append("\(owner): repeat along: the path has no length; not repeated")
            return clear(i)
        }
        let f0 = min(max(along.from ?? 0, 0), 1), f1 = min(max(along.to ?? 1, 0), 1)
        let span = (f1 - f0) * total
        let loop = closed && f0 <= 0 && f1 >= 1
        var stations: [Float]
        if let spacing = along.spacing, spacing > 0 {
            let n = min(max(loop ? Int((total / spacing).rounded()) : Int((abs(span) / spacing + 1e-4).rounded(.down)) + 1, 1),
                        MeshBuildRepeat.maxCount)
            stations = loop ? (0..<n).map { total * Float($0) / Float(n) }
                            : (0..<n).map { f0 * total + (span < 0 ? -1 : 1) * spacing * Float($0) }
        } else {
            let n = min(max(along.count ?? repetition.count, 1), MeshBuildRepeat.maxCount)
            stations = (0..<n).map { k in
                loop ? total * Float(k) / Float(n) : f0 * total + (n > 1 ? span * Float(k) / Float(n - 1) : 0)
            }
        }
        let aligned = along.align ?? false
        let up = parent.rotation.inverse * normalize(along.up.flatMap { length($0) > 1e-9 ? $0 : nil } ?? Vec3(0, 1, 0))
        let written = Quat(eulerDegrees: part.rotation)
        var placements: [MeshBuildRepeatPlacement] = []
        var first: Quat?
        for s in stations {
            let (p, tangent) = Self.sample(line, lengths, s)
            var rotation = part.rotation, turn = Quat.identity
            if aligned {
                var y = up - tangent * dot(up, tangent)
                if length(y) < 1e-4 { y = abs(tangent.z) < 0.9 ? cross(Vec3(0, 0, 1), tangent) : cross(tangent, Vec3(1, 0, 0)) }
                y = normalize(y)
                let z = cross(tangent, y)
                let m = Mat4(Vec4(tangent.x, tangent.y, tangent.z, 0), Vec4(y.x, y.y, y.z, 0), Vec4(z.x, z.y, z.z, 0), Vec4(0, 0, 0, 1))
                let frame = Quat(rotationMatrix: m).normalized
                rotation = Self.tidy((frame * written).normalized.eulerDegrees, 1e4)
                if let first { turn = (frame * first.inverse).normalized } else { first = frame }
            }
            placements.append(MeshBuildRepeatPlacement(position: Self.tidy(p, 1e5), rotation: rotation, turn: turn))
        }
        repetition.placements = placements
        repetition.count = placements.count
        build.parts[i].repetition = repetition
        let step = stations.count > 1 ? abs(stations[1] - stations[0]) : 0
        patterns.append(MeshBuildPatternReport(part: part.name, kind: "along", count: placements.count, spacing: Self.mm(step)))
    }

    /// A dense polyline through `points` (the sweep's curve: centripetal Catmull-Rom, or straight).
    static func polyline(_ points: [Vec3], closed: Bool, straight: Bool) -> [Vec3] {
        let n = points.count
        if straight { return closed ? points + [points[0]] : points }
        func point(_ i: Int) -> Vec3 {
            if closed { return points[((i % n) + n) % n] }
            if i < 0 { return points[0] * 2 - points[1] }
            if i >= n { return points[n - 1] * 2 - points[n - 2] }
            return points[i]
        }
        let spans = closed ? n : n - 1
        var out: [Vec3] = []
        for span in 0..<spans {
            for k in 0..<24 {
                out.append(MeshGeometry.centripetal(point(span - 1), point(span), point(span + 1), point(span + 2), Float(k) / 24))
            }
        }
        out.append(closed ? points[0] : points[n - 1])
        return out
    }

    /// The point and unit direction `s` meters along `line`.
    static func sample(_ line: [Vec3], _ lengths: [Float], _ s: Float) -> (Vec3, Vec3) {
        let total = lengths.last ?? 0
        let s = min(max(s, 0), total)
        var k = 1
        while k < lengths.count - 1 && lengths[k] < s { k += 1 }
        let a = line[k - 1], b = line[k]
        let segment = lengths[k] - lengths[k - 1]
        let t = segment > 0 ? (s - lengths[k - 1]) / segment : 0
        var d = b - a
        if length(d) < 1e-9 { d = line[min(k + 1, line.count - 1)] - line[max(k - 2, 0)] }
        return (a + (b - a) * t, length(d) > 1e-9 ? normalize(d) : Vec3(1, 0, 0))
    }

    // MARK: Over a surface

    mutating func resolveOn(_ i: Int) {
        let part = build.parts[i]
        guard var repetition = part.repetition, let on = repetition.on else { return }
        let owner = "part '\(part.name)'"
        guard let t = expandedIndex[on.part] else {
            warnings.append("\(owner): repeat on part '\(on.part)' doesn't exist\(closeNames(to: on.part)); not repeated")
            return clear(i)
        }
        guard let mesh = surface(t) else {
            warnings.append("\(owner): repeat on '\(on.part)': it has no surface; not repeated")
            return clear(i)
        }
        let alignName = on.align?.lowercased() ?? "normal"
        guard let axis = Self.axisVector(on.axis) else {
            warnings.append("\(owner): repeat on axis must be x, y, z, -x, -y or -z; not repeated")
            return clear(i)
        }
        var facing: Vec3?
        if let side = on.facing {
            guard let d = side.direction else {
                warnings.append("\(owner): repeat on `facing` isn't a side or a direction; not repeated")
                return clear(i)
            }
            facing = d
        }
        // Candidates spread over the surface by area, in a seeded order.
        var rng = MeshBuildRandom(seed: UInt64(bitPattern: Int64(on.seed ?? 0)) &+ 0x9E37_79B9)
        var cumulative: [Float] = []
        cumulative.reserveCapacity(mesh.triangles.count)
        var running: Float = 0
        for a in mesh.areas {
            running += a
            cumulative.append(running)
        }
        let bySpacing = (on.spacing ?? 0) > 0
        let wanted = bySpacing ? MeshBuildRepeat.maxCount : min(max(on.count ?? repetition.count, 1), MeshBuildRepeat.maxCount)
        let candidateCount = min(max(wanted * 40, 4000), 30_000)
        var candidates: [(Vec3, Vec3)] = []
        var keptArea: Float = 0
        for _ in 0..<candidateCount {
            let r = rng.next() * running
            var lo = 0, hi = cumulative.count - 1
            while lo < hi {
                let mid = (lo + hi) / 2
                if cumulative[mid] < r { lo = mid + 1 } else { hi = mid }
            }
            let (a, b, c) = mesh.corners(lo)
            var u = rng.next(), v = rng.next()
            if u + v > 1 { u = 1 - u; v = 1 - v }
            let p = a + (b - a) * u + (c - a) * v
            let n = mesh.normals[lo]
            if let region = on.region, !(p.x >= region.min.x && p.y >= region.min.y && p.z >= region.min.z
                                         && p.x <= region.max.x && p.y <= region.max.y && p.z <= region.max.z) { continue }
            if let facing, dot(n, facing) < 0.5 { continue }
            candidates.append((p, n))
        }
        keptArea = running * Float(candidates.count) / Float(candidateCount)
        guard !candidates.isEmpty else {
            warnings.append("\(owner): repeat on '\(on.part)': no surface inside its region / facing; not repeated")
            return clear(i)
        }
        var picked: [(Vec3, Vec3)] = []
        var radius: Float
        if let spacing = on.spacing, spacing > 0 {
            radius = spacing
            picked = Self.dartThrow(candidates, radius: radius, limit: MeshBuildRepeat.maxCount)
        } else {
            radius = (keptArea / Float(wanted)).squareRoot() * 0.8
            for _ in 0..<12 {
                picked = Self.dartThrow(candidates, radius: radius, limit: wanted)
                if picked.count >= wanted { break }
                radius *= 0.85
            }
            if picked.count < wanted {
                warnings.append("\(owner): repeat on '\(on.part)': room for \(picked.count) of \(wanted) copies")
            }
        }
        var placements: [MeshBuildRepeatPlacement] = []
        var first: Quat?
        let parent = parentFrame(part.parent)
        for (p, n) in picked {
            let placed = placement(of: i, at: p, normal: n, aligned: alignName != "none", axis: axis, offset: on.offset ?? 0,
                                   flush: on.flush ?? false)
            var turn = Quat.identity
            let local = (parent.rotation.inverse * placed.world).normalized
            if let first { turn = (local * first.inverse).normalized } else { first = local }
            placements.append(MeshBuildRepeatPlacement(position: placed.position, rotation: placed.rotation, turn: turn))
        }
        repetition.placements = placements
        repetition.count = placements.count
        build.parts[i].repetition = repetition
        patterns.append(MeshBuildPatternReport(part: part.name, kind: "on", count: placements.count, spacing: Self.mm(radius)))
    }

    /// Candidates kept in order when no kept one is closer than `radius` (a grid of cells finds neighbours).
    static func dartThrow(_ candidates: [(Vec3, Vec3)], radius: Float, limit: Int) -> [(Vec3, Vec3)] {
        guard radius > 0 else { return Array(candidates.prefix(limit)) }
        var grid: [SIMD3<Int32>: [Int]] = [:]
        var kept: [(Vec3, Vec3)] = []
        func cell(_ p: Vec3) -> SIMD3<Int32> {
            SIMD3(Int32(clamping: Int((p.x / radius).rounded(.down))), Int32(clamping: Int((p.y / radius).rounded(.down))),
                  Int32(clamping: Int((p.z / radius).rounded(.down))))
        }
        let r2 = radius * radius
        for candidate in candidates {
            let c = cell(candidate.0)
            var free = true
            search: for dx in -1...1 { for dy in -1...1 { for dz in -1...1 {
                for k in grid[c &+ SIMD3(Int32(dx), Int32(dy), Int32(dz))] ?? [] {
                    let d = kept[k].0 - candidate.0
                    if dot(d, d) < r2 { free = false; break search }
                }
            } } }
            guard free else { continue }
            grid[c, default: []].append(kept.count)
            kept.append(candidate)
            if kept.count >= limit { break }
        }
        return kept
    }
}

/// A small seeded generator (SplitMix64): the same seed gives the same spots everywhere.
struct MeshBuildRandom {
    var state: UInt64
    init(seed: UInt64) { state = seed }

    /// A number in [0, 1).
    mutating func next() -> Float {
        state &+= 0x9E37_79B9_7F4A_7C15
        var z = state
        z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
        z ^= z >> 31
        return Float(z >> 40) / Float(1 << 24)
    }
}

/// Close matches for a misspelt part name.
public enum MeshBuildNames {
    /// Up to three of `names` closest to `name` (by edit distance, ignoring case; also names containing it).
    public static func closest(to name: String, in names: [String], limit: Int = 3) -> [String] {
        let target = Array(name.lowercased())
        func distance(_ other: String) -> Int {
            let b = Array(other.lowercased())
            if target.isEmpty { return b.count }
            var row = Array(0...b.count)
            for (i, ca) in target.enumerated() {
                var previous = row[0]
                row[0] = i + 1
                for (j, cb) in b.enumerated() {
                    let current = row[j + 1]
                    row[j + 1] = min(row[j + 1] + 1, row[j] + 1, previous + (ca == cb ? 0 : 1))
                    previous = current
                }
            }
            return row[b.count]
        }
        let unique = Array(Set(names))
        let scored = unique.map { ($0, $0.lowercased().contains(name.lowercased()) && !name.isEmpty ? 0 : distance($0)) }
        let threshold = max(2, target.count / 2)
        return scored.filter { $0.1 <= threshold }.sorted { $0.1 != $1.1 ? $0.1 < $1.1 : $0.0 < $1.0 }.prefix(limit).map(\.0)
    }
}
