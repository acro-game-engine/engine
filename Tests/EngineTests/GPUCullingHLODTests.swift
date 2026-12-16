import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineGraphics
@testable import EngineBackends
@testable import EngineAssets
@testable import EngineMeshBuild
@testable import EngineRendering

// Big-world rendering (ACRO_NEEDS 21): GPU frustum and Hi-Z occlusion culling with indirect draws
// (SceneRenderer+GPUCulling.swift, gpu_cull.comp, gpu_cull_hiz.comp), HLOD clusters
// (SceneRenderer+HLOD.swift, RenderPrep+HLOD.swift), draw distances (DrawDistance.swift) and
// octahedral impostors (MeshBuildImpostor.bakeOctahedral, impostor.glsl).

/// `SceneRenderer`'s host for these tests: a 128x96 main view.
@MainActor private final class GPUCullingHLODTestHost: SceneRenderHost {
    let device: RenderDevice
    let quality: RenderQuality
    let debugDraw = DebugDraw()
    let renderSize = (width: 128, height: 96)
    var aspectRatio: Float { 128.0 / 96.0 }
    var clearColor = Vec4(0, 0, 0, 1)
    var clearDepth: Float = 1
    var postProcess: PostProcessSettings?
    let postProcessor: PostProcessor? = nil
    var temporalNoiseFrame: Int?

    init(device: RenderDevice, quality: RenderQuality) {
        self.device = device
        self.quality = quality
    }

    func jittered(_ projection: Mat4) -> Mat4 { projection }
}

@Suite struct GPUCullingHLODTests {
    @Test func hiZPyramidHalvesDownToOneTexel() {
        let layout = HiZLayout(width: 100, height: 37)
        #expect(layout.levels.first! == (50, 19, 0))
        #expect(layout.levels.last!.width == 1 && layout.levels.last!.height == 1)
        for (a, b) in zip(layout.levels, layout.levels.dropFirst()) {
            #expect(b.width == (a.width + 1) / 2 && b.height == (a.height + 1) / 2 && b.offset == a.offset + a.width * a.height)
        }
        #expect(layout.floats == layout.levels.reduce(0) { $0 + $1.width * $1.height })
    }

    @Test func cullParamsPackIntsByBitPattern() {
        let levels = HiZLayout(width: 64, height: 32).levels
        let params = gpuCullParams(viewProjection: .identity, screen: Vec4(64, 32, Float(levels.count), 1), options: Vec4(1, 0, 0, 0),
                                   levels: levels)
        #expect(params.count == 28)
        #expect(params[10] == Vec4(64, 32, Float(levels.count), 1))
        let second = params[13]
        #expect(Int32(bitPattern: second.x.bitPattern) == Int32(levels[1].width))
        #expect(Int32(bitPattern: second.z.bitPattern) == Int32(levels[1].offset))
    }

    @Test func drawDistanceFadesOverItsLastTenth() {
        #expect(DrawDistanceSettings.fade(distance: 50, limit: 100) == 1)
        #expect(DrawDistanceSettings.fade(distance: 90, limit: 100) == 1)
        #expect(DrawDistanceSettings.fade(distance: 100, limit: 100) == 0)
        let mid = DrawDistanceSettings.fade(distance: 95, limit: 100)
        #expect(abs(mid - 0.5) < 1e-4)
        #expect(DrawDistanceSettings.fade(distance: 1e6, limit: .infinity) == 1)
        var settings = DrawDistanceSettings()
        settings.scale = 2
        #expect(DrawDistance(category: .scatter).limit(settings, scale: 0.5) == settings.scatter)
        #expect(DrawDistance(category: .scatter, distance: 33).limit(settings, scale: 0.5) == 33)
        #expect(RenderQuality.low.drawDistanceScale < RenderQuality.high.drawDistanceScale)
    }

    @Test func componentsRoundTripAndDefault() throws {
        let cluster = HLODCluster(distance: 120, hysteresis: 0.2, version: 3)
        #expect(try JSONDecoder().decode(HLODCluster.self, from: JSONEncoder().encode(cluster)) == cluster)
        #expect(try JSONDecoder().decode(HLODCluster.self, from: Data("{}".utf8)) == HLODCluster())
        let distance = DrawDistance(category: .foliage, distance: 40)
        #expect(try JSONDecoder().decode(DrawDistance.self, from: JSONEncoder().encode(distance)) == distance)
        #expect(try JSONDecoder().decode(DrawDistanceSettings.self, from: Data("{}".utf8)) == DrawDistanceSettings())
    }

    @Test func impostorMeshCarriesItsParameters() {
        let mesh = MeshGeometry.octahedralImpostor(center: Vec3(1, 2, 3), radius: 4, grid: 8)
        #expect(mesh.isOctahedralImpostor && !MeshGeometry.cube().isOctahedralImpostor)
        #expect(mesh.indices.count == 6)
        let lo = mesh.vertices.map(\.position).reduce(Vec3(repeating: .infinity)) { pointwiseMin($0, $1) }
        #expect(lo == Vec3(-3, -2, -1), "the bounds hold the whole sphere")
    }

    @Test func meshBuildImpostorKeyDecodes() throws {
        let build = try AssetJSON.decoder().decode(MeshBuild.self, from: Data(#"{"parts":[],"impostor":"crossed"}"#.utf8))
        #expect(build.impostorKind == .crossed)
        #expect(MeshBuild().impostorKind == .octahedral)
        #expect(MeshBuild(impostor: "bogus").impostorKind == .octahedral)
    }

    @Test func octahedralBakeSeesTheModelFromAbove() throws {
        // A red box: every frame sees it, frames looking from above see its top's +y normal.
        let box = MeshGeometry.cube()
        let baked = try #require(MeshBuildImpostor.bakeOctahedral([MeshBuildImpostor.Source(geometry: box, image: nil, tint: Vec3(1, 0, 0), cutoff: nil, leafy: false)],
                                                                  grid: 4, cell: 16))
        #expect(baked.albedo.width == 64 && baked.albedo.height == 64)
        #expect(baked.mesh.isOctahedralImpostor)
        // Frame (column 1, row 1) of 4 looks from near the top; its center texel is covered.
        func texel(_ image: Image, _ x: Int, _ y: Int) -> [UInt8] { Array(image.pixels[(y * image.width + x) * 4..<(y * image.width + x) * 4 + 4]) }
        for k in 0..<16 {
            let center = texel(baked.albedo, (k % 4) * 16 + 8, (k / 4) * 16 + 8)
            #expect(center[3] > 200 && center[0] > center[1], "frame \(k) sees the box: \(center)")
        }
        // The frame straight above (the hemi-octahedron's middle is between frames 5, 6, 9, 10): normal mostly +y.
        let top = texel(baked.normal, 16 + 8, 16 + 8)
        #expect(top[1] > 200, "\(top)")
    }
}

@MainActor @Suite(.serialized) struct GPUCullingHLODGPUTests {
    /// A wall in front of the camera and a grid of cubes behind it; one HLOD cluster of cubes far
    /// to the side; a cube past its draw distance.
    static func world(hlod: Bool) -> World {
        let world = World()
        world.spawn(Transform(rotation: .lookRotation(forward: -normalize(Vec3(0.3, 1, 0.2)))), DirectionalLight(intensity: 2))
        world.spawn(SceneEnvironment(ambientIntensity: 0.3, fogDensity: 0))
        world.spawn(Transform.looking(from: Vec3(0, 1, 10), at: Vec3(0, 1, 0)),
                    Camera(fovY: 60 * .pi / 180, near: 0.1, far: 500, clearColor: Vec4(0.2, 0.3, 0.5, 1)))
        world.spawn(Transform(position: Vec3(0, 1, 6), scale: Vec3(40, 20, 0.5)), MeshRenderer(mesh: .cube))
        for z in 0..<6 {
            for x in -5...5 { world.spawn(Transform(position: Vec3(Float(x) * 2, 1, -Float(z) * 2)), MeshRenderer(mesh: .cube)) }
        }
        let cluster = world.spawn(Transform(position: Vec3(-200, 0, -200)))
        if hlod { world.add(HLODCluster(distance: 50), to: cluster) }
        for k in 0..<9 {
            let cube = world.spawn(Transform(position: Vec3(Float(k % 3) * 2, 1, Float(k / 3) * 2)), MeshRenderer(mesh: .cube))
            _ = world.setParent(cube, to: cluster)
        }
        world.spawn(DrawDistanceSettings())
        let far = world.spawn(Transform(position: Vec3(0, 1, -300)), MeshRenderer(mesh: .cube))
        world.add(DrawDistance(category: .detail), to: far)
        world.propagateTransforms()
        return world
    }

    @Test func occludedCubesAreCulledOnTheGPUAndClustersMerge() throws {
        try TestDevices.forEachBackend { device, frames in
            let host = GPUCullingHLODTestHost(device: device, quality: .high)
            let renderer = try SceneRenderer(device: device, quality: .high)
            let world = Self.world(hlod: true)
            let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 128, height: 96, multisampled: false))
            // The counters are read back a frame or two late.
            for _ in 0..<6 {
                try frames.run { frame in
                    renderer.prepare(world: world, engine: host)
                    renderer.renderShadows(frame: frame)
                    frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                }
                device.waitIdle()
            }
            let w = renderer.prep.worldStats
            #expect(w.hlodClusters == 1 && w.hlodMembersHidden == 9 && w.hlodParts == 1, "\(device.backend): \(w)")
            #expect(w.beyondDrawDistance == 1, "\(device.backend): \(w)")
            guard renderer.supportsGPUCulling else { return }
            let g = renderer.gpuCullingStats
            #expect(g.batches > 0 && g.tested > 0, "\(device.backend): \(g)")
            // Every cube behind the wall is hidden; the wall itself draws.
            #expect(g.occluded >= 60, "\(device.backend): \(g)")
            #expect(g.drawn >= 1 && g.drawn + g.frustumCulled + g.occluded == g.tested, "\(device.backend): \(g)")
        }
    }

    /// mesh_lite.frag draws what mesh.frag draws for the materials and frames it's picked for
    /// (phones' Low quality: no screen-space lighting or contact shadows, one shadow tap), and
    /// isn't picked for the rest.
    @Test func liteShaderKeepsThePicture() throws {
        var pictures: [Bool: [String: [UInt8]]] = [:]
        for lite in [false, true] {
            try TestDevices.forEachBackend { device, frames in
                let host = GPUCullingHLODTestHost(device: device, quality: .low)
                let renderer = try SceneRenderer(device: device, quality: .low)
                renderer.usesLiteShader = lite
                renderer.shadowFilterTaps = 0  // phones' Low: one hardware tap
                let shiny = try renderer.registerMaterial(Material(baseColor: Vec4(0.9, 0.5, 0.2, 1), metallic: 1, roughness: 0.25),
                                                          key: "LiteShaderTests.shiny")
                var tri = Material(baseColor: Vec4(0.3, 0.7, 0.4, 1))
                tri.triplanar = TriplanarMapping(scale: 2, grain: 1)
                let triplanar = try renderer.registerMaterial(tri, key: "LiteShaderTests.triplanar")
                let world = World()
                world.spawn(Transform(rotation: .lookRotation(forward: -normalize(Vec3(0.3, 1, 0.2)))), DirectionalLight(intensity: 2))
                world.spawn(SceneEnvironment(ambientIntensity: 0.3, fogDensity: 0.02))
                world.spawn(Transform.looking(from: Vec3(0, 3, 8), at: Vec3(0, 0, 0)),
                            Camera(fovY: 60 * .pi / 180, near: 0.1, far: 100, clearColor: Vec4(0.2, 0.3, 0.5, 1)))
                world.spawn(Transform(position: Vec3(0, -0.5, 0), scale: Vec3(12, 1, 12)), MeshRenderer(mesh: .cube))
                world.spawn(Transform(position: Vec3(-1.5, 0.8, 0)), MeshRenderer(mesh: .sphere, material: shiny))
                world.spawn(Transform(position: Vec3(1.5, 0.5, 0)), MeshRenderer(mesh: .cube, material: triplanar))
                world.propagateTransforms()
                let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 128, height: 96, multisampled: false))
                var pixels: [UInt8]?
                for _ in 0..<3 {
                    try frames.run { frame in
                        renderer.prepare(world: world, engine: host)
                        renderer.renderShadows(frame: frame)
                        frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                        device.readBack(target) { pixels = $0.pixels }
                    }
                }
                device.waitIdle()
                // The plain materials draw with it; the triplanar one doesn't.
                #expect(renderer.litePipelineCount == (lite ? 1 : 0), "\(device.backend)")
                pictures[lite, default: [:]]["\(device.backend)"] = try #require(pixels)
            }
        }
        for (backend, full) in pictures[false] ?? [:] {
            let lite = try #require(pictures[true]?[backend])
            let different = stride(from: 0, to: full.count, by: 4).filter { i in (0..<3).contains { abs(Int(full[i + $0]) - Int(lite[i + $0])) > 1 } }.count
            #expect(different == 0, "\(backend): \(different) pixels differ with mesh_lite")
        }
    }

    /// Below `minimumInstances` the frame skips GPU culling and draws the CPU's batches.
    @Test func smallScenesSkipGPUCulling() throws {
        try TestDevices.forEachBackend { device, frames in
            let host = GPUCullingHLODTestHost(device: device, quality: .high)
            let renderer = try SceneRenderer(device: device, quality: .high)
            guard renderer.supportsGPUCulling else { return }
            renderer.gpuCulling.minimumInstances = 100_000
            let world = Self.world(hlod: true)
            let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 128, height: 96, multisampled: false))
            try frames.run { frame in
                renderer.prepare(world: world, engine: host)
                renderer.renderShadows(frame: frame)
                frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
            }
            device.waitIdle()
            let g = renderer.gpuCullingStats
            #expect(g.batches == 0 && g.tested == 0 && g.occluders == 0, "\(device.backend): \(g)")
        }
    }

    /// A cluster of turned and scaled octahedral impostors looks the same merged (HLOD) as drawn
    /// one by one: switching to the merged mesh doesn't pop.
    @Test func mergedImpostorsMatchTheMembers() throws {
        let box = MeshBuildImpostor.Source(geometry: .cube(), image: nil, tint: Vec3(0.9, 0.3, 0.2), cutoff: nil, leafy: false)
        let baked = try #require(MeshBuildImpostor.bakeOctahedral([box], grid: 8, cell: 32))
        var pictures: [Bool: [String: [UInt8]]] = [:]
        for merged in [false, true] {
            try TestDevices.forEachBackend { device, frames in
                let host = GPUCullingHLODTestHost(device: device, quality: .high)
                let renderer = try SceneRenderer(device: device, quality: .high)
                renderer.gpuCulling.enabled = false
                var material = Material(texture: try device.makeTexture(image: baked.albedo, srgb: true, generateMipmaps: true),
                                        sampler: SamplerDescriptor(minFilter: .linear, magFilter: .linear, mipFilter: .linear, addressMode: .clampToEdge),
                                        roughness: 0.85, normalTexture: try device.makeTexture(image: baked.normal, srgb: false, generateMipmaps: true),
                                        alphaMode: .mask, alphaCutoff: 0.5, doubleSided: true)
                material.impostor = true
                try renderer.registerMaterial(material, key: "GPUCullingHLODGPUTests.impostor")
                try renderer.registerMesh(baked.mesh, key: "GPUCullingHLODGPUTests.card")
                let world = World()
                world.spawn(Transform(rotation: .lookRotation(forward: -normalize(Vec3(0.3, 1, 0.2)))), DirectionalLight(intensity: 2))
                world.spawn(SceneEnvironment(ambientIntensity: 0.3, fogDensity: 0))
                world.spawn(Transform.looking(from: Vec3(1, 4, 9), at: Vec3(0, 0, 0)),
                            Camera(fovY: 60 * .pi / 180, near: 0.1, far: 100, clearColor: Vec4(0.2, 0.3, 0.5, 1)))
                let cluster = world.spawn(Transform(position: Vec3(-2, 0, -2)))
                if merged { world.add(HLODCluster(distance: 0.01, hysteresis: 0), to: cluster) }
                for k in 0..<9 {
                    let member = world.spawn(Transform(position: Vec3(Float(k % 3) * 2, 0.5, Float(k / 3) * 2),
                                                       rotation: Quat(angle: Float(k) * 0.7, axis: Vec3(0, 1, 0)),
                                                       scale: Vec3(repeating: 0.7 + Float(k) * 0.08)),
                                             MeshRenderer(mesh: MeshHandle("GPUCullingHLODGPUTests.card"),
                                                          material: MaterialHandle("GPUCullingHLODGPUTests.impostor")))
                    _ = world.setParent(member, to: cluster)
                }
                world.propagateTransforms()
                let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 128, height: 96, multisampled: false))
                var pixels: [UInt8]?
                for _ in 0..<3 {
                    try frames.run { frame in
                        renderer.prepare(world: world, engine: host)
                        renderer.renderShadows(frame: frame)
                        frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                        device.readBack(target) { pixels = $0.pixels }
                    }
                }
                device.waitIdle()
                #expect(renderer.prep.worldStats.hlodClusters == (merged ? 1 : 0), "\(device.backend)")
                pictures[merged, default: [:]]["\(device.backend)"] = try #require(pixels)
            }
        }
        for (backend, members) in pictures[false] ?? [:] {
            let proxy = try #require(pictures[true]?[backend])
            let covered = stride(from: 0, to: members.count, by: 4).filter { i in abs(Int(members[i]) - 51) > 20 }.count
            #expect(covered > 200, "\(backend): the impostors show (\(covered) pixels)")
            let different = stride(from: 0, to: members.count, by: 4).filter { i in (0..<3).contains { abs(Int(members[i + $0]) - Int(proxy[i + $0])) > 8 } }.count
            #expect(different <= 4, "\(backend): \(different) pixels differ between the members and the merged mesh")
        }
    }

    @Test func gpuCullingKeepsThePicture() throws {
        var pictures: [Bool: [String: [UInt8]]] = [:]
        for culling in [false, true] {
            try TestDevices.forEachBackend { device, frames in
                let host = GPUCullingHLODTestHost(device: device, quality: .high)
                let renderer = try SceneRenderer(device: device, quality: .high)
                renderer.gpuCulling.enabled = culling
                let world = World()
                world.spawn(Transform(rotation: .lookRotation(forward: -normalize(Vec3(0.3, 1, 0.2)))), DirectionalLight(intensity: 2))
                world.spawn(SceneEnvironment(ambientIntensity: 0.3, fogDensity: 0))
                world.spawn(Transform.looking(from: Vec3(0, 3, 12), at: Vec3(0, 0, 0)),
                            Camera(fovY: 60 * .pi / 180, near: 0.1, far: 100, clearColor: Vec4(0.2, 0.3, 0.5, 1)))
                // Rows of cubes, the nearer rows hiding parts of the farther ones.
                for z in 0..<8 {
                    for x in -6...6 {
                        world.spawn(Transform(position: Vec3(Float(x) * 1.5, 0.5 + Float(z) * 0.3, -Float(z) * 2)), MeshRenderer(mesh: .cube))
                    }
                }
                world.propagateTransforms()
                let target = try device.makeRenderTarget(RenderTargetDescriptor(width: 128, height: 96, multisampled: false))
                var pixels: [UInt8]?
                for _ in 0..<3 {
                    try frames.run { frame in
                        renderer.prepare(world: world, engine: host)
                        renderer.renderShadows(frame: frame)
                        frame.renderPass(into: target, clearColor: host.clearColor) { pass in renderer.draw(pass) }
                        device.readBack(target) { pixels = $0.pixels }
                    }
                }
                device.waitIdle()
                pictures[culling, default: [:]]["\(device.backend)"] = try #require(pixels)
            }
        }
        for (backend, off) in pictures[false] ?? [:] {
            let on = try #require(pictures[true]?[backend])
            let different = stride(from: 0, to: off.count, by: 4).filter { i in (0..<3).contains { abs(Int(off[i + $0]) - Int(on[i + $0])) > 8 } }.count
            #expect(different == 0, "\(backend): \(different) pixels differ with GPU culling")
        }
    }
}
