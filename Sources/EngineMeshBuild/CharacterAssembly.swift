#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay
import EngineAssets

// Builds a character from a race and a `CharacterAppearance` (ACRO_NEEDS 31) at run time, fast
// enough to follow a slider: the template's body is made once (the realistic human's distance
// field takes seconds; `CharacterBaseBody`, cached per style) and every appearance is a cheap
// deformation of it:
//
// 1. Face shape: soft scaling fields in the head bone's space for eye size, ear size and pointed
//    tips, jaw width and nose size (procedural blend shapes; there are no authored ones yet).
// 2. Proportions: each vertex follows its bones from the template's rest pose to the target rig's
//    (linear blend skinning of the rest pose with per-bone stretch along the bone and across it),
//    so height, build, head, torso, arms, legs and neck sliders reshape the same mesh.
// 3. Equipment: triangles of covered body regions (each triangle belongs to the region of its
//    heaviest bones: head, torso, upper arms, forearms, hands, thighs, shins, feet) are dropped
//    and, for items with a `shell`, the same triangles pushed out along their normals become the
//    item's skinned shell (same skin weights, so it moves with the body; its edge band takes the
//    second dye channel). Overlapping covers go to the thickest shell. Rigid visuals hang on bones;
//    held weapons on the hand when drawn, on the back or hip when sheathed.
// 4. Parts: hair caps over the scalp, shells over regions of the face (beards), mesh builds on
//    bones (buns, tusks, horns, ears, tails), hidden under helmets that hide hair.
// 5. Markings: skin triangles under a marking's strokes become a mesh of their own in its color
//    (skinned meshes have no vertex paint).
//
// The result is data (`CharacterAssembly`): the Engine's appearance system turns it into entities.

/// A skinned mesh of an assembled character (joints index the rig's bones).
public struct AssembledMesh: Sendable {
    public var name: String
    public var geometry: MeshGeometry
    public var material: MaterialAsset
}

/// A rigid piece hung on a bone.
public struct AssembledAttachment: Sendable {
    public enum Content: Sendable {
        /// Meshes made here, each with its material, in the attachment's space.
        case meshes([(name: String, transform: Transform, geometry: MeshGeometry, material: MaterialAsset)])
        /// A `.meshbuild` asset to spawn (its prefab), tinted by dye channel.
        case prefab(String, dye: [ItemDyeChannel])
    }
    public var name: String
    public var bone: String
    public var transform: Transform
    public var content: Content
    /// The equipment slot it shows ("" for race parts).
    public var slot: String
}

/// A character built from an appearance and equipment.
public struct CharacterAssembly: Sendable {
    public var rig: CharacterRig
    public var meshes: [AssembledMesh]
    public var attachments: [AssembledAttachment]
    /// Body regions hidden by equipment.
    public var hidden: Set<BodyRegion>
    public var hairHidden: Bool
    public var appearance: CharacterAppearance
    /// Seconds the build took (not counting a first build of the base body).
    public var seconds: Double
    public var problems: [String]

    public var triangleCount: Int { meshes.reduce(0) { $0 + $1.geometry.indices.count / 3 } }
}

/// The template's body, cut into data for fast rebuilding.
final class CharacterBaseBody: @unchecked Sendable {
    struct Part {
        var name: String
        var region: CharacterRegion
        var look: CharacterPartLook
        var vertices: [MeshVertex]
        var skin: [SkinInfluence]
        var indices: [UInt32]
        /// Per triangle.
        var regions: [BodyRegion]
    }
    let rig: CharacterRig
    let parts: [Part]
    /// The scalp (realistic style) in the head bone's space.
    let scalp: MeshGeometry?
    let seconds: Double
    /// Per skin part (by index): for each vertex, the garment part lying over it within 2 cm
    /// (facing the same way), or -1.
    let underGarment: [[Int8]?]

    init(style: CharacterStyle) {
        let start = Date()
        let rig = CharacterRig(template: .humanoid, style: style)
        self.rig = rig
        let boneRegions = rig.bones.map { BodyRegion.of(bone: $0.name) ?? .torso }
        parts = rig.bodyParts().map { part in
            let geometry = part.geometry.hasTangents ? part.geometry : part.geometry.withTangents()
            let skin = geometry.skin ?? Array(repeating: SkinInfluence(joint: 0), count: geometry.vertices.count)
            // A vertex's region: its heaviest bone's; a triangle's: the most common of its corners'.
            let vertexRegion = skin.map { influence -> BodyRegion in
                var best = 0
                for k in 1..<4 where influence.weights[k] > influence.weights[best] { best = k }
                return boneRegions[min(Int(influence.joints[best]), boneRegions.count - 1)]
            }
            var regions: [BodyRegion] = []
            regions.reserveCapacity(geometry.indices.count / 3)
            for t in stride(from: 0, to: geometry.indices.count - 2, by: 3) {
                let a = vertexRegion[Int(geometry.indices[t])], b = vertexRegion[Int(geometry.indices[t + 1])], c = vertexRegion[Int(geometry.indices[t + 2])]
                regions.append(b == c ? b : a)
            }
            return Part(name: part.name, region: part.region, look: part.look, vertices: geometry.vertices, skin: skin, indices: geometry.indices,
                        regions: regions)
        }
        scalp = rig.humanScalp
        var under = [[Int8]?](repeating: nil, count: parts.count)
        let cellSize: Float = 0.02
        func cellOf(_ q: Vec3) -> SIMD3<Int32> {
            SIMD3<Int32>(Int32((q.x / cellSize).rounded(.down)), Int32((q.y / cellSize).rounded(.down)), Int32((q.z / cellSize).rounded(.down)))
        }
        var grid: [SIMD3<Int32>: [(Vec3, Vec3, Int8)]] = [:]
        for (p, part) in parts.enumerated() where part.region == .body || part.region == .legs || part.region == .accent {
            for v in part.vertices { grid[cellOf(v.position), default: []].append((v.position, v.normal, Int8(p))) }
        }
        for (p, part) in parts.enumerated() where part.region == .skin {
            under[p] = part.vertices.map { v in
                let c = cellOf(v.position)
                for dx in Int32(-1)...1 { for dy in Int32(-1)...1 { for dz in Int32(-1)...1 {
                    for (q, n, g) in grid[c &+ SIMD3<Int32>(dx, dy, dz)] ?? [] where length(q - v.position) < cellSize && dot(n, v.normal) > 0.5 {
                        return g
                    }
                } } }
                return -1
            }
        }
        underGarment = under
        seconds = Date().timeIntervalSince(start)
    }

    private static let lock = NSLock()
    nonisolated(unsafe) private static var cache: [CharacterStyle: CharacterBaseBody] = [:]

    /// The base body of `style` (built on first use; thread-safe).
    static func shared(_ style: CharacterStyle) -> CharacterBaseBody {
        lock.lock()
        if let hit = cache[style] { lock.unlock(); return hit }
        lock.unlock()
        let built = CharacterBaseBody(style: style)
        lock.lock()
        defer { lock.unlock() }
        if let hit = cache[style] { return hit }
        cache[style] = built
        return built
    }

    static func isBuilt(_ style: CharacterStyle) -> Bool {
        lock.lock()
        defer { lock.unlock() }
        return cache[style] != nil
    }
}

public enum CharacterAssembler {
    /// Builds the base body of `style` now (a background thread can call it ahead of the first
    /// character). Returns the seconds it took (0 when it was built already).
    @discardableResult
    public static func prepare(style: CharacterStyle = .realistic) -> Double {
        if CharacterBaseBody.isBuilt(style) { return 0 }
        return CharacterBaseBody.shared(style).seconds
    }

    public static func isPrepared(style: CharacterStyle = .realistic) -> Bool { CharacterBaseBody.isBuilt(style) }

    // Face feature centers in the template's head bone space (CharacterHumanBody.buildHead).
    static let eyeCenter = Vec3(0.032, 0.124, 0.071)
    static let earCenter = Vec3(0.073, 0.106, -0.02)
    static let noseRoot = Vec3(0, 0.09, 0.086)

    static func smooth(_ x: Float) -> Float {
        let t = min(max(x, 0), 1)
        return t * t * (3 - 2 * t)
    }

    /// Weight 1 inside `inner`, 0 beyond `outer`.
    static func falloff(_ d: Float, inner: Float, outer: Float) -> Float { 1 - smooth((d - inner) / (outer - inner)) }

    /// The face shape applied to a point in the head bone's space (template head).
    static func shapeFace(_ q: Vec3, face: [String: Float], isEye: Bool) -> Vec3 {
        var q = q
        let eyes = face["eyes"] ?? 1, ears = face["ears"] ?? 1, tips = face["earTips"] ?? 0, jaw = face["jaw"] ?? 1, nose = face["nose"] ?? 1
        let side: Float = q.x >= 0 ? 1 : -1
        if eyes != 1 {
            let e = Vec3(side * eyeCenter.x, eyeCenter.y, eyeCenter.z)
            let f = isEye ? 1 : falloff(length(q - e), inner: 0.017, outer: 0.034)
            q += (eyes - 1) * f * (q - e)
        }
        guard !isEye else { return q }
        if nose != 1 {
            let f = falloff(length(q - Vec3(0, 0.088, 0.104)), inner: 0.016, outer: 0.034)
            q += (nose - 1) * f * (q - noseRoot)
        }
        let a = Vec3(side * earCenter.x, earCenter.y, earCenter.z)
        let fe = abs(q.x) > 0.058 ? falloff(length((q - a) * Vec3(1, 0.8, 1)), inner: 0.026, outer: 0.045) : 0
        if fe > 0 {
            if ears != 1 { q += (ears - 1) * fe * (q - Vec3(side * 0.064, a.y, a.z)) }
            if tips > 0, q.y > a.y {
                // The top of the ear drawn up and back into a point (capped so far vertices don't spike).
                let up = min((q.y - a.y) / 0.03, 1.25)
                q += fe * tips * Vec3(side * 0.008 * up * up, 0.026 * up * up, -0.02 * up * up)
            }
        }
        if jaw != 1, q.y < 0.075, q.z > -0.045 {
            let f = smooth((0.075 - q.y) / 0.035) * smooth((q.z + 0.045) / 0.04)
            q.x *= 1 + (jaw - 1) * f
        }
        return q
    }

    /// A bone's rest-pose stretch: `a` per axis plus `k` along the unit direction `d`
    /// (diag(a) + k d dᵀ; `a` is uniform whenever `k` isn't 0, so the inverse has the same form).
    struct Stretch {
        var a: Vec3
        var k: Float = 0
        var d = Vec3(0, 1, 0)

        func apply(_ v: Vec3) -> Vec3 { a * v + k * dot(d, v) * d }

        var inverse: Stretch {
            let ia = Vec3(1, 1, 1) / a
            guard k != 0 else { return Stretch(a: ia) }
            // (s I + k ddᵀ)⁻¹ = (1/s) I + (1/(s + k) - 1/s) ddᵀ.
            return Stretch(a: ia, k: 1 / (a.x + k) - ia.x, d: d)
        }
    }

    struct BoneMap {
        var base: [Vec3]
        var target: [Vec3]
        var m: [Stretch]
        var inverse: [Stretch]
        /// A uniform scale for things hung on each bone.
        var uniform: [Float]
    }

    /// Per-bone stretch from `base` to `target` (both humanoid rigs).
    static func boneMap(base: CharacterRig, target: CharacterRig) -> BoneMap {
        let pb = base.proportions, pt = target.proportions
        let h = pt.height / pb.height, w = pt.width / pb.width
        var map = BoneMap(base: base.bones.map(\.position), target: target.bones.map(\.position), m: [], inverse: [], uniform: [])
        let mainChild: [String: String] = ["hips": "spine", "spine": "chest", "chest": "neck", "neck": "head", "upperArm.L": "lowerArm.L",
                                           "upperArm.R": "lowerArm.R", "lowerArm.L": "hand.L", "lowerArm.R": "hand.R", "upperLeg.L": "lowerLeg.L",
                                           "upperLeg.R": "lowerLeg.R", "lowerLeg.L": "foot.L", "lowerLeg.R": "foot.R"]
        for (i, bone) in base.bones.enumerated() {
            var m = Stretch(a: Vec3(repeating: h * w))
            var uniform = h * w
            if bone.name == "head" {
                let s = (pt.head * pt.height) / (pb.head * pb.height)
                m = Stretch(a: Vec3(repeating: s))
                uniform = s
            } else if bone.name.hasPrefix("hand") {
                let s = h * ((pt.arms * pt.width) / (pb.arms * pb.width)).squareRoot()
                m = Stretch(a: Vec3(repeating: s))
                uniform = s
            } else if bone.name.hasPrefix("foot") {
                m = Stretch(a: Vec3(h * w, h, h * (pt.legs / pb.legs).squareRoot()))
                uniform = h
            } else if let childName = mainChild[bone.name], let c = base.index(of: childName), let ct = target.index(of: childName) {
                let db = base.bones[c].position - bone.position, dt = target.bones[ct].position - target.bones[i].position
                let lb = length(db)
                if lb > 1e-5 {
                    let along = length(dt) / lb, across = h * (bone.name == "neck" ? w.squareRoot() : w)
                    m = Stretch(a: Vec3(repeating: across), k: along - across, d: db / lb)
                }
            }
            map.m.append(m)
            map.inverse.append(m.inverse)
            map.uniform.append(uniform)
        }
        return map
    }

    /// Builds the character. `appearance` is validated against `race` first (its problems are in
    /// the result); `meshBuild` returns mesh builds for `.meshbuild` paths it knows (registered in
    /// code or read from a project), others become prefab attachments.
    public static func assemble(race: RaceDefinition, raceID: String, appearance requested: CharacterAppearance,
                                equipment: EquipmentVisuals? = nil, meshBuild: (String) -> MeshBuild? = { _ in nil }) -> CharacterAssembly {
        let base = CharacterBaseBody.shared(race.style == .toy || race.template != .humanoid ? .toy : .realistic)
        let start = Date()
        let (appearance, problems) = race.validated(requested, id: raceID)
        let proportions = race.proportions(for: appearance)
        let face = race.face(for: appearance)
        let colors = race.colors(for: appearance)
        let rig = CharacterRig(template: .humanoid, proportions: proportions, style: base.rig.style)
        let map = boneMap(base: base.rig, target: rig)
        let headIndex = base.rig.index(of: "head") ?? 0
        let headBase = map.base[headIndex]
        let shapesFace = base.rig.isRealisticHuman

        // Equipment: hidden regions, shells by region, hair.
        let items = (equipment?.items ?? []).sorted { $0.slot < $1.slot }
        var hidden = Set<BodyRegion>()
        var shellOwner: [BodyRegion: Int] = [:]
        for (i, item) in items.enumerated() {
            for region in item.look.covers {
                hidden.insert(region)
                guard item.look.shell > 0 else { continue }
                if let owner = shellOwner[region], items[owner].look.shell >= item.look.shell { continue }
                shellOwner[region] = i
            }
        }
        let hairHidden = items.contains { $0.look.hidesHair(in: $0.slotKind) }

        // Deform every part.
        var meshes: [AssembledMesh] = []
        var shellTriangles: [Int: [(part: Int, triangle: Int)]] = [:]
        var deformed: [[MeshVertex]] = []
        let markings = appearance.markings.compactMap { race.marking($0) }
        // A garment mostly under armor goes entirely (no collar or cuff left poking out), its
        // rest under the shell that took most of it.
        var wholeParts = [Int??](repeating: nil, count: base.parts.count)
        for (p, part) in base.parts.enumerated() where part.region != .skin && part.region != .eyes && !hidden.isEmpty {
            var counts: [Int: Int] = [:]
            var hiddenCount = 0
            for region in part.regions where hidden.contains(region) {
                hiddenCount += 1
                if let owner = shellOwner[region] { counts[owner, default: 0] += 1 }
            }
            if hiddenCount * 5 >= part.regions.count * 4 {
                wholeParts[p] = .some(counts.max { a, b in a.value != b.value ? a.value < b.value : a.key > b.key }?.key)
            }
        }
        for (p, part) in base.parts.enumerated() {
            let isEye = part.name == "eyes" || part.name.hasPrefix("eye.")
            var vertices = part.vertices
            for v in vertices.indices {
                let influence = part.skin[v]
                var source = vertices[v].position
                if shapesFace {
                    var headWeight: Float = 0
                    for k in 0..<4 where Int(influence.joints[k]) == headIndex { headWeight += influence.weights[k] }
                    if headWeight > 0 {
                        let q = source - headBase
                        source = headBase + q + (shapeFace(q, face: face, isEye: isEye) - q) * headWeight
                    }
                }
                var position = Vec3.zero, normal = Vec3.zero
                let n = vertices[v].normal
                for k in 0..<4 {
                    let w = influence.weights[k]
                    guard w > 0 else { continue }
                    let j = Int(influence.joints[k])
                    position += w * (map.target[j] + map.m[j].apply(source - map.base[j]))
                    normal += w * map.inverse[j].apply(n)
                }
                vertices[v].position = position
                let ln = length(normal)
                vertices[v].normal = ln > 1e-8 ? normal / ln : n
            }
            deformed.append(vertices)

            // Visible triangles, split off markings.
            var kept: [UInt32] = [], marked: [UInt32] = []
            kept.reserveCapacity(part.indices.count)
            let paintable = markings.filter { $0.parts.contains(part.name) }
            let wholePart = wholeParts[p]
            let under = base.underGarment[p]
            for t in 0..<part.regions.count {
                let region = part.regions[t]
                let i0 = part.indices[t * 3], i1 = part.indices[t * 3 + 1], i2 = part.indices[t * 3 + 2]
                // Skin that a dropped garment covered (it showed through the shirt's collar) goes
                // too: the garment's shell would lie on it.
                if let under, under[Int(i0)] >= 0 || under[Int(i1)] >= 0 || under[Int(i2)] >= 0,
                   [under[Int(i0)], under[Int(i1)], under[Int(i2)]].contains(where: { $0 >= 0 && wholeParts[Int($0)] != nil }) {
                    continue
                }
                if hidden.contains(region) || wholePart != nil {
                    // Skin under the shirt (the torso) gets no shell of its own: the shirt's shell covers it,
                    // and a second layer would lie on the neck's skin where they meet.
                    if let owner = hidden.contains(region) ? shellOwner[region] : wholePart ?? nil, !isEye, !(part.region == .skin && region == .torso) {
                        shellTriangles[owner, default: []].append((p, t))
                    }
                    continue
                }
                if !paintable.isEmpty {
                    let centroid = (part.vertices[Int(i0)].position + part.vertices[Int(i1)].position + part.vertices[Int(i2)].position) / 3
                    let painted = paintable.contains { marking in
                        marking.strokes.contains { stroke in
                            guard let b = base.rig.index(of: stroke.bone) else { return false }
                            return stroke.contains(centroid - map.base[b])
                        }
                    }
                    if painted { marked.append(i0); marked.append(i1); marked.append(i2); continue }
                }
                kept.append(i0)
                kept.append(i1)
                kept.append(i2)
            }
            let regionColor: Vec3
            switch part.region {
            case .skin: regionColor = colors.skin
            case .eyes: regionColor = colors.eyes
            case .body: regionColor = colors.outfit.body ?? CharacterTemplate.humanoid.defaultColor(.body)
            case .legs: regionColor = colors.outfit.legs ?? CharacterTemplate.humanoid.defaultColor(.legs)
            case .accent: regionColor = colors.outfit.accent ?? CharacterTemplate.humanoid.defaultColor(.accent)
            }
            if !kept.isEmpty {
                meshes.append(AssembledMesh(name: "body \(part.name)", geometry: compact(vertices, part.skin, kept),
                                            material: material(part.look, color: regionColor)))
            }
            if !marked.isEmpty {
                let color = colors.marking ?? paintable.first?.color ?? Vec3(0.2, 0.2, 0.2)
                meshes.append(AssembledMesh(name: "marking \(part.name)", geometry: compact(vertices, part.skin, marked),
                                            material: material(part.look, color: color)))
            }
        }

        let segmentEnd: [Vec3] = rig.bones.enumerated().map { i, bone in
            let names: [String: String] = ["hips": "spine", "spine": "chest", "chest": "neck", "neck": "head"]
            if let child = names[bone.name].flatMap({ rig.index(of: $0) }) { return rig.bones[child].position }
            if let child = rig.bones.firstIndex(where: { $0.parent == i }) { return rig.bones[child].position }
            let parent = bone.parent.map { rig.bones[$0].position } ?? bone.position
            return bone.position + (bone.position - parent) * 0.5
        }

        // Shells push along the normal, flipped where it faces the bone (the inside of a collar or
        // a hollow hem), so no shell sinks into the body.
        func outward(_ vertex: MeshVertex, _ influence: SkinInfluence) -> Vec3 {
            var best = 0
            for k in 1..<4 where influence.weights[k] > influence.weights[best] { best = k }
            let j = Int(influence.joints[best])
            let a = rig.bones[j].position
            let b = segmentEnd[j]
            let ab = b - a
            let t = min(max(dot(vertex.position - a, ab) / max(dot(ab, ab), 1e-8), 0), 1)
            let radial = vertex.position - (a + ab * t)
            return dot(radial, vertex.normal) < 0 ? -vertex.normal : vertex.normal
        }

        // Equipment shells.
        let trimWidth: Float = 0.016
        for (owner, triangles) in shellTriangles.sorted(by: { $0.key < $1.key }) {
            let item = items[owner]
            let dye = item.look.dye
            let primary = dye.first?.color ?? Vec3(0.55, 0.55, 0.58)
            let trimColor = dye.count > 1 ? dye[1].color : nil
            var byPart: [Int: [Int]] = [:]
            for (p, t) in triangles { byPart[p, default: []].append(t) }
            var main = MeshGeometry(vertices: [], indices: [], skin: []), trim = MeshGeometry(vertices: [], indices: [], skin: [])
            for (p, list) in byPart.sorted(by: { $0.key < $1.key }) {
                let part = base.parts[p]
                let positions = deformed[p]
                // The trim band: triangles whose corners lie within `trimWidth` of the shell's open
                // edge (edges used by one triangle), measured in space so the band is even.
                var isTrim = [Bool](repeating: false, count: list.count)
                if trimColor != nil {
                    var edges: [UInt64: Int32] = [:]
                    edges.reserveCapacity(list.count * 2)
                    for t in list {
                        for k in 0..<3 {
                            let a = part.indices[t * 3 + k], b = part.indices[t * 3 + (k + 1) % 3]
                            edges[UInt64(min(a, b)) << 32 | UInt64(max(a, b)), default: 0] += 1
                        }
                    }
                    var grid: [SIMD3<Int32>: [Vec3]] = [:]
                    func cell(_ q: Vec3) -> SIMD3<Int32> {
                        SIMD3<Int32>(Int32((q.x / trimWidth).rounded(.down)), Int32((q.y / trimWidth).rounded(.down)), Int32((q.z / trimWidth).rounded(.down)))
                    }
                    for (key, count) in edges where count == 1 {
                        for v in [UInt32(key >> 32), UInt32(key & 0xFFFF_FFFF)] {
                            let q = positions[Int(v)].position
                            grid[cell(q), default: []].append(q)
                        }
                    }
                    var near = [Int8](repeating: -1, count: positions.count)
                    func isNear(_ v: UInt32) -> Bool {
                        if near[Int(v)] >= 0 { return near[Int(v)] == 1 }
                        let q = positions[Int(v)].position
                        let c = cell(q)
                        var found = false
                        search: for dx in Int32(-1)...1 { for dy in Int32(-1)...1 { for dz in Int32(-1)...1 {
                            for e in grid[c &+ SIMD3<Int32>(dx, dy, dz)] ?? [] where length(e - q) < trimWidth { found = true; break search }
                        } } }
                        near[Int(v)] = found ? 1 : 0
                        return found
                    }
                    for (i, t) in list.enumerated() {
                        let a = part.indices[t * 3], b = part.indices[t * 3 + 1], c = part.indices[t * 3 + 2]
                        isTrim[i] = (isNear(a) ? 1 : 0) + (isNear(b) ? 1 : 0) + (isNear(c) ? 1 : 0) >= 2
                    }
                }
                var remap = [UInt32](repeating: .max, count: positions.count)
                var trimRemap = [UInt32](repeating: .max, count: positions.count)
                for (i, t) in list.enumerated() {
                    let toTrim = isTrim[i]
                    let thickness = toTrim ? item.look.shell * 1.15 : item.look.shell
                    for k in 0..<3 {
                        let v = Int(part.indices[t * 3 + k])
                        if toTrim {
                            if trimRemap[v] == .max {
                                trimRemap[v] = UInt32(trim.vertices.count)
                                var vertex = positions[v]
                                vertex.position += outward(vertex, part.skin[v]) * thickness
                                trim.vertices.append(vertex)
                                trim.skin!.append(part.skin[v])
                            }
                            trim.indices.append(trimRemap[v])
                        } else {
                            if remap[v] == .max {
                                remap[v] = UInt32(main.vertices.count)
                                var vertex = positions[v]
                                vertex.position += outward(vertex, part.skin[v]) * thickness
                                main.vertices.append(vertex)
                                main.skin!.append(part.skin[v])
                            }
                            main.indices.append(remap[v])
                        }
                    }
                }
            }
            let surface = item.look.finish.surface
            var shellMaterial = MaterialAsset(shading: .pbr, baseColor: linear(primary), metallic: surface.metallic, roughness: surface.roughness)
            shellMaterial.doubleSided = true
            if !main.indices.isEmpty { meshes.append(AssembledMesh(name: "shell \(item.slot)", geometry: main, material: shellMaterial)) }
            if let trimColor, !trim.indices.isEmpty {
                var trimMaterial = shellMaterial
                trimMaterial.baseColor = linear(trimColor)
                trimMaterial.metallic = max(surface.metallic, 0.6)
                trimMaterial.roughness = 0.35
                meshes.append(AssembledMesh(name: "trim \(item.slot)", geometry: trim, material: trimMaterial))
            }
        }

        // Race parts.
        var attachments: [AssembledAttachment] = []
        let hairMaterial = MaterialAsset(shading: .pbr, baseColor: linear(colors.hair), metallic: 0, roughness: 0.62)
        var partProblems = problems
        for slot in Set(["hair", "facialHair"]).union(appearance.parts.keys).sorted() {
            let id = appearance.part(slot)
            guard !id.isEmpty, let part = race.part(id) else { continue }
            if hairHidden, part.hidesUnderHelmet { continue }
            let color: Vec3? = switch part.color {
            case .fixed: nil
            case .hair: colors.hair
            case .skin: colors.skin
            case .eyes: colors.eyes
            case .marking: colors.marking ?? race.markings.first?.color
            }
            let partMaterial = color.map { MaterialAsset(shading: .pbr, baseColor: linear($0), metallic: 0, roughness: part.color == .skin ? 0.55 : 0.62) }
                ?? hairMaterial
            let boneIndex = base.rig.index(of: part.bone) ?? headIndex
            let scale = map.uniform[boneIndex]
            // Scalp cap (head space): pushed out, scaled with the head.
            if part.scalp > 0, let scalp = base.scalp {
                var cap = scalp
                for v in cap.vertices.indices {
                    var q = cap.vertices[v].position
                    if shapesFace { q = shapeFace(q, face: face, isEye: false) }
                    cap.vertices[v].position = q + cap.vertices[v].normal * part.scalp
                }
                attachments.append(AssembledAttachment(name: "\(slot) cap", bone: "head", transform: Transform(scale: Vec3(repeating: map.uniform[headIndex])),
                                                       content: .meshes([("Cap", Transform(), cap, partMaterial)]), slot: ""))
            }
            // Shells over the face or body (beards).
            for (s, shell) in part.shells.enumerated() {
                guard let p = base.parts.firstIndex(where: { $0.name == shell.part }), let b = base.rig.index(of: shell.bone) else { continue }
                let source = base.parts[p]
                var list: [UInt32] = []
                for t in 0..<source.regions.count where !hidden.contains(source.regions[t]) {
                    let tri = (0..<3).map { source.indices[t * 3 + $0] }
                    let inside = tri.allSatisfy { v in
                        let q = source.vertices[Int(v)].position - map.base[b]
                        return q.x >= shell.min.x && q.y >= shell.min.y && q.z >= shell.min.z && q.x <= shell.max.x && q.y <= shell.max.y && q.z <= shell.max.z
                    }
                    if inside { list += tri }
                }
                guard !list.isEmpty else { continue }
                var g = compact(deformed[p], source.skin, list)
                for v in g.vertices.indices { g.vertices[v].position += g.vertices[v].normal * shell.thickness }
                var m = partMaterial
                m.doubleSided = true
                meshes.append(AssembledMesh(name: "\(slot) \(s)", geometry: g, material: m))
            }
            if let build = part.build {
                attachments.append(AssembledAttachment(name: slot, bone: part.bone, transform: scaled(part.transform, by: scale),
                                                       content: .meshes(geometry(of: build, color: color)), slot: ""))
            } else if !part.asset.isEmpty {
                if let build = meshBuild(part.asset) {
                    attachments.append(AssembledAttachment(name: slot, bone: part.bone, transform: scaled(part.transform, by: scale),
                                                           content: .meshes(geometry(of: build, color: color)), slot: ""))
                } else {
                    attachments.append(AssembledAttachment(name: slot, bone: part.bone, transform: scaled(part.transform, by: scale),
                                                           content: .prefab(part.asset, dye: color.map { [ItemDyeChannel("", $0)] } ?? []), slot: ""))
                }
            }
        }

        // Rigid equipment visuals and weapons.
        let drawn = equipment?.drawn ?? false
        let pt = rig.proportions
        for item in items {
            let path = item.look.visual(race: raceID, body: appearance.body, fallback: item.visual)
            guard !path.isEmpty else { continue }
            let kind = item.slotKind
            var bone = item.bone.isEmpty ? kind.defaultBone : item.bone
            if item.slot == "offHand" { bone = "hand.L" } else if item.slot == "mainHand" { bone = "hand.R" }
            var transform = Transform()
            var held = false
            if let sheath = item.look.sheath ?? ItemSheath.default(for: kind), !drawn, sheath != .none {
                held = true
                let girth = 0.11 * pt.width * pt.height
                switch sheath {
                case .back:
                    bone = "chest"
                    let side: Float = item.slot == "offHand" ? -1 : 1
                    if item.slot == "offHand" {
                        // A shield flat on the back, its face turned out.
                        transform = Transform(position: Vec3(-0.06, 0.12, -(girth + 0.04)),
                                              rotation: Quat(angle: -.pi / 2, axis: Vec3(0, 1, 0)) * Quat(angle: 0.15, axis: Vec3(1, 0, 0)))
                    } else {
                        transform = Transform(position: Vec3(0.1 * side, -0.14, -(girth + 0.06)),
                                              rotation: Quat(angle: .pi + side * 0.45, axis: Vec3(0, 0, 1)))
                    }
                case .hip:
                    bone = "hips"
                    let side: Float = item.slot == "offHand" ? -1 : 1
                    transform = Transform(position: Vec3(side * (0.17 * pt.width * pt.height + 0.07), 0.03, 0.05),
                                          rotation: Quat(angle: 0.4, axis: Vec3(1, 0, 0)) * Quat(angle: side * 0.12, axis: Vec3(0, 0, 1)))
                case .none: break
                }
            } else if ItemSheath.default(for: kind) != nil {
                held = true
            }
            if !held, let b = base.rig.index(of: bone) { transform.scale = Vec3(repeating: map.uniform[b]) }
            if base.rig.index(of: bone) == nil { partProblems.append("\(item.item): no bone '\(bone)'") }
            let name = "equipped \(item.slot)"
            if let build = meshBuild(path) {
                attachments.append(AssembledAttachment(name: name, bone: bone, transform: transform,
                                                       content: .meshes(geometry(of: build, dye: item.look.dye)), slot: item.slot))
            } else {
                attachments.append(AssembledAttachment(name: name, bone: bone, transform: transform, content: .prefab(path, dye: item.look.dye),
                                                       slot: item.slot))
            }
        }

        return CharacterAssembly(rig: rig, meshes: meshes, attachments: attachments, hidden: hidden, hairHidden: hairHidden, appearance: appearance,
                                 seconds: Date().timeIntervalSince(start), problems: partProblems)
    }

    // MARK: Helpers

    static func linear(_ srgb: Vec3) -> Vec4 {
        let c = MeshBuildColor.linear(fromSRGB: pointwiseMin(pointwiseMax(srgb, Vec3(repeating: 0)), Vec3(repeating: 1)))
        return Vec4(c.x, c.y, c.z, 1)
    }

    static func scaled(_ t: Transform, by s: Float) -> Transform {
        Transform(position: t.position * s, rotation: t.rotation, scale: t.scale * s)
    }

    /// The material of a body part: stylized skin (soft scattering, no pores), the eye preset, plain cloth.
    static func material(_ look: CharacterPartLook, color: Vec3) -> MaterialAsset {
        var m = look.material(region: color)
        if look.kind == .skin {
            let lips = look.tint != Vec3(1, 1, 1)
            let preset = MeshBuildSkinPreset.of(lips: lips, stylized: true)
            m.subsurface = MaterialSubsurface(strength: preset.subsurface, radius: preset.radius, falloff: MaterialSubsurface().falloff,
                                              transmission: preset.transmission)
            m.specularLobes = MaterialSpecularLobes(mix: preset.sheen)
            m.detailNormal = nil
            m.roughness = preset.roughness
        }
        return m
    }

    /// The vertices `indices` use, renumbered.
    static func compact(_ vertices: [MeshVertex], _ skin: [SkinInfluence], _ indices: [UInt32]) -> MeshGeometry {
        var remap = [UInt32](repeating: .max, count: vertices.count)
        var out = MeshGeometry(vertices: [], indices: [], skin: [])
        out.indices.reserveCapacity(indices.count)
        for v in indices {
            if remap[Int(v)] == .max {
                remap[Int(v)] = UInt32(out.vertices.count)
                out.vertices.append(vertices[Int(v)])
                out.skin!.append(skin[Int(v)])
            }
            out.indices.append(remap[Int(v)])
        }
        return out
    }

    /// A mesh build's parts as meshes in its space, recolored by `color` (every part) or by dye
    /// channel (parts whose name starts with a channel's name).
    static func geometry(of build: MeshBuild, color: Vec3? = nil, dye: [ItemDyeChannel] = [])
        -> [(name: String, transform: Transform, geometry: MeshGeometry, material: MaterialAsset)] {
        MeshBuildGeometryCache.shared.parts(of: build).map { part in
            var look = part.look
            if let color { look.color = color } else if let channel = dye.first(where: { !$0.name.isEmpty && part.name.lowercased().hasPrefix($0.name.lowercased()) }) {
                look.color = channel.color
            }
            return (part.name, part.transform, part.geometry, MeshBuildImporter.material(for: look, texture: nil))
        }
    }
}

/// Mesh build geometry by build (equal builds share it), for rebuilding characters quickly.
final class MeshBuildGeometryCache: @unchecked Sendable {
    struct Part {
        var name: String
        var transform: Transform
        var geometry: MeshGeometry
        var look: MeshBuildPart
    }
    static let shared = MeshBuildGeometryCache()
    private let lock = NSLock()
    private var entries: [(MeshBuild, [Part])] = []

    /// `file`'s parts; its `include` parts are read with `MeshBuild.includeLoader` (the appearance
    /// system sets it from the project's assets) and the cache is keyed on the build with them
    /// written out, so editing an included file rebuilds what uses it.
    func parts(of file: MeshBuild) -> [Part] {
        let inlined = file.hasIncludes ? file.inliningIncludes() : nil
        let key = inlined?.build ?? file
        lock.lock()
        if let hit = entries.first(where: { $0.0 == key }) { lock.unlock(); return hit.1 }
        lock.unlock()
        let expansion = file.expansion(inlining: inlined)
        let sculpting = expansion.build.gatheringSculpts(sources: expansion.sources)
        let pieces = sculpting.splittingLooks()
        let build = pieces.build
        var firstIndex: [String: Int] = [:]
        for (i, part) in build.parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
        func world(_ i: Int, _ depth: Int = 0) -> Mat4 {
            let part = build.parts[i]
            let local = part.transform.matrix
            guard depth < build.parts.count, !part.parent.isEmpty, let p = firstIndex[part.parent], p != i else { return local }
            return world(p, depth + 1) * local
        }
        var result: [Part] = []
        for (i, part) in build.parts.enumerated() where !sculpting.sculpted.contains(i) {
            guard let geometry = pieces.geometry(i), !geometry.indices.isEmpty else { continue }
            let owner = pieces.pieceOf[i] ?? i
            result.append(Part(name: build.parts[owner].name, transform: Transform(matrix: world(i)), geometry: geometry, look: part))
        }
        lock.lock()
        entries.append((key, result))
        if entries.count > 64 { entries.removeFirst() }
        lock.unlock()
        return result
    }
}
