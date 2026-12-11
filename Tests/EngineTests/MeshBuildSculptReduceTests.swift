import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Game-ready sculpts: `simplify` (MeshBuildSimplify.swift), detail levels and `bake`
// (MeshBuildSculptReduce.swift, MeshBuildAtlas.swift, MeshBuildBake.swift).

private func gathered(_ parts: [MeshBuildPart]) -> MeshBuildSculpting { MeshBuild(parts: parts).gatheringSculpts() }

/// FNV-1a over every vertex's position, normal, UV and paint bits and every index.
private func digest(_ g: MeshGeometry?) -> UInt64 {
    var h: UInt64 = 0xcbf2_9ce4_8422_2325
    func mix(_ x: UInt32) { h = (h ^ UInt64(x)) &* 0x100_0000_01b3 }
    guard let g else { mix(0xdead); return h }
    for v in g.vertices {
        for f in [v.position.x, v.position.y, v.position.z, v.normal.x, v.normal.y, v.normal.z, v.uv.x, v.uv.y] { mix(f.bitPattern) }
    }
    for p in g.paint ?? [] { for f in [p.color.x, p.color.y, p.color.z, p.color.w, p.surface.x, p.surface.y] { mix(f.bitPattern) } }
    for i in g.indices { mix(i) }
    return h
}

/// A carved block: a box with a notch and a hole cut out (flat faces and crisp edges).
private func carvedBlock(simplify: MeshBuildSimplify? = nil, bake: MeshBuildBake? = nil, resolution: Int = 48) -> [MeshBuildPart] {
    var sculpt = MeshBuildPart(name: "MeshBuildSculptReduceTests Block", shape: .sculpt, color: Vec3(0.6, 0.6, 0.6))
    sculpt.resolution = resolution
    sculpt.simplify = simplify
    sculpt.bake = bake
    var notch = MeshBuildPart(name: "MeshBuildSculptReduceTests Notch", shape: .box, parent: sculpt.name, position: Vec3(0.3, 0.3, 0),
                              size: Vec3(0.4, 0.3, 1))
    notch.blend = .subtract
    var hole = MeshBuildPart(name: "MeshBuildSculptReduceTests Hole", shape: .cylinder, parent: sculpt.name, position: Vec3(-0.2, 0, 0),
                             rotation: Vec3(90, 0, 0), size: Vec3(0.25, 1, 0.25))
    hole.blend = .subtract
    hole.smooth = 0.02
    return [sculpt, MeshBuildPart(name: "MeshBuildSculptReduceTests Box", parent: sculpt.name, size: Vec3(1, 0.6, 0.6)), notch, hole]
}

/// A gray box with a blue ball melted onto its top, a look each (blending over the band).
private func twoLooks(simplify: MeshBuildSimplify? = nil, smooth: Float = 0.08) -> [MeshBuildPart] {
    var sculpt = MeshBuildPart(name: "MeshBuildSculptReduceTests Sculpt", shape: .sculpt, color: Vec3(0.8, 0.8, 0.8))
    sculpt.simplify = simplify
    var ball = MeshBuildPart(name: "MeshBuildSculptReduceTests Ball", shape: .sphere, parent: sculpt.name, position: Vec3(0, 0.45, 0),
                             size: Vec3(0.6, 0.6, 0.6), color: Vec3(0.1, 0.2, 0.9))
    ball.smooth = smooth
    return [sculpt, MeshBuildPart(name: "MeshBuildSculptReduceTests Body", shape: .box, parent: sculpt.name, size: Vec3(1, 0.6, 0.8),
                                  color: Vec3(0.9, 0.1, 0.1)), ball]
}

private func sculptGeometry(_ parts: [MeshBuildPart]) -> MeshGeometry? {
    let sculpting = gathered(parts)
    return sculpting.build.parts[0].geometry()
}

/// Points on every triangle: its corners' midpoints and its center.
private func samples(_ g: MeshGeometry) -> [Vec3] {
    var out: [Vec3] = []
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let a = g.vertices[Int(g.indices[t])].position, b = g.vertices[Int(g.indices[t + 1])].position
        let c = g.vertices[Int(g.indices[t + 2])].position
        out += [(a + b) / 2, (b + c) / 2, (c + a) / 2, (a + b + c) / 3]
    }
    return out
}

private func area(_ g: MeshGeometry) -> Float {
    var sum: Float = 0
    for t in stride(from: 0, to: g.indices.count, by: 3) {
        let a = g.vertices[Int(g.indices[t])].position, b = g.vertices[Int(g.indices[t + 1])].position
        let c = g.vertices[Int(g.indices[t + 2])].position
        sum += length(cross(b - a, c - a)) / 2
    }
    return sum
}

@Suite(.serialized) struct MeshBuildSculptReduceTests {
    @Test func keysAreOptionalAndRoundTrip() throws {
        let json = #"{"name":"S","shape":"sculpt","simplify":true,"bake":{"textureSize":512}}"#
        let part = try JSONDecoder().decode(MeshBuildPart.self, from: Data(json.utf8))
        #expect(part.simplify == MeshBuildSimplify())
        #expect(part.bake == MeshBuildBake(textureSize: 512))
        let encoded = String(decoding: try JSONEncoder().encode(part), as: UTF8.self)
        #expect(encoded.contains(#""simplify":true"#))
        #expect(encoded.contains(#""textureSize":512"#))
        let plain = try JSONDecoder().decode(MeshBuildPart.self, from: Data(#"{"name":"S","shape":"sculpt"}"#.utf8))
        #expect(plain.simplify == nil && plain.bake == nil)
        let written = String(decoding: try JSONEncoder().encode(plain), as: UTF8.self)
        #expect(!written.contains("simplify") && !written.contains("bake"), "files without the keys are written without them")
        let object = try JSONDecoder().decode(MeshBuildPart.self, from: Data(#"{"shape":"sculpt","simplify":{"ratio":0.3,"tolerance":0.002}}"#.utf8))
        #expect(object.simplify == MeshBuildSimplify(ratio: 0.3, tolerance: 0.002))
        #expect(MeshBuildBake(textureSize: 1000).effectiveTextureSize == 512 && MeshBuildBake().effectiveTextureSize == 512)
        var odd = MeshBuildPart(name: "Box", shape: .box)
        odd.simplify = MeshBuildSimplify()
        #expect(odd.fieldWarnings.contains { $0.contains("simplify is only used by sculpt parts") })
        // The material flag is only written when set.
        var material = MaterialAsset()
        #expect(!String(decoding: try JSONEncoder().encode(material), as: UTF8.self).contains("bakedSurface"))
        material.bakedSurface = true
        let back = try JSONDecoder().decode(MaterialAsset.self, from: try JSONEncoder().encode(material))
        #expect(back.bakedSurface)
    }

    /// Files without the keys mesh exactly as before (the digest was taken before the change).
    @Test func sculptsWithoutTheKeysBuildByteIdentically() {
        MeshBuildSculptCache.shared.removeAll()
        var h: UInt64 = 0xcbf2_9ce4_8422_2325
        for parts in [carvedBlock(), twoLooks(), twoLooks(smooth: 0)] {
            for (i, part) in gathered(parts).splittingLooks(blending: true).build.parts.enumerated() {
                h = (h ^ digest(gathered(parts).splittingLooks(blending: true).geometry(i))) &* 0x100_0000_01b3
                _ = part
            }
        }
        print("MeshBuildSculptReduceTests digest: \(String(h, radix: 16))")
        // Exact float bits differ between Apple's and Linux's libm, so the golden value is macOS's.
        #if os(macOS)
        #expect(String(h, radix: 16) == "13b263ac488d8f07")
        #endif
    }

    @Test func simplifyCollapsesFlatFacesWithinTheTolerance() throws {
        MeshBuildSculptCache.shared.removeAll()
        let full = try #require(sculptGeometry(carvedBlock()))
        let tolerance: Float = 0.003
        let low = try #require(sculptGeometry(carvedBlock(simplify: MeshBuildSimplify(tolerance: tolerance))))
        let before = full.indices.count / 3, after = low.indices.count / 3
        #expect(after * 4 < before, "\(before) → \(after) triangles")
        // Every point of the low mesh is within the tolerance of the full one (and so is the silhouette).
        let field = try #require(MeshDistanceField(full))
        let cell: Float = 1.0 / 48
        var worst: Float = 0
        for p in samples(low) { worst = max(worst, abs(field.distance(p.x, p.y, p.z))) }
        #expect(worst <= tolerance + cell * 0.15, "worst \(worst) m")
        // Same box, same area (no holes or flaps).
        #expect(abs(area(low) - area(full)) < area(full) * 0.01)
        #expect(length(low.bounds.halfExtent - full.bounds.halfExtent) < tolerance)
        // Hard edges stay hard: no corner's normal is far from its face (the 40° split's groups average to within ~60°).
        let cosSplit = cosf(60 * .pi / 180)
        for t in stride(from: 0, to: low.indices.count, by: 3) {
            let a = low.vertices[Int(low.indices[t])], b = low.vertices[Int(low.indices[t + 1])], c = low.vertices[Int(low.indices[t + 2])]
            let f = normalize(cross(b.position - a.position, c.position - a.position))
            for v in [a, b, c] { #expect(dot(v.normal, f) >= cosSplit) }
        }
    }

    @Test func targetsStopAtTheirCount() throws {
        MeshBuildSculptCache.shared.removeAll()
        let full = try #require(sculptGeometry(carvedBlock()))
        let ratio = try #require(sculptGeometry(carvedBlock(simplify: MeshBuildSimplify(ratio: 0.3, tolerance: 0.05))))
        let count = full.indices.count / 3
        #expect(ratio.indices.count / 3 <= count * 3 / 10 + 8 && ratio.indices.count / 3 >= count / 10)
        let exact = try #require(sculptGeometry(carvedBlock(simplify: MeshBuildSimplify(triangles: 600, tolerance: 0.05))))
        #expect(abs(exact.indices.count / 3 - 600) <= 12)
    }

    @Test func looksKeepTheirCutsAndBlendBands() throws {
        MeshBuildSculptCache.shared.removeAll()
        let full = gathered(twoLooks()).splittingLooks(blending: true)
        let low = gathered(twoLooks(simplify: MeshBuildSimplify(tolerance: 0.004))).splittingLooks(blending: true)
        #expect(full.build.parts.count == low.build.parts.count)
        for i in full.build.parts.indices where full.pieceOf[i] != nil {
            let f = try #require(full.geometry(i)), l = try #require(low.geometry(i))
            // Each look covers the same surface.
            #expect(abs(area(l) - area(f)) < area(f) * 0.02, "\(full.build.parts[i].name)")
            // Every painted vertex of the band (weights mixing two looks) is still there with its weights.
            guard let fp = f.paint, let lp = l.paint else { continue }
            func band(_ g: MeshGeometry, _ paint: [VertexPaint]) -> Set<SIMD3<UInt32>> {
                Set(g.vertices.indices.filter { v in
                    (0..<2).allSatisfy { MeshBuildSculptBlend.weight(paint[v], group: $0) > 0.001 }
                }.map { v in
                    let p = g.vertices[v].position
                    return SIMD3(p.x.bitPattern, p.y.bitPattern, p.z.bitPattern)
                })
            }
            #expect(band(f, fp) == band(l, lp))
            #expect(!band(f, fp).isEmpty)
        }
        let fullCount = full.build.parts.indices.compactMap { full.geometry($0) }.reduce(0) { $0 + $1.indices.count }
        let lowCount = low.build.parts.indices.compactMap { low.geometry($0) }.reduce(0) { $0 + $1.indices.count }
        #expect(lowCount * 2 < fullCount, "\(fullCount / 3) → \(lowCount / 3) triangles")
        // A sharp cut (smooth 0, no band) keeps the two looks' areas too.
        let sharpFull = gathered(twoLooks(smooth: 0)).splittingLooks(blending: true)
        let sharpLow = gathered(twoLooks(simplify: MeshBuildSimplify(tolerance: 0.004), smooth: 0)).splittingLooks(blending: true)
        for i in sharpFull.build.parts.indices where sharpFull.pieceOf[i] != nil {
            let f = try #require(sharpFull.geometry(i)), l = try #require(sharpLow.geometry(i))
            #expect(abs(area(l) - area(f)) < area(f) * 0.02)
        }
    }

    @Test func detailLevelsGetCoarser() throws {
        MeshBuildSculptCache.shared.removeAll()
        let pieces = gathered(twoLooks(simplify: MeshBuildSimplify())).splittingLooks(blending: true, detailLevels: true)
        var full = 0, level1 = 0, level2 = 0
        for i in pieces.build.parts.indices where pieces.pieceOf[i] != nil && !pieces.layers.contains(i) {
            let levels = try #require(pieces.levelMeshes[i])
            let g = try #require(pieces.geometry(i))
            #expect(levels.count == 2)
            // A flat piece may already be as coarse as it gets (its blend band keeps every vertex).
            #expect(levels[0].indices.count <= g.indices.count && levels[1].indices.count <= levels[0].indices.count)
            full += g.indices.count
            level1 += levels[0].indices.count
            level2 += levels[1].indices.count
        }
        #expect(level1 < full && level2 < level1, "\(full / 3) → \(level1 / 3) → \(level2 / 3)")
    }

    @Test func atlasChartsDontOverlap() throws {
        MeshBuildSculptCache.shared.removeAll()
        let baked = try #require(sculptGeometry(carvedBlock(bake: MeshBuildBake(textureSize: 256))))
        let full = try #require(sculptGeometry(carvedBlock()))
        #expect(baked.indices.count * 5 < full.indices.count, "the bake decimates hard")
        // Every UV in the texture, every texel center covered at most once.
        let size = 256
        var covered = [UInt8](repeating: 0, count: size * size)
        var overlaps = 0
        for v in baked.vertices { #expect(v.uv.x >= 0 && v.uv.x <= 1 && v.uv.y >= 0 && v.uv.y <= 1) }
        for t in stride(from: 0, to: baked.indices.count, by: 3) {
            let uv = (0..<3).map { baked.vertices[Int(baked.indices[t + $0])].uv * Float(size) }
            let e1 = uv[1] - uv[0], e2 = uv[2] - uv[0]
            let det = e1.x * e2.y - e1.y * e2.x
            guard abs(det) > 1e-9 else { continue }
            for y in 0..<size {
                for x in 0..<size {
                    let p = Vec2(Float(x) + 0.5, Float(y) + 0.5) - uv[0]
                    let b1 = (p.x * e2.y - p.y * e2.x) / det, b2 = (e1.x * p.y - e1.y * p.x) / det
                    guard b1 > 1e-4, b2 > 1e-4, b1 + b2 < 1 - 1e-4 else { continue }
                    if covered[y * size + x] != 0 { overlaps += 1 }
                    covered[y * size + x] = 1
                }
            }
        }
        let used = covered.reduce(0) { $0 + Int($1) }
        #expect(overlaps == 0)
        #expect(used > size * size / 4, "the charts fill a good part of the texture (\(used) texels)")
    }

    @MainActor @Test func bakeImportsATextureUnderTheLook() throws {
        MeshBuildSculptCache.shared.removeAll()
        var parts = carvedBlock(bake: MeshBuildBake(textureSize: 256))
        parts[0].look = "stone"
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildSculptReduceTests-\(UUID().uuidString)", isDirectory: true)
        let project = try Project.create(at: url, name: "Bake")
        defer { try? FileManager.default.removeItem(at: project.root) }
        let database = AssetDatabase(project: project)
        let id = try database.createMeshBuild(MeshBuild(parts: parts, ao: true), at: "Models/block.meshbuild")
        database.refreshAsync()
        database.waitForAll()
        let result = database.reimport(id)
        #expect(result.warnings.isEmpty, "\(result.warnings)")
        let imported = try #require(database.asset(id))
        let materials = imported.objects.compactMap { sub -> MaterialAsset? in if case .material(let m) = sub.value { m } else { nil } }
        let material = try #require(materials.first)
        #expect(material.bakedSurface && material.triplanar != nil, "the look stays triplanar over the baked surface")
        let baked = try #require(material.occlusionTexture)
        let texture = try #require(imported.objects.first { baked.subAsset == $0.id }.flatMap { sub -> TextureAsset? in
            if case .texture(let t) = sub.value { t } else { nil }
        })
        let pixels = texture.image.pixels
        // Flat faces bake to the low mesh's own normal; edges and the hole's rounded rim don't.
        var flat = 0, total = 0, dark = 0
        for i in stride(from: 0, to: pixels.count, by: 4) {
            total += 1
            if abs(Int(pixels[i]) - 128) < 8 && abs(Int(pixels[i + 1]) - 128) < 8 && pixels[i + 2] > 245 { flat += 1 }
            if pixels[i + 3] < 200 { dark += 1 }
        }
        #expect(flat > total / 2, "\(flat) of \(total) texels are flat")
        #expect(dark > 0, "the notch's inside corner is occluded")
        // The low mesh: atlas UVs, vertex occlusion moved into the texture.
        let meshes = imported.objects.compactMap { sub -> MeshGeometry? in if case .mesh(let g) = sub.value { g } else { nil } }
        let mesh = try #require(meshes.first)
        #expect(mesh.vertices.allSatisfy { abs(abs($0.tangent.w) - 1) < 1e-6 })
    }
}
