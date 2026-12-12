#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

/// `SceneRenderer`'s screen-space lighting (Roadmap 8A): ambient occlusion (GTAO), indirect
/// diffuse light (SSGI) and reflections (SSR), the `PostProcessSettings` switches
/// `ambientOcclusion`, `screenSpaceGI` and `screenSpaceReflections`.
///
/// How it fits the forward renderer: the lit shaders need the result while they shade (occlusion
/// and indirect light belong to the ambient term only, and reflections replace the probes'), so
/// the work happens before the scene pass, in `renderShadows`, from the main camera's depth
/// prepass (shared with contact shadows, particles or volumetric fog when the frame has one) and
/// last frame's lit image:
/// 1. `screen space prep` (screen_space_prep.comp): view depth and a normal rebuilt from the depth
///    buffer per texel (one per pixel on ultra, per 2x2 pixels below).
/// 2. `ssao` (screen_space_ao.comp): GTAO's horizon search, occlusion and bent normal.
/// 3. `ssgi` (screen_space_gi.comp): cosine-weighted rays through the depth buffer; hits take last
///    frame's color, misses count toward the probes' share.
/// 4. `ssr` (screen_space_reflect.comp): the mirror ray, last frame's color where it hits.
/// 5. `screen space denoise` (screen_space_denoise.comp): a depth- and normal-aware blur of the
///    occlusion and indirect light, then accumulation with last frame's record (reprojected).
/// 6. `ssr blur` (screen_space_reflect_blur.comp): the reflection's sharp and blurred levels.
/// The record (storage buffer 4 of the lit shaders, screen_space.glsl) is read by every lit
/// fragment of the scene pass, depth-matched and upsampled; the shaders apply it to the ambient
/// light after the probes. After the scene pass, `PostProcessor.sceneEffect` first copies the lit
/// HDR image at the grid's resolution (`ss history`, screen_space_history.frag) for next frame.
///
/// Runs for the `prepare` camera only (not `renderView` views, reflections or probe bakes), with
/// post-processing (the settings live there and the history needs the HDR image), a perspective
/// camera, quality medium and up (`RenderQuality.ambientOcclusionSlices`, `screenSpaceGIRays`,
/// `screenSpaceReflectionSteps`: 0 on low) and Metal or Vulkan (not WebGL 2, whose shaders are
/// built without it, nor WebGPU, where it is untested). `ENGINE_SCREEN_SPACE=0` turns it off
/// everywhere (for comparisons). Indirect light and reflections start the frame after the effects
/// turn on (they need last frame's image).
@MainActor
final class ScreenSpaceState {
    /// The effects' bits, as screen_space.glsl reads them (frame.screenSpace.w).
    struct Effects: OptionSet {
        let rawValue: Int
        static let occlusion = Effects(rawValue: 1)
        static let indirect = Effects(rawValue: 2)
        static let reflections = Effects(rawValue: 4)
    }

    struct Setup {
        var settings: PostProcessSettings
        var effects: Effects
        var quality: RenderQuality
        var projection: Mat4
        var view: Mat4
        var viewProjection: Mat4
        var eye: Vec3
        var reversedZ: Bool
        var size: (width: Int, height: Int)
        var grid: (width: Int, height: Int)
        var shift: Int
    }

    /// What a finished frame leaves for the next: its (jittered) view-projection and eye, and its grid.
    struct Previous {
        var viewProjection: Mat4
        var eye: Vec3
        var grid: (width: Int, height: Int)
    }

    var setup: Setup?
    /// This frame's depth prepass, once `renderShadows` has it (shared or its own).
    var depth: GPUTexture?
    var prepPipeline: ComputePipeline?
    var occlusionPipeline: ComputePipeline?
    var indirectPipeline: ComputePipeline?
    var reflectPipeline: ComputePipeline?
    var denoisePipeline: ComputePipeline?
    var blurPipeline: ComputePipeline?
    var historyPipeline: RenderPipeline?
    var pipelineFailed = false
    var sampler: GPUSampler?
    /// Geometry (2 planes), raw results (5) and the two records (7 each; see screen_space_common.glsl).
    var geometry: GPUBuffer?
    var raw: GPUBuffer?
    var records: [GPUBuffer] = []
    /// The record this frame writes (the other is last frame's).
    var current = 0
    /// Bound in place of the record before there is one (Vulkan wants every declared binding valid).
    var emptyBuffer: GPUBuffer?
    /// Last frame's lit scene at the grid's resolution, and whether this frame's capture is still to come.
    var history: GPURenderTarget?
    /// Whether `history` holds last frame's image (captured after the last frame's scene pass).
    var historyFresh = false
    var previous: Previous?
    /// Frames rendered (turns the noise).
    var frameIndex = 0
    /// `ENGINE_SCREEN_SPACE`, read once: "0" / "off" / "false" disables the effects.
    let disabledByEnvironment: Bool = {
        let value = ProcessInfo.processInfo.environment["ENGINE_SCREEN_SPACE"]?.lowercased()
        return value == "0" || value == "off" || value == "false"
    }()

    /// Forgets last frame (camera cuts, resizes): the next frame starts its history afresh.
    func resetHistory() {
        historyFresh = false
        previous = nil
    }
}

/// Must match `Params` in screen_space_common.glsl (std140).
struct ScreenSpaceParams: BitwiseCopyable {
    var projection: Mat4
    var inverseView: Mat4
    var previousViewProj: Mat4
    var size: Vec4
    var grid: Vec4
    var eye: Vec4
    var previousEye: Vec4
    var unproject: Vec4
    var linearize: Vec4
    var ao: Vec4
    var gi: Vec4
    var trace: Vec4
    var history: Vec4
    var flags: Vec4
}

/// What `SceneRenderer.screenSpaceEffects` reports about the last frame.
public struct ScreenSpaceEffectsStatus: Equatable, Sendable {
    /// The effects that ran (after quality, device and settings).
    public var ambientOcclusion = false
    public var indirectLight = false
    public var reflections = false
    /// Texels per row and rows of the effects' grid (half the render size below ultra).
    public var gridWidth = 0
    public var gridHeight = 0
    /// Whether indirect light and reflections had last frame's image to read.
    public var hadHistory = false
}

extension SceneRenderer {
    /// The blurred reflection level's radius in texels (screen_space_reflect_blur.comp).
    static let screenSpaceBlurRadius = 6

    /// Whether the screen-space lighting effects can run with `quality` on this device at all.
    func screenSpaceAvailable(quality: RenderQuality) -> Bool {
        (device.backend == .metal || device.backend == .vulkan) && device.supportsCompute
            && !screenSpace.disabledByEnvironment && !screenSpace.pipelineFailed
            && (quality.ambientOcclusionSlices > 0 || quality.screenSpaceGIRays > 0 || quality.screenSpaceReflectionSteps > 0)
    }

    /// The effects `settings` turns on that `quality` and this device run.
    func screenSpaceEffects(_ settings: PostProcessSettings?, quality: RenderQuality) -> ScreenSpaceState.Effects {
        guard let settings, settings.screenSpaceLighting, screenSpaceAvailable(quality: quality) else { return [] }
        var effects: ScreenSpaceState.Effects = []
        if settings.ambientOcclusion && quality.ambientOcclusionSlices > 0 && quality.ambientOcclusionSteps > 0 {
            effects.insert(.occlusion)
        }
        if settings.screenSpaceGI && quality.screenSpaceGIRays > 0 && quality.screenSpaceGISteps > 0 { effects.insert(.indirect) }
        if settings.screenSpaceReflections && quality.screenSpaceReflectionSteps > 0 { effects.insert(.reflections) }
        return effects
    }

    /// Called at the end of `prepare` (after the other post effects are scheduled): sets the
    /// passes up for the main camera (`projection` as jittered for the frame) and schedules the
    /// history capture on `engine`'s post-processor, or turns everything off.
    func prepareScreenSpace(engine: some SceneRenderHost, view: Mat4, projection: Mat4, eye: Vec3, reversedZ: Bool,
                            size: (width: Int, height: Int)) {
        screenSpace.setup = nil
        screenSpace.depth = nil
        let effects = screenSpaceEffects(engine.postProcess, quality: quality)
        // A perspective camera (projection's w row -z), a frame with uniforms and a post-processor for the history.
        guard !effects.isEmpty, let settings = engine.postProcess, let postProcessor = engine.postProcessor,
              abs(projection.c2.w + 1) < 1e-4, size.width > 0, size.height > 0, uniforms != nil else {
            screenSpace.resetHistory()
            return
        }
        let shift = quality.screenSpaceHalfResolution ? 1 : 0
        let grid = (width: (size.width + (1 << shift) - 1) >> shift, height: (size.height + (1 << shift) - 1) >> shift)
        screenSpace.setup = .init(settings: settings, effects: effects, quality: quality, projection: projection, view: view,
                                  viewProjection: projection * view, eye: eye, reversedZ: reversedZ, size: size,
                                  grid: grid, shift: shift)
        let next = postProcessor.sceneEffect
        postProcessor.sceneEffect = { [weak self] scene in
            self?.captureScreenSpaceHistory(scene: scene)
            return next?(scene)
        }
    }

    /// Renders (or borrows) the main camera's depth prepass and runs the passes into this frame's
    /// record (called by `renderShadows` after contact shadows), then points the uniforms at it.
    func renderScreenSpace(frame: Frame) {
        uniforms?.screenSpace = .zero
        uniforms?.screenSpaceParams = .zero
        let historyFresh = screenSpace.historyFresh
        screenSpace.historyFresh = false
        screenSpaceStatus = ScreenSpaceEffectsStatus()
        guard let setup = screenSpace.setup else { return }
        func disable() {
            screenSpace.setup = nil
            screenSpace.resetHistory()
        }
        let count = setup.grid.width * setup.grid.height
        do {
            if screenSpace.prepPipeline == nil {
                func compute(_ name: String) throws -> ComputePipeline {
                    try device.makeComputePipeline(shader: ShaderSource.load(compute: name, bundle: .engineResources))
                }
                screenSpace.prepPipeline = try compute("screen_space_prep")
                screenSpace.occlusionPipeline = try compute("screen_space_ao")
                screenSpace.indirectPipeline = try compute("screen_space_gi")
                screenSpace.reflectPipeline = try compute("screen_space_reflect")
                screenSpace.denoisePipeline = try compute("screen_space_denoise")
                screenSpace.blurPipeline = try compute("screen_space_reflect_blur")
                var descriptor = PipelineDescriptor(
                    shader: try ShaderSource.load(vertex: "post", fragment: "screen_space_history", bundle: .engineResources),
                    vertexLayout: .none)
                descriptor.target = .color(.rgba16Float)
                descriptor.cullMode = .none
                descriptor.depthTest = false
                descriptor.depthWrite = false
                screenSpace.historyPipeline = try device.makePipeline(descriptor)
                screenSpace.sampler = try device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest))
            }
            if screenSpace.geometry?.length != count * 2 * 4 {
                screenSpace.geometry = try device.makeBuffer(length: count * 2 * 4, usage: .storage)
                screenSpace.raw = try device.makeBuffer(length: count * 5 * 4, usage: .storage)
                screenSpace.records = try (0..<2).map { _ in try device.makeBuffer(length: count * 7 * 4, usage: .storage) }
                screenSpace.resetHistory()
            }
            if screenSpace.history.map({ $0.width != setup.grid.width || $0.height != setup.grid.height }) ?? true {
                screenSpace.history = try device.makeRenderTarget(
                    .color(width: setup.grid.width, height: setup.grid.height, format: .rgba16Float))
                screenSpace.resetHistory()
            }
        } catch {
            print("SceneRenderer: screen-space lighting unavailable: \(error)")
            screenSpace.pipelineFailed = true
            disable()
            return
        }
        let texture: GPUTexture
        if let shared = contactShadows.depth ?? particleDepth?.texture ?? volumetric.depth, shared.width == setup.size.width,
           shared.height == setup.size.height {
            texture = shared
        } else {
            guard let own = depthTexture(&particleDepthTexture, size: setup.size) else {
                disable()
                return
            }
            renderDepthPrepass(into: own, list: list, instances: uploaded, viewProjection: setup.viewProjection, eye: setup.eye,
                               reversedZ: setup.reversedZ, frame: frame)
            texture = own
        }
        screenSpace.depth = texture
        guard let prep = screenSpace.prepPipeline, let occlusion = screenSpace.occlusionPipeline,
              let indirect = screenSpace.indirectPipeline, let reflect = screenSpace.reflectPipeline,
              let denoise = screenSpace.denoisePipeline, let blur = screenSpace.blurPipeline, let sampler = screenSpace.sampler,
              let geometry = screenSpace.geometry, let raw = screenSpace.raw, screenSpace.records.count == 2,
              let history = screenSpace.history else {
            disable()
            return
        }

        // Last frame's record and history image, if they belong to the same grid.
        let previous = screenSpace.previous.flatMap {
            $0.grid.width == setup.grid.width && $0.grid.height == setup.grid.height ? $0 : nil
        }
        let hasHistory = historyFresh && previous != nil
        screenSpace.current = 1 - screenSpace.current
        let record = screenSpace.records[screenSpace.current]
        let previousRecord = screenSpace.records[1 - screenSpace.current]
        let params = screenSpaceParams(setup, previous: previous, hasHistory: hasHistory, history: history.texture)
        let threads = ComputeSize(setup.grid.width, setup.grid.height)
        let settings = setup.settings

        frame.computePass(label: "screen space prep") { pass in
            pass.setPipeline(prep)
            pass.setTexture(texture, index: 1)
            pass.setSampler(sampler, index: 1)
            pass.setStorageBuffer(geometry, index: 0)
            pass.setUniformData(params, index: 2)
            pass.dispatch(threads: threads, of: prep)
        }
        // The tracing passes: geometry (storage 0), raw (1), the history image (texture 1).
        func trace(_ label: String, _ pipeline: ComputePipeline) {
            frame.computePass(label: label) { pass in
                pass.setPipeline(pipeline)
                pass.setTexture(history.texture, index: 1)
                pass.setSampler(sampler, index: 1)
                pass.setStorageBuffer(geometry, index: 0)
                pass.setStorageBuffer(raw, index: 1)
                pass.setUniformData(params, index: 2)
                pass.dispatch(threads: threads, of: pipeline)
            }
        }
        if setup.effects.contains(.occlusion) { trace("ssao", occlusion) }
        if setup.effects.contains(.indirect) { trace("ssgi", indirect) }
        if setup.effects.contains(.reflections) { trace("ssr", reflect) }
        frame.computePass(label: "screen space denoise") { pass in
            pass.setPipeline(denoise)
            pass.setStorageBuffer(geometry, index: 0)
            pass.setStorageBuffer(raw, index: 1)
            pass.setStorageBuffer(previousRecord, index: 2)
            pass.setStorageBuffer(record, index: 3)
            pass.setUniformData(params, index: 2)
            pass.dispatch(threads: threads, of: denoise)
        }
        if setup.effects.contains(.reflections) {
            frame.computePass(label: "ssr blur") { pass in
                pass.setPipeline(blur)
                pass.setStorageBuffer(geometry, index: 0)
                pass.setStorageBuffer(raw, index: 1)
                pass.setStorageBuffer(record, index: 2)
                pass.setUniformData(params, index: 2)
                for columns in 0..<2 {
                    pass.setPushConstants(SIMD4<Int32>(Int32(columns), Int32(Self.screenSpaceBlurRadius), 0, 0))
                    pass.dispatch(threads: threads, of: blur)
                }
            }
        }
        screenSpace.previous = .init(viewProjection: setup.viewProjection, eye: setup.eye, grid: setup.grid)
        screenSpace.frameIndex += 1
        uniforms?.screenSpace = Vec4(Float(setup.grid.width), Float(setup.grid.height), Float(setup.shift), Float(setup.effects.rawValue))
        uniforms?.screenSpaceParams = Vec4(min(max(settings.ambientOcclusionIntensity, 0), 4), min(max(settings.screenSpaceGIIntensity, 0), 2),
                                           min(max(settings.screenSpaceReflectionsIntensity, 0), 1),
                                           min(max(settings.screenSpaceReflectionsMaxRoughness, 0.01), 1))
        screenSpaceStatus = ScreenSpaceEffectsStatus(
            ambientOcclusion: setup.effects.contains(.occlusion), indirectLight: setup.effects.contains(.indirect),
            reflections: setup.effects.contains(.reflections), gridWidth: setup.grid.width, gridHeight: setup.grid.height,
            hadHistory: hasHistory)
    }

    /// The passes' uniform block for `setup`.
    func screenSpaceParams(_ setup: ScreenSpaceState.Setup, previous: ScreenSpaceState.Previous?, hasHistory: Bool,
                           history: GPUTexture) -> ScreenSpaceParams {
        let p = setup.projection
        let inverseProjection = p.inverse
        let settings = setup.settings
        let quality = setup.quality
        return ScreenSpaceParams(
            projection: p,
            inverseView: setup.view.inverse,
            previousViewProj: previous?.viewProjection ?? setup.viewProjection,
            size: Vec4(Float(setup.size.width), Float(setup.size.height), 1 / Float(setup.size.width), 1 / Float(setup.size.height)),
            grid: Vec4(Float(setup.grid.width), Float(setup.grid.height), Float(setup.shift), Float(screenSpace.frameIndex % 64)),
            eye: Vec4(setup.eye, setup.reversedZ ? 1 : 0),
            previousEye: Vec4(previous?.eye ?? setup.eye, previous == nil ? 0 : 1),
            unproject: Vec4(1 / p.c0.x, 1 / p.c1.y, p.c2.x, p.c2.y),
            linearize: Vec4(inverseProjection.c2.z, inverseProjection.c3.z, inverseProjection.c2.w, inverseProjection.c3.w),
            ao: Vec4(min(max(settings.ambientOcclusionRadius, 0.01), 5), min(max(settings.ambientOcclusionIntensity, 0), 4),
                     Float(quality.ambientOcclusionSlices), Float(quality.ambientOcclusionSteps)),
            gi: Vec4(Float(quality.screenSpaceGIRays), Float(quality.screenSpaceGISteps),
                     min(max(settings.screenSpaceGIDistance, 0.1), 50), hasHistory ? 1 : 0),
            trace: Vec4(Float(quality.screenSpaceReflectionSteps), min(max(settings.screenSpaceReflectionsDistance, 0.5), 200), 0.15, 0),
            history: Vec4(Float(history.width), Float(history.height), 1 / Float(history.width), 1 / Float(history.height)),
            flags: Vec4(setup.effects.contains(.occlusion) ? 1 : 0, setup.effects.contains(.indirect) ? 1 : 0,
                        setup.effects.contains(.reflections) ? 1 : 0, 0))
    }

    /// Copies the lit HDR `scene` (after the scene pass) into the history image at the grid's
    /// resolution, for next frame's indirect light and reflections (from `PostProcessor.sceneEffect`).
    func captureScreenSpaceHistory(scene: GPUTexture) {
        guard let setup = screenSpace.setup, uniforms?.screenSpace != .zero, scene.width == setup.size.width,
              scene.height == setup.size.height, let pipeline = screenSpace.historyPipeline, let sampler = screenSpace.sampler,
              let target = screenSpace.history else { return }
        let pass = device.beginPass(target: target, clearColor: .zero, clearDepth: 1, label: "ss history")
        pass.setPipeline(pipeline)
        pass.setTexture(scene, index: 1)
        pass.setSampler(sampler, index: 1)
        pass.setPushConstants(SIMD4<Int32>(Int32(setup.shift), Int32(scene.width - 1), Int32(scene.height - 1), 0))
        pass.draw(vertexCount: 3)
        device.endPass()
        screenSpace.historyFresh = true
    }

    /// Binds storage buffer 4 for the lit mesh shaders: this frame's record, or a small empty
    /// buffer before there is one (frames without the effects have screenSpace.x 0 and don't read it).
    func bindScreenSpace(in pass: RenderPass) {
        if screenSpace.records.isEmpty, screenSpace.emptyBuffer == nil {
            screenSpace.emptyBuffer = try? device.makeBuffer(length: 256, usage: .storage)
        }
        let buffer = screenSpace.records.count == 2 ? screenSpace.records[screenSpace.current] : screenSpace.emptyBuffer
        guard let buffer else { return }
        pass.setStorageBuffer(buffer, offset: 0, index: 4, stage: .fragment)
    }
}
