import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineAssets
@testable import EngineMeshBuild

// Triplanar looks (`TriplanarMapping` in Material.swift, mesh_surface.glsl's triplanarSetup):
// which mesh build parts get it, and that its projections match the box projection's UVs.

@MainActor private func importTriplanarBuild(_ build: MeshBuild, _ body: (AssetDatabase, AssetID) throws -> Void) throws {
    let url = FileManager.default.temporaryDirectory.appendingPathComponent("MeshBuildTriplanarTests-\(UUID().uuidString)", isDirectory: true)
    let project = try Project.create(at: url, name: "MeshBuildTriplanar")
    defer { try? FileManager.default.removeItem(at: project.root) }
    let database = AssetDatabase(project: project)
    let id = try database.createMeshBuild(build, at: "Models/model.meshbuild")
    database.refreshAsync()
    database.waitForAll()
    try body(database, id)
}

private func triplanarNode(_ name: String, in nodes: [PrefabNode]) -> PrefabNode? {
    for n in nodes {
        if n.name == name { return n }
        if let found = triplanarNode(name, in: n.children) { return found }
    }
    return nil
}

/// mesh_surface.glsl's triplanarUV0/1/2 (projection along `axis`) for `mapping`, in tiles.
private func shaderUV(_ mapping: TriplanarMapping, _ p: Vec3, axis: Int) -> Vec2 {
    let s = mapping.packed
    let q = p * s.x
    let grain = s.y
    let uv: Vec2 = switch axis {
    case 0: grain > 0.5 && grain < 1.5 ? Vec2(q.y, q.z) : Vec2(q.z, -q.y)
    case 1: grain > 1.5 ? Vec2(q.z, q.x) : Vec2(q.x, q.z)
    default: grain > 0.5 && grain < 1.5 ? Vec2(q.y, q.x) : Vec2(q.x, -q.y)
    }
    return uv + Vec2(s.z, s.w)
}

@Suite(.serialized) struct MeshBuildTriplanarTests {
    /// On flat faces the shader's single projection lands exactly where the box projection put
    /// the mesh's UVs, for every grain axis: flat faces look as they did.
    @Test func shaderProjectionsMatchTheBoxProjectedUVs() throws {
        for grain in [MeshBuildAxis.x, .y, .z] {
            var part = MeshBuildPart(name: "Beam", size: Vec3(0.7, 0.4, 1.3), look: "planks")
            part.grain = grain
            part.lookScale = 0.8
            var ignored: [String] = []
            let geometry = try #require(part.geometry(warnings: &ignored))
            let projected = part.applyingLookUVs(to: geometry)
            let mapping = try #require(part.triplanarMapping)
            #expect(mapping.grain == grain.index && mapping.scale == 0.8)
            for v in projected.vertices {
                let n = v.normal
                let a = Vec3(abs(n.x), abs(n.y), abs(n.z))
                let axis = a.x >= a.y && a.x >= a.z ? 0 : a.y >= a.z ? 1 : 2
                let uv = shaderUV(mapping, v.position, axis: axis)
                #expect(abs(uv.x - v.uv.x) < 1e-4 && abs(uv.y - v.uv.y) < 1e-4, "grain \(grain), axis \(axis): \(uv) vs \(v.uv)")
            }
        }
    }

    @Test func packedUniformsAndFiles() throws {
        let mapping = TriplanarMapping(scale: 0.5, grain: 2, offset: Vec2(0.25, 0.75))
        #expect(mapping.packed == Vec4(2, 2, 0.25, 0.75))
        #expect(TriplanarMapping(scale: 0, grain: 7).packed == Vec4(1, 2, 0, 0), "bad scales fall back to 1 m, grain clamps")
        var asset = MaterialAsset()
        #expect(asset.material(textures: { _ in nil }).triplanar == nil)
        asset.triplanar = mapping
        #expect(asset.material(textures: { _ in nil }).triplanar == mapping)
        let data = try JSONEncoder().encode(asset)
        #expect(try JSONDecoder().decode(MaterialAsset.self, from: data).triplanar == mapping)
        #expect(!String(decoding: try JSONEncoder().encode(MaterialAsset()), as: UTF8.self).contains("triplanar"))
    }

    /// Box-projected look parts (bevels, extrusions, sculpts, lofts, sweeps, spheres) get it; parts
    /// whose UVs wrap cleanly (cylinders, cones, tubes, lathes without bevel or deform), leaf looks, `material` assets and look-less parts don't.
    @MainActor @Test func importerSetsItOnBoxProjectedLooksOnly() throws {
        var sweep = MeshBuildPart(name: "Pipe", look: "brick")
        sweep.shape = .sweep
        sweep.path = [Vec3(0, 0, 0), Vec3(0, 0.5, 0), Vec3(0.3, 0.7, 0)]
        var loft = MeshBuildPart(name: "Bottle", position: Vec3(2, 0, 0), look: "planks")
        loft.shape = .loft
        loft.sections = [MeshBuildSection(at: 0, size: Vec2(0.4, 0.3)), MeshBuildSection(at: 0.5, size: Vec2(0.3, 0.3))]
        var sphere = MeshBuildPart(name: "Ball", position: Vec3(-2, 0.5, 0), look: "brick")
        sphere.shape = .sphere
        var post = MeshBuildPart(name: "Post", position: Vec3(-1, 0.5, 0), look: "wood")
        post.shape = .cylinder
        var vase = MeshBuildPart(name: "Vase", position: Vec3(-1, 0, 1), look: "ceramic")
        vase.shape = .lathe
        vase.profile = [Vec2(0, 0), Vec2(0.2, 0), Vec2(0.25, 0.3), Vec2(0.1, 0.5)]
        var bevelled = MeshBuildPart(name: "Drum", position: Vec3(1, 0.5, 1), look: "wood")
        bevelled.shape = .cylinder
        bevelled.bevel = 0.05
        var crate = MeshBuildPart(name: "Crate", position: Vec3(1, 0.5, 0), size: Vec3(0.6, 0.6, 0.6), look: "paintedMetal", wear: 0.8)
        crate.bevel = 0.05
        let plain = MeshBuildPart(name: "Plain", position: Vec3(0, 0.5, 2))
        var sculpt = MeshBuildPart(name: "Rock", position: Vec3(0, 0.5, -2), look: "stone")
        sculpt.shape = .sculpt
        let child = MeshBuildPart(name: "Lump", parent: "Rock", size: Vec3(0.6, 0.5, 0.6))
        try importTriplanarBuild(MeshBuild(parts: [sweep, loft, sphere, post, vase, bevelled, crate, plain, sculpt, child])) { database, id in
            let prefab = try #require(database.prefab(AssetReference(id)))
            @MainActor func material(_ name: String) throws -> MaterialAsset {
                let node = try #require(triplanarNode(name, in: prefab.roots), "\(name)")
                return try #require(node.material.flatMap { database.material($0) }, "\(name)")
            }
            for (name, part) in [("Pipe", sweep), ("Bottle", loft), ("Ball", sphere), ("Crate", crate), ("Rock", sculpt), ("Drum", bevelled)] {
                let mapping = try #require(try material(name).triplanar, "\(name)")
                #expect(mapping == part.triplanarMapping, "\(name)")
            }
            #expect(try material("Crate").edgeWear != nil, "edge wear stays on")
            #expect(try material("Post").triplanar == nil)
            #expect(try material("Vase").triplanar == nil)
            #expect(try material("Plain").triplanar == nil)
        }
    }
}
