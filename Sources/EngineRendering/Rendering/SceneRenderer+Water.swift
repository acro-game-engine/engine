#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

/// `SceneRenderer`'s water (Roadmap 5A; the model is EngineScene's `WaterBody` and `world.water`).
///
/// A frame whose world has `WaterBody`s takes up to four visible bodies (priority, then distance)
/// and draws each as a mesh moved by its Gerstner waves (water.vert): a ring grid around the
/// camera for an ocean, a grid over a lake's box, a strip along a river.
///
/// The game camera (`prepare`) renders the water as a post-processing pass (water_composite.frag)
/// when the host has a post-processor: before the screen pass, the meshes go into a depth pass
/// and an info pass (body and flow per pixel, water_info.frag); after it, the pass shades every
/// pixel where the water is nearer than the depth prepass, with refraction, absorption by depth,
/// screen-space reflections over the probes and sky, the sun's glint and shore and crest foam. It
/// runs after volumetric fog and aerial perspective and before the weather's screen effects.
///
/// Everywhere else (`renderView`: the editor's views and previews, and hosts without
/// post-processing) the meshes are drawn in the scene pass after the transparent batches,
/// blended (water_forward.frag): waves, reflections, glint and crest foam, but no refraction,
/// screen-space reflections or shore foam. Without `WaterBody`s nothing here runs.
final class WaterRenderState {
    /// This frame's bodies (at most `maxBodies`) and their packed uniforms (`WaterUniforms`).
    var bodies: [ResolvedWaterBody] = []
    var draws: [WaterDraw] = []
    var meshes: [Entity: WaterMeshBuffers] = [:]
    var ocean: WaterMeshBuffers?
    /// The main view's uniforms, and whether the post pass draws it this frame.
    var mainUniforms: [Vec4]?
    var post = false
    var postSetup: (viewProjection: Mat4, eye: Vec3, reversedZ: Bool, size: (width: Int, height: Int))?
    var sceneDepth: GPUTexture?
    var waterDepth: GPUTexture?
    var infoTarget: GPURenderTarget?
    var compositeTarget: GPURenderTarget?
    var depthPipelines: [Bool: RenderPipeline] = [:]
    var infoPipelines: [Bool: RenderPipeline] = [:]
    var forwardPipelines: [Bool: RenderPipeline] = [:]
    var compositePipeline: RenderPipeline?
    var sampler: GPUSampler?
    var failed: Set<String> = []
    var time: Float = 0
    /// Drawn this frame (tests): by the post pass, and in the scene pass.
    var composited = false
    var drewForward = false

    static let maxBodies = 4
    /// Vec4s in `WaterUniforms`: two matrices, eye, info, 4 bodies × 8, 32 waves × 2.
    static let uniformCount = 8 + 2 + maxBodies * 8 + 64
}

/// One water mesh draw: buffers, body space → world and the body's index in the uniforms.
struct WaterDraw {
    var mesh: WaterMeshBuffers
    var model: Mat4
    var body: Int
}

/// Push constants of water.vert (`Draw`).
struct WaterDrawConstants: BitwiseCopyable {
    var model: Mat4
    var params: Vec4
}

/// A water mesh on the GPU and what it was built from.
final class WaterMeshBuffers {
    let vertices: GPUBuffer
    let indices: GPUBuffer
    let indexCount: Int
    let key: WaterMeshKey

    init(vertices: GPUBuffer, indices: GPUBuffer, indexCount: Int, key: WaterMeshKey) {
        self.vertices = vertices
        self.indices = indices
        self.indexCount = indexCount
        self.key = key
    }
}

enum WaterMeshKey: Equatable {
    case ocean
    case box(size: Vec2, cell: Float)
    case river(points: [Vec3], width: Float, flow: Float)
}

/// water.vert's vertex: position (body space; rivers world space) and flow (xy, m/s world XZ).
struct WaterVertex: BitwiseCopyable {
    var position: Vec3
    var extra: Vec4

    static let layout = VertexLayout(stride: MemoryLayout<WaterVertex>.stride, attributes: [
        VertexAttribute(location: 0, format: .float3, offset: 0),
        VertexAttribute(location: 1, format: .float4, offset: MemoryLayout<WaterVertex>.offset(of: \.extra)!),
    ])
}

/// CPU mesh builders (also used by tests).
enum WaterMeshBuilder {
    /// Rings around the origin: dense near the camera, growing outward to 20 km.
    static func ocean(segments: Int = 128, rings: Int = 96, firstSpacing: Float = 0.4, growth: Float = 1.065) -> ([WaterVertex], [UInt32]) {
        var radii: [Float] = [0]
        var r: Float = 0, step = firstSpacing
        for _ in 0..<rings {
            r += step
            step *= growth
            radii.append(r)
        }
        radii.append(max(r * 2, 20_000))
        var vertices: [WaterVertex] = [WaterVertex(position: .zero, extra: .zero)]
        for radius in radii.dropFirst() {
            for s in 0..<segments {
                let a = Float(s) / Float(segments) * 2 * .pi
                vertices.append(WaterVertex(position: Vec3(cosf(a) * radius, 0, sinf(a) * radius), extra: .zero))
            }
        }
        var indices: [UInt32] = []
        let n = UInt32(segments)
        for s in 0..<n {
            indices += [0, 1 + (s + 1) % n, 1 + s]
        }
        for ring in 0..<UInt32(radii.count - 2) {
            let a = 1 + ring * n, b = a + n
            for s in 0..<n {
                let s1 = (s + 1) % n
                indices += [a + s, a + s1, b + s, a + s1, b + s1, b + s]
            }
        }
        return (vertices, indices)
    }

    /// A grid over a `size` rectangle centered on the origin with cells about `cell` meters.
    static func box(size: Vec2, cell: Float) -> ([WaterVertex], [UInt32]) {
        let nx = max(1, min(Int((size.x / cell).rounded(.up)), 256)), nz = max(1, min(Int((size.y / cell).rounded(.up)), 256))
        var vertices: [WaterVertex] = []
        vertices.reserveCapacity((nx + 1) * (nz + 1))
        for j in 0...nz {
            for i in 0...nx {
                vertices.append(WaterVertex(position: Vec3((Float(i) / Float(nx) - 0.5) * size.x, 0, (Float(j) / Float(nz) - 0.5) * size.y),
                                            extra: .zero))
            }
        }
        var indices: [UInt32] = []
        let row = UInt32(nx + 1)
        for j in 0..<UInt32(nz) {
            for i in 0..<UInt32(nx) {
                let a = j * row + i, b = a + row
                indices += [a, b, a + 1, a + 1, b, b + 1]
            }
        }
        return (vertices, indices)
    }

    /// A strip `width` wide along `points` (world space), about a meter per row, eight cells
    /// across, with the flow (`speed` m/s along the centerline) in each vertex.
    static func river(points: [Vec3], width: Float, speed: Float) -> ([WaterVertex], [UInt32]) {
        guard points.count >= 2 else { return ([], []) }
        // Rows: the centerline resampled about every meter (at least four per segment).
        var rows: [(p: Vec3, tangent: Vec3)] = []
        for i in 0..<(points.count - 1) {
            let a = points[i], b = points[i + 1]
            let d = b - a
            let steps = max(4, Int(length(d).rounded(.up)))
            for s in 0..<steps { rows.append((a + d * (Float(s) / Float(steps)), .zero)) }
        }
        rows.append((points[points.count - 1], .zero))
        for i in rows.indices {
            let prev = rows[max(i - 1, 0)].p, next = rows[min(i + 1, rows.count - 1)].p
            var t = next - prev
            t.y = 0
            rows[i].tangent = length(t) > 1e-5 ? normalize(t) : Vec3(1, 0, 0)
        }
        let across = 8
        var vertices: [WaterVertex] = []
        for row in rows {
            let right = Vec3(-row.tangent.z, 0, row.tangent.x)
            let flow = Vec2(row.tangent.x, row.tangent.z) * speed
            for k in 0...across {
                let f = Float(k) / Float(across) - 0.5
                // The current is fastest mid-stream.
                let profile = 1 - 4 * f * f * 0.6
                vertices.append(WaterVertex(position: row.p + right * (f * width), extra: Vec4(flow.x * profile, flow.y * profile, abs(f) * 2, 0)))
            }
        }
        var indices: [UInt32] = []
        let stride = UInt32(across + 1)
        for r in 0..<UInt32(rows.count - 1) {
            for k in 0..<UInt32(across) {
                let a = r * stride + k, b = a + stride
                indices += [a, a + 1, b, a + 1, b + 1, b]
            }
        }
        return (vertices, indices)
    }
}

extension SceneRenderer {
    // MARK: - Bodies and uniforms

    /// Finds this frame's visible bodies around `eye` (at most `maxBodies`) and builds their draws.
    func gatherWater(world: World, eye: Vec3, frustum: Frustum?) {
        let state = waterState
        state.bodies = []
        state.draws = []
        state.mainUniforms = nil
        state.post = false
        state.postSetup = nil
        state.composited = false
        state.drewForward = false
        guard world.existingStore(WaterBody.self) != nil else { return }
        let node = world.water
        if !node.readsFiles, let assets { world.useWaterAssets { [weak assets] in assets } }
        state.time = node.time
        var candidates: [(ResolvedWaterBody, Float)] = []
        for body in node.bodies() {
            guard let (center, half) = Self.waterBounds(body) else { continue }
            if let frustum, body.body.shape != .ocean, !frustum.intersects(center: center, halfExtent: half) { continue }
            let d = body.body.shape == .ocean ? 0 : length(Vec3(max(abs(eye.x - center.x) - half.x, 0), max(abs(eye.y - center.y) - half.y, 0),
                                                              max(abs(eye.z - center.z) - half.z, 0)))
            candidates.append((body, d))
        }
        candidates.sort { $0.0.body.priority != $1.0.body.priority ? $0.0.body.priority > $1.0.body.priority : $0.1 < $1.1 }
        state.bodies = candidates.prefix(WaterRenderState.maxBodies).map(\.0)
        for (index, body) in state.bodies.enumerated() {
            guard let draw = waterDraw(body, index: index, eye: eye) else { continue }
            state.draws.append(draw)
        }
    }

    /// A body's world bounds (center, half extents), waves included; nil when it has no area.
    static func waterBounds(_ b: ResolvedWaterBody) -> (Vec3, Vec3)? {
        let amp = b.waves.maxAmplitude + 0.5
        switch b.body.shape {
        case .ocean:
            return (Vec3(b.matrix.c3.x, b.matrix.c3.y, b.matrix.c3.z), Vec3(20_000, amp, 20_000))
        case .box:
            var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
            for sx in [-0.5, 0.5] as [Float] {
                for sz in [-0.5, 0.5] as [Float] {
                    let p = b.matrix * Vec4(sx * b.body.size.x, 0, sz * b.body.size.y, 1)
                    lo = pointwiseMin(lo, Vec3(p.x, p.y, p.z))
                    hi = pointwiseMax(hi, Vec3(p.x, p.y, p.z))
                }
            }
            guard hi.x > lo.x, hi.z > lo.z else { return nil }
            return ((lo + hi) * 0.5, (hi - lo) * 0.5 + Vec3(amp, amp, amp))
        case .river:
            guard b.river.count >= 2 else { return nil }
            var lo = Vec3(repeating: .infinity), hi = Vec3(repeating: -.infinity)
            for p in b.river {
                lo = pointwiseMin(lo, p)
                hi = pointwiseMax(hi, p)
            }
            let pad = b.body.width * 0.5 + amp
            return ((lo + hi) * 0.5, (hi - lo) * 0.5 + Vec3(pad, amp, pad))
        }
    }

    private func waterDraw(_ body: ResolvedWaterBody, index: Int, eye: Vec3) -> WaterDraw? {
        let state = waterState
        switch body.body.shape {
        case .ocean:
            if state.ocean == nil {
                let (v, i) = WaterMeshBuilder.ocean()
                state.ocean = uploadWaterMesh(v, i, key: .ocean)
            }
            guard let mesh = state.ocean else { return nil }
            // Follows the camera in 2 m steps (the waves are sampled at world positions).
            let snap: Float = 2
            let model = Mat4.translation(Vec3((eye.x / snap).rounded() * snap, body.restHeight, (eye.z / snap).rounded() * snap))
            return WaterDraw(mesh: mesh, model: model, body: index)
        case .box:
            let cell = min(max(max(body.body.size.x, body.body.size.y) / 256, 0.25), 8)
            let key = WaterMeshKey.box(size: body.body.size, cell: cell)
            if state.meshes[body.entity]?.key != key {
                let (v, i) = WaterMeshBuilder.box(size: body.body.size, cell: cell)
                state.meshes[body.entity] = uploadWaterMesh(v, i, key: key)
            }
            guard let mesh = state.meshes[body.entity] else { return nil }
            return WaterDraw(mesh: mesh, model: body.matrix, body: index)
        case .river:
            let key = WaterMeshKey.river(points: body.river, width: body.body.width, flow: body.flowSpeed)
            if state.meshes[body.entity]?.key != key {
                let (v, i) = WaterMeshBuilder.river(points: body.river, width: body.body.width, speed: body.flowSpeed)
                state.meshes[body.entity] = v.isEmpty ? nil : uploadWaterMesh(v, i, key: key)
            }
            guard let mesh = state.meshes[body.entity] else { return nil }
            return WaterDraw(mesh: mesh, model: .identity, body: index)
        }
    }

    private func uploadWaterMesh(_ vertices: [WaterVertex], _ indices: [UInt32], key: WaterMeshKey) -> WaterMeshBuffers? {
        guard !indices.isEmpty else { return nil }
        do {
            let v = try vertices.withUnsafeBytes { try device.makeBuffer(bytes: $0, usage: .vertex) }
            let i = try indices.withUnsafeBytes { try device.makeBuffer(bytes: $0, usage: .index) }
            return WaterMeshBuffers(vertices: v, indices: i, indexCount: indices.count, key: key)
        } catch {
            print("SceneRenderer: water mesh unavailable: \(error)")
            return nil
        }
    }

    /// The packed `WaterData` block (water_common.glsl) for a view.
    func waterUniforms(viewProjection: Mat4, eye: Vec3, reversedZ: Bool, size: (width: Int, height: Int)) -> [Vec4] {
        let state = waterState
        var u: [Vec4] = []
        u.reserveCapacity(WaterRenderState.uniformCount)
        let inverse = viewProjection.inverse
        u += [viewProjection.c0, viewProjection.c1, viewProjection.c2, viewProjection.c3]
        u += [inverse.c0, inverse.c1, inverse.c2, inverse.c3]
        u.append(Vec4(eye, reversedZ ? 1 : 0))
        u.append(Vec4(state.time, Float(state.bodies.count), 1 / Float(max(size.width, 1)), 1 / Float(max(size.height, 1))))
        var waves: [Vec4] = []
        for i in 0..<WaterRenderState.maxBodies {
            guard i < state.bodies.count else {
                u += [Vec4](repeating: .zero, count: 8)
                continue
            }
            let b = state.bodies[i]
            let p = b.profile
            let gpu = b.waves.gpuWaves
            let first = waves.count / 2
            for (w0, w1) in gpu { waves += [w0, w1] }
            let shape: Float = switch b.body.shape {
            case .ocean: 0
            case .box: 1
            case .river: 2
            }
            u.append(Vec4(b.restHeight, Float(first), Float(gpu.count), min(max(p.roughness, 0.005), 0.5)))
            u.append(Vec4(p.color, p.refraction))
            u.append(Vec4(p.shallowColor, min(max(p.reflectivity, 0), 1)))
            u.append(Vec4(p.effectiveAbsorption, p.screenSpaceReflections && quality != .low ? 1 : 0))
            u.append(Vec4(p.foam.shoreDepth, p.foam.crests, p.foam.amount, max(p.foam.scale, 0.05)))
            u.append(Vec4(p.foam.color, p.ripples))
            u.append(Vec4(max(p.rippleScale, 0.05), b.flowSpeed, shape, b.waves.maxAmplitude))
            u.append(.zero)
        }
        waves += [Vec4](repeating: .zero, count: 64 - waves.count)
        u += waves
        return u
    }

    // MARK: - Main view

    /// Sets up the main view's water (from `prepare`): the post pass when the host can run it,
    /// else the forward fallback. Chains the post pass into the scene effects.
    func prepareWater(world: World, engine: some SceneRenderHost, viewProjection: Mat4, eye: Vec3, reversedZ: Bool,
                      size: (width: Int, height: Int)) {
        let state = waterState
        gatherWater(world: world, eye: eye, frustum: Frustum(viewProjection: viewProjection))
        guard !state.draws.isEmpty else { return }
        state.mainUniforms = waterUniforms(viewProjection: viewProjection, eye: eye, reversedZ: reversedZ, size: size)
        guard size.width > 0, size.height > 0, let postProcessor = engine.postProcessor, !state.failed.contains("post") else { return }
        state.post = true
        state.postSetup = (viewProjection, eye, reversedZ, size)
        engine.postProcess = engine.postProcess ?? .passthrough
        let previous = postProcessor.sceneEffect
        postProcessor.sceneEffect = { [weak self] scene in
            let base = previous?(scene)
            return self?.runWaterComposite(scene: base ?? scene) ?? base
        }
    }

    /// Renders the water's depth and info passes and finds the scene's depth (from `renderShadows`).
    func renderWater(frame: Frame) {
        let state = waterState
        guard state.post, let setup = state.postSetup, let uniforms = state.mainUniforms else { return }
        let size = setup.size
        state.sceneDepth = nil
        for shared in [weatherState.screenDepth, atmosphere.applyDepth, particleDepth?.texture, volumetric.depth, contactShadows.depth] {
            if let shared, shared.width == size.width, shared.height == size.height {
                state.sceneDepth = shared
                break
            }
        }
        if state.sceneDepth == nil, let texture = depthTexture(&particleDepthTexture, size: size) {
            renderDepthPrepass(into: texture, list: list, instances: uploaded, viewProjection: setup.viewProjection, eye: setup.eye,
                               reversedZ: setup.reversedZ, frame: frame)
            state.sceneDepth = texture
        }
        do {
            if state.waterDepth?.width != size.width || state.waterDepth?.height != size.height {
                state.waterDepth = try device.makeTexture(TextureDescriptor(width: size.width, height: size.height, format: .depth32Float))
            }
            if state.infoTarget.map({ $0.width != size.width || $0.height != size.height }) ?? true {
                state.infoTarget = try device.makeRenderTarget(RenderTargetDescriptor(width: size.width, height: size.height, multisampled: false))
            }
        } catch {
            print("SceneRenderer: water targets unavailable: \(error)")
            state.failed.insert("post")
            state.post = false
            return
        }
        guard state.sceneDepth != nil, let depth = state.waterDepth, let info = state.infoTarget,
              let depthPipeline = waterPipeline(.depth, reversedZ: setup.reversedZ),
              let infoPipeline = waterPipeline(.info, reversedZ: setup.reversedZ) else {
            state.post = false
            return
        }
        frame.depthPass(into: depth, clearDepth: setup.reversedZ ? 0 : 1) { pass in
            pass.setPipeline(depthPipeline)
            drawWaterMeshes(in: pass, uniforms: uniforms)
        }
        frame.renderPass(into: info, clearColor: .zero, clearDepth: setup.reversedZ ? 0 : 1, label: "water info") { pass in
            pass.setPipeline(infoPipeline)
            drawWaterMeshes(in: pass, uniforms: uniforms)
        }
    }

    private func drawWaterMeshes(in pass: RenderPass, uniforms: [Vec4]) {
        uniforms.withUnsafeBytes { pass.setUniformData($0, index: 2, stage: .all) }
        for draw in waterState.draws {
            pass.setPushConstants(WaterDrawConstants(model: draw.model, params: Vec4(Float(draw.body), 0, 0, 0)))
            pass.setVertexBuffer(draw.mesh.vertices)
            pass.setIndexBuffer(draw.mesh.indices, type: .uint32)
            pass.drawIndexed(indexCount: draw.mesh.indexCount, instanceCount: 1, firstIndex: 0)
        }
    }

    /// The post pass over the HDR scene (a scene effect).
    func runWaterComposite(scene: GPUTexture) -> GPUTexture? {
        let state = waterState
        guard state.post, let water = state.mainUniforms, let frameUniforms = uniforms, let sceneDepth = state.sceneDepth,
              let waterDepth = state.waterDepth, let info = state.infoTarget,
              sceneDepth.width == scene.width, sceneDepth.height == scene.height, waterDepth.width == scene.width else { return nil }
        do {
            if state.compositePipeline == nil {
                var descriptor = PipelineDescriptor(
                    shader: try ShaderSource.load(vertex: "post", fragment: "water_composite", bundle: .engineResources), vertexLayout: .none)
                descriptor.target = .color(.rgba16Float)
                descriptor.cullMode = .none
                descriptor.depthTest = false
                descriptor.depthWrite = false
                state.compositePipeline = try device.makePipeline(descriptor)
            }
            if state.compositeTarget.map({ $0.texture.width != scene.width || $0.texture.height != scene.height }) ?? true {
                state.compositeTarget = try device.makeRenderTarget(.color(width: scene.width, height: scene.height, format: .rgba16Float))
            }
            if state.sampler == nil { state.sampler = try device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest)) }
        } catch {
            print("SceneRenderer: water post pass unavailable: \(error)")
            state.failed.insert("post")
            return nil
        }
        guard let pipeline = state.compositePipeline, let target = state.compositeTarget, let sampler = state.sampler else { return nil }
        let pass = device.beginPass(target: target, clearColor: .zero, clearDepth: 1, label: "water")
        pass.setPipeline(pipeline)
        pass.setUniforms(frameUniforms)
        water.withUnsafeBytes { pass.setUniformData($0, index: 2, stage: .all) }
        pass.setTexture(shadowMap)
        pass.setTexture(scene, index: 1)
        pass.setTexture(sceneDepth, index: 2)
        pass.setTexture(waterDepth, index: 3)
        pass.setTexture(info.texture, index: 4)
        environmentLighting.bindLighting(in: pass)
        pass.setSampler(sampler, index: 1)
        bindProbes(in: pass)
        pass.draw(vertexCount: 3)
        device.endPass()
        state.composited = true
        return target.texture
    }

    // MARK: - Forward fallback

    /// Draws the water inside the scene pass (after the transparent batches) with `uniforms`
    /// (nil: none for this view).
    func drawWaterForward(in pass: RenderPass, uniforms: [Vec4]?, reversedZ: Bool) {
        let state = waterState
        guard let uniforms, !state.draws.isEmpty, let pipeline = waterPipeline(.forward, reversedZ: reversedZ) else { return }
        if state.sampler == nil { state.sampler = try? device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest)) }
        guard let sampler = state.sampler else { return }
        pass.setPipeline(pipeline)
        pass.setSampler(sampler, index: 1)
        bindProbes(in: pass)
        drawWaterMeshes(in: pass, uniforms: uniforms)
        state.drewForward = true
    }

    enum WaterPipelineKind { case depth, info, forward }

    private func waterPipeline(_ kind: WaterPipelineKind, reversedZ: Bool) -> RenderPipeline? {
        let state = waterState
        switch kind {
        case .depth: if let p = state.depthPipelines[reversedZ] { return p }
        case .info: if let p = state.infoPipelines[reversedZ] { return p }
        case .forward: if let p = state.forwardPipelines[reversedZ] { return p }
        }
        let name = "\(kind)"
        guard !state.failed.contains(name) else { return nil }
        do {
            let fragment = kind == .forward ? "water_forward" : "water_info"
            var descriptor = PipelineDescriptor(shader: try ShaderSource.load(vertex: "water", fragment: fragment, bundle: .engineResources),
                                                vertexLayout: WaterVertex.layout)
            descriptor.cullMode = .none
            descriptor.depthCompare = reversedZ ? .greater : .less
            switch kind {
            case .depth:
                descriptor.target = .depthOnly
            case .info:
                break
            case .forward:
                descriptor.depthWrite = false
                descriptor.blendMode = .premultipliedAlpha
            }
            let pipeline = try device.makePipeline(descriptor)
            switch kind {
            case .depth: state.depthPipelines[reversedZ] = pipeline
            case .info: state.infoPipelines[reversedZ] = pipeline
            case .forward: state.forwardPipelines[reversedZ] = pipeline
            }
            return pipeline
        } catch {
            print("SceneRenderer: water \(name) pipeline unavailable: \(error)")
            state.failed.insert(name)
            if kind != .forward { state.failed.insert("post") }
            return nil
        }
    }

    // MARK: - Tests and tools

    /// The water bodies the renderer drew this frame (entities, in uniform order).
    public var waterBodies: [Entity] { waterState.bodies.map(\.entity) }
    /// Whether this frame's main view water went through the post pass.
    public var waterComposited: Bool { waterState.composited }
    /// Whether the last scene pass drew water in place (the fallback).
    public var waterDrewForward: Bool { waterState.drewForward }
}
