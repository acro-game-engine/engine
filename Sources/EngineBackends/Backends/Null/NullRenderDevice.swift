#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics

// The null graphics backend (`GraphicsBackend.null`, `--backend null`, `ENGINE_BACKEND=null`):
// a `RenderDevice` that creates resources as plain objects and records nothing, with a
// `HeadlessWindow` that has no OS window. It lets everything built on `Engine` (a `Game`, a
// `SceneRenderer`, UI, the main loop) run where there is no GPU and no display: dedicated
// servers on a GPU-less Linux machine (docs/Server.md) and CI checks that don't need pixels.
//
// - Buffers keep their bytes (`makeBuffer`, `updateBuffer`), so `readBack(_ buffer:)` returns
//   what the CPU wrote; nothing a shader would have written shows up.
// - Textures, samplers, pipelines and render targets keep their sizes and formats, no texels.
// - Every pass ignores its commands. Captured frames and render-target readbacks are blank
//   (transparent black) images of the right size.
// - `supports(_:)` says yes to every texture format (nothing is ever sampled, so compressed
//   textures load as cooked) and to the bilinear upscaler only.
// - Builds without Vulkan, Metal or a window system (`ENGINE_HEADLESS=1`, see Package.swift),
//   where it is the platform default.

@MainActor
package final class NullBuffer: GPUBuffer {
    package var bytes: [UInt8]
    package var length: Int { bytes.count }
    init(bytes: [UInt8]) { self.bytes = bytes }
}

@MainActor
final class NullTexture: GPUTexture {
    let width: Int
    let height: Int
    let format: TextureFormat
    let mipLevelCount: Int
    init(width: Int, height: Int, format: TextureFormat, mipLevelCount: Int) {
        self.width = width
        self.height = height
        self.format = format
        self.mipLevelCount = mipLevelCount
    }
}

@MainActor
final class NullSampler: GPUSampler {
    let descriptor: SamplerDescriptor
    init(descriptor: SamplerDescriptor) { self.descriptor = descriptor }
}

@MainActor
final class NullPipeline: RenderPipeline {}

@MainActor
final class NullComputePipeline: ComputePipeline {
    let workgroupSize: ComputeSize
    init(workgroupSize: ComputeSize) { self.workgroupSize = workgroupSize }
}

@MainActor
final class NullRenderTarget: GPURenderTarget {
    let width: Int
    let height: Int
    let sampleCount: Int
    let texture: GPUTexture
    init(width: Int, height: Int, sampleCount: Int, format: TextureFormat) {
        self.width = width
        self.height = height
        self.sampleCount = sampleCount
        texture = NullTexture(width: width, height: height, format: format, mipLevelCount: 1)
    }
}

/// A render pass that ignores every command.
@MainActor
final class NullRenderPass: RenderPass {
    func setPipeline(_ pipeline: RenderPipeline) {}
    func setVertexBuffer(_ buffer: GPUBuffer, offset: Int, index: Int) {}
    func setVertexData(_ bytes: UnsafeRawBufferPointer, index: Int) {}
    func setIndexBuffer(_ buffer: GPUBuffer, type: IndexType) {}
    func setIndexData(_ bytes: UnsafeRawBufferPointer, type: IndexType) {}
    func setScissorRect(_ rect: ScissorRect?) {}
    func setUniformData(_ bytes: UnsafeRawBufferPointer) {}
    func setTexture(_ texture: GPUTexture) {}
    func setUniformBuffer(_ buffer: GPUBuffer, offset: Int, index: Int, stage: ShaderStage) {}
    func setUniformData(_ bytes: UnsafeRawBufferPointer, index: Int, stage: ShaderStage) {}
    func setTexture(_ texture: GPUTexture, index: Int, stage: ShaderStage) {}
    func setSampler(_ sampler: GPUSampler, index: Int, stage: ShaderStage) {}
    func setPushConstants(_ bytes: UnsafeRawBufferPointer) {}
    func setStorageBuffer(_ buffer: GPUBuffer, offset: Int, index: Int, stage: ShaderStage) {}
    func draw(vertexCount: Int, instanceCount: Int, firstVertex: Int) {}
    func drawIndexed(indexCount: Int, instanceCount: Int, firstIndex: Int) {}
    func drawIndirect(_ buffer: GPUBuffer, offset: Int) {}
    func drawIndexedIndirect(_ buffer: GPUBuffer, offset: Int) {}
    func beginOcclusionQuery(_ set: OcclusionQuerySet, index: Int) {}
    func endOcclusionQuery() {}
}

/// A compute pass that ignores every command.
@MainActor
final class NullComputePass: ComputePass {
    func setPipeline(_ pipeline: ComputePipeline) {}
    func setStorageBuffer(_ buffer: GPUBuffer, offset: Int, index: Int) {}
    func setStorageTexture(_ texture: GPUTexture, index: Int) {}
    func setTexture(_ texture: GPUTexture, index: Int) {}
    func setSampler(_ sampler: GPUSampler, index: Int) {}
    func setUniformBuffer(_ buffer: GPUBuffer, offset: Int, index: Int) {}
    func setUniformData(_ bytes: UnsafeRawBufferPointer, index: Int) {}
    func setPushConstants(_ bytes: UnsafeRawBufferPointer) {}
    func dispatch(groups: ComputeSize) {}
    func dispatchIndirect(buffer: GPUBuffer, offset: Int) {}
}

/// The null backend's device (see the notes at the top of this file).
@MainActor
public final class NullRenderDevice: RenderDevice {
    public let backend = GraphicsBackend.null
    public let deviceName = "None (null backend)"
    public let sampleCount: Int
    public let maxTextureSize = 16384
    public var gpuFrameTime: Double? { nil }
    public var gpuPassTimes: [GPUPassTime] { [] }
    public var hdrScene = false
    public private(set) var sceneHDRTexture: GPUTexture?
    public var captureNextFrame = false
    public var captureWindow = false
    public var vsync = false
    public var upscaler: Upscaler = .bilinear
    public var temporalInputs = TemporalInputs()
    /// Frames begun and ended so far.
    public private(set) var frameCount = 0

    private let pass = NullRenderPass()
    private let computePass = NullComputePass()
    private var samplers: [SamplerDescriptor: NullSampler] = [:]
    private var frameSize = (width: 1, height: 1)
    private var inFrame = false
    private var captureThisFrame = false
    private var targetReadbacks: [(target: GPURenderTarget, completion: @MainActor (Image) -> Void)] = []
    private var bufferReadbacks: [(bytes: [UInt8], completion: @MainActor ([UInt8]) -> Void)] = []

    public init(sampleCount: Int = 1) {
        self.sampleCount = max(sampleCount, 1)
    }

    public func makeBuffer(bytes: UnsafeRawBufferPointer, usage: BufferUsage) throws -> GPUBuffer {
        NullBuffer(bytes: Array(bytes))
    }

    public func makeBuffer(length: Int, usage: BufferUsage) throws -> GPUBuffer {
        guard length >= 0 else { throw GraphicsError("Buffer length \(length) is negative") }
        return NullBuffer(bytes: [UInt8](repeating: 0, count: length))
    }

    public func updateBuffer(_ buffer: GPUBuffer, offset: Int, bytes: UnsafeRawBufferPointer) throws {
        guard let buffer = buffer as? NullBuffer else { throw GraphicsError("Not a null-backend buffer") }
        guard offset >= 0, offset + bytes.count <= buffer.length else {
            throw GraphicsError("updateBuffer range \(offset)..<\(offset + bytes.count) is outside the buffer (\(buffer.length) bytes)")
        }
        buffer.bytes.replaceSubrange(offset..<(offset + bytes.count), with: bytes)
    }

    public func makeTexture(_ descriptor: TextureDescriptor) throws -> GPUTexture {
        NullTexture(width: descriptor.width, height: descriptor.height, format: descriptor.format, mipLevelCount: 1)
    }

    public func makeTexture(levels: [TextureMipLevel], format: TextureFormat) throws -> GPUTexture {
        guard let first = levels.first else { throw GraphicsError("A texture needs at least one mip level") }
        return NullTexture(width: first.width, height: first.height, format: format, mipLevelCount: levels.count)
    }

    public func updateTexture(_ texture: GPUTexture, region: TextureRegion, mipLevel: Int, bytes: UnsafeRawBufferPointer) throws {}

    public func makeSampler(_ descriptor: SamplerDescriptor) throws -> GPUSampler {
        if let sampler = samplers[descriptor] { return sampler }
        let sampler = NullSampler(descriptor: descriptor)
        samplers[descriptor] = sampler
        return sampler
    }

    public func makePipeline(_ descriptor: PipelineDescriptor) throws -> RenderPipeline { NullPipeline() }

    public func makeComputePipeline(_ descriptor: ComputePipelineDescriptor) throws -> ComputePipeline {
        NullComputePipeline(workgroupSize: descriptor.workgroupSize ?? ComputeSize(64))
    }

    public func uploadTransient(_ bytes: UnsafeRawBufferPointer) -> TransientBuffer {
        TransientBuffer(buffer: NullBuffer(bytes: Array(bytes)), offset: 0, length: bytes.count)
    }

    public func beginFrame(framebufferSize: (width: Int, height: Int), renderSize: (width: Int, height: Int)?) throws -> Bool {
        inFrame = true
        frameSize = renderSize ?? framebufferSize
        captureThisFrame = captureNextFrame
        captureNextFrame = false
        sceneHDRTexture = nil
        return true
    }

    public func beginDepthPass(target: GPUTexture, clearDepth: Float) -> RenderPass { pass }

    public func makeRenderTarget(_ descriptor: RenderTargetDescriptor) throws -> GPURenderTarget {
        NullRenderTarget(width: descriptor.width, height: descriptor.height,
                         sampleCount: descriptor.multisampled ? sampleCount : 1, format: descriptor.format)
    }

    public func beginPass(target: GPURenderTarget, clearColor: Vec4, clearDepth: Float, label: String) -> RenderPass { pass }
    public func beginComputePass(label: String) -> ComputePass { computePass }
    public func beginScreenPass(clearColor: Vec4, clearDepth: Float) -> RenderPass { pass }

    public func endPass() {
        if hdrScene && sceneHDRTexture == nil {
            sceneHDRTexture = NullTexture(width: frameSize.width, height: frameSize.height, format: .rgba16Float, mipLevelCount: 1)
        }
    }

    public func beginSceneOutputPass(label: String) -> RenderPass { pass }
    public func beginWindowPass() -> RenderPass { pass }

    public func endFrame() throws -> Image? {
        inFrame = false
        frameCount += 1
        let readbacks = targetReadbacks
        targetReadbacks.removeAll()
        for readback in readbacks {
            readback.completion(Self.blank(width: readback.target.width, height: readback.target.height))
        }
        flushBufferReadbacks()
        guard captureThisFrame else { return nil }
        captureThisFrame = false
        return Self.blank(width: frameSize.width, height: frameSize.height)
    }

    public var capturesArriveLate: Bool { false }

    public func readBack(_ target: GPURenderTarget, completion: @escaping @MainActor (Image) -> Void) {
        targetReadbacks.append((target, completion))
    }

    public func readBack(_ buffer: GPUBuffer, offset: Int, length: Int, completion: @escaping @MainActor ([UInt8]) -> Void) {
        let bytes = (buffer as? NullBuffer).map { buffer -> [UInt8] in
            let start = min(max(offset, 0), buffer.length), end = min(start + max(length, 0), buffer.length)
            return Array(buffer.bytes[start..<end])
        } ?? []
        bufferReadbacks.append((bytes, completion))
        if !inFrame { flushBufferReadbacks() }
    }

    public func supports(_ upscaler: Upscaler) -> Bool { upscaler == .bilinear }
    public func supports(_ format: TextureFormat) -> Bool { true }

    public func waitIdle() { flushBufferReadbacks() }

    public func shutdown() {
        targetReadbacks.removeAll()
        bufferReadbacks.removeAll()
        samplers.removeAll()
    }

    private func flushBufferReadbacks() {
        let readbacks = bufferReadbacks
        bufferReadbacks.removeAll()
        for readback in readbacks { readback.completion(readback.bytes) }
    }

    static func blank(width: Int, height: Int) -> Image {
        Image(width: max(width, 1), height: max(height, 1), pixels: [UInt8](repeating: 0, count: max(width, 1) * max(height, 1) * 4))
    }
}
