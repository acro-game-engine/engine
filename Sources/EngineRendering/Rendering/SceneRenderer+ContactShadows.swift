#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

/// `SceneRenderer`'s sun contact shadows: screen-space shadows for the small details the shadow
/// map's texels (and its depth bias, centimeters with the default light) can't resolve: the
/// shadow under a nose, inside an ear, between the lips, under eyelids, fingers and collars, of
/// a cup on a table.
///
/// How it fits the forward renderer: the scene pass can't read the depth it is writing, so
/// `renderShadows` takes the main camera's depth prepass (the particles' or volumetric fog's when
/// the frame has one, else its own, which depth of field and subsurface scattering then reuse)
/// and runs contact_shadows.comp over it: a short march toward the sun
/// (`DirectionalLight.contactShadowLength`, `RenderQuality.contactShadowSteps` samples) per pixel
/// on ultra, per 2x2 pixels below, writing one word each to a storage buffer: the view depth it
/// started from and the visibility, then blurs the visibilities with a separable depth-aware
/// Gaussian (contact_shadows_blur.comp; wider without a temporal filter, so stills get soft edges
/// instead of dither). The lit mesh shaders (contact_shadows.glsl, storage buffer 2)
/// average the words around their pixel whose depth matches their own and multiply that into the
/// sun's shadow, so the mask neither bleeds across silhouettes nor leaves MSAA edge fragments of
/// the surface behind lit.
///
/// Runs for the `prepare` camera only (not `renderView` views, reflections or probe bakes), when
/// the sun casts shadows with a nonzero `contactShadowLength`, the quality has steps (medium and
/// up) and the device has compute (not WebGL 2, whose shaders are built without it).
/// `ENGINE_CONTACT_SHADOWS=0` turns it off everywhere (for comparisons).
@MainActor
final class ContactShadowState {
    struct Setup {
        var viewProjection: Mat4
        var eye: Vec3
        var reversedZ: Bool
        var size: (width: Int, height: Int)
        /// Words per row and rows of the mask (the render size, or half of it rounded up).
        var maskSize: (width: Int, height: Int)
        var params: ContactShadowParams
        /// Words of the bilateral blur's radius (contact_shadows_blur.comp): wider without a
        /// temporal filter, which otherwise averages the march's noise itself.
        var blurRadius: Int
    }

    var setup: Setup?
    /// This frame's depth prepass, once `renderShadows` has it (shared or its own).
    var depth: GPUTexture?
    var pipeline: ComputePipeline?
    var blurPipeline: ComputePipeline?
    var pipelineFailed = false
    var sampler: GPUSampler?
    /// Cloud shadows: a linear sampler, and a white texture bound when the frame has none.
    var cloudSampler: GPUSampler?
    var placeholder: GPUTexture?
    /// One word per pixel (or per 2x2 pixels), plus a spare row of zeros: what
    /// contact_shadows.comp writes and the lit shaders read.
    var buffer: GPUBuffer?
    /// The blur's intermediate (the rows' pass), the size of `buffer`.
    var blurBuffer: GPUBuffer?
    /// Bound in its place before there is one (Vulkan wants every declared binding valid).
    var emptyBuffer: GPUBuffer?
    /// `ENGINE_CONTACT_SHADOWS`, read once: "0" / "off" / "false" disables them.
    let disabledByEnvironment: Bool = {
        let value = ProcessInfo.processInfo.environment["ENGINE_CONTACT_SHADOWS"]?.lowercased()
        return value == "0" || value == "off" || value == "false"
    }()
}

/// Must match `Params` in contact_shadows.comp (std140).
struct ContactShadowParams: BitwiseCopyable {
    var viewProj: Mat4
    var inverseViewProj: Mat4
    /// View depth of a world position p: dot(xyz, p) + w.
    var depthRow: Vec4
    /// xyz: unit direction toward the light, w: ray length.
    var toLight: Vec4
    /// x: steps, y: noise frame offset, z: 1 reversed-Z, w: thickness.
    var params: Vec4
    /// xy: the depth texture's size, zw: 1 / size.
    var size: Vec4
    /// View depth of a depth-buffer value z: |(x z + y) / (z' z + w)| (the inverse projection's z and w rows).
    var linearize: Vec4
    /// xy: the mask's words per row and rows, z: log2 of pixels per word along each axis.
    var mask: Vec4
    /// Cloud shadows: xy the map's center (world x, z), z its extent (0: none), w its ground height.
    var cloud: Vec4 = .zero
    /// xyz: toward the light the clouds shadow.
    var cloudLight: Vec4 = .zero
}

extension SceneRenderer {
    /// Whether contact shadows can run with `quality` on this device at all.
    func contactShadowsAvailable(quality: RenderQuality) -> Bool {
        quality.contactShadowSteps > 0 && device.supportsCompute && device.backend != .webgl2
            && !contactShadows.disabledByEnvironment && !contactShadows.pipelineFailed
    }

    /// Called by `prepare` once the frame's uniforms exist: sets the pass up for the main camera
    /// (`projection` as jittered for the frame) and points the uniforms at its buffer, or clears it.
    func prepareContactShadows(light: LightSetup, view: Mat4, projection: Mat4, eye: Vec3, reversedZ: Bool,
                               size: (width: Int, height: Int), noiseFrame: Float, temporal: Bool) {
        contactShadows.setup = nil
        contactShadows.depth = nil
        // Cloud shadows (SkyMode.atmosphere) ride on the same mask, with or without a contact march.
        let clouds = atmosphere.cloudShadowsActive
        guard contactShadowsAvailable(quality: quality), light.sunShadows, light.contactLength > 0 || clouds,
              size.width > 0, size.height > 0, uniforms != nil else { return }
        let viewProjection = projection * view
        let inverseProjection = projection.inverse
        let length = light.contactLength
        // Half resolution (one ray per 2x2 pixels, upsampled by depth in contact_shadows.glsl) below ultra.
        let shift = quality == .ultra ? 0 : 1
        let maskSize = (width: (size.width + (1 << shift) - 1) >> shift, height: (size.height + (1 << shift) - 1) >> shift)
        let forward = -Vec3(view.c0.z, view.c1.z, view.c2.z)
        let params = ContactShadowParams(
            viewProj: viewProjection, inverseViewProj: viewProjection.inverse,
            depthRow: Vec4(forward, -dot(forward, eye)),
            toLight: Vec4(normalize(light.toLight), length),
            // The thickness each depth-buffer pixel is assumed to have: the ray's length.
            params: Vec4(Float(length > 0 ? quality.contactShadowSteps : 0), noiseFrame, reversedZ ? 1 : 0, length),
            size: Vec4(Float(size.width), Float(size.height), 1 / Float(size.width), 1 / Float(size.height)),
            linearize: Vec4(inverseProjection.c2.z, inverseProjection.c3.z, inverseProjection.c2.w, inverseProjection.c3.w),
            mask: Vec4(Float(maskSize.width), Float(maskSize.height), Float(shift), 0),
            cloud: clouds ? atmosphere.cloudShadowPlacement : .zero,
            cloudLight: Vec4(atmosphere.cloudLightDirection, 0))
        contactShadows.setup = .init(viewProjection: viewProjection, eye: eye, reversedZ: reversedZ, size: size,
                                     maskSize: maskSize, params: params,
                                     blurRadius: temporal ? 2 : 4)
        uniforms!.shadows.info.y = Float(maskSize.width)
        uniforms!.shadows.faces.w = Float(shift)
    }

    /// Renders (or borrows) the main camera's depth prepass and marches the contact shadows into
    /// the buffer (called by `renderShadows` after the particles' and volumetric fog's prepasses).
    func renderContactShadows(frame: Frame) {
        guard let setup = contactShadows.setup else { return }
        func disable() {
            contactShadows.setup = nil
            uniforms?.shadows.info.y = 0
        }
        let length = setup.maskSize.width * (setup.maskSize.height + 1) * 4
        do {
            if contactShadows.pipeline == nil {
                contactShadows.pipeline = try device.makeComputePipeline(
                    shader: ShaderSource.load(compute: "contact_shadows", bundle: .engineResources))
                contactShadows.blurPipeline = try device.makeComputePipeline(
                    shader: ShaderSource.load(compute: "contact_shadows_blur", bundle: .engineResources))
                contactShadows.sampler = try device.makeSampler(SamplerDescriptor(minFilter: .nearest, magFilter: .nearest))
                contactShadows.cloudSampler = try device.makeSampler(SamplerDescriptor(filter: .linear))
                contactShadows.placeholder = try device.makeTexture(pixels: [255, 255, 255, 255], width: 1, height: 1, format: .rgba8Unorm)
            }
            // Made at the exact size, so the spare row is zeros (they never match a fragment's depth).
            if contactShadows.buffer?.length != length {
                contactShadows.buffer = try device.makeBuffer(length: length, usage: .storage)
                contactShadows.blurBuffer = try device.makeBuffer(length: length, usage: .storage)
            }
        } catch {
            print("SceneRenderer: contact shadows unavailable: \(error)")
            contactShadows.pipelineFailed = true
            disable()
            return
        }
        let texture: GPUTexture
        if let shared = particleDepth?.texture ?? volumetric.depth, shared.width == setup.size.width,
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
        contactShadows.depth = texture
        guard let pipeline = contactShadows.pipeline, let blur = contactShadows.blurPipeline, let sampler = contactShadows.sampler,
              let buffer = contactShadows.buffer, let blurBuffer = contactShadows.blurBuffer else {
            disable()
            return
        }
        let threads = ComputeSize(setup.maskSize.width, setup.maskSize.height)
        frame.computePass(label: "contact shadows") { pass in
            pass.setPipeline(pipeline)
            pass.setTexture(texture, index: 1)
            pass.setSampler(sampler, index: 1)
            pass.setTexture(atmosphere.cloudShadowTexture ?? contactShadows.placeholder ?? texture, index: 2)
            pass.setSampler(contactShadows.cloudSampler ?? sampler, index: 2)
            pass.setStorageBuffer(buffer, index: 0)
            pass.setUniformData(setup.params, index: 2)
            pass.dispatch(threads: threads, of: pipeline)
            // The bilateral blur: rows into the intermediate, then columns back.
            pass.setPipeline(blur)
            for (axis, (from, to)) in [(buffer, blurBuffer), (blurBuffer, buffer)].enumerated() {
                pass.setStorageBuffer(from, index: 0)
                pass.setStorageBuffer(to, index: 1)
                pass.setPushConstants(SIMD4<Int32>(Int32(setup.maskSize.width), Int32(setup.maskSize.height),
                                                   Int32(setup.blurRadius), Int32(axis)))
                pass.dispatch(threads: threads, of: blur)
            }
        }
    }

    /// Binds storage buffer 2 for the lit mesh shaders: the contact shadow words, or a small empty
    /// buffer before there are any (frames without contact shadows have shadowInfo.y 0 and don't read it).
    func bindContactShadows(in pass: RenderPass) {
        if contactShadows.buffer == nil, contactShadows.emptyBuffer == nil {
            contactShadows.emptyBuffer = try? device.makeBuffer(length: 256, usage: .storage)
        }
        guard let buffer = contactShadows.buffer ?? contactShadows.emptyBuffer else { return }
        pass.setStorageBuffer(buffer, offset: 0, index: 2, stage: .fragment)
    }
}
