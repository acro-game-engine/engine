#if canImport(Metal) && (os(macOS) || os(iOS))
#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import Metal
#if canImport(MetalFX)
import MetalFX
#else
// The iOS Simulator SDK has no MetalFX: its upscalers are unsupported there (`supports`), so
// these stand-ins are never made.
private typealias MTLFXSpatialScaler = AnyObject
private typealias MTLFXTemporalScaler = AnyObject
#endif
import QuartzCore
import EngineCore
import EngineGraphics

// MSL buffer indices; see `RenderPass` for the full binding table.
let metalInstanceBufferIndex = 1
/// Vertex buffer slot 2 (`PipelineDescriptor.secondVertexLayout`): clear of uniform buffers 2-7.
let metalSecondVertexBufferIndex = 14
let metalUniformBufferIndex = 15
let metalPushConstantIndex = 16
/// MSL index of storage buffer 0 / storage texture 0 (see `ShaderSource`).
let metalStorageBufferBase = 20
let metalStorageTextureBase = 8
private let maxFramesInFlight = 3
/// Passes per frame whose GPU time is measured; later ones go untimed.
private let maxTimedPasses = 32
private let screenDepthFormat = MTLPixelFormat.depth32Float
/// The scene pass's second color attachment while a temporal upscaler is active.
private let motionVectorFormat = MTLPixelFormat.rg16Float
/// The scene pass's color with `hdrScene`, and `.rgba16Float` render targets.
private let hdrFormat = MTLPixelFormat.rgba16Float

/// The attachments of a color pass; a pipeline draws in it with the variant built for them.
struct MetalPassFormat: Hashable {
    var color: MTLPixelFormat
    var samples: Int
    /// A motion-vector attachment (`[[color(1)]]`, temporal upscaling).
    var motionVectors = false
    /// A depth attachment (every color pass except color-only targets and the scene output pass).
    var depth = true
}

final class MetalBuffer: GPUBuffer {
    let buffer: MTLBuffer
    var length: Int { buffer.length }
    /// Counts the buffer in `GPUMemory` while it lives (nil: not counted, e.g. a wrapper of another's).
    var memory: GPUMemoryAllocation?
    init(_ buffer: MTLBuffer, counted kind: GPUMemoryKind? = nil) {
        self.buffer = buffer
        memory = kind.map { GPUMemory.track($0, bytes: buffer.allocatedSize) }
    }
}

final class MetalTexture: GPUTexture {
    let texture: MTLTexture
    let format: TextureFormat
    var width: Int { texture.width }
    var height: Int { texture.height }
    var mipLevelCount: Int { texture.mipmapLevelCount }
    /// Counts the texture in `GPUMemory` while it lives (nil for views of the device's own targets).
    var memory: GPUMemoryAllocation?

    init(_ texture: MTLTexture, format: TextureFormat, counted kind: GPUMemoryKind? = nil) {
        self.texture = texture
        self.format = format
        memory = kind.map { GPUMemory.track($0, bytes: texture.allocatedSize) }
    }
}

final class MetalSampler: GPUSampler {
    let state: MTLSamplerState
    let descriptor: SamplerDescriptor
    init(state: MTLSamplerState, descriptor: SamplerDescriptor) {
        self.state = state
        self.descriptor = descriptor
    }
}

final class MetalPipeline: RenderPipeline {
    let state: MTLRenderPipelineState
    let depthState: MTLDepthStencilState
    let cullMode: MTLCullMode
    let depthBias: DepthBias?
    /// The pass format `state` was built for (nil for depth-only pipelines).
    let format: MetalPassFormat?
    /// `.screen` pipelines: the descriptor of `state`, from which the variants for other color
    /// passes are built on first use there (the HDR scene pass, single-sample render targets,
    /// scene passes with a motion-vector attachment).
    private let screenDescriptor: MTLRenderPipelineDescriptor?
    /// The fragment function with every output, for variants with a motion-vector attachment
    /// (`state` uses the color-0-only variant when the shader has one).
    private let fullFragment: MTLFunction?
    private let writesMotionVectors: Bool
    private var variants: [MetalPassFormat: MTLRenderPipelineState] = [:]

    init(state: MTLRenderPipelineState, depthState: MTLDepthStencilState, cullMode: MTLCullMode, depthBias: DepthBias?,
         format: MetalPassFormat?, screenDescriptor: MTLRenderPipelineDescriptor? = nil, fullFragment: MTLFunction? = nil,
         writesMotionVectors: Bool = false) {
        self.state = state
        self.depthState = depthState
        self.cullMode = cullMode
        self.depthBias = depthBias
        self.format = format
        self.screenDescriptor = screenDescriptor
        self.fullFragment = fullFragment
        self.writesMotionVectors = writesMotionVectors
    }

    /// The variant for a color pass with `pass`'s attachments (nil: a depth-only pass).
    func state(for pass: MetalPassFormat?) -> MTLRenderPipelineState {
        guard let pass, pass != format else { return state }
        if let cached = variants[pass] { return cached }
        guard pass.depth, let base = screenDescriptor, let descriptor = base.copy() as? MTLRenderPipelineDescriptor,
              let device = base.vertexFunction?.device else {
            preconditionFailure("This pipeline can't draw in this pass (\(pass)); check its PipelineTarget")
        }
        descriptor.colorAttachments[0].pixelFormat = pass.color
        descriptor.rasterSampleCount = pass.samples
        if pass.motionVectors {
            descriptor.fragmentFunction = fullFragment
            let motion = descriptor.colorAttachments[1]!
            motion.pixelFormat = motionVectorFormat
            motion.writeMask = writesMotionVectors ? [.red, .green] : []
        }
        do {
            let made = try device.makeRenderPipelineState(descriptor: descriptor)
            variants[pass] = made
            return made
        } catch {
            preconditionFailure("Failed to create a variant of a pipeline for \(pass): \(error)")
        }
    }
}

final class MetalComputePipeline: ComputePipeline {
    let state: MTLComputePipelineState
    let workgroupSize: ComputeSize

    init(state: MTLComputePipelineState, workgroupSize: ComputeSize) {
        self.state = state
        self.workgroupSize = workgroupSize
    }
}

/// See `GPURenderTarget`. The depth (and MSAA color) attachments are memoryless where supported.
final class MetalRenderTarget: GPURenderTarget {
    let resolved: MetalTexture
    let msaa: MTLTexture?
    /// nil for color-only targets.
    let depth: MTLTexture?
    let format: MetalPassFormat
    var width: Int { resolved.width }
    var height: Int { resolved.height }
    var sampleCount: Int { msaa?.sampleCount ?? 1 }
    var texture: GPUTexture { resolved }
    /// The MSAA and depth attachments in `GPUMemory` (the resolved texture counts itself).
    private let memory: GPUMemoryAllocation

    init(resolved: MetalTexture, msaa: MTLTexture?, depth: MTLTexture?, format: MetalPassFormat) {
        self.resolved = resolved
        self.msaa = msaa
        self.depth = depth
        self.format = format
        memory = GPUMemory.track(.renderTarget, bytes: (msaa?.allocatedSize ?? 0) + (depth?.allocatedSize ?? 0))
    }
}

package final class MetalRenderDevice: RenderDevice {
    package let backend = GraphicsBackend.metal
    let device: MTLDevice
    package let sampleCount: Int
    package let maxTextureSize: Int
    package var captureNextFrame = false
    package var captureWindow = false
    package var streamNextFrame = false
    package var streamReduction = 1
    /// Window-sized, with mipmaps down to `streamReduction`: streamed frames are reduced by
    /// generating them (sRGB, so averaged in linear light).
    private var streamMipTexture: MTLTexture?
    /// A frame has been streamed: drawables stay readable from then on, instead of the layer
    /// switching `framebufferOnly` (and its drawables) back and forth.
    private var streamsFrames = false
    /// Where streamed frames are copied, one per frame slot (reused once the slot comes around).
    private var streamBuffers: [MTLBuffer?] = Array(repeating: nil, count: maxFramesInFlight)
    /// The newest streamed frame the GPU has finished, until `takeStreamedFrame`.
    private let streamedFrame = LockedValue<StreamedFrame?>(nil)
    /// `readBack` requests of the current frame.
    private var targetReadbacks: [(target: MetalRenderTarget, completion: @MainActor (Image) -> Void)] = []
    /// Buffer readbacks waiting for their command buffer, delivered by `deliverBufferReadbacks`.
    private var bufferReadbacks: [(commandBuffer: MTLCommandBuffer, copy: MTLBuffer, completion: @MainActor ([UInt8]) -> Void)] = []
    #if os(macOS)
    package var vsync: Bool {
        get { layer.displaySyncEnabled }
        set { layer.displaySyncEnabled = newValue }
    }
    #else
    /// iOS always presents in step with the display (the frame loop runs from a CADisplayLink);
    /// the flag is only remembered.
    package var vsync = true
    #endif
    package var upscaler = Upscaler.bilinear
    package var temporalInputs = TemporalInputs()
    package var hdrScene = false
    package var sceneHDRTexture: GPUTexture? {
        guard let frame, frame.hdr, frame.sceneEnded else { return nil }
        return sceneTargets?.hdr
    }
    package var deviceName: String { device.name }
    /// The sum of the pass times when the GPU can time passes. The command buffer's span is the
    /// fallback, but it includes waits for the drawable, so it can read far higher than the GPU's actual work.
    package var gpuFrameTime: Double? {
        guard !passTimestamps.isEmpty else { return lastGPUTime.get() }
        let passes = lastPassTimes.get()
        return passes.isEmpty ? nil : passes.reduce(0) { $0 + $1.seconds }
    }
    package var gpuPassTimes: [GPUPassTime] { lastPassTimes.get() }
    package var driverAllocatedBytes: Int? { device.currentAllocatedSize }

    private let queue: MTLCommandQueue
    private let layer: CAMetalLayer
    private let comparisonSampler: MTLSamplerState
    private let linearSampler: MTLSamplerState
    private let samplerCache = SamplerCache<MetalSampler>()
    private var blitPipeline: MetalPipeline!
    /// blit_upscale.frag: the blit when the image is no larger than the window (one bilinear tap).
    private var blitUpscalePipeline: MetalPipeline!
    /// FSR 1 upscale pass, rendering into `UpscaleTargets.output`.
    private var easuPipeline: MTLRenderPipelineState!
    /// FSR 1 sharpen pass (also the plain copy after MetalFX), rendering into the window.
    private var rcasPipeline: MetalPipeline!
    /// TAAU pass, rendering the next history into `UpscaleTargets.outputs`.
    private var taauPipeline: MTLRenderPipelineState!
    private var upscaleTargets: UpscaleTargets? {
        didSet { if upscaleTargets == nil { ownTargetMemory["upscale"] = nil } }
    }
    /// FSR 3 (shared with Vulkan: it records compute passes through this device), made on first use.
    private var fsr3: FSR3Upscaler?
    private let frameSemaphore = DispatchSemaphore(value: maxFramesInFlight)
    private let lastGPUTime = LockedValue<Double?>(nil)
    private let lastPassTimes = LockedValue<[GPUPassTime]>([])
    /// Per frame slot: timestamps at the start and end of each pass's vertex and fragment stages.
    /// Empty when the GPU can't sample counters at stage boundaries.
    private var passTimestamps: [MTLCounterSampleBuffer] = []
    /// An empty kernel, dispatched around MetalFX to time it (see `time(_:commandBuffer:_:)`).
    private var markerPipeline: MTLComputePipelineState?
    /// The passes timed so far in the current frame.
    private var timedPasses: [TimedPass] = []
    /// CPU (nanoseconds) and GPU timestamps sampled together at startup, to convert GPU ticks to seconds.
    private var timestampOrigin: (cpu: MTLTimestamp, gpu: MTLTimestamp) = (0, 0)
    // One transient ring per frame in flight; the semaphore guarantees the GPU is done
    // with ring N when frame N + maxFramesInFlight begins.
    private var transientRings: [TransientRing<MetalBuffer>] = []
    /// Per frame slot: the screen pass's visibility-result buffer (8 bytes per query) and
    /// which query sets its entries belong to. Same reuse guarantee as `transientRings`.
    private var occlusionResults: [MTLBuffer] = []
    private var occlusionBatches: [OcclusionQueryBatch] = []
    private var frameNumber = 0
    private var screenTargets: (color: MTLTexture?, depth: MTLTexture)? {
        didSet { ownTargetMemory["screen"] = Self.counted(screenTargets.map { [$0.color, $0.depth] } ?? []) }
    }
    /// The device's own targets (screen, scene, upscale) in `GPUMemory`, replaced with them.
    private var ownTargetMemory: [String: GPUMemoryAllocation] = [:]
    private static func counted(_ textures: [MTLTexture?]) -> GPUMemoryAllocation? {
        let bytes = textures.reduce(0) { $0 + ($1?.allocatedSize ?? 0) }
        return bytes > 0 ? GPUMemory.track(.renderTarget, bytes: bytes) : nil
    }
    /// Scene targets at the render size when it differs from the window (see `RenderResolution`).
    private var sceneTargets: SceneTargets? {
        didSet {
            ownTargetMemory["scene"] = Self.counted(sceneTargets.map { [$0.color, $0.depth, $0.resolved, $0.motion, $0.hdr?.texture] } ?? [])
        }
    }

    private struct SceneTargets {
        var color: MTLTexture?  // multisampled, memoryless
        /// Memoryless, except with a temporal upscaler, which reads it.
        var depth: MTLTexture
        /// Single-sample result: sampled by the window pass and read back for screenshots.
        var resolved: MTLTexture
        /// `resolved` read without sRGB decoding: upscalers work on gamma-encoded values.
        var resolvedUnorm: MTLTexture
        /// Motion vectors, the scene pass's second color attachment (temporal upscalers only).
        var motion: MTLTexture?
        /// `hdrScene`: the scene pass's single-sample RGBA16F result (`color` is RGBA16F then),
        /// and `resolved` is written by the scene output pass.
        var hdr: MetalTexture?
    }

    /// First-stage upscaler output at the letterboxed window size (gamma-encoded), plus the
    /// MetalFX scaler that writes it when that upscaler is active. TAAU alternates between two
    /// outputs, reading the one it wrote last frame as its history.
    private struct UpscaleTargets {
        var stage: UpscalerStage
        var input: (width: Int, height: Int)
        var outputs: [MTLTexture]
        var metalFX: MTLFXSpatialScaler?
        var metalFXTemporal: MTLFXTemporalScaler?
        /// Temporal upscalers: the output written last, and whether any frame has written one.
        var current = 0
        var hasHistory = false
    }

    /// A pass timed with 4 timestamps: the start and end of its vertex and fragment stages, or
    /// (`span`) the start and end of the whole range in the first two.
    private struct TimedPass {
        var name: String
        var span = false
    }

    private struct FrameState {
        /// Commands not yet committed. Replaced by a new buffer when the drawable is acquired.
        var commandBuffer: MTLCommandBuffer
        /// Set by `acquireWindowTarget()`, nil until then and when no drawable was available.
        var drawable: CAMetalDrawable?
        /// What the window is drawn into: the drawable's texture, or `fallbackWindowTarget`.
        var windowTarget: MTLTexture?
        var ring: TransientRing<MetalBuffer>
        var slot: Int
        var capture: Bool
        /// Copy the window image for `takeStreamedFrame` (FrameStreaming).
        var stream: Bool
        /// The scene renders into `sceneTargets` (a render size is set, or `hdr`).
        var offscreen: Bool
        /// A render size is set: the window pass scales the scene image. Otherwise an `hdr`
        /// frame renders at the window size, the window pass copies it 1:1 and screenshots
        /// capture the window, as when rendering straight to it.
        var scaled: Bool
        var hdr: Bool
        /// The screen pass of an `hdr` frame has ended.
        var sceneEnded = false
        var windowSize: (width: Int, height: Int)
        /// Secondary windows' drawables drawn this frame (`beginWindowPass(on:)`), presented with it.
        var extraDrawables: [CAMetalDrawable] = []
        /// GPU time of the frame's command buffers, summed as they complete (fallback timing).
        let gpuSpan = LockedValue(0.0)
    }

    private var frame: FrameState?
    /// Window-sized target for frames that couldn't get a drawable (rendered, then dropped).
    private var fallbackWindowTarget: MTLTexture?
    private var currentPass: MetalRenderPass?
    private var currentComputePass: MetalComputePass?

    package init(layer: CAMetalLayer, sampleCount requestedSamples: Int) throws {
        guard let device = MTLCreateSystemDefaultDevice() else { throw GraphicsError("No Metal device available") }
        guard let queue = device.makeCommandQueue() else { throw GraphicsError("Failed to create Metal command queue") }
        self.device = device
        self.queue = queue
        self.layer = layer
        sampleCount = [8, 4, 2, 1].first { $0 <= requestedSamples && device.supportsTextureSampleCount($0) } ?? 1
        maxTextureSize = Self.maxTextureSize(device)
        layer.device = device
        layer.pixelFormat = .bgra8Unorm_srgb
        layer.framebufferOnly = true

        let samplerDescriptor = MTLSamplerDescriptor()
        samplerDescriptor.minFilter = .linear
        samplerDescriptor.magFilter = .linear
        samplerDescriptor.compareFunction = .lessEqual
        samplerDescriptor.sAddressMode = .clampToBorderColor
        samplerDescriptor.tAddressMode = .clampToBorderColor
        samplerDescriptor.borderColor = .opaqueWhite
        guard let sampler = device.makeSamplerState(descriptor: samplerDescriptor) else {
            throw GraphicsError("Failed to create comparison sampler")
        }
        comparisonSampler = sampler

        let linearDescriptor = MTLSamplerDescriptor()
        linearDescriptor.minFilter = .linear
        linearDescriptor.magFilter = .linear
        linearDescriptor.sAddressMode = .clampToEdge
        linearDescriptor.tAddressMode = .clampToEdge
        guard let linear = device.makeSamplerState(descriptor: linearDescriptor) else {
            throw GraphicsError("Failed to create linear sampler")
        }
        linearSampler = linear

        transientRings = (0..<maxFramesInFlight).map { _ in
            TransientRing { size in
                guard let buffer = device.makeBuffer(length: size, options: .storageModeShared) else {
                    throw GraphicsError("Failed to allocate \(size) bytes of transient memory")
                }
                return (MetalBuffer(buffer, counted: .transient), buffer.contents())
            }
        }

        if device.supportsCounterSampling(.atStageBoundary),
           let timestamps = device.counterSets?.first(where: { $0.name == MTLCommonCounterSet.timestamp.rawValue }) {
            let descriptor = MTLCounterSampleBufferDescriptor()
            descriptor.counterSet = timestamps
            descriptor.storageMode = .shared
            descriptor.sampleCount = maxTimedPasses * 4
            passTimestamps = (0..<maxFramesInFlight).compactMap { _ in try? device.makeCounterSampleBuffer(descriptor: descriptor) }
            if passTimestamps.count != maxFramesInFlight { passTimestamps = [] }
            timestampOrigin = device.sampleTimestamps()
            let library = try? device.makeLibrary(source: "kernel void marker(metal::texture2d<float> t [[texture(0)]]) {}", options: nil)
            markerPipeline = library?.makeFunction(name: "marker").flatMap { try? device.makeComputePipelineState(function: $0) }
        }

        for _ in 0..<maxFramesInFlight {
            let length = maxOcclusionQueriesPerFrame * MemoryLayout<UInt64>.size
            guard let buffer = device.makeBuffer(length: length, options: .storageModeShared) else {
                throw GraphicsError("Failed to allocate the occlusion query buffer")
            }
            memset(buffer.contents(), 0, length)
            occlusionResults.append(buffer)
            occlusionBatches.append(OcclusionQueryBatch())
        }

        var blit = PipelineDescriptor(shader: try ShaderSource.load(named: "blit", bundle: .engineResources), vertexLayout: .none)
        blit.cullMode = .none
        blit.depthTest = false
        blit.depthWrite = false
        blitPipeline = try makePipeline(blit) as? MetalPipeline
        blit.shader = try ShaderSource.load(vertex: "blit", fragment: "blit_upscale", bundle: .engineResources)
        blitUpscalePipeline = try makePipeline(blit) as? MetalPipeline

        var rcas = PipelineDescriptor(shader: try ShaderSource.load(named: "fsr_rcas", bundle: .engineResources), vertexLayout: .none)
        rcas.cullMode = .none
        rcas.depthTest = false
        rcas.depthWrite = false
        rcasPipeline = try makePipeline(rcas) as? MetalPipeline
        easuPipeline = try makeUpscalePipeline("fsr_easu", format: .bgra8Unorm)
        taauPipeline = try makeUpscalePipeline("taau", format: .rgba16Float)
    }

    /// Renders into a single-sample color texture of `format` with no depth.
    private func makeUpscalePipeline(_ name: String, format: MTLPixelFormat) throws -> MTLRenderPipelineState {
        let functions = try makeFunctions(ShaderSource.load(named: name, bundle: .engineResources), fragment: true)
        let descriptor = MTLRenderPipelineDescriptor()
        descriptor.vertexFunction = functions.vertex
        descriptor.fragmentFunction = functions.fragment
        descriptor.colorAttachments[0].pixelFormat = format
        return try device.makeRenderPipelineState(descriptor: descriptor)
    }

    package func supports(_ upscaler: Upscaler) -> Bool {
        switch upscaler {
        case .bilinear, .fsr1, .taau: true
        // Reads and writes single-channel storage textures (read-write texture tier 2).
        case .fsr3: device.readWriteTextureSupport == .tier2
        #if canImport(MetalFX)
        case .metalFXSpatial: MTLFXSpatialScalerDescriptor.supportsDevice(device)
        case .metalFXTemporal: MTLFXTemporalScalerDescriptor.supportsDevice(device)
        #else
        case .metalFXSpatial, .metalFXTemporal: false
        #endif
        }
    }

    /// Whether this frame's scene pass feeds a temporal upscaler (needs 1x MSAA; `Engine` ensures it).
    private func temporal(offscreen: Bool) -> Bool {
        offscreen && upscaler.isTemporal && sampleCount == 1
    }

    /// Metal has no query for this; values from the Metal feature set tables (exceeding it
    /// asserts in validation rather than failing gracefully).
    private static func maxTextureSize(_ device: MTLDevice) -> Int {
        if #available(macOS 26.0, *), device.supportsFamily(.apple10) { return 32768 }
        return device.supportsFamily(.apple3) || device.supportsFamily(.mac2) ? 16384 : 8192
    }

    // MARK: - Resources

    package func makeBuffer(bytes: UnsafeRawBufferPointer, usage: BufferUsage) throws -> GPUBuffer {
        guard let base = bytes.baseAddress, bytes.count > 0,
              let buffer = device.makeBuffer(bytes: base, length: bytes.count, options: .storageModeShared)
        else { throw GraphicsError("Failed to create Metal buffer of \(bytes.count) bytes") }
        return MetalBuffer(buffer, counted: .buffer)
    }

    /// Shared memory, so the CPU can zero it (Apple GPUs have unified memory: no cost to the GPU).
    package func makeBuffer(length: Int, usage: BufferUsage) throws -> GPUBuffer {
        guard length > 0, let buffer = device.makeBuffer(length: length, options: .storageModeShared) else {
            throw GraphicsError("Failed to create Metal buffer of \(length) bytes")
        }
        memset(buffer.contents(), 0, length)
        return MetalBuffer(buffer, counted: .buffer)
    }

    /// Blits from this frame's transient memory into the buffer, in the frame's command buffer.
    /// Buffers use default hazard tracking, so the blit waits for earlier command buffers (and
    /// encoders) that read the buffer, and later ones wait for the blit.
    package func updateBuffer(_ buffer: GPUBuffer, offset: Int, bytes: UnsafeRawBufferPointer) throws {
        guard let frame else { preconditionFailure("updateBuffer outside a frame") }
        precondition(currentPass == nil && currentComputePass == nil, "updateBuffer called inside a pass; call it between passes")
        let target = buffer as! MetalBuffer
        try validateBufferUpdate(bufferLength: target.length, offset: offset, byteCount: bytes.count)
        guard bytes.count > 0 else { return }
        let source = uploadTransient(bytes)
        guard let blit = frame.commandBuffer.makeBlitCommandEncoder() else {
            preconditionFailure("Failed to create Metal blit encoder")
        }
        blit.copy(from: (source.buffer as! MetalBuffer).buffer, sourceOffset: source.offset,
                  to: target.buffer, destinationOffset: offset, size: bytes.count)
        blit.endEncoding()
    }

    package func makeTexture(_ descriptor: TextureDescriptor) throws -> GPUTexture {
        if descriptor.storage {
            try descriptor.validateStorage(maxSize: maxTextureSize)
            let textureDescriptor = MTLTextureDescriptor.texture2DDescriptor(
                pixelFormat: Self.storagePixelFormat(descriptor.format), width: descriptor.width, height: descriptor.height,
                mipmapped: false)
            textureDescriptor.usage = [.shaderRead, .shaderWrite]
            textureDescriptor.storageMode = .private
            guard let texture = device.makeTexture(descriptor: textureDescriptor) else {
                throw GraphicsError("Failed to create \(descriptor.width)x\(descriptor.height) storage texture")
            }
            return MetalTexture(texture, format: descriptor.format, counted: .texture)
        }
        guard descriptor.format == .depth32Float else {
            throw GraphicsError("Render targets must be .depth32Float; use makeTexture(pixels:...) for color textures")
        }
        let textureDescriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: .depth32Float, width: descriptor.width, height: descriptor.height, mipmapped: false)
        textureDescriptor.usage = [.renderTarget, .shaderRead]
        textureDescriptor.storageMode = .private
        guard let texture = device.makeTexture(descriptor: textureDescriptor) else {
            throw GraphicsError("Failed to create \(descriptor.width)x\(descriptor.height) texture")
        }
        return MetalTexture(texture, format: descriptor.format, counted: .renderTarget)
    }

    /// Pixel formats of storage textures. Apple GPUs (read-write texture tier 2) can also read
    /// the single-channel formats in shaders with `access::read_write`; `.rg16Float` is write-only
    /// there (sample it with `setTexture`), as FSR 3 uses it.
    private static func storagePixelFormat(_ format: TextureFormat) -> MTLPixelFormat {
        switch format {
        case .rgba16Float: .rgba16Float
        case .r8Unorm: .r8Unorm
        case .r16Float: .r16Float
        case .rg16Float: .rg16Float
        case .r32Float: .r32Float
        default: .rgba8Unorm
        }
    }

    package func supports(_ format: TextureFormat) -> Bool {
        switch format {
        case .bc7Unorm, .bc7Srgb, .bc5Unorm, .bc6hUfloat: device.supportsBCTextureCompression
        case .astc4x4Unorm, .astc4x4Srgb, .astc4x4RG: device.supportsFamily(.apple2)
        // ASTC HDR: Apple6 (A13) and later, so every Apple silicon Mac; no Intel / AMD GPU.
        case .astc4x4HDR: device.supportsFamily(.apple6)
        default: true
        }
    }

    /// The pixel format of sampled textures of `format`.
    private static func sampledPixelFormat(_ format: TextureFormat) -> MTLPixelFormat {
        switch format {
        case .rgba8Srgb: .rgba8Unorm_srgb
        case .rgba16Float: .rgba16Float
        case .bc7Unorm: .bc7_rgbaUnorm
        case .bc7Srgb: .bc7_rgbaUnorm_srgb
        case .astc4x4Unorm, .astc4x4RG: .astc_4x4_ldr
        case .astc4x4Srgb: .astc_4x4_srgb
        case .bc5Unorm: .bc5_rgUnorm
        case .bc6hUfloat: .bc6H_rgbuFloat
        case .astc4x4HDR: .astc_4x4_hdr
        default: .rgba8Unorm
        }
    }

    package func makeRenderTarget(_ descriptor: RenderTargetDescriptor) throws -> GPURenderTarget {
        try descriptor.validate(maxSize: maxTextureSize)
        let (width, height) = (descriptor.width, descriptor.height)
        let samples = descriptor.multisampled ? sampleCount : 1
        let pixelFormat = colorPixelFormat(descriptor.format)
        let textureDescriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: pixelFormat, width: width, height: height, mipmapped: false)
        textureDescriptor.usage = [.renderTarget, .shaderRead]
        textureDescriptor.storageMode = .private
        guard let resolved = device.makeTexture(descriptor: textureDescriptor) else {
            throw GraphicsError("Failed to create \(width)x\(height) render target")
        }
        return MetalRenderTarget(
            resolved: MetalTexture(resolved, format: descriptor.format, counted: .renderTarget),
            msaa: samples > 1 ? try makeAttachment(pixelFormat, width, height, samples: samples) : nil,
            depth: descriptor.depth ? try makeAttachment(screenDepthFormat, width, height, samples: samples) : nil,
            format: MetalPassFormat(color: pixelFormat, samples: samples, depth: descriptor.depth))
    }

    /// The pixel format of color targets of `format` (`.rgba8Srgb` is the window's).
    private func colorPixelFormat(_ format: TextureFormat) -> MTLPixelFormat {
        format == .rgba16Float ? hdrFormat : layer.pixelFormat
    }

    package func makeTexture(levels: [TextureMipLevel], format: TextureFormat) throws -> GPUTexture {
        try format.validateLevels(levels, maxSize: maxTextureSize)
        guard supports(format) else { throw GraphicsError("This GPU can't sample \(format) textures") }
        let (width, height) = (levels[0].width, levels[0].height)
        let pixelFormat = Self.sampledPixelFormat(format)
        let textureDescriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: pixelFormat, width: width, height: height, mipmapped: false)
        textureDescriptor.mipmapLevelCount = levels.count
        textureDescriptor.usage = .shaderRead
        guard let texture = device.makeTexture(descriptor: textureDescriptor) else {
            throw GraphicsError("Failed to create \(width)x\(height) texture")
        }
        for (level, mip) in levels.enumerated() {
            mip.pixels.withUnsafeBytes {
                texture.replace(
                    region: MTLRegionMake2D(0, 0, mip.width, mip.height), mipmapLevel: level, withBytes: $0.baseAddress!,
                    bytesPerRow: format.bytesPerRow(width: mip.width))
            }
        }
        return MetalTexture(texture, format: format, counted: .texture)
    }

    package func updateTexture(_ texture: GPUTexture, region: TextureRegion, mipLevel: Int, bytes: UnsafeRawBufferPointer) throws {
        let target = texture as! MetalTexture
        try target.format.validateUpdate(
            region, mipLevel: mipLevel, byteCount: bytes.count,
            width: target.width, height: target.height, mipLevelCount: target.mipLevelCount)
        // Blit from a staging buffer on the device queue rather than `replace(region:)` from the
        // CPU: command buffers run in commit order with hazard tracking, so frames already
        // submitted still sample the old texels and later frames see the new ones (as on Vulkan).
        guard let staging = device.makeBuffer(bytes: bytes.baseAddress!, length: bytes.count, options: .storageModeShared),
              let commandBuffer = queue.makeCommandBuffer(),
              let blit = commandBuffer.makeBlitCommandEncoder() else {
            throw GraphicsError("Failed to encode a texture update")
        }
        blit.copy(from: staging, sourceOffset: 0, sourceBytesPerRow: target.format.bytesPerRow(width: region.width),
                  sourceBytesPerImage: bytes.count, sourceSize: MTLSize(width: region.width, height: region.height, depth: 1),
                  to: target.texture, destinationSlice: 0, destinationLevel: mipLevel,
                  destinationOrigin: MTLOrigin(x: region.x, y: region.y, z: 0))
        blit.endEncoding()
        commandBuffer.commit()
    }

    package func makeSampler(_ descriptor: SamplerDescriptor) throws -> GPUSampler {
        try samplerCache.sampler(for: descriptor) { descriptor in
            let sampler = MTLSamplerDescriptor()
            sampler.minFilter = descriptor.minFilter.metal
            sampler.magFilter = descriptor.magFilter.metal
            sampler.mipFilter = switch descriptor.mipFilter {
            case .none: .notMipmapped
            case .nearest: .nearest
            case .linear: .linear
            }
            let mode: MTLSamplerAddressMode = switch descriptor.addressMode {
            case .repeat: .repeat
            case .clampToEdge: .clampToEdge
            case .mirrorRepeat: .mirrorRepeat
            }
            sampler.sAddressMode = mode
            sampler.tAddressMode = mode
            guard let state = device.makeSamplerState(descriptor: sampler) else {
                throw GraphicsError("Failed to create sampler")
            }
            return MetalSampler(state: state, descriptor: descriptor)
        }
    }

    /// Compiles `vertex_main` and (if `fragment`) `fragment_main`, from one MSL source or from
    /// one per stage (see `ShaderSource.metalFragmentSource`). `color0Fragment` is the variant
    /// that writes only `[[color(0)]]` (`ShaderSource.metalFragmentColor0Source`), if any.
    private func makeFunctions(_ shader: ShaderSource, fragment: Bool)
        throws -> (vertex: MTLFunction, fragment: MTLFunction?, color0Fragment: MTLFunction?) {
        guard let source = shader.metalSource else {
            throw GraphicsError("Shader has no Metal source")
        }
        let library = try device.makeLibrary(source: source, options: nil)
        guard let vertexFunction = library.makeFunction(name: "vertex_main") else {
            throw GraphicsError("Metal shader must define vertex_main")
        }
        guard fragment else { return (vertexFunction, nil, nil) }
        let fragmentLibrary = try shader.metalFragmentSource.map { try device.makeLibrary(source: $0, options: nil) } ?? library
        guard let fragmentFunction = fragmentLibrary.makeFunction(name: "fragment_main") else {
            throw GraphicsError("Metal shader must define fragment_main")
        }
        let color0Function = try shader.metalFragmentColor0Source.map {
            guard let function = try device.makeLibrary(source: $0, options: nil).makeFunction(name: "fragment_main") else {
                throw GraphicsError("Metal shader must define fragment_main")
            }
            return function
        }
        return (vertexFunction, fragmentFunction, color0Function)
    }

    package func makePipeline(_ descriptor: PipelineDescriptor) throws -> RenderPipeline {
        let functions = try makeFunctions(descriptor.shader, fragment: descriptor.target != .depthOnly || descriptor.depthOnlyFragment)

        let pipelineDescriptor = MTLRenderPipelineDescriptor()
        pipelineDescriptor.vertexFunction = functions.vertex
        pipelineDescriptor.vertexDescriptor = Self.vertexDescriptor(descriptor)

        switch descriptor.target {
        case .screen:
            // Passes without a motion attachment get the color-0-only variant (see
            // ShaderSource.metalFragmentColor0Source); the motion variant below gets the full one.
            pipelineDescriptor.fragmentFunction = functions.color0Fragment ?? functions.fragment
            pipelineDescriptor.depthAttachmentPixelFormat = screenDepthFormat
            pipelineDescriptor.rasterSampleCount = sampleCount
            pipelineDescriptor.isAlphaToCoverageEnabled = descriptor.alphaToCoverage
            let color = pipelineDescriptor.colorAttachments[0]!
            color.pixelFormat = layer.pixelFormat
            color.writeMask = descriptor.colorWrites ? .all : []
            if let factors = descriptor.blendMode.factors {
                color.isBlendingEnabled = true
                color.sourceRGBBlendFactor = factors.sourceColor.metal
                color.destinationRGBBlendFactor = factors.destinationColor.metal
                color.sourceAlphaBlendFactor = factors.sourceAlpha.metal
                color.destinationAlphaBlendFactor = factors.destinationAlpha.metal
            }
        case .depthOnly:
            pipelineDescriptor.fragmentFunction = functions.fragment
            pipelineDescriptor.depthAttachmentPixelFormat = .depth32Float
            pipelineDescriptor.rasterSampleCount = 1
        case .color(let format):
            pipelineDescriptor.fragmentFunction = functions.color0Fragment ?? functions.fragment
            pipelineDescriptor.rasterSampleCount = 1
            pipelineDescriptor.colorAttachments[0].pixelFormat = colorPixelFormat(format)
            pipelineDescriptor.colorAttachments[0].writeMask = descriptor.colorWrites ? .all : []
        }
        let format: MetalPassFormat? = switch descriptor.target {
        case .screen: MetalPassFormat(color: layer.pixelFormat, samples: sampleCount)
        case .depthOnly: nil
        case .color(let color): MetalPassFormat(color: colorPixelFormat(color), samples: 1, depth: false)
        }
        let state = try device.makeRenderPipelineState(descriptor: pipelineDescriptor)

        let depthDescriptor = MTLDepthStencilDescriptor()
        depthDescriptor.depthCompareFunction = descriptor.depthTest ? descriptor.depthCompare.metal : .always
        depthDescriptor.isDepthWriteEnabled = descriptor.depthWrite
        guard let depthState = device.makeDepthStencilState(descriptor: depthDescriptor) else {
            throw GraphicsError("Failed to create depth-stencil state")
        }

        let cull: MTLCullMode = switch descriptor.cullMode {
        case .none: .none
        case .front: .front
        case .back: .back
        }
        let isScreen = descriptor.target == .screen
        return MetalPipeline(
            state: state, depthState: depthState, cullMode: cull, depthBias: descriptor.depthBias, format: format,
            screenDescriptor: isScreen ? pipelineDescriptor : nil, fullFragment: isScreen ? functions.fragment : nil,
            writesMotionVectors: descriptor.writesMotionVectors && descriptor.colorWrites)
    }

    package func makeComputePipeline(_ descriptor: ComputePipelineDescriptor) throws -> ComputePipeline {
        guard let source = descriptor.shader.metalComputeSource else { throw GraphicsError("Compute shader has no Metal source") }
        let size = try descriptor.resolvedWorkgroupSize()
        // MoltenVK compiles kernels with relaxed math; with the default (fast) the same MSL rounds
        // differently in places (long particle simulations drift apart by a few ulps), so match it.
        let options = MTLCompileOptions()
        if #available(macOS 15.0, iOS 18.0, *) { options.mathMode = .relaxed }
        guard let function = try device.makeLibrary(source: source, options: options).makeFunction(name: "compute_main") else {
            throw GraphicsError("Metal compute shader must define compute_main")
        }
        let state = try device.makeComputePipelineState(function: function)
        guard size.count > 0, size.count <= state.maxTotalThreadsPerThreadgroup else {
            throw GraphicsError("Workgroup of \(size) exceeds the \(state.maxTotalThreadsPerThreadgroup) threads this GPU allows")
        }
        return MetalComputePipeline(state: state, workgroupSize: size)
    }

    package func uploadTransient(_ bytes: UnsafeRawBufferPointer) -> TransientBuffer {
        guard let frame else { preconditionFailure("uploadTransient outside a frame") }
        do {
            let allocation = try frame.ring.upload(bytes, alignment: 16)
            return TransientBuffer(buffer: allocation.chunk, offset: allocation.offset, length: bytes.count)
        } catch {
            preconditionFailure("\(error)")
        }
    }

    private static func vertexDescriptor(_ descriptor: PipelineDescriptor) -> MTLVertexDescriptor? {
        let layouts = [(descriptor.vertexLayout, 0), (descriptor.instanceLayout ?? .none, metalInstanceBufferIndex),
                       (descriptor.secondVertexLayout ?? .none, metalSecondVertexBufferIndex)]
        guard layouts.contains(where: { !$0.0.attributes.isEmpty }) else { return nil }
        let vertexDescriptor = MTLVertexDescriptor()
        for (layout, bufferIndex) in layouts where !layout.attributes.isEmpty {
            for attribute in layout.attributes {
                vertexDescriptor.attributes[attribute.location].format = attribute.format.metal
                vertexDescriptor.attributes[attribute.location].offset = attribute.offset
                vertexDescriptor.attributes[attribute.location].bufferIndex = bufferIndex
            }
            vertexDescriptor.layouts[bufferIndex].stride = layout.stride
            vertexDescriptor.layouts[bufferIndex].stepFunction = bufferIndex == metalInstanceBufferIndex ? .perInstance : .perVertex
        }
        return vertexDescriptor
    }

    // MARK: - Frames

    package func beginFrame(framebufferSize: (width: Int, height: Int), renderSize: (width: Int, height: Int)?) throws -> Bool {
        precondition(frame == nil, "beginFrame called twice without endFrame")
        guard framebufferSize.width > 0, framebufferSize.height > 0 else { return false }

        let size = CGSize(width: framebufferSize.width, height: framebufferSize.height)
        if layer.drawableSize != size { layer.drawableSize = size }
        // Reading the drawable back requires a non-framebuffer-only layer.
        let capture = captureNextFrame
        captureNextFrame = false
        let stream = streamNextFrame
        streamNextFrame = false
        if stream { streamsFrames = true }
        layer.framebufferOnly = !(streamsFrames || capture && (renderSize == nil || captureWindow))

        frameSemaphore.wait()
        guard let commandBuffer = queue.makeCommandBuffer() else {
            frameSemaphore.signal()
            return false
        }

        deliverBufferReadbacks()
        let slot = frameNumber % maxFramesInFlight
        let ring = transientRings[slot]
        ring.reset()
        resolveOcclusionQueries(slot: slot)
        frameNumber += 1
        try ensureScreenTargets(width: framebufferSize.width, height: framebufferSize.height)
        let hdr = hdrScene
        // An HDR scene renders offscreen even without a render size (then at the window size).
        if let sceneSize = renderSize ?? (hdr ? framebufferSize : nil) {
            try ensureSceneTargets(width: sceneSize.width, height: sceneSize.height, temporal: temporal(offscreen: renderSize != nil),
                                   hdr: hdr)
        } else {
            sceneTargets = nil
        }
        frame = FrameState(
            commandBuffer: commandBuffer, ring: ring, slot: slot, capture: capture, stream: stream, offscreen: renderSize != nil || hdr,
            scaled: renderSize != nil, hdr: hdr, windowSize: framebufferSize)
        return true
    }

    /// The texture the window is drawn into this frame, acquiring the drawable on first use.
    /// `nextDrawable()` blocks until the window server releases one, so everything recorded
    /// before it (shadow maps, an offscreen scene) is committed first: the GPU works on that
    /// while the CPU waits.
    private func acquireWindowTarget() -> MTLTexture {
        guard var frame else { preconditionFailure("Window target requested outside a frame") }
        if let target = frame.windowTarget { return target }
        commit(frame)
        guard let commandBuffer = queue.makeCommandBuffer() else { preconditionFailure("Failed to create Metal command buffer") }
        frame.commandBuffer = commandBuffer
        if let drawable = layer.nextDrawable() {
            frame.drawable = drawable
            frame.windowTarget = drawable.texture
        } else {
            // Timed out (e.g. the window is occluded): render the frame anyway and drop it.
            let size = frame.windowSize
            if fallbackWindowTarget?.width != size.width || fallbackWindowTarget?.height != size.height {
                let descriptor = MTLTextureDescriptor.texture2DDescriptor(
                    pixelFormat: layer.pixelFormat, width: size.width, height: size.height, mipmapped: false)
                descriptor.usage = .renderTarget
                descriptor.storageMode = .private
                fallbackWindowTarget = device.makeTexture(descriptor: descriptor)
            }
            frame.windowTarget = fallbackWindowTarget
        }
        self.frame = frame
        guard let target = frame.windowTarget else { preconditionFailure("Failed to create a fallback window target") }
        return target
    }

    /// Commits the frame's current command buffer, adding its GPU time to the frame's span,
    /// then calling `completion` once the GPU is done with it.
    private func commit(_ frame: FrameState, completion: (@Sendable () -> Void)? = nil) {
        let span = frame.gpuSpan
        frame.commandBuffer.addCompletedHandler { commandBuffer in
            // A queue completes its command buffers in order, so these never run concurrently.
            if commandBuffer.gpuEndTime > commandBuffer.gpuStartTime {
                span.set(span.get() + commandBuffer.gpuEndTime - commandBuffer.gpuStartTime)
            }
            completion?()
        }
        frame.commandBuffer.commit()
    }

    /// Hands the slot's previous results to their query sets and clears what they used.
    private func resolveOcclusionQueries(slot: Int) {
        let batch = occlusionBatches[slot]
        let used = batch.count
        guard used > 0 else { return }
        let results = occlusionResults[slot].contents().assumingMemoryBound(to: UInt64.self)
        batch.resolve { results[$0] != 0 }
        memset(results, 0, used * MemoryLayout<UInt64>.size)
    }

    package func beginDepthPass(target: GPUTexture, clearDepth: Float) -> RenderPass {
        let passDescriptor = MTLRenderPassDescriptor()
        passDescriptor.depthAttachment.texture = (target as! MetalTexture).texture
        passDescriptor.depthAttachment.loadAction = .clear
        passDescriptor.depthAttachment.storeAction = .store
        passDescriptor.depthAttachment.clearDepth = Double(clearDepth)
        return beginPass(passDescriptor, timedAs: "depth", format: nil)
    }

    package func beginPass(target: GPURenderTarget, clearColor: Vec4, clearDepth: Float, label: String) -> RenderPass {
        let target = target as! MetalRenderTarget
        // Textures are hazard-tracked, so later reads of the result (in this or a later command
        // buffer of the queue) wait for this pass, and this pass waits for earlier frames' reads.
        guard let depth = target.depth else {
            return beginPass(Self.colorOnlyPass(target.resolved.texture), timedAs: label, format: target.format)
        }
        let descriptor = Self.colorDepthPass(
            msaa: target.msaa, target: target.resolved.texture, depth: depth, clearColor: clearColor, clearDepth: clearDepth)
        return beginPass(descriptor, timedAs: label, format: target.format)
    }

    package func beginSceneOutputPass(label: String) -> RenderPass {
        guard let frame, frame.hdr, frame.sceneEnded, let scene = sceneTargets else {
            preconditionFailure("beginSceneOutputPass needs an hdrScene frame whose screen pass has ended")
        }
        return beginPass(Self.colorOnlyPass(scene.resolved), timedAs: label,
                         format: MetalPassFormat(color: layer.pixelFormat, samples: 1, depth: false))
    }

    /// One single-sample color attachment that the pass overwrites completely (not cleared).
    private static func colorOnlyPass(_ target: MTLTexture) -> MTLRenderPassDescriptor {
        let descriptor = MTLRenderPassDescriptor()
        descriptor.colorAttachments[0].texture = target
        descriptor.colorAttachments[0].loadAction = .dontCare
        descriptor.colorAttachments[0].storeAction = .store
        return descriptor
    }

    package func beginScreenPass(clearColor: Vec4, clearDepth: Float) -> RenderPass {
        guard let frame, let targets = screenTargets else { preconditionFailure("beginScreenPass outside a frame") }
        let descriptor = if frame.offscreen, let scene = sceneTargets {
            Self.colorDepthPass(
                msaa: scene.color, target: scene.hdr?.texture ?? scene.resolved, depth: scene.depth, clearColor: clearColor,
                clearDepth: clearDepth)
        } else {
            Self.colorDepthPass(
                msaa: targets.color, target: acquireWindowTarget(), depth: targets.depth, clearColor: clearColor,
                clearDepth: clearDepth)
        }
        let motion = frame.offscreen ? sceneTargets?.motion : nil
        if let motion {
            // Temporal upscaling: motion vectors (0 where nothing is drawn) and depth are kept for the upscaler.
            let attachment = descriptor.colorAttachments[1]!
            attachment.texture = motion
            attachment.loadAction = .clear
            attachment.clearColor = MTLClearColor(red: 0, green: 0, blue: 0, alpha: 0)
            attachment.storeAction = .store
            descriptor.depthAttachment.storeAction = .store
        }
        descriptor.visibilityResultBuffer = occlusionResults[frame.slot]
        let format = MetalPassFormat(color: frame.hdr ? hdrFormat : layer.pixelFormat, samples: sampleCount, motionVectors: motion != nil)
        return beginPass(descriptor, timedAs: "scene", occlusion: occlusionBatches[frame.slot], format: format)
    }

    package func beginWindowPass() -> RenderPass {
        guard let frame, let targets = screenTargets else { preconditionFailure("beginWindowPass outside a frame") }
        guard frame.offscreen, let scene = sceneTargets else {
            guard let currentPass else { preconditionFailure("beginWindowPass must follow beginScreenPass") }
            return currentPass
        }
        endPass()
        precondition(!frame.hdr || frame.sceneEnded, "An hdrScene frame must draw beginSceneOutputPass before the window pass")
        let image = (width: scene.resolved.width, height: scene.resolved.height)
        let rect = letterboxRect(image: image, window: frame.windowSize)
        // At the window size (an HDR frame without a render size) the image is copied 1:1.
        let upscaled = frame.scaled ? upscale(scene, to: (rect.width, rect.height), commandBuffer: frame.commandBuffer) : nil

        let pass = beginPass(Self.colorDepthPass(
            msaa: targets.color, target: acquireWindowTarget(), depth: targets.depth, clearColor: Vec4(0, 0, 0, 1), clearDepth: 1),
            timedAs: "window", format: MetalPassFormat(color: layer.pixelFormat, samples: sampleCount))
        let metalPass = pass as! MetalRenderPass
        if let upscaled {
            // Sharpen (or copy) the upscaled image 1:1 into its pixel-aligned rectangle.
            metalPass.setPipeline(rcasPipeline)
            metalPass.encoder.setViewport(MTLViewport(
                originX: Double(rect.x), originY: Double(rect.y), width: Double(rect.width), height: Double(rect.height),
                znear: 0, zfar: 1))
            metalPass.encoder.setFragmentTexture(upscaled, index: 0)
            metalPass.setPushConstants(RcasConstants(rect: rect, sharpness: upscaler.rcasSharpness))
            metalPass.draw(vertexCount: 3)
            metalPass.encoder.setViewport(MTLViewport(
                originX: 0, originY: 0, width: Double(frame.windowSize.width), height: Double(frame.windowSize.height),
                znear: 0, zfar: 1))
        } else {
            let constants = BlitConstants(image: image, window: frame.windowSize)
            metalPass.setPipeline(constants.upscales ? blitUpscalePipeline : blitPipeline)
            metalPass.encoder.setFragmentTexture(scene.resolved, index: 0)
            metalPass.encoder.setFragmentSamplerState(linearSampler, index: 0)
            metalPass.setPushConstants(constants)
            metalPass.draw(vertexCount: 3)
        }
        return pass
    }

    /// Runs the upscaler's first stage (FSR 1 EASU, TAAU or MetalFX) from the scene image into
    /// a texture of `size`, for the window pass to sharpen or copy. nil means bilinear.
    private func upscale(_ scene: SceneTargets, to size: (width: Int, height: Int),
                         commandBuffer: MTLCommandBuffer) -> MTLTexture? {
        guard upscaler != .bilinear else { return nil }
        let input = (width: scene.resolved.width, height: scene.resolved.height)
        if case .fsr3(let sharpness) = upscaler {
            guard let motion = scene.motion else { return nil }
            do {
                // Its output is a storage texture; it keeps its own histories.
                upscaleTargets = nil
                let fsr3 = try self.fsr3 ?? FSR3Upscaler(device: self)
                self.fsr3 = fsr3
                let inputs = FSR3Inputs(
                    color: MetalTexture(scene.resolvedUnorm, format: .rgba8Unorm), depth: MetalTexture(scene.depth, format: .depth32Float),
                    motion: MetalTexture(motion, format: .rg16Float), temporal: temporalInputs, sharpness: sharpness)
                return (try fsr3.encode(inputs, output: size, device: self) as! MetalTexture).texture
            } catch {
                print("\(upscaler) unavailable, using bilinear: \(error)")
                upscaler = .bilinear
                return nil
            }
        }
        let targets: UpscaleTargets
        do {
            targets = try ensureUpscaleTargets(input: input, output: size)
        } catch {
            print("\(upscaler) unavailable, using bilinear: \(error)")
            upscaler = .bilinear
            return nil
        }
        // A fresh scaler or history has nothing to blend with yet.
        let reset = temporalInputs.resetHistory || !targets.hasHistory
        switch upscaler {
        case .bilinear, .fsr3:
            return nil
        case .fsr1:
            let passDescriptor = MTLRenderPassDescriptor()
            passDescriptor.colorAttachments[0].texture = targets.outputs[0]
            passDescriptor.colorAttachments[0].loadAction = .dontCare
            passDescriptor.colorAttachments[0].storeAction = .store
            time(passDescriptor, as: "upscale")
            guard let encoder = commandBuffer.makeRenderCommandEncoder(descriptor: passDescriptor) else { return nil }
            encoder.setRenderPipelineState(easuPipeline)
            encoder.setFragmentTexture(scene.resolvedUnorm, index: 0)
            var constants = EasuConstants(input: input, output: size)
            encoder.setFragmentBytes(&constants, length: MemoryLayout<EasuConstants>.size, index: metalPushConstantIndex)
            encoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
            encoder.endEncoding()
        #if canImport(MetalFX)
        case .metalFXSpatial:
            guard let scaler = targets.metalFX else { return nil }
            scaler.colorTexture = scene.resolvedUnorm
            scaler.outputTexture = targets.outputs[0]
            time("upscale", input: scene.resolvedUnorm, output: targets.outputs[0], commandBuffer: commandBuffer) { scaler.encode(commandBuffer: commandBuffer) }
        case .metalFXTemporal:
            guard let scaler = targets.metalFXTemporal, let motion = scene.motion else { return nil }
            scaler.colorTexture = scene.resolvedUnorm
            scaler.depthTexture = scene.depth
            scaler.motionTexture = motion
            scaler.outputTexture = targets.outputs[0]
            // Same convention as ours (render pixels, y down, how far the image moved). Checked against
            // a native render of a paused scene: the negated offset more than doubles the error.
            scaler.jitterOffsetX = temporalInputs.jitter.x
            scaler.jitterOffsetY = temporalInputs.jitter.y
            // Motion vectors are in UV units; MetalFX wants render pixels.
            scaler.motionVectorScaleX = Float(input.width)
            scaler.motionVectorScaleY = Float(input.height)
            scaler.isDepthReversed = temporalInputs.reversedDepth
            scaler.reset = reset
            time("upscale", input: scene.resolvedUnorm, output: targets.outputs[0], commandBuffer: commandBuffer) { scaler.encode(commandBuffer: commandBuffer) }
            upscaleTargets?.hasHistory = true
        #else
        case .metalFXSpatial, .metalFXTemporal:
            return nil
        #endif
        case .taau:
            guard let motion = scene.motion else { return nil }
            let next = 1 - targets.current
            let passDescriptor = MTLRenderPassDescriptor()
            passDescriptor.colorAttachments[0].texture = targets.outputs[next]
            passDescriptor.colorAttachments[0].loadAction = .dontCare
            passDescriptor.colorAttachments[0].storeAction = .store
            time(passDescriptor, as: "upscale")
            guard let encoder = commandBuffer.makeRenderCommandEncoder(descriptor: passDescriptor) else { return nil }
            encoder.setRenderPipelineState(taauPipeline)
            // Texture n matches set 2, binding 8 + n in taau.frag.
            encoder.setFragmentTexture(scene.resolvedUnorm, index: 1)
            encoder.setFragmentTexture(scene.depth, index: 2)
            encoder.setFragmentTexture(motion, index: 3)
            encoder.setFragmentTexture(targets.outputs[targets.current], index: 4)
            var constants = TaauConstants(input: input, output: size, inputs: temporalInputs, reset: reset)
            encoder.setFragmentBytes(&constants, length: MemoryLayout<TaauConstants>.size, index: metalPushConstantIndex)
            encoder.drawPrimitives(type: .triangle, vertexStart: 0, vertexCount: 3)
            encoder.endEncoding()
            upscaleTargets?.current = next
            upscaleTargets?.hasHistory = true
            return targets.outputs[next]
        }
        return targets.outputs[0]
    }

    private func ensureUpscaleTargets(input: (width: Int, height: Int), output: (width: Int, height: Int)) throws -> UpscaleTargets {
        let stage = upscaler.firstStage
        if let targets = upscaleTargets, targets.stage == stage, targets.input == input,
           targets.outputs[0].width == output.width, targets.outputs[0].height == output.height {
            return targets
        }
        upscaleTargets = nil
        var usage: MTLTextureUsage = [.renderTarget, .shaderRead]
        var format = MTLPixelFormat.bgra8Unorm
        var spatial: MTLFXSpatialScaler?
        var temporal: MTLFXTemporalScaler?
        switch stage {
        #if canImport(MetalFX)
        case .metalFXSpatial:
            let descriptor = MTLFXSpatialScalerDescriptor()
            descriptor.inputWidth = input.width
            descriptor.inputHeight = input.height
            descriptor.outputWidth = output.width
            descriptor.outputHeight = output.height
            descriptor.colorTextureFormat = .bgra8Unorm
            descriptor.outputTextureFormat = .bgra8Unorm
            descriptor.colorProcessingMode = .perceptual
            guard let made = descriptor.makeSpatialScaler(device: device) else {
                throw GraphicsError("Failed to create a MetalFX spatial scaler")
            }
            spatial = made
            usage.formUnion(made.outputTextureUsage)
        case .metalFXTemporal:
            let descriptor = MTLFXTemporalScalerDescriptor()
            descriptor.inputWidth = input.width
            descriptor.inputHeight = input.height
            descriptor.outputWidth = output.width
            descriptor.outputHeight = output.height
            descriptor.colorTextureFormat = .bgra8Unorm
            descriptor.depthTextureFormat = screenDepthFormat
            descriptor.motionTextureFormat = motionVectorFormat
            descriptor.outputTextureFormat = .bgra8Unorm
            guard let made = descriptor.makeTemporalScaler(device: device) else {
                throw GraphicsError("Failed to create a MetalFX temporal scaler")
            }
            temporal = made
            usage.formUnion(made.outputTextureUsage)
        #else
        case .metalFXSpatial, .metalFXTemporal:
            throw GraphicsError("MetalFX isn't available in this build")
        #endif
        case .taau:
            // Color plus accumulated weight, with headroom so small blends don't stall in 8 bits.
            format = .rgba16Float
        case .none, .easu, .fsr3:
            break
        }
        let descriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: format, width: output.width, height: output.height, mipmapped: false)
        descriptor.usage = usage
        descriptor.storageMode = .private
        let outputs = (0..<(stage == .taau ? 2 : 1)).compactMap { _ in device.makeTexture(descriptor: descriptor) }
        guard outputs.count == (stage == .taau ? 2 : 1) else {
            throw GraphicsError("Failed to create \(output.width)x\(output.height) upscale target")
        }
        let targets = UpscaleTargets(stage: stage, input: input, outputs: outputs, metalFX: spatial, metalFXTemporal: temporal)
        upscaleTargets = targets
        ownTargetMemory["upscale"] = Self.counted(outputs)
        return targets
    }

    /// Color (resolved from `msaa` when multisampled) + depth, both cleared.
    private static func colorDepthPass(msaa: MTLTexture?, target: MTLTexture, depth: MTLTexture,
                                       clearColor: Vec4, clearDepth: Float) -> MTLRenderPassDescriptor {
        let passDescriptor = MTLRenderPassDescriptor()
        let color = passDescriptor.colorAttachments[0]!
        if let msaa {
            color.texture = msaa
            color.resolveTexture = target
            color.storeAction = .multisampleResolve
        } else {
            color.texture = target
            color.storeAction = .store
        }
        color.loadAction = .clear
        color.clearColor = MTLClearColor(
            red: Double(clearColor.x), green: Double(clearColor.y), blue: Double(clearColor.z), alpha: Double(clearColor.w))
        passDescriptor.depthAttachment.texture = depth
        passDescriptor.depthAttachment.loadAction = .clear
        passDescriptor.depthAttachment.storeAction = .dontCare
        passDescriptor.depthAttachment.clearDepth = Double(clearDepth)
        return passDescriptor
    }

    private func beginPass(_ descriptor: MTLRenderPassDescriptor, timedAs name: String,
                           occlusion: OcclusionQueryBatch? = nil, format: MetalPassFormat?) -> RenderPass {
        guard let frame else { preconditionFailure("Render pass started outside a frame") }
        precondition(currentPass == nil && currentComputePass == nil, "Previous pass was not ended")
        time(descriptor, as: name)
        guard let encoder = frame.commandBuffer.makeRenderCommandEncoder(descriptor: descriptor) else {
            preconditionFailure("Failed to create Metal render encoder")
        }
        // Depth-only passes (shadow maps) take their size from the depth attachment.
        let sizing = descriptor.colorAttachments[0].texture ?? descriptor.depthAttachment.texture
        let pass = MetalRenderPass(
            encoder: encoder, transient: frame.ring, comparisonSampler: comparisonSampler,
            targetSize: (sizing?.width ?? 1, sizing?.height ?? 1),
            occlusion: occlusion, format: format)
        currentPass = pass
        return pass
    }

    /// A serial compute encoder in the frame's command buffer: its dispatches run in order, and
    /// hazard tracking (every buffer and texture we create is tracked) orders it against the
    /// render and blit encoders around it, so no explicit barriers are needed.
    package func beginComputePass(label: String) -> ComputePass {
        guard let frame else { preconditionFailure("Compute pass started outside a frame") }
        precondition(currentPass == nil && currentComputePass == nil, "Previous pass was not ended")
        let descriptor = MTLComputePassDescriptor()
        descriptor.dispatchType = .serial
        if !passTimestamps.isEmpty, timedPasses.count < maxTimedPasses {
            let attachment = descriptor.sampleBufferAttachments[0]!
            let first = timedPasses.count * 4
            attachment.sampleBuffer = passTimestamps[frame.slot]
            attachment.startOfEncoderSampleIndex = first
            attachment.endOfEncoderSampleIndex = first + 1
            timedPasses.append(TimedPass(name: label, span: true))
        }
        guard let encoder = frame.commandBuffer.makeComputeCommandEncoder(descriptor: descriptor) else {
            preconditionFailure("Failed to create Metal compute encoder")
        }
        let pass = MetalComputePass(encoder: encoder, transient: frame.ring)
        currentComputePass = pass
        return pass
    }

    /// Blits the range into a new shared buffer in the frame's command buffer; `beginFrame` and
    /// `waitIdle` hand it over once that command buffer has completed.
    package func readBack(_ buffer: GPUBuffer, offset: Int, length: Int, completion: @escaping @MainActor ([UInt8]) -> Void) {
        guard let frame else { preconditionFailure("readBack outside a frame") }
        precondition(currentPass == nil && currentComputePass == nil, "readBack called inside a pass; call it between passes")
        validateBufferReadback(buffer, offset: offset, length: length)
        guard let copy = device.makeBuffer(length: length, options: .storageModeShared),
              let blit = frame.commandBuffer.makeBlitCommandEncoder() else {
            preconditionFailure("Failed to encode a buffer readback")
        }
        blit.copy(from: (buffer as! MetalBuffer).buffer, sourceOffset: offset, to: copy, destinationOffset: 0, size: length)
        blit.endEncoding()
        bufferReadbacks.append((frame.commandBuffer, copy, completion))
    }

    /// Hands finished buffer readbacks to their completions, in request order.
    private func deliverBufferReadbacks(waitingForAll: Bool = false) {
        while let first = bufferReadbacks.first {
            if waitingForAll { first.commandBuffer.waitUntilCompleted() }
            guard first.commandBuffer.status == .completed || first.commandBuffer.status == .error else { return }
            bufferReadbacks.removeFirst()
            first.completion(Array(UnsafeRawBufferPointer(start: first.copy.contents(), count: first.copy.length)))
        }
    }

    /// Samples GPU timestamps around the pass's vertex and fragment stages, for `gpuPassTimes`.
    /// A pass's time is the sum of the two stages. Measuring from vertex start to fragment end
    /// instead would include waits: on a tile GPU the fragment stage often waits for the previous
    /// pass to finish, or for the window server to release the drawable.
    private func time(_ descriptor: MTLRenderPassDescriptor, as name: String) {
        guard let frame, !passTimestamps.isEmpty, timedPasses.count < maxTimedPasses else { return }
        let attachment = descriptor.sampleBufferAttachments[0]!
        let first = timedPasses.count * 4
        attachment.sampleBuffer = passTimestamps[frame.slot]
        attachment.startOfVertexSampleIndex = first
        attachment.endOfVertexSampleIndex = first + 1
        attachment.startOfFragmentSampleIndex = first + 2
        attachment.endOfFragmentSampleIndex = first + 3
        timedPasses.append(TimedPass(name: name))
    }

    /// Times work encoded by `body` that isn't one of our render passes (MetalFX encodes its own
    /// compute passes), from reading `input` to writing `output`. One-thread compute passes
    /// before and after it sample the start and the end (an empty pass samples nothing). Each
    /// binds one of the textures, so hazard tracking orders it after the input's writer and
    /// after the work; unbound, the GPU may run the markers alongside it.
    private func time(_ name: String, input: MTLTexture, output: MTLTexture, commandBuffer: MTLCommandBuffer,
                      _ body: () -> Void) {
        guard let frame, let markerPipeline, !passTimestamps.isEmpty, timedPasses.count < maxTimedPasses else {
            return body()
        }
        let first = timedPasses.count * 4
        func marker(start: Int, end: Int, texture: MTLTexture) {
            let descriptor = MTLComputePassDescriptor()
            let attachment = descriptor.sampleBufferAttachments[0]!
            attachment.sampleBuffer = passTimestamps[frame.slot]
            attachment.startOfEncoderSampleIndex = start
            attachment.endOfEncoderSampleIndex = end
            guard let encoder = commandBuffer.makeComputeCommandEncoder(descriptor: descriptor) else { return }
            encoder.setComputePipelineState(markerPipeline)
            encoder.setTexture(texture, index: 0)
            encoder.dispatchThreads(MTLSize(width: 1, height: 1, depth: 1), threadsPerThreadgroup: MTLSize(width: 1, height: 1, depth: 1))
            encoder.endEncoding()
        }
        marker(start: first, end: MTLCounterDontSample, texture: input)
        body()
        marker(start: MTLCounterDontSample, end: first + 1, texture: output)
        timedPasses.append(TimedPass(name: name, span: true))
    }

    /// Converts the frame's pass timestamps to `lastPassTimes` once the GPU is done.
    private func resolvePassTimes(of commandBuffer: MTLCommandBuffer, slot: Int) {
        guard !timedPasses.isEmpty else { return }
        let passes = timedPasses
        timedPasses = []
        // Only read once the GPU is done with it, and not reused until this slot comes back around.
        nonisolated(unsafe) let sampleBuffer = passTimestamps[slot]
        let passTimes = lastPassTimes
        let device = device
        let origin = timestampOrigin
        commandBuffer.addCompletedHandler { _ in
            guard let data = try? sampleBuffer.resolveCounterRange(0..<passes.count * 4) else { return }
            // GPU ticks have no fixed unit: measure them against the CPU clock (nanoseconds) since startup.
            let now = device.sampleTimestamps()
            guard now.gpu > origin.gpu, now.cpu > origin.cpu else { return }
            let nanosecondsPerTick = Double(now.cpu - origin.cpu) / Double(now.gpu - origin.gpu)
            let times = data.withUnsafeBytes { raw in
                let ticks = raw.bindMemory(to: MTLCounterResultTimestamp.self)
                // A stage that didn't run (e.g. no draws) samples an error value or zeros.
                func stage(_ start: Int) -> UInt64 {
                    let begin = ticks[start].timestamp, end = ticks[start + 1].timestamp
                    guard begin != MTLCounterErrorValue, end != MTLCounterErrorValue, begin > 0, end > begin else { return 0 }
                    return end - begin
                }
                return passes.indices.map { i in
                    let busy = passes[i].span ? stage(i * 4) : stage(i * 4) + stage(i * 4 + 2)
                    return GPUPassTime(name: passes[i].name, seconds: Double(busy) * nanosecondsPerTick * 1e-9)
                }
            }
            passTimes.set(times)
        }
    }

    package func endPass() {
        if let compute = currentComputePass {
            compute.encoder.endEncoding()
            currentComputePass = nil
            return
        }
        // Only the scene pass has occlusion queries.
        if currentPass?.occlusion != nil { frame?.sceneEnded = true }
        currentPass?.occlusion?.checkClosed()
        currentPass?.encoder.endEncoding()
        currentPass = nil
    }

    package func takeStreamedFrame() -> StreamedFrame? {
        streamedFrame.exchange(nil)
    }

    package func endFrame() throws -> Image? {
        guard let frame else { return nil }
        endPass()
        self.frame = nil

        var readback: (buffer: MTLBuffer, width: Int, height: Int)?
        if frame.capture, let texture = frame.scaled && !captureWindow ? sceneTargets?.resolved : frame.drawable?.texture {
            let bytesPerRow = texture.width * 4
            if let buffer = device.makeBuffer(length: bytesPerRow * texture.height, options: .storageModeShared),
               let blit = frame.commandBuffer.makeBlitCommandEncoder() {
                blit.copy(
                    from: texture, sourceSlice: 0, sourceLevel: 0,
                    sourceOrigin: MTLOrigin(x: 0, y: 0, z: 0),
                    sourceSize: MTLSize(width: texture.width, height: texture.height, depth: 1),
                    to: buffer, destinationOffset: 0,
                    destinationBytesPerRow: bytesPerRow, destinationBytesPerImage: bytesPerRow * texture.height)
                blit.endEncoding()
                readback = (buffer, texture.width, texture.height)
            }
        }

        var streamCopy: (buffer: MTLBuffer, width: Int, height: Int)?
        if frame.stream, let window = frame.windowTarget, let blit = frame.commandBuffer.makeBlitCommandEncoder() {
            // Reduced on the GPU when the size allows: copied into a mipmapped texture whose
            // mipmaps are generated, then read from the level that is `streamReduction` smaller.
            var source = window
            var level = 0
            let reduction = streamReduction
            if reduction > 1, reduction & (reduction - 1) == 0, window.width % reduction == 0, window.height % reduction == 0 {
                let levels = reduction.trailingZeroBitCount + 1
                if streamMipTexture.map({ $0.width != window.width || $0.height != window.height || $0.mipmapLevelCount != levels }) ?? true {
                    let descriptor = MTLTextureDescriptor.texture2DDescriptor(
                        pixelFormat: window.pixelFormat, width: window.width, height: window.height, mipmapped: true)
                    descriptor.mipmapLevelCount = levels
                    descriptor.usage = [.shaderRead, .renderTarget]
                    descriptor.storageMode = .private
                    streamMipTexture = device.makeTexture(descriptor: descriptor)
                }
                if let mips = streamMipTexture {
                    blit.copy(from: window, sourceSlice: 0, sourceLevel: 0, to: mips, destinationSlice: 0, destinationLevel: 0,
                              sliceCount: 1, levelCount: 1)
                    blit.generateMipmaps(for: mips)
                    source = mips
                    level = levels - 1
                }
            }
            let width = max(1, source.width >> level), height = max(1, source.height >> level)
            let bytesPerRow = width * 4
            let length = bytesPerRow * height
            var buffer = streamBuffers[frame.slot]
            if buffer.map({ $0.length != length }) ?? true {
                buffer = device.makeBuffer(length: length, options: .storageModeShared)
                streamBuffers[frame.slot] = buffer
            }
            if let buffer {
                blit.copy(
                    from: source, sourceSlice: 0, sourceLevel: level, sourceOrigin: MTLOrigin(x: 0, y: 0, z: 0),
                    sourceSize: MTLSize(width: width, height: height, depth: 1),
                    to: buffer, destinationOffset: 0, destinationBytesPerRow: bytesPerRow,
                    destinationBytesPerImage: length)
                streamCopy = (buffer, width, height)
            }
            blit.endEncoding()
        }

        var targetCopies: [(buffer: MTLBuffer, width: Int, height: Int, completion: @MainActor (Image) -> Void)] = []
        for (target, completion) in targetReadbacks {
            let texture = target.resolved.texture
            let bytesPerRow = texture.width * 4
            guard let buffer = device.makeBuffer(length: bytesPerRow * texture.height, options: .storageModeShared),
                  let blit = frame.commandBuffer.makeBlitCommandEncoder() else { continue }
            blit.copy(
                from: texture, sourceSlice: 0, sourceLevel: 0, sourceOrigin: MTLOrigin(x: 0, y: 0, z: 0),
                sourceSize: MTLSize(width: texture.width, height: texture.height, depth: 1),
                to: buffer, destinationOffset: 0, destinationBytesPerRow: bytesPerRow,
                destinationBytesPerImage: bytesPerRow * texture.height)
            blit.endEncoding()
            targetCopies.append((buffer, texture.width, texture.height, completion))
        }
        targetReadbacks.removeAll()

        resolvePassTimes(of: frame.commandBuffer, slot: frame.slot)
        if let drawable = frame.drawable { frame.commandBuffer.present(drawable) }
        for drawable in frame.extraDrawables { frame.commandBuffer.present(drawable) }
        let semaphore = frameSemaphore
        let gpuTime = lastGPUTime
        let span = frame.gpuSpan
        let streamed = streamedFrame
        // The buffer is read here, before the slot is released: the frame that reuses it waits on the semaphore.
        nonisolated(unsafe) let streamSource = streamCopy
        commit(frame) {
            gpuTime.set(span.get())
            if let copy = streamSource {
                let length = copy.buffer.length
                let bytes = [UInt8](unsafeUninitializedCapacity: length) { destination, count in
                    memcpy(destination.baseAddress!, copy.buffer.contents(), length)
                    count = length
                }
                streamed.set(StreamedFrame(width: copy.width, height: copy.height, bgra: bytes))
            }
            semaphore.signal()
        }

        if !targetCopies.isEmpty {
            frame.commandBuffer.waitUntilCompleted()
            for copy in targetCopies {
                let bytes = UnsafeRawBufferPointer(start: copy.buffer.contents(), count: copy.buffer.length)
                copy.completion(Image(width: copy.width, height: copy.height, bgra: bytes, bytesPerRow: copy.width * 4))
            }
        }
        guard let readback else { return nil }
        frame.commandBuffer.waitUntilCompleted()
        let bytes = UnsafeRawBufferPointer(start: readback.buffer.contents(), count: readback.buffer.length)
        return Image(width: readback.width, height: readback.height, bgra: bytes, bytesPerRow: readback.width * 4)
    }

    package func readBack(_ target: GPURenderTarget, completion: @escaping @MainActor (Image) -> Void) {
        targetReadbacks.append((target as! MetalRenderTarget, completion))
    }

    package func waitIdle() {
        // Commit an empty command buffer and wait: the queue executes in order.
        let commandBuffer = queue.makeCommandBuffer()
        commandBuffer?.commit()
        commandBuffer?.waitUntilCompleted()
        if frame == nil { deliverBufferReadbacks(waitingForAll: true) }
    }

    package func shutdown() {}

    /// Multisampled color (when MSAA is on) and depth matching the drawable size.
    private func ensureScreenTargets(width: Int, height: Int) throws {
        if let targets = screenTargets, targets.depth.width == width, targets.depth.height == height { return }
        screenTargets = (sampleCount > 1 ? try makeAttachment(layer.pixelFormat, width, height) : nil,
                         try makeAttachment(screenDepthFormat, width, height))
    }

    /// Offscreen scene targets at the render size. `temporal` adds motion vectors and keeps the
    /// depth; `hdr` renders the scene into an RGBA16F image, then `resolved` in the output pass.
    private func ensureSceneTargets(width: Int, height: Int, temporal: Bool, hdr: Bool) throws {
        if let targets = sceneTargets, targets.resolved.width == width, targets.resolved.height == height,
           (targets.motion != nil) == temporal, (targets.hdr != nil) == hdr {
            return
        }
        sceneTargets = nil  // free the old ones before allocating (they can be huge)
        let descriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: layer.pixelFormat, width: width, height: height, mipmapped: false)
        // No `.pixelFormatView`: a view that only drops sRGB doesn't need it, and it disables lossless
        // compression, which made sampling this texture 3-4x slower.
        descriptor.usage = [.renderTarget, .shaderRead]
        descriptor.storageMode = .private
        guard let resolved = device.makeTexture(descriptor: descriptor),
              let resolvedUnorm = resolved.makeTextureView(pixelFormat: .bgra8Unorm)
        else {
            throw GraphicsError("Failed to create \(width)x\(height) render target")
        }
        sceneTargets = SceneTargets(
            color: sampleCount > 1 ? try makeAttachment(hdr ? hdrFormat : layer.pixelFormat, width, height) : nil,
            depth: temporal ? try makeSampledTarget(screenDepthFormat, width, height)
                : try makeAttachment(screenDepthFormat, width, height),
            resolved: resolved,
            resolvedUnorm: resolvedUnorm,
            motion: temporal ? try makeSampledTarget(motionVectorFormat, width, height) : nil,
            hdr: hdr ? MetalTexture(try makeSampledTarget(hdrFormat, width, height), format: .rgba16Float) : nil)
    }

    /// A single-sample render target that later passes read (temporal upscaler inputs).
    private func makeSampledTarget(_ format: MTLPixelFormat, _ width: Int, _ height: Int) throws -> MTLTexture {
        let descriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: format, width: width, height: height, mipmapped: false)
        descriptor.usage = [.renderTarget, .shaderRead]
        descriptor.storageMode = .private
        guard let texture = device.makeTexture(descriptor: descriptor) else {
            throw GraphicsError("Failed to create \(width)x\(height) render target")
        }
        return texture
    }

    /// A pass attachment that is never stored, with `samples` (default: the device's MSAA) samples.
    private func makeAttachment(_ format: MTLPixelFormat, _ width: Int, _ height: Int, samples: Int? = nil) throws -> MTLTexture {
        let samples = samples ?? sampleCount
        let descriptor = MTLTextureDescriptor.texture2DDescriptor(
            pixelFormat: format, width: width, height: height, mipmapped: false)
        descriptor.usage = .renderTarget
        // Tile memory is enough for attachments that are never stored (Apple GPUs only).
        descriptor.storageMode = device.supportsFamily(.apple1) ? .memoryless : .private
        if samples > 1 {
            descriptor.textureType = .type2DMultisample
            descriptor.sampleCount = samples
        }
        guard let texture = device.makeTexture(descriptor: descriptor) else {
            throw GraphicsError("Failed to create \(width)x\(height) render target")
        }
        return texture
    }
}

final class MetalRenderPass: RenderPass {
    let encoder: MTLRenderCommandEncoder
    private let transient: TransientRing<MetalBuffer>
    private let comparisonSampler: MTLSamplerState
    private var indexBuffer: (buffer: MTLBuffer, offset: Int, type: IndexType)?
    private let targetSize: (width: Int, height: Int)
    /// Set for passes with a visibility-result buffer (the screen pass).
    let occlusion: OcclusionQueryBatch?
    /// The pass's attachments, which pick each pipeline's variant (nil: a depth-only pass).
    let format: MetalPassFormat?

    init(encoder: MTLRenderCommandEncoder, transient: TransientRing<MetalBuffer>, comparisonSampler: MTLSamplerState,
         targetSize: (width: Int, height: Int), occlusion: OcclusionQueryBatch?, format: MetalPassFormat?) {
        self.encoder = encoder
        self.targetSize = targetSize
        self.transient = transient
        self.comparisonSampler = comparisonSampler
        self.occlusion = occlusion
        self.format = format
        encoder.setFrontFacing(.counterClockwise)
    }

    func setPipeline(_ pipeline: RenderPipeline) {
        let pipeline = pipeline as! MetalPipeline
        encoder.setRenderPipelineState(pipeline.state(for: format))
        encoder.setDepthStencilState(pipeline.depthState)
        encoder.setCullMode(pipeline.cullMode)
        let bias = pipeline.depthBias ?? DepthBias(constant: 0, slopeScale: 0)
        encoder.setDepthBias(bias.constant, slopeScale: bias.slopeScale, clamp: 0)
    }

    func setVertexBuffer(_ buffer: GPUBuffer, offset: Int, index: Int) {
        encoder.setVertexBuffer((buffer as! MetalBuffer).buffer, offset: offset, index: index == 2 ? metalSecondVertexBufferIndex : index)
    }

    func setVertexData(_ bytes: UnsafeRawBufferPointer, index: Int) {
        let allocation = upload(bytes, alignment: 16)
        encoder.setVertexBuffer(allocation.chunk.buffer, offset: allocation.offset, index: index == 2 ? metalSecondVertexBufferIndex : index)
    }

    func setUniformData(_ bytes: UnsafeRawBufferPointer) {
        precondition(bytes.count <= maxUniformDataSize, "Uniform data exceeds \(maxUniformDataSize) bytes")
        let allocation = upload(bytes, alignment: 256)
        encoder.setVertexBuffer(allocation.chunk.buffer, offset: allocation.offset, index: metalUniformBufferIndex)
        encoder.setFragmentBuffer(allocation.chunk.buffer, offset: allocation.offset, index: metalUniformBufferIndex)
    }

    func setTexture(_ texture: GPUTexture) {
        encoder.setFragmentTexture((texture as! MetalTexture).texture, index: 0)
        encoder.setFragmentSamplerState(comparisonSampler, index: 0)
    }

    func setUniformBuffer(_ buffer: GPUBuffer, offset: Int, index: Int, stage: ShaderStage) {
        precondition(uniformBufferIndices.contains(index), "Uniform buffer index \(index) is outside \(uniformBufferIndices)")
        precondition(offset % uniformBufferOffsetAlignment == 0, "Uniform buffer offset must be a multiple of \(uniformBufferOffsetAlignment)")
        let buffer = (buffer as! MetalBuffer).buffer
        if stage.contains(.vertex) { encoder.setVertexBuffer(buffer, offset: offset, index: index) }
        if stage.contains(.fragment) { encoder.setFragmentBuffer(buffer, offset: offset, index: index) }
    }

    func setUniformData(_ bytes: UnsafeRawBufferPointer, index: Int, stage: ShaderStage) {
        precondition(uniformBufferIndices.contains(index), "Uniform buffer index \(index) is outside \(uniformBufferIndices)")
        let allocation = upload(bytes, alignment: uniformBufferOffsetAlignment)
        if stage.contains(.vertex) { encoder.setVertexBuffer(allocation.chunk.buffer, offset: allocation.offset, index: index) }
        if stage.contains(.fragment) { encoder.setFragmentBuffer(allocation.chunk.buffer, offset: allocation.offset, index: index) }
    }

    func setTexture(_ texture: GPUTexture, index: Int, stage: ShaderStage) {
        precondition(textureIndices.contains(index), "Texture index \(index) is outside \(textureIndices)")
        let texture = texture as! MetalTexture
        if stage.contains(.vertex) { encoder.setVertexTexture(texture.texture, index: index) }
        if stage.contains(.fragment) { encoder.setFragmentTexture(texture.texture, index: index) }
    }

    func setSampler(_ sampler: GPUSampler, index: Int, stage: ShaderStage) {
        precondition(textureIndices.contains(index), "Sampler index \(index) is outside \(textureIndices)")
        let state = (sampler as! MetalSampler).state
        if stage.contains(.vertex) { encoder.setVertexSamplerState(state, index: index) }
        if stage.contains(.fragment) { encoder.setFragmentSamplerState(state, index: index) }
    }

    func setIndexBuffer(_ buffer: GPUBuffer, type: IndexType) {
        indexBuffer = ((buffer as! MetalBuffer).buffer, 0, type)
    }

    func setIndexData(_ bytes: UnsafeRawBufferPointer, type: IndexType) {
        let allocation = upload(bytes, alignment: 16)
        indexBuffer = (allocation.chunk.buffer, allocation.offset, type)
    }

    func setScissorRect(_ rect: ScissorRect?) {
        let r = (rect ?? ScissorRect(x: 0, y: 0, width: targetSize.width, height: targetSize.height))
            .clamped(toWidth: targetSize.width, height: targetSize.height)
        encoder.setScissorRect(MTLScissorRect(x: r.x, y: r.y, width: r.width, height: r.height))
    }

    func setPushConstants(_ bytes: UnsafeRawBufferPointer) {
        precondition(bytes.count <= maxPushConstantSize, "Push constants exceed \(maxPushConstantSize) bytes")
        guard let base = bytes.baseAddress else { return }
        encoder.setVertexBytes(base, length: bytes.count, index: metalPushConstantIndex)
        encoder.setFragmentBytes(base, length: bytes.count, index: metalPushConstantIndex)
    }

    func draw(vertexCount: Int, instanceCount: Int, firstVertex: Int) {
        encoder.drawPrimitives(
            type: .triangle, vertexStart: firstVertex, vertexCount: vertexCount, instanceCount: instanceCount)
    }

    func setStorageBuffer(_ buffer: GPUBuffer, offset: Int, index: Int, stage: ShaderStage) {
        validateStorageBinding(buffer, offset: offset, index: index)
        let buffer = (buffer as! MetalBuffer).buffer
        if stage.contains(.vertex) { encoder.setVertexBuffer(buffer, offset: offset, index: metalStorageBufferBase + index) }
        if stage.contains(.fragment) { encoder.setFragmentBuffer(buffer, offset: offset, index: metalStorageBufferBase + index) }
    }

    func drawIndirect(_ buffer: GPUBuffer, offset: Int) {
        encoder.drawPrimitives(type: .triangle, indirectBuffer: (buffer as! MetalBuffer).buffer, indirectBufferOffset: offset)
    }

    func drawIndexedIndirect(_ buffer: GPUBuffer, offset: Int) {
        guard let (indices, indexOffset, type) = indexBuffer else { preconditionFailure("drawIndexedIndirect without an index buffer") }
        encoder.drawIndexedPrimitives(
            type: .triangle, indexType: type == .uint16 ? .uint16 : .uint32, indexBuffer: indices, indexBufferOffset: indexOffset,
            indirectBuffer: (buffer as! MetalBuffer).buffer, indirectBufferOffset: offset)
    }

    func drawIndexed(indexCount: Int, instanceCount: Int, firstIndex: Int) {
        guard let (buffer, offset, type) = indexBuffer else { preconditionFailure("drawIndexed without an index buffer") }
        encoder.drawIndexedPrimitives(
            type: .triangle,
            indexCount: indexCount,
            indexType: type == .uint16 ? .uint16 : .uint32,
            indexBuffer: buffer,
            indexBufferOffset: offset + firstIndex * type.size,
            instanceCount: instanceCount)
    }

    func beginOcclusionQuery(_ set: OcclusionQuerySet, index: Int) {
        guard let occlusion else { preconditionFailure("Occlusion queries are only supported in the screen pass") }
        let slot = occlusion.begin(set, index: index)
        encoder.setVisibilityResultMode(.boolean, offset: slot * MemoryLayout<UInt64>.size)
    }

    func endOcclusionQuery() {
        guard let occlusion else { preconditionFailure("Occlusion queries are only supported in the screen pass") }
        _ = occlusion.end()
        encoder.setVisibilityResultMode(.disabled, offset: 0)
    }

    private func upload(_ bytes: UnsafeRawBufferPointer, alignment: Int) -> TransientRing<MetalBuffer>.Allocation {
        do {
            return try transient.upload(bytes, alignment: alignment)
        } catch {
            preconditionFailure("\(error)")
        }
    }
}

/// See `ComputePass`. Bindings go straight to the encoder, which keeps them across dispatches.
final class MetalComputePass: ComputePass {
    let encoder: MTLComputeCommandEncoder
    private let transient: TransientRing<MetalBuffer>
    private var pipeline: MetalComputePipeline?

    init(encoder: MTLComputeCommandEncoder, transient: TransientRing<MetalBuffer>) {
        self.encoder = encoder
        self.transient = transient
    }

    func setPipeline(_ pipeline: ComputePipeline) {
        let pipeline = pipeline as! MetalComputePipeline
        encoder.setComputePipelineState(pipeline.state)
        self.pipeline = pipeline
    }

    func setStorageBuffer(_ buffer: GPUBuffer, offset: Int, index: Int) {
        validateStorageBinding(buffer, offset: offset, index: index)
        encoder.setBuffer((buffer as! MetalBuffer).buffer, offset: offset, index: metalStorageBufferBase + index)
    }

    func setStorageTexture(_ texture: GPUTexture, index: Int) {
        precondition(storageTextureIndices.contains(index), "Storage texture index \(index) is outside \(storageTextureIndices)")
        let texture = (texture as! MetalTexture).texture
        precondition(texture.usage.contains(.shaderWrite), "Not a storage texture (TextureDescriptor.storage)")
        encoder.setTexture(texture, index: metalStorageTextureBase + index)
    }

    func setTexture(_ texture: GPUTexture, index: Int) {
        precondition(textureIndices.contains(index), "Texture index \(index) is outside \(textureIndices)")
        encoder.setTexture((texture as! MetalTexture).texture, index: index)
    }

    func setSampler(_ sampler: GPUSampler, index: Int) {
        precondition(textureIndices.contains(index), "Sampler index \(index) is outside \(textureIndices)")
        encoder.setSamplerState((sampler as! MetalSampler).state, index: index)
    }

    func setUniformBuffer(_ buffer: GPUBuffer, offset: Int, index: Int) {
        precondition(uniformBufferIndices.contains(index), "Uniform buffer index \(index) is outside \(uniformBufferIndices)")
        precondition(offset % uniformBufferOffsetAlignment == 0, "Uniform buffer offset must be a multiple of \(uniformBufferOffsetAlignment)")
        encoder.setBuffer((buffer as! MetalBuffer).buffer, offset: offset, index: index)
    }

    func setUniformData(_ bytes: UnsafeRawBufferPointer, index: Int) {
        precondition(uniformBufferIndices.contains(index), "Uniform buffer index \(index) is outside \(uniformBufferIndices)")
        precondition(bytes.count <= maxUniformBufferSize, "Uniform data exceeds \(maxUniformBufferSize) bytes")
        do {
            let allocation = try transient.upload(bytes, alignment: uniformBufferOffsetAlignment)
            encoder.setBuffer(allocation.chunk.buffer, offset: allocation.offset, index: index)
        } catch {
            preconditionFailure("\(error)")
        }
    }

    func setPushConstants(_ bytes: UnsafeRawBufferPointer) {
        precondition(bytes.count <= maxPushConstantSize, "Push constants exceed \(maxPushConstantSize) bytes")
        guard let base = bytes.baseAddress else { return }
        encoder.setBytes(base, length: bytes.count, index: metalPushConstantIndex)
    }

    func dispatch(groups: ComputeSize) {
        guard let pipeline else { preconditionFailure("dispatch without a compute pipeline") }
        guard groups.count > 0 else { return }
        let size = pipeline.workgroupSize
        encoder.dispatchThreadgroups(MTLSize(width: groups.x, height: groups.y, depth: groups.z),
                                     threadsPerThreadgroup: MTLSize(width: size.x, height: size.y, depth: size.z))
    }

    /// Hazard tracking orders the argument read after the dispatches that wrote them.
    func dispatchIndirect(buffer: GPUBuffer, offset: Int) {
        guard let pipeline else { preconditionFailure("dispatch without a compute pipeline") }
        validateDispatchIndirect(buffer, offset: offset)
        let size = pipeline.workgroupSize
        encoder.dispatchThreadgroups(indirectBuffer: (buffer as! MetalBuffer).buffer, indirectBufferOffset: offset,
                                     threadsPerThreadgroup: MTLSize(width: size.x, height: size.y, depth: size.z))
    }
}

private extension SamplerFilter {
    var metal: MTLSamplerMinMagFilter { self == .nearest ? .nearest : .linear }
}

extension BlendFactor {
    var metal: MTLBlendFactor {
        switch self {
        case .zero: .zero
        case .one: .one
        case .sourceAlpha: .sourceAlpha
        case .oneMinusSourceAlpha: .oneMinusSourceAlpha
        case .destinationColor: .destinationColor
        }
    }
}

private extension VertexFormat {
    var metal: MTLVertexFormat {
        switch self {
        case .float: .float
        case .float2: .float2
        case .float3: .float3
        case .float4: .float4
        }
    }
}

private extension CompareFunction {
    var metal: MTLCompareFunction {
        switch self {
        case .never: .never
        case .less: .less
        case .lessEqual: .lessEqual
        case .equal: .equal
        case .greater: .greater
        case .greaterEqual: .greaterEqual
        case .always: .always
        }
    }
}

// MARK: - Secondary windows

/// A secondary window's `CAMetalLayer` with its multisampled color and depth attachments.
@MainActor final class MetalWindowSurface: WindowSurface {
    let layer: CAMetalLayer
    var color: MTLTexture?
    var depth: MTLTexture?

    init(layer: CAMetalLayer) { self.layer = layer }
}

extension MetalRenderDevice: FrameStreaming {}

extension MetalRenderDevice: WindowSurfaceRendering {
    package func makeWindowSurface(for window: PlatformWindow) throws -> WindowSurface {
        #if os(macOS)
        guard let window = window as? AppKitWindow else { throw GraphicsError("Metal draws into AppKit windows only") }
        let surface = MetalWindowSurface(layer: window.metalLayer)
        surface.layer.device = device
        surface.layer.pixelFormat = layer.pixelFormat
        surface.layer.framebufferOnly = true
        // Paced by the main window: a secondary window waiting for its display's refresh as
        // well would halve the frame rate when the two are out of step (or on other displays).
        surface.layer.displaySyncEnabled = false
        return surface
        #else
        // iOS has one window per scene (`makeSecondaryWindow` returns nil there).
        throw GraphicsError("Secondary windows aren't available on iOS")
        #endif
    }

    package func beginWindowPass(on surface: WindowSurface, size: (width: Int, height: Int), clearColor: Vec4) -> RenderPass? {
        guard let surface = surface as? MetalWindowSurface, frame != nil, size.width > 0, size.height > 0 else { return nil }
        endPass()
        let drawableSize = CGSize(width: size.width, height: size.height)
        if surface.layer.drawableSize != drawableSize { surface.layer.drawableSize = drawableSize }
        if surface.depth?.width != size.width || surface.depth?.height != size.height {
            surface.color = sampleCount > 1 ? try? makeAttachment(layer.pixelFormat, size.width, size.height) : nil
            surface.depth = try? makeAttachment(screenDepthFormat, size.width, size.height)
        }
        guard let depth = surface.depth, sampleCount == 1 || surface.color != nil,
              let drawable = surface.layer.nextDrawable() else { return nil }
        frame?.extraDrawables.append(drawable)
        let descriptor = Self.colorDepthPass(msaa: surface.color, target: drawable.texture, depth: depth, clearColor: clearColor,
                                             clearDepth: 1)
        return beginPass(descriptor, timedAs: "window", format: MetalPassFormat(color: layer.pixelFormat, samples: sampleCount))
    }

    package func destroyWindowSurface(_ surface: WindowSurface) {
        // Drawables in flight keep their own textures alive; nothing to wait for.
        guard let surface = surface as? MetalWindowSurface else { return }
        surface.color = nil
        surface.depth = nil
    }
}
#endif
