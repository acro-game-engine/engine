#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics

// GPU culling for the main camera's opaque batches (`SceneRenderer.prepare` / `renderShadows` /
// `draw`). The CPU still gathers, frustum-culls and batches (RenderList); then, on devices with
// compute and storage buffers:
//
// 1. Occluder depth: the frame's own depth prepass when one ran with the camera's projection
//    (contact shadows, particles and volumetric fog make one on medium quality and up), else a
//    depth-only pass of the largest nearby opaque items (`GPUCullingSettings.occluders`), the
//    buildings, terrain chunks and ground that hide most of what's behind them.
// 2. Hi-Z: a pyramid of the farthest depth per 2x2, 4x4, ... pixels (gpu_cull_hiz.comp).
// 3. One workgroup per batch (gpu_cull.comp) tests each instance's world box against the view
//    frustum and the pyramid, and copies the instances that pass, in order, to an output buffer,
//    with the batch's indexed indirect draw arguments.
// 4. The screen pass draws those batches with `drawIndexedIndirect` from the output buffer.
//
// The occluders come from this frame and this view, so the test only ever hides boxes that are
// behind real depth: nothing that is visible can be culled, and nothing pops in when the camera
// turns or something moves out of the way (unlike culling against last frame's depth, which needs
// the second "two-phase" pass to catch what it got wrong). The cost is the occluder pass when
// no prepass ran. Shadows, transparent, skinned and fur batches keep the CPU's lists. Devices
// without compute or storage buffers (WebGL 2) skip all of this and draw the CPU's batches.
// Counts come back from the GPU a few frames late (`SceneRenderStats.gpuCulling`).

/// GPU occlusion and frustum culling of the main view's opaque batches (`SceneRenderer.gpuCulling`).
public struct GPUCullingSettings: Sendable, Equatable {
    /// Test instances on the GPU and draw the survivors indirectly. Off with `ENGINE_GPU_CULLING=0`.
    public var enabled: Bool
    /// Also test them against the occluders' depth (Hi-Z); false tests only the frustum.
    public var occlusion: Bool
    /// The most items drawn into the occluder depth pass when the frame has no depth prepass.
    public var occluders: Int
    /// Items smaller than this on screen (bounding radius over distance) never occlude.
    public var occluderMinimumSize: Float
    /// Frames with fewer instances to test than this draw the CPU's (frustum-culled) batches
    /// instead: the occluder pass, the Hi-Z pyramid and the cull cost more than they save.
    /// `defaultMinimumInstances`: 0 on desktops, 128 on phones, where those passes took about 1 ms
    /// a frame of an Adreno 710 for a scene of 20 draws.
    public var minimumInstances: Int

    #if os(iOS) || os(Android)
    public static let defaultMinimumInstances = 128
    #else
    public static let defaultMinimumInstances = 0
    #endif

    public init(enabled: Bool = ProcessInfo.processInfo.environment["ENGINE_GPU_CULLING"] != "0", occlusion: Bool = true,
                occluders: Int = 384, occluderMinimumSize: Float = 0.04,
                minimumInstances: Int = GPUCullingSettings.defaultMinimumInstances) {
        self.enabled = enabled
        self.occlusion = occlusion
        self.occluders = occluders
        self.occluderMinimumSize = occluderMinimumSize
        self.minimumInstances = minimumInstances
    }
}

/// What GPU culling did in a recent frame (read back from the GPU a few frames late).
public struct GPUCullingStats: Sendable, Equatable {
    /// Batches tested on the GPU this frame and the instances in them.
    public var batches = 0
    public var tested = 0
    /// Items drawn into the occluder depth pass (0 when the frame's depth prepass was used).
    public var occluders = 0
    /// Of a recent frame's tested instances: drawn, outside the frustum, and hidden by occluders.
    public var drawn = 0
    public var frustumCulled = 0
    public var occluded = 0
}

/// gpu_cull.comp's `Params` (std140): the view-projection, six frustum planes, screen, options and
/// 16 pyramid levels (ints, stored by bit pattern), 28 vec4s.
func gpuCullParams(viewProjection: Mat4, screen: Vec4, options: Vec4, levels: [(width: Int, height: Int, offset: Int)]) -> [Vec4] {
    var out: [Vec4] = [viewProjection.c0, viewProjection.c1, viewProjection.c2, viewProjection.c3]
    out += Frustum(viewProjection: viewProjection).planes
    out += [screen, options]
    func bits(_ v: Int) -> Float { Float(bitPattern: UInt32(truncatingIfNeeded: Int32(v))) }
    for i in 0..<16 {
        let level = i < levels.count ? levels[i] : (0, 0, 0)
        out.append(Vec4(bits(level.0), bits(level.1), bits(level.2), 0))
    }
    return out
}

/// gpu_cull_hiz.comp's push constants.
struct HiZPush: BitwiseCopyable {
    var source: SIMD4<Int32>
    var destination: SIMD4<Int32>
}

/// One batch's entry in gpu_cull.comp's batch table.
struct GPUCullBatch: BitwiseCopyable {
    var info: SIMD4<UInt32>
    var center: Vec4
    var extent: Vec4
}

/// The Hi-Z pyramid's levels for a render size: level 0 half the size (rounded up), each next
/// half the last, down to 1x1 or 16 levels. Offsets are in floats, levels one after another.
struct HiZLayout: Equatable {
    var levels: [(width: Int, height: Int, offset: Int)] = []
    var floats = 0

    init(width: Int, height: Int) {
        var w = (max(width, 1) + 1) / 2, h = (max(height, 1) + 1) / 2
        while levels.count < 16 {
            levels.append((w, h, floats))
            floats += w * h
            if w == 1 && h == 1 { break }
            w = (w + 1) / 2
            h = (h + 1) / 2
        }
    }

    static func == (a: HiZLayout, b: HiZLayout) -> Bool {
        a.floats == b.floats && a.levels.count == b.levels.count
            && zip(a.levels, b.levels).allSatisfy { $0.width == $1.width && $0.height == $1.height && $0.offset == $1.offset }
    }
}

/// GPU culling's resources and this frame's plan.
struct GPUCullState {
    var hizPipeline: ComputePipeline?
    var cullPipeline: ComputePipeline?
    var sampler: GPUSampler?
    var failed = false
    var instancesIn: GPUBuffer?
    var instancesOut: GPUBuffer?
    var batchTable: GPUBuffer?
    var arguments: GPUBuffer?
    var counters: GPUBuffer?
    var pyramid: GPUBuffer?
    var layout = HiZLayout(width: 1, height: 1)
    var occluderDepth: GPUTexture?
    var occluderList = RenderList()
    var occluderItems: [RenderItem] = []
    /// This frame: the camera's (jittered) view-projection, render size and depth direction.
    var viewProjection = Mat4.identity
    var eye = Vec3.zero
    var size = (width: 0, height: 0)
    var reversedZ = false
    /// Per opaque batch of `SceneRenderer.list`: its slot in the arguments buffer, or -1 (drawn from the CPU's list).
    var slots: [Int] = []
    /// Set once the frame's compute pass was recorded: the screen pass draws `slots` indirectly.
    var ready = false
    var stats = GPUCullingStats()
}

extension SceneRenderer {
    /// Whether this device can run GPU culling (compute, storage buffers and indirect draws: not WebGL 2).
    public var supportsGPUCulling: Bool { device.supportsCompute && device.supportsStorageBuffers }

    /// Plans this frame's GPU culling after `list` is built (called by `prepare`).
    func prepareGPUCulling(viewProjection: Mat4, eye: Vec3, reversedZ: Bool, size: (width: Int, height: Int)) {
        gpuCull.ready = false
        gpuCull.slots.removeAll(keepingCapacity: true)
        gpuCull.stats.batches = 0
        gpuCull.stats.tested = 0
        gpuCull.stats.occluders = 0
        guard gpuCulling.enabled, !gpuCull.failed, supportsGPUCulling, size.width > 0, size.height > 0 else { return }
        gpuCull.viewProjection = viewProjection
        gpuCull.eye = eye
        gpuCull.reversedZ = reversedZ
        gpuCull.size = size
        var slot = 0, tested = 0
        for batch in list.opaque {
            let material = materials[batch.material].material
            if batch.skin < 0 && material.fur == nil && !meshes[batch.mesh].isSkinned {
                gpuCull.slots.append(slot)
                slot += 1
                tested += batch.count
            } else {
                gpuCull.slots.append(-1)
            }
        }
        if tested < gpuCulling.minimumInstances {
            gpuCull.slots.removeAll(keepingCapacity: true)
            return
        }
        gpuCull.stats.batches = slot
        gpuCull.stats.tested = tested
    }

    /// The largest opaque items near the camera, by bounding radius over distance, for the occluder pass.
    private func selectOccluders(frustum: Frustum) -> [RenderItem] {
        var scored: [(score: Float, item: Int)] = []
        let eye = gpuCull.eye
        for (i, item) in prep.items.enumerated() where !item.transparent && !item.alphaTested && item.skin < 0 {
            let radius = length(item.bounds.halfExtent)
            let distance = max(length(item.bounds.center - eye) - radius, 0.5)
            let score = radius / distance
            guard score >= gpuCulling.occluderMinimumSize,
                  frustum.intersects(center: item.bounds.center, halfExtent: item.bounds.halfExtent) else { continue }
            let material = materials[item.material].material
            guard material.fur == nil, !material.sways else { continue }
            scored.append((score, i))
        }
        if scored.count > gpuCulling.occluders {
            scored.sort { $0.score != $1.score ? $0.score > $1.score : $0.item < $1.item }
            scored.removeLast(scored.count - gpuCulling.occluders)
            scored.sort { $0.item < $1.item }
        }
        return scored.map { prep.items[$0.item] }
    }

    /// Makes the pipelines and sizes the buffers for this frame; false (and culling off) on failure.
    private func readyGPUCulling(instanceCount: Int, batchCount: Int) -> Bool {
        do {
            if gpuCull.cullPipeline == nil {
                gpuCull.hizPipeline = try device.makeComputePipeline(shader: ShaderSource.load(compute: "gpu_cull_hiz", bundle: .engineResources))
                gpuCull.cullPipeline = try device.makeComputePipeline(shader: ShaderSource.load(compute: "gpu_cull", bundle: .engineResources))
                gpuCull.sampler = try device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest))
                gpuCull.counters = try device.makeBuffer(length: 256, usage: .storage)
            }
            func ensure(_ buffer: inout GPUBuffer?, bytes: Int) throws {
                if let current = buffer, current.length >= bytes { return }
                buffer = try device.makeBuffer(length: max(bytes + bytes / 2, 256), usage: .storage)
            }
            let instanceBytes = instanceCount * MemoryLayout<MeshInstance>.stride
            try ensure(&gpuCull.instancesIn, bytes: instanceBytes)
            try ensure(&gpuCull.instancesOut, bytes: instanceBytes)
            try ensure(&gpuCull.batchTable, bytes: batchCount * MemoryLayout<GPUCullBatch>.stride)
            try ensure(&gpuCull.arguments, bytes: batchCount * MemoryLayout<DrawIndexedIndirectArguments>.stride)
            let layout = HiZLayout(width: gpuCull.size.width, height: gpuCull.size.height)
            if layout != gpuCull.layout || gpuCull.pyramid == nil {
                gpuCull.layout = layout
                gpuCull.pyramid = try device.makeBuffer(length: layout.floats * 4, usage: .storage)
            }
            return true
        } catch {
            print("SceneRenderer: GPU culling unavailable: \(error)")
            gpuCull.failed = true
            return false
        }
    }

    /// Records the occluder pass (if needed), the Hi-Z pyramid and the culling dispatch (called by
    /// `renderShadows` after the depth prepasses).
    func renderGPUCulling(frame: Frame, sharedDepth: (texture: GPUTexture, viewProjection: Mat4)?) {
        guard !gpuCull.slots.isEmpty, gpuCull.stats.batches > 0 else { return }
        let opaqueInstances = list.stats.opaque
        guard readyGPUCulling(instanceCount: opaqueInstances, batchCount: gpuCull.stats.batches),
              let hiz = gpuCull.hizPipeline, let cull = gpuCull.cullPipeline, let sampler = gpuCull.sampler,
              let instancesIn = gpuCull.instancesIn, let instancesOut = gpuCull.instancesOut, let table = gpuCull.batchTable,
              let arguments = gpuCull.arguments, let counters = gpuCull.counters, let pyramid = gpuCull.pyramid else { return }

        // The occluders' depth: the frame's prepass when it saw what the camera sees, else our own.
        let occlusion = gpuCulling.occlusion
        var depth: GPUTexture?
        if occlusion {
            if let shared = sharedDepth, shared.viewProjection == gpuCull.viewProjection, shared.texture.width == gpuCull.size.width,
               shared.texture.height == gpuCull.size.height {
                depth = shared.texture
            } else if let own = depthTexture(&gpuCull.occluderDepth, size: gpuCull.size) {
                gpuCull.occluderItems = selectOccluders(frustum: Frustum(viewProjection: gpuCull.viewProjection))
                gpuCull.stats.occluders = gpuCull.occluderItems.count
                gpuCull.occluderList.build(items: gpuCull.occluderItems, view: Frustum(viewProjection: gpuCull.viewProjection),
                                           cameraPosition: gpuCull.eye, shadows: nil)
                let instances = gpuCull.occluderList.instances.isEmpty ? nil : frame.upload(gpuCull.occluderList.instances)
                renderDepthPrepass(into: own, list: gpuCull.occluderList, instances: instances, viewProjection: gpuCull.viewProjection,
                                   eye: gpuCull.eye, reversedZ: gpuCull.reversedZ, frame: frame)
                depth = own
            }
        }

        var rows: [GPUCullBatch] = []
        rows.reserveCapacity(gpuCull.stats.batches)
        var largest = 0
        for (k, batch) in list.opaque.enumerated() where gpuCull.slots[k] >= 0 {
            largest = max(largest, batch.count)
            let bounds = prep.meshes[batch.mesh]
            // Swaying plants reach a little past their rest bounds.
            let margin: Float = materials[batch.material].material.sways ? max(bounds.halfExtent.x, bounds.halfExtent.y, bounds.halfExtent.z) * 0.15 : 0
            rows.append(GPUCullBatch(info: SIMD4(UInt32(batch.first), UInt32(batch.count), UInt32(meshes[batch.mesh].indexCount), 0),
                                     center: Vec4(bounds.center, 0), extent: Vec4(bounds.halfExtent, margin)))
        }
        do {
            try frame.updateBuffer(instancesIn, elements: Array(list.instances.prefix(opaqueInstances)))
            try frame.updateBuffer(table, elements: rows)
            try frame.updateBuffer(counters, elements: [UInt32](repeating: 0, count: 4))
        } catch {
            print("SceneRenderer: GPU culling upload failed: \(error)")
            return
        }

        let layout = gpuCull.layout
        let params = gpuCullParams(
            viewProjection: gpuCull.viewProjection,
            screen: Vec4(Float(gpuCull.size.width), Float(gpuCull.size.height), Float(layout.levels.count), gpuCull.reversedZ ? 1 : 0),
            options: Vec4(depth != nil ? 1 : 0, 0, Float(largest), 0), levels: layout.levels)
        let reversed: Int32 = gpuCull.reversedZ ? 1 : 0
        let size = gpuCull.size
        frame.computePass(label: "gpu cull") { pass in
            if let depth {
                pass.setPipeline(hiz)
                pass.setTexture(depth, index: 1)
                pass.setSampler(sampler, index: 1)
                pass.setStorageBuffer(pyramid, index: 0)
                var source = SIMD4<Int32>(Int32(size.width), Int32(size.height), 0, 1)
                for level in layout.levels {
                    let destination = SIMD4<Int32>(Int32(level.width), Int32(level.height), Int32(level.offset), reversed)
                    pass.setPushConstants(HiZPush(source: source, destination: destination))
                    pass.dispatch(threads: ComputeSize(level.width, level.height), of: hiz)
                    source = SIMD4(destination.x, destination.y, destination.z, 0)
                }
            }
            pass.setPipeline(cull)
            pass.setStorageBuffer(instancesIn, index: 0)
            pass.setStorageBuffer(table, index: 1)
            pass.setStorageBuffer(instancesOut, index: 2)
            pass.setStorageBuffer(arguments, index: 3)
            pass.setStorageBuffer(counters, index: 4)
            pass.setStorageBuffer(pyramid, index: 5)
            params.withUnsafeBytes { pass.setUniformData($0, index: 2) }
            pass.dispatch(groups: ComputeSize(rows.count))
        }
        gpuCull.ready = true
        frame.readBack(counters, offset: 0, length: 16) { [weak self] bytes in
            guard let self, bytes.count >= 12 else { return }
            let words = bytes.withUnsafeBytes { Array($0.bindMemory(to: UInt32.self)) }
            gpuCull.stats.drawn = Int(words[0])
            gpuCull.stats.frustumCulled = Int(words[1])
            gpuCull.stats.occluded = Int(words[2])
        }
    }

    /// Draws opaque batch `index` of the main list from the culled instances, if it was culled on
    /// the GPU this frame (true), else leaves it to the caller (false).
    func drawCulled(_ pass: RenderPass, batch: RenderBatch, index: Int) -> Bool {
        guard gpuCull.ready, index < gpuCull.slots.count, gpuCull.slots[index] >= 0,
              let instances = gpuCull.instancesOut, let arguments = gpuCull.arguments else { return false }
        let mesh = meshes[batch.mesh]
        pass.setVertexBuffer(mesh.vertexBuffer)
        pass.setIndexBuffer(mesh.indexBuffer, type: .uint32)
        pass.setVertexBuffer(instances, offset: batch.first * MemoryLayout<MeshInstance>.stride, index: 1)
        if let paint = mesh.paintBuffer { pass.setVertexBuffer(paint, index: 2) }
        pass.drawIndexedIndirect(arguments, offset: gpuCull.slots[index] * MemoryLayout<DrawIndexedIndirectArguments>.stride)
        return true
    }
}
