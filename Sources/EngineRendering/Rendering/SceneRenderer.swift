#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineCore
import EngineGameplay
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineText

/// A mesh uploaded to the GPU (vertex buffer 0 in `MeshVertex` layout, or `SkinnedMeshVertex`
/// for a skinned mesh; vertex buffer 2 `VertexPaint`s for a painted one; 32-bit indices).
public struct GPUMesh {
    public var vertexBuffer: GPUBuffer
    public var indexBuffer: GPUBuffer
    public var indexCount: Int
    /// Local-space bounds of the vertices, used for culling (the bind pose for a skinned mesh).
    public var bounds: Bounds
    /// The vertices are `SkinnedMeshVertex`es.
    public var isSkinned = false
    /// The mesh's `VertexPaint`s (vertex buffer 2), nil when it has none.
    public var paintBuffer: GPUBuffer?
}

/// A camera to render a world from with `SceneRenderer.renderView`: an explicit view and
/// projection (an editor camera), or a `Camera` entity's (`init(camera:in:aspect:)`).
public struct SceneView: Sendable {
    /// World to camera space.
    public var view: Mat4
    public var projection: Mat4
    /// The projection maps near to depth 1 (pipelines then compare with `.greater`).
    public var reversedZ: Bool
    /// Linear RGBA the target is cleared to.
    public var clearColor: Vec4

    public init(view: Mat4, projection: Mat4, reversedZ: Bool = false, clearColor: Vec4 = Vec4(0, 0, 0, 1)) {
        self.view = view
        self.projection = projection
        self.reversedZ = reversedZ
        self.clearColor = clearColor
    }

    /// The view of `camera`'s `Camera` component from its world transform, at `aspect`
    /// (e.g. `target.aspectRatio`); nil if it has no `Camera`.
    @MainActor public init?(camera entity: Entity, in world: World, aspect: Float) {
        guard let camera = world.get(Camera.self, for: entity) else { return nil }
        let matrix = world.get(GlobalTransform.self, for: entity)?.matrix ?? world.worldMatrix(of: entity)
        self.init(view: Camera.viewMatrix(world: matrix), projection: camera.projection(aspect: aspect),
                  reversedZ: camera.reversedZ, clearColor: camera.clearColor)
    }

    public var viewProjection: Mat4 { projection * view }
    /// The camera's position in the world.
    public var eye: Vec3 {
        let p = view.inverse.c3
        return Vec3(p.x, p.y, p.z)
    }
    /// The direction the camera looks in (its -z axis).
    public var forward: Vec3 { -Vec3(view.c0.z, view.c1.z, view.c2.z) }
}

/// Timing and counts of the last frame `SceneRenderer` prepared.
public struct SceneRenderStats: Sendable {
    public var list = RenderListStats()
    /// Point and spot lights of the last view prepared (`LightClusters`).
    public var lights = LightClusters.Stats()
    /// Cascades, shadowed point / spot lights and atlas tiles of the last frame.
    public var shadows = ShadowStats()
    /// CPU seconds spent gathering, culling and batching (`prepare`).
    public var prepareTime: Double = 0
}

/// Draws a `World`'s entities: a forward renderer with one shadow-casting directional light
/// (cascaded shadow maps), clustered point and spot lights (a few with shadows), hemisphere ambient
/// or a sky with image-based lighting (`SceneEnvironment.sky`), exponential fog, instancing,
/// frustum and shadow-caster culling, a back-to-front sorted transparent pass and motion vectors
/// for temporal upscalers.
///
/// Opt-in, driven by the game:
///
/// ```swift
/// func setup(engine: Engine) throws { sceneRenderer = try SceneRenderer(engine: engine) }
/// func renderOffscreen(engine: Engine, frame: Frame) {
///     sceneRenderer.prepare(world: world, engine: engine)   // gather, cull, batch; sets clear color/depth
///     sceneRenderer.renderShadows(frame: frame)             // upload instances, shadow pass
/// }
/// func render(engine: Engine, pass: RenderPass) { sceneRenderer.draw(pass) }
/// ```
///
/// (`renderOffscreen(world:engine:frame:)` does the first two in one call.) Call `prepare`
/// after the world's transforms are up to date for the frame, i.e. after `world.update`.
///
/// To render into `RenderTarget`s instead, from any number of cameras per frame (an editor
/// view next to the game camera's), call `beginViews` once in `Game.renderOffscreen`, then
/// `renderView` per view. The views share the frame's gathered entities and its shadow atlas,
/// which is rendered once, for the `shadowFocus` camera: cascades fitted to it when it has a
/// perspective projection, else a single square of `shadowExtent` in front of it (the game
/// camera by default). Give the light a fixed `shadowCenter` and a larger `shadowExtent` when
/// views look at different places. Views have no motion vectors or jitter. Use one of the two
/// paths per frame (they share the shadow atlas).
///
/// `debugDraw` (the engine's by default with `init(engine:)`) is drawn over the scene in the
/// screen pass; `renderView` takes its own, so each view can show different gizmos.
///
/// What gets drawn comes from components: the active `Camera`, the first `DirectionalLight`,
/// every `PointLight` and `SpotLight` (binned per view by `LightClusters`), the first
/// `SceneEnvironment` and every entity with a `MeshRenderer` and a
/// `GlobalTransform`. Meshes and materials are registered under string keys; the built-in
/// meshes `MeshHandle.cube`, `.plane`, `.sphere` and `MaterialHandle.default` (Blinn-Phong, the pre-PBR look) exist from the start.
@MainActor
public final class SceneRenderer {
    public let device: RenderDevice
    public private(set) var quality: RenderQuality
    /// Renders from this entity's `Camera` instead of the first active one.
    public var camera: Entity?
    public private(set) var stats = SceneRenderStats()
    /// Debug shapes drawn after the scene by `draw` (nil draws none).
    public var debugDraw: DebugDraw?
    /// The CPU side: registries of mesh bounds and material flags, motion history, gathered items.
    public internal(set) var prep = RenderPrep()
    public private(set) var list = RenderList()

    var meshes: [GPUMesh] = []
    /// The CPU copy of each registered mesh, for picking (`geometry(_:)`) and probe baking.
    var geometries: [MeshGeometry] = []
    var materials: [(material: Material, sampler: GPUSampler)] = []
    /// Textures registered with `registerTexture` (environment maps).
    private var textures: [String: GPUTexture] = [:]
    /// The sky and image-based lighting of `SceneEnvironment`.
    let environmentLighting: EnvironmentLighting
    /// `SkyMode.atmosphere`: the physically based sky, clouds and aerial perspective (SkyAtmosphere.swift).
    let atmosphere: AtmosphereRenderer
    /// The frame's resolved sky (`SkyResolver`): set when the world has a `TimeOfDay` or an
    /// atmosphere sky, nil otherwise.
    public internal(set) var skyState: SkyState?
    /// The render size of `beginViews`' `shadowFocus` view, so an atmosphere sky marches its
    /// clouds for it (nil: `renderView` views get the sky without clouds).
    public var atmosphereViewSize: (width: Int, height: Int)?
    /// The view and (jittered) projection `draw` draws the sky for.
    private var skyView: (view: Mat4, projection: Mat4)?
    private let whiteTexture: GPUTexture
    private let shader: ShaderSource
    /// `shader` with mesh_mask.frag (alpha-tested), loaded with the first masked material.
    private var maskShader: ShaderSource?
    /// mesh.vert with mesh_lite.frag (`PipelineKey.lite`), loaded on first use.
    private var liteShader: ShaderSource?
    /// False draws everything with the full shaders (tests compare the two).
    var usesLiteShader = true
    /// Replaces `quality.shadowFilterTaps` (tests use phones' single tap on desktops).
    var shadowFilterTaps: Int?
    /// Pipelines made with mesh_lite.frag so far.
    var litePipelineCount: Int { pipelines.keys.filter(\.lite).count }
    /// Octahedral impostors' shaders (mesh_impostor.vert / .frag), loaded with the first impostor.
    private var impostorShader: ShaderSource?
    /// Impostors' depth pipelines by variant (mesh_shadow_impostor.vert / .frag).
    private var impostorDepthPipelines: [DepthVariant: RenderPipeline] = [:]
    /// The direction toward the frame's light, which impostors turn to in the shadow passes.
    var impostorToLight = Vec3(0, 1, 0)
    /// The skinning variants of `shader` and `maskShader` (mesh_skinned.vert), loaded with the first skinned mesh.
    private var skinnedShaders: [Bool: ShaderSource] = [:]
    /// The vertex paint variants of `shader` and `maskShader` (mesh_paint.vert, mesh_paint(_mask).frag),
    /// loaded with the first painted mesh.
    private var paintShaders: [Bool: ShaderSource] = [:]
    /// Painted pipelines failed to load or create: painted meshes draw without their paint.
    private var paintUnavailable = false
    let shadowPipeline: RenderPipeline
    /// The shadow pipeline for alpha-tested casters (mesh_shadow_mask), created on first use.
    private var shadowMaskPipeline: RenderPipeline?
    /// Shadow pipelines for skinned casters, plain and alpha-tested, created on first use.
    private var skinnedShadowPipelines: [Bool: RenderPipeline] = [:]
    /// Scratch for the skinning uniform block (`SkinPose.uniformBlock`).
    private var skinBlock: [Vec4] = []
    private var pipelines: [PipelineKey: RenderPipeline] = [:]
    /// Material graphs (`Material.graph`): each registered graph material's values as a storage
    /// buffer (by material id), and the programs by key, for their pipelines.
    private var graphBuffers: [Int: GPUBuffer] = [:]
    private var graphPrograms: [String: MaterialGraphProgram] = [:]
    /// Seconds material graphs see as their time: the gathered world's `time.elapsed`.
    public private(set) var graphTime: Float = 0
    /// The clock wind sways by (SceneRenderer+Wind.swift); nil: `graphTime`. Set it to show wind
    /// in a world whose time doesn't advance (the editor's Mesh Builder tab).
    public var windClock: Float?
    /// This frame's wind and clock, from the gathered world.
    var windState = WindState()
    /// Depth pipelines for swaying casters, created on first use.
    var windDepthPipelines: [WindDepthKey: RenderPipeline] = [:]
    /// Fur (SceneRenderer+Fur.swift): the fur meshes built per fur material and base mesh, the
    /// fur shaders (by skinned) and scratch for the fur block.
    var furMeshes: [String: FurMeshes] = [:]
    /// Fur meshes being built (background jobs) per "material|mesh" pair.
    var furBuilds: [String: FurBuild] = [:]
    /// Builds fur meshes on background jobs (false: on the render thread, the frame they're first needed).
    public var buildsFurInBackground = true
    /// Seconds the last fur meshes took to build (on whichever thread built them).
    public internal(set) var furBuildSeconds: Double = 0
    /// Simulates card hair per guide (HairSimulation.swift); false bends it with the springs.
    public var simulatesHair = true
    /// The hair simulation of each entity wearing card hair (SceneRenderer+HairSim.swift).
    var hairStates: [Entity: HairState] = [:]
    /// Seconds the hair simulation and its card vertices took last frame (render thread).
    public internal(set) var hairSimulationSeconds: Double = 0
    var hairFrame = 0
    /// Shell fur draws about one shell per this many pixels of its projected length (at most the
    /// groom's `shells` for the level; 0 draws them all). `RenderPrep.furShellCount`.
    public var furPixelsPerShell: Float = 3
    var furShaders: [String: ShaderSource] = [:]
    /// Fur casters' depth pipelines (mesh_fur_depth(_skinned).vert, mesh_fur_depth.frag).
    var furDepthPipelines: [FurDepthKey: RenderPipeline] = [:]
    var furBlockScratch: [Vec4] = []
    /// The shadow atlas: every cascade, spot-light map and point-light face of the frame in
    /// one depth texture (`ShadowAtlasLayout`). Recreated when the layout's size changes.
    public private(set) var shadowMap: GPUTexture
    private var shadowMapCleared = false
    /// Casters per atlas tile, for the frame's `ShadowSetup` (from `prepare` / `beginViews`).
    var shadowCasters = ShadowCasterBatches()
    /// Tints each shadow cascade (red, green, blue, yellow) to show where they fall. Also on
    /// with `ENGINE_SHOW_CASCADES=1`.
    public var showsShadowCascades = ProcessInfo.processInfo.environment["ENGINE_SHOW_CASCADES"] == "1"

    /// GPU occlusion and frustum culling of the main view's opaque batches (SceneRenderer+GPUCulling.swift).
    public var gpuCulling = GPUCullingSettings()
    /// Multiplies every `MeshLOD` switch distance (on top of the quality's `detailDistanceScale`).
    public var detailDistanceScale: Float = 1
    var gpuCull = GPUCullState()
    /// What GPU culling did lately (its counts arrive a few frames late).
    public var gpuCullingStats: GPUCullingStats { gpuCull.stats }

    var uniforms: FrameUniforms?
    var reversedZ = false
    var shadowsActive = false
    /// The shadows `prepare` set up for `renderShadows`.
    var shadowSetup: ShadowSetup?
    /// The planar reflection (`PlanarReflections.swift`); idle without a `PlanarReflection`.
    var reflections = ReflectionState()
    /// Light probes (`SceneRenderer+Probes.swift`); idle without `ReflectionProbe`s and `IrradianceVolume`s.
    let probes: ProbeState
    var uploaded: TransientBuffer?
    private var previousViewProj: Mat4?
    private var reportedMissing: Set<String> = []
    /// Features this device lacks that were skipped (each warned about once; see `warnUnavailable`).
    private var reportedUnavailable: Set<String> = []

    /// Logs once that `feature` is skipped on this device (no compute or storage buffers: WebGL 2).
    func warnUnavailable(_ feature: String) {
        guard reportedUnavailable.insert(feature).inserted else { return }
        EngineLog.warning("\(feature) skipped: the \(device.backend.rawValue) renderer has no compute shaders or storage buffers",
                          category: .rendering)
    }

    /// Resolves handles that name project assets (`MeshHandle(AssetReference)`, keys
    /// `asset:<id>[#<sub-asset>]`): the first frame an entity uses one, its mesh or material
    /// (and the material's textures) is taken from the database and uploaded, then registered
    /// under that key like any other. Assets the database imports again are re-uploaded on the
    /// next frame. Built-in and code-registered keys are unaffected. Nil (the default) leaves
    /// asset keys unresolved (reported as missing, entities skipped).
    public var assets: AssetDatabase? {
        didSet { failedAssetKeys.removeAll(); seenAssetRevision = -1 }
    }
    /// Turns an imported texture into a GPU texture (RGBA8 in `texture.format`, or `.rgba16Float`
    /// for HDR images, with a mip chain when `generatesMipmaps`; compressed ones as they are, or
    /// decoded to RGBA8 on a GPU without their format). Replace it to upload other formats.
    /// With the default, mip chains (and HDR images' half-float conversion) are built on job
    /// workers first and only the GPU texture is made on the render thread; a replacement runs
    /// entirely on the render thread.
    public var textureUploader: (TextureAsset, RenderDevice) throws -> GPUTexture = { texture, device in
        switch texture.pixels {
        case .rgba8(let image):
            try device.makeTexture(image: image, srgb: texture.isSRGB, generateMipmaps: texture.generatesMipmaps)
        case .rgbaFloat(let image):
            try device.makeTexture(image: image, generateMipmaps: texture.generatesMipmaps)
        case .compressed(let format, let levels):
            try device.makeTexture(compressedLevels: levels, format: format)
        }
    } {
        didSet { usesDefaultTextureUploader = false }
    }
    /// `textureUploader` hasn't been replaced, so texture levels can be built on job workers.
    var usesDefaultTextureUploader = true
    /// Asset textures whose levels are being built on a job worker, by reference text.
    var preparingTextures: [String: PreparedTextureLevels] = [:]
    /// How many bytes of asset meshes and textures `gather` uploads per frame before it leaves the
    /// rest for the next frames (so a big import doesn't hitch). At least one upload is made per
    /// frame. Ignored when `blocksOnAssetLoading` is set.
    public var assetUploadBudget = 32 << 20
    /// Wait for background imports and upload everything at once, instead of drawing
    /// placeholders and spreading uploads over frames. On by default when `ENGINE_SCREENSHOT` is
    /// set, so screenshots show fully loaded assets (and match across backends).
    public var blocksOnAssetLoading = ProcessInfo.processInfo.environment["ENGINE_SCREENSHOT"] != nil
    /// Bytes uploaded since the last `syncAssets` (this frame).
    var assetUploadedBytes = 0
    /// Something is still loading or was deferred by the budget: `syncAssets` runs again next frame.
    var assetsNeedRetry = false
    /// Texture references already reported as missing.
    var reportedTextures: Set<String> = []
    /// Replaces the buffers of a mesh whose asset was deleted.
    var vanishedMesh: GPUMesh?
    /// The mesh built for each `LineRenderer` entity and the spec it was built from.
    var lineMeshes: [Entity: LineRenderer.Spec] = [:]
    /// Runtime meshes uploaded: the registry, the revision seen and the mesh keys (`syncRuntimeMeshes`).
    var runtimeSync: (registry: ObjectIdentifier?, revision: Int, keys: Set<String>) = (nil, 0, [])
    /// The runtime meshes' vertex revision seen, and the vertices to copy into mesh buffers this frame (by mesh id).
    var runtimeVertexSync = 0
    /// Runtime meshes whose vertices changed in place, with the span to copy (`uploadRuntimeVertices`).
    var pendingVertexUploads: [Int: Range<Int>] = [:]
    /// Asset keys registered from `assets`, with the asset revision they were uploaded at.
    var assetKeys: [String: Int] = [:]
    /// Uploaded asset textures by reference text, with their revision.
    var assetTextures: [String: (texture: GPUTexture, revision: Int)] = [:]
    /// Asset keys that didn't resolve at `seenAssetRevision` (retried when the database changes).
    var failedAssetKeys: Set<String> = []
    var seenAssetRevision = -1
    /// What `draw` draws `debugDraw` for (from the last `prepare`).
    private var debugView: DebugView?
    private var debugRenderer: DebugDrawRenderer?
    /// Shared by this frame's `renderView` calls (from `beginViews`).
    var views: ViewsFrame?
    /// Each view's batches (`renderView`).
    var viewList = RenderList()
    /// This frame's point and spot lights (`gather`), binned for the `prepare` camera and for
    /// each `renderView`, and the uniform data they're uploaded from.
    var punctualLights: [PunctualLight] = []
    public private(set) var clusters = LightClusters()
    private var viewClusters = LightClusters()
    var lightData = LightClusters.GPUData()
    /// Bound as the light buffers when there are no point or spot lights (16 KiB of zeros).
    private let emptyLightBuffer: GPUBuffer
    /// GPU particles of the world's `ParticleEmitter`s (see `SceneRenderer+Particles.swift`),
    /// created with the first emitter; nil until then.
    public package(set) var particles: ParticleSystem?
    /// World-space text of the world's `TextMesh`es (see `SceneRenderer+Text.swift`), created with the first one.
    var worldText: WorldTextRenderer?
    /// The world's `Sprite`s (see `SceneRenderer+Sprites.swift`).
    let sprites = SceneSprites()
    /// Whether views draw the world's `Sprite` components (default true).
    public var drawsSprites = true
    /// Decals of the world's `Decal` components (see `SceneRenderer+Decals.swift`), created with
    /// the first one; nil until then.
    var decals: DecalRenderer?
    /// The `prepare` camera, for the particles' depth prepass (`renderParticleDepth`).
    var particleView: (viewProjection: Mat4, projection: Mat4, eye: Vec3, size: (width: Int, height: Int), reversedZ: Bool)?
    /// This frame's depth prepass of the `prepare` camera, when particles need it.
    var particleDepth: ParticleSceneDepth?
    /// Depth prepass textures: the `prepare` camera's, and `renderView`'s by size.
    var particleDepthTexture: GPUTexture?
    var viewParticleDepthTextures: [[Int]: GPUTexture] = [:]
    /// Volumetric fog's per-frame setup and GPU objects (see `SceneRenderer+Volumetric.swift`).
    let volumetric = VolumetricFogState()
    let depthOfField = DepthOfFieldState()
    /// Screen-space subsurface scattering of skin materials (see `SceneRenderer+Subsurface.swift`).
    let subsurface = SubsurfaceState()
    /// Sun contact shadows of the main view (see `SceneRenderer+ContactShadows.swift`).
    let contactShadows = ContactShadowState()
    /// Screen-space ambient occlusion, indirect light and reflections (SceneRenderer+ScreenSpace.swift).
    let screenSpace = ScreenSpaceState()
    /// Which screen-space lighting effects ran last frame (`PostProcessSettings.ambientOcclusion`,
    /// `screenSpaceGI`, `screenSpaceReflections`), at what grid size, and whether they had last
    /// frame's image.
    public internal(set) var screenSpaceStatus = ScreenSpaceEffectsStatus()
    /// The frame's weather (SceneRenderer+Weather.swift).
    let weatherState = WeatherRenderState()
    /// The frame's water (SceneRenderer+Water.swift).
    let waterState = WaterRenderState()
    /// The camera depth prepass's pipelines (`DepthVariant.prepass`), created on first use.
    private var prepassPipelines: [PrepassKey: RenderPipeline] = [:]
    /// Masked material graphs' depth-only pipelines (mesh_graph_depth), created on first use.
    private var graphDepthPipelines: [GraphDepthKey: RenderPipeline] = [:]
    /// Where material graphs drawn into the shadow atlas see the camera (`gView`): the frame's
    /// camera, or the `beginViews` shadow focus.
    var shadowEye: Vec3 = .zero

    /// The light as `prepare` / `beginViews` set it up, with the frame's shadows.
    struct LightSetup {
        var toLight: Vec3
        var color: Vec3
        var intensity: Float
        var bias: Float
        var shadows: ShadowSetup?
        /// The directional light's `contactShadowLength` (0 when it casts no shadows).
        var contactLength: Float = 0
        /// The directional light casts shadows.
        var sunShadows: Bool { (shadows?.stats.cascades ?? 0) > 0 }
    }

    struct ViewsFrame {
        var light: LightSetup
        var environment: SceneEnvironment
    }

    /// Must match `Frame` in mesh_surface.glsl (std140: only mat4 and vec4); mesh.vert and the
    /// shadow shaders declare a prefix of it.
    struct FrameUniforms: BitwiseCopyable {
        var viewProj: Mat4
        var lightViewProj: Mat4
        var currentViewProj: Mat4
        var previousViewProj: Mat4
        var lightDir: Vec4
        var lightColor: Vec4
        var cameraPos: Vec4
        var fogColor: Vec4
        var skyColor: Vec4
        var groundColor: Vec4
        var shadowParams: Vec4
        /// Clustered lights: view depth row, tile / slice scale, grid size and whether any lights exist.
        var viewDepth = Vec4.zero
        var clusterScale = Vec4.zero
        var clusterGrid = Vec4.zero
        /// Shadow cascades and point / spot light shadows (see ShadowMaps.swift / shadows.glsl).
        var shadows = ShadowUniforms()
        /// Image-based lighting: x 1 when on, y intensity, z, w cos / sin of the environment's rotation.
        var environment = Vec4.zero
        /// Planar reflection (see `PlanarReflections.swift`, mesh_surface.glsl): the image's view-projection, the
        /// plane, parameters and flags. Zeros without a `PlanarReflection`.
        var reflectionViewProj = Mat4.identity
        var reflectionPlane = Vec4.zero
        var reflectionParams = Vec4.zero
        var reflectionExtra = Vec4.zero
        /// Light probes (probes.glsl): reflection probes, irradiance volumes, the irradiance-only view (1). Zeros without probes.
        var probes = Vec4.zero
        /// Screen-space lighting (screen_space.glsl, SceneRenderer+ScreenSpace.swift): the record's texels per
        /// row (0: off) and rows, log2 of pixels per texel, the effects; and their intensities and max roughness.
        var screenSpace = Vec4.zero
        var screenSpaceParams = Vec4.zero
        /// Weather (weather_surface.glsl; read only by the weather variants): world → occlusion map,
        /// wetness / puddles / snow / time, and the map's size, the rain and the depth bias.
        var weatherMap = Mat4.identity
        var weather = Vec4.zero
        var weatherInfo = Vec4.zero

        /// Points the shader's cluster lookup at `clusters`, binned for `view` and a target of `size` pixels.
        mutating func setClusters(_ clusters: LightClusters, view: Mat4, size: (width: Int, height: Int)) {
            guard !clusters.isEmpty else { return }
            viewDepth = -Vec4(view.c0.z, view.c1.z, view.c2.z, view.c3.z)
            clusterScale = Vec4(Float(LightClusters.tilesX) / Float(max(size.width, 1)),
                                Float(LightClusters.tilesY) / Float(max(size.height, 1)),
                                clusters.sliceScale, -log2f(clusters.near) * clusters.sliceScale)
            clusterGrid = Vec4(Float(LightClusters.tilesX), Float(LightClusters.tilesY), Float(LightClusters.slices), 1)
        }
    }

    /// Must match `MaterialData` in mesh_surface.glsl (uniform buffer 2).
    struct MaterialUniforms: BitwiseCopyable {
        var baseColor: Vec4
        /// x: checker, y: unlit, z: specular (Blinn-Phong) or translucency (PBR), w: shininess
        var params: Vec4
        /// xyz: the UV transform's rows; w: `EdgeWear.packed` (0: none)
        var uvRow0: Vec4
        var uvRow1: Vec4
        /// x: metallic, y: roughness, z: normal scale, w: occlusion strength
        var surface: Vec4
        /// rgb: emissive color x strength, w: 1 for PBR
        var emissive: Vec4
        /// x: alpha cutoff, y: has a normal map, z: its layout (0 XYZ in RGB; two channels, Z
        /// rebuilt: 1 XY in RG (BC5), 2 XY in RA (two-channel ASTC))
        var flags: Vec4
        /// `TriplanarMapping.packed`: x tiles per meter (0: the mesh's UVs), y grain axis, zw offset.
        var triplanar: Vec4

        /// `reflected`: the occlusion slot holds the planar reflection (`flags.w`).
        @MainActor init(_ material: Material, reflected: Bool = false) {
            baseColor = material.baseColor
            params = Vec4(material.checker ? 1 : 0, material.emissive,
                          material.shading == .pbr ? material.translucency : material.specular, material.shininess)
            (uvRow0, uvRow1) = material.uvTransformRows
            // The rows' unused w: worn edges (`EdgeWear.packed`), 0 for none.
            if let wear = material.edgeWear { (uvRow0.w, uvRow1.w) = wear.packed }
            surface = Vec4(material.metallic, material.roughness, material.normalScale, material.occlusionStrength)
            emissive = Vec4(material.emissiveColor * material.emissiveStrength, material.shading == .pbr ? 1 : 0)
            let normalLayout: Float = switch material.normalTexture?.format {
            case .bc5Unorm: 1
            case .astc4x4RG: 2
            default: 0
            }
            // w: 1 the occlusion slot holds the planar reflection, -1 a baked normal and occlusion (`Material.bakedSurface`).
            let occlusionSlot: Float = reflected ? 1 : material.bakedSurface && material.graph == nil ? -1 : 0
            flags = Vec4(material.alphaCutoff, material.normalTexture != nil ? 1 : 0, normalLayout, occlusionSlot)
            triplanar = material.graph == nil ? material.triplanar?.packed ?? .zero : .zero
        }
    }

    struct PipelineKey: Hashable {
        var blending: Bool
        var doubleSided: Bool
        var reversedZ: Bool
        /// The alpha-tested shader variant (mesh_mask.frag).
        var alphaTested: Bool = false
        /// The skinning vertex shader (mesh_skinned.vert) and `SkinnedMeshVertex` layout.
        var skinned: Bool = false
        /// A material graph's shader variant (`MaterialGraphProgram.key`).
        var graph: String? = nil
        /// The vertex paint shaders (mesh_paint.vert) with the mesh's `VertexPaint` stream (vertex
        /// buffer 2). Never with `skinned` or `graph`; with `skin`, mesh_skin_paint(_probes).frag. Blended painted batches test depth with
        /// less-or-equal, so a painted layer can lie on the very surface it blends over.
        var painted: Bool = false
        /// The swaying vertex shader (mesh_wind.vert, or mesh_paint_wind.vert with `painted`; `Material.sways`).
        var wind: Bool = false
        /// The fur shaders (mesh_fur(_skinned).vert, mesh_fur.frag; `Material.fur`), for shells or
        /// cards (double-sided; their strands pick MSAA samples themselves, mesh_fur.frag). Fur
        /// shells and fins draw blended, in the transparent pass.
        var fur: GroomStyle? = nil
        /// The light probe fragment variants (mesh*_probes.frag), while the frame has probes. Never
        /// with `graph` or `fur`.
        var probes: Bool = false
        /// Skin and eye shading (mesh_skin(_probes).frag, mesh_skin_paint(_probes).frag with
        /// `painted`; `Material.usesSkinShading`). Never with `graph`, `fur` or `wind`.
        var skin: Bool = false
        /// The weather variants (mesh*_weather.frag, which include the probes; mesh_skin_weather.frag for
        /// skin, mesh_fur_weather.frag for fur, mesh_terrain_weather.frag for terrains) while the
        /// frame's weather wets or snows on surfaces. Not with vertex-painted skin.
        var weather: Bool = false
        /// Octahedral impostors (mesh_impostor.vert / .frag; `Material.impostor`). Never with `graph`,
        /// `skinned`, `painted`, `wind`, `probes` or `weather`.
        var impostor: Bool = false
        /// mesh_lite.frag: mesh.frag without the screen-space lighting and contact shadow lookups,
        /// triplanar mapping, worn edges, baked surfaces, planar reflections, shadow filters wider
        /// than one tap and local-light shadows, for plain meshes (none of the other variants) of
        /// materials without them, in passes that have none (phones' Low quality).
        var lite: Bool = false

        /// None of the variants that pick their own shader.
        var isPlain: Bool {
            !alphaTested && !skinned && graph == nil && !painted && !wind && fur == nil && !probes && !skin && !weather && !impostor
        }
    }

    /// Whether `material` can draw with mesh_lite.frag: none of what it leaves out (MESH_LITE in
    /// mesh_surface.glsl) is used.
    static func isLite(_ material: Material) -> Bool {
        material.triplanar == nil && material.edgeWear == nil && !material.bakedSurface
    }

    /// The pipeline variant a batch of `material` draws with, in the transparent pass when `blending`.
    static func pipelineKey(for material: Material, blending: Bool, reversedZ: Bool) -> PipelineKey {
        PipelineKey(blending: blending, doubleSided: material.doubleSided, reversedZ: reversedZ, alphaTested: material.alphaTested,
                    graph: material.graph?.key, wind: material.sways && !material.usesSkinShading && !material.impostor,
                    fur: material.fur?.groom.drawnStyle, skin: material.usesSkinShading && !material.impostor,
                    impostor: material.impostor && material.graph == nil)
    }

    /// Also draws `engine.debugDraw` in the screen pass.
    public convenience init(engine: some SceneRenderHost) throws {
        try self.init(device: engine.device, quality: engine.quality)
        debugDraw = engine.debugDraw
    }

    public init(device: RenderDevice, quality: RenderQuality) throws {
        self.device = device
        self.quality = quality
        shader = try ShaderSource.load(named: "mesh", bundle: .engineResources)
        var shadow = PipelineDescriptor(
            shader: try ShaderSource.load(named: "mesh_shadow", bundle: .engineResources),
            vertexLayout: MeshVertex.layout, instanceLayout: MeshInstance.layout)
        shadow.target = .depthOnly
        shadow.cullMode = .none  // single-sided planes still cast shadows
        shadow.depthBias = DepthBias(constant: 1.5, slopeScale: 2.5)
        shadowPipeline = try device.makePipeline(shadow)
        let atlas = ShadowAtlasLayout(tileSize: quality.shadowMapSize, cascades: quality.shadowCascades, localShadows: false)
        shadowMap = try device.makeTexture(TextureDescriptor(width: atlas.width, height: atlas.height, format: .depth32Float))
        whiteTexture = try device.makeTexture(pixels: [255, 255, 255, 255], width: 1, height: 1, format: .rgba8Unorm)
        emptyLightBuffer = try device.makeBuffer([Vec4](repeating: .zero, count: LightClusters.GPUData.entries), usage: .uniform)
        environmentLighting = try EnvironmentLighting(device: device, placeholder: whiteTexture)
        atmosphere = try AtmosphereRenderer(device: device, placeholder: whiteTexture)
        environmentLighting.atmosphere = atmosphere
        probes = try ProbeState(device: device)

        try registerMesh(.cube(), key: MeshHandle.cube.key)
        try registerMesh(.plane(), key: MeshHandle.plane.key)
        try registerMesh(.sphere(), key: MeshHandle.sphere.key)
        for handle in [MeshHandle.cylinder, .capsule, .cone, .torus] {
            try registerMesh(MeshGeometry.builtin(handle)!, key: handle.key)
        }
        // Blinn-Phong, so scenes made before PBR keep their look.
        try registerMaterial(Material(shading: .blinnPhong), key: MaterialHandle.default.key)
    }

    // MARK: - Assets

    /// Uploads `geometry` and registers it under `key` (replacing an earlier mesh with that key).
    /// Tangents are generated first unless every vertex has one (`MeshGeometry.hasTangents`).
    /// A skinned geometry (`skin` set, one influence per vertex, joints below
    /// `SkinPose.maxJoints`) is drawn posed by its entity's `Skin`.
    @discardableResult
    public func registerMesh(_ geometry: MeshGeometry, key: String) throws -> MeshHandle {
        let geometry = geometry.withTangents()
        var skinInfo: SkinnedMeshInfo?
        let vertexBuffer: GPUBuffer
        if let skin = geometry.skin {
            guard skin.count == geometry.vertices.count else {
                throw GraphicsError("Mesh '\(key)' has \(skin.count) skin influences for \(geometry.vertices.count) vertices")
            }
            let info = SkinnedMeshInfo(jointBounds: geometry.jointBounds)
            guard info.jointCount <= SkinPose.maxJoints else {
                throw GraphicsError("Mesh '\(key)' uses \(info.jointCount) joints; at most \(SkinPose.maxJoints) are supported")
            }
            skinInfo = info
            vertexBuffer = try device.makeBuffer(zip(geometry.vertices, skin).map { SkinnedMeshVertex($0, skin: $1) }, usage: .vertex)
        } else {
            vertexBuffer = try device.makeBuffer(geometry.vertices, usage: .vertex)
        }
        // Vertex paint (skinned meshes use its attribute slots for their joints).
        var paintBuffer: GPUBuffer?
        if skinInfo == nil, let paint = geometry.paint {
            guard paint.count == geometry.vertices.count else {
                throw GraphicsError("Mesh '\(key)' has \(paint.count) vertex paints for \(geometry.vertices.count) vertices")
            }
            paintBuffer = try device.makeBuffer(paint, usage: .vertex)
        }
        let mesh = GPUMesh(
            vertexBuffer: vertexBuffer,
            indexBuffer: try device.makeBuffer(geometry.indices, usage: .index),
            indexCount: geometry.indices.count,
            bounds: geometry.bounds,
            isSkinned: skinInfo != nil,
            paintBuffer: paintBuffer)
        let id = prep.meshes.register(mesh.bounds, key: key)
        prep.skinnedMeshes[id] = skinInfo
        if id == meshes.count {
            meshes.append(mesh)
            geometries.append(geometry)
        } else {
            meshes[id] = mesh
            geometries[id] = geometry
        }
        return MeshHandle(key)
    }

    /// Registers `material` under `key` (replacing an earlier material with that key).
    @discardableResult
    public func registerMaterial(_ material: Material, key: String) throws -> MaterialHandle {
        var material = material
        if let graph = material.graph, !device.supportsStorageBuffers, graph.glesFragment == nil {
            // Graph shaders read their values from a storage buffer; without storage buffers (WebGL 2)
            // only programs with a GLSL ES variant (values in a uniform block) draw: others draw the
            // material's plain surface instead (more values than a uniform block holds, or no GLSL ES).
            warnUnavailable("Material graphs without GLSL ES (more than \(MaterialGraphCompiler.maxUniformValues) values)")
            material.graph = nil
        }
        let entry = (material, try device.makeSampler(material.sampler))
        let graphBuffer = try material.graph.map { try device.makeBuffer($0.values, usage: .storage) }
        let id = prep.materials.register(MaterialTraits(blends: material.blends, alphaTested: material.masksDepth || material.sways,
                                                        fur: material.fur?.traits),
                                         key: key)
        if id == materials.count { materials.append(entry) } else { materials[id] = entry }
        graphBuffers[id] = graphBuffer
        if let program = material.graph { graphPrograms[program.key] = program }
        return MaterialHandle(key)
    }

    /// Registers `texture` under `key` (replacing an earlier texture with that key), for
    /// `TextureHandle`s such as `SceneEnvironment.environmentMap`.
    @discardableResult
    public func registerTexture(_ texture: GPUTexture, key: String) -> TextureHandle {
        textures[key] = texture
        return TextureHandle(key)
    }

    /// The texture registered under `key` (`registerTexture`), nil if none (not reported).
    public func registeredTexture(_ key: String) -> GPUTexture? { textures[key] }

    /// The texture registered under `handle`'s key, or the project texture asset it names
    /// (uploaded on first use); nil if neither exists (reported once) or it is still loading.
    public func texture(_ handle: TextureHandle) -> GPUTexture? {
        if let texture = textures[handle.key] { return texture }
        if assets != nil, let reference = AssetReference(handle.key) {
            return try? assetTexture(reference, ignoringBudget: false)
        }
        if !reportedTextures.contains(handle.key) {
            reportedTextures.insert(handle.key)
            print("SceneRenderer: no texture registered as '\(handle.key)'")
        }
        return nil
    }

    /// Stops drawing `key`'s mesh and releases its GPU buffers (the id stays allocated).
    func unregisterMesh(key: String) {
        guard let id = prep.meshes.id(of: key) else { return }
        prep.meshes.remove(key)
        prep.skinnedMeshes[id] = nil
        if vanishedMesh == nil {
            vanishedMesh = try? GPUMesh(vertexBuffer: device.makeBuffer([MeshVertex(position: .zero, normal: .zero)], usage: .vertex),
                                        indexBuffer: device.makeBuffer([UInt32(0)], usage: .index), indexCount: 0, bounds: Bounds(center: .zero, halfExtent: .zero))
        }
        if let vanishedMesh { meshes[id] = vanishedMesh }
        geometries[id] = MeshGeometry(vertices: [], indices: [])
    }

    /// The GPU mesh registered under `handle`'s key (an asset handle is resolved and uploaded first).
    public func mesh(_ handle: MeshHandle) -> GPUMesh? {
        resolveAsset(handle.key, kind: .mesh, ignoringBudget: true)
        return prep.meshes.contains(handle.key) ? meshes[prep.meshes.id(of: handle.key)!] : nil
    }
    /// The vertices and indices registered under `handle`'s key (kept on the CPU for picking).
    public func geometry(_ handle: MeshHandle) -> MeshGeometry? {
        resolveAsset(handle.key, kind: .mesh, ignoringBudget: true)
        return prep.meshes.contains(handle.key) ? geometries[prep.meshes.id(of: handle.key)!] : nil
    }
    public func material(_ handle: MaterialHandle) -> Material? {
        resolveAsset(handle.key, kind: .material, ignoringBudget: true)
        return prep.materials.contains(handle.key) ? materials[prep.materials.id(of: handle.key)!].material : nil
    }
    /// The GPU mesh with registry id `id` (a `RenderItem.mesh`), or nil past the last id. Ids stay
    /// allocated when a key is removed (its slot holds an empty mesh), so index by id, never by
    /// position in `prep.meshes.keys`, which lists live keys only.
    public func mesh(id: Int) -> GPUMesh? { meshes.indices.contains(id) ? meshes[id] : nil }
    /// The material with registry id `id` (a `RenderItem.material`), or nil past the last id.
    public func material(id: Int) -> Material? { materials.indices.contains(id) ? materials[id].material : nil }

    /// Binds the environment's textures and sampler (slots 6-7) again, after a graph decal used slot 7.
    func rebindEnvironmentLighting(in pass: RenderPass) { environmentLighting.bindLighting(in: pass) }

    /// The material graph a decal with `key` as its `Decal.material` draws with: nil until it is
    /// registered (see `gatherDecals`), or when it has no graph or no decal variant.
    func decalGraph(_ key: String) -> DecalRenderer.Graph? {
        guard let id = prep.materials.id(of: key), let buffer = graphBuffers[id] else { return nil }
        let (material, sampler) = materials[id]
        guard let program = material.graph, program.metalDecalFragment != nil, program.spirvDecalFragment != nil else { return nil }
        return DecalRenderer.Graph(program: program, values: buffer, sampler: sampler,
                                   textures: [material.texture, material.metallicRoughnessTexture, material.normalTexture,
                                              material.occlusionTexture, material.emissiveTexture])
    }

    // MARK: - Frame

    /// Forgets the previous frame's camera and object transforms (after a camera cut or a
    /// teleport), so the next frame has no motion. Pair it with `engine.resetTemporalHistory()`.
    public func resetMotion() {
        previousViewProj = nil
        prep.motion.reset()
        screenSpace.resetHistory()
    }

    /// Whether `prepare` applies the player's display choices (`PlayerDisplaySettings.current`:
    /// colorblind correction and brightness, from the settings screen) to the frame. Default
    /// true; views that aren't the player's (an editor preview) turn it off.
    public var usesPlayerDisplay = true

    /// Lays the player's display choices over `engine.postProcess`: a scene without
    /// post-processing gets the passthrough look so the filter and brightness still apply.
    func applyPlayerDisplay(engine: some SceneRenderHost) {
        let display = PlayerDisplaySettings.current
        guard usesPlayerDisplay, display.isActive else {
            engine.postProcessor?.colorVision = nil
            return
        }
        var settings = engine.postProcess ?? .passthrough
        settings.exposure += min(max(display.brightness, -4), 4)
        engine.postProcess = settings
        engine.postProcessor?.colorVision = display.colorVision.isActive ? display.colorVision : nil
    }

    /// `prepare` and `renderShadows` in one call.
    public func renderOffscreen(world: World, engine: some SceneRenderHost, frame: Frame) {
        prepare(world: world, engine: engine)
        renderShadows(frame: frame)
    }

    /// Gathers the world's renderable entities, culls and batches them, and computes the
    /// frame's uniforms (jittered with `engine.jittered` when a temporal upscaler is active).
    /// Sets `engine.clearColor` and `engine.clearDepth` from the camera, and
    /// `engine.postProcess` from the world's `PostProcess` component (nil without one). Without
    /// a camera, nothing is drawn this frame.
    public func prepare(world: World, engine: some SceneRenderHost) {
        quality = engine.quality
        let start = ContinuousClock.now
        Profiler.begin("render prep")
        defer {
            Profiler.end()
            stats.prepareTime = Self.seconds(since: start)
        }
        gather(world)
        engine.postProcess = PostProcessSettings.find(in: world)
        volumetric.setup = nil
        depthOfField.setup = nil
        subsurface.setup = nil
        screenSpace.setup = nil
        engine.postProcessor?.sceneDepth = nil

        guard let (_, camera, cameraWorld) = RenderPrep.findCamera(in: world, preferred: self.camera) else {
            uniforms = nil
            debugView = nil
            sprites.world = nil
            stats.list = RenderListStats()
            stats.lights = LightClusters.Stats()
            stats.shadows = ShadowStats()
            return
        }
        reversedZ = camera.reversedZ
        engine.postProcess = PostFXResolver.resolve(world: world, camera: camera, cameraWorld: cameraWorld, assets: assets)
        applyPlayerDisplay(engine: engine)
        engine.clearColor = camera.clearColor
        engine.clearDepth = camera.reversedZ ? 0 : 1

        let view = Camera.viewMatrix(world: cameraWorld)
        let viewProj = camera.projection(aspect: engine.aspectRatio) * view
        let jitteredProjection = engine.jittered(camera.projection(aspect: engine.aspectRatio))
        let jittered = jitteredProjection * view
        let eye = Vec3(cameraWorld.c3.x, cameraWorld.c3.y, cameraWorld.c3.z)
        shadowEye = eye

        var environment = RenderPrep.findEnvironment(in: world)
        resolveWeather(world: world, eye: eye, environment: &environment)
        let sky = resolveSky(world: world, environment: &environment, eye: eye)
        applyWeatherLight(to: &environment)
        let viewFrustum = Frustum(viewProjection: jittered)
        let light = lightSetup(world: world, focus: ShadowSetup.Focus(
            view: view, projection: camera.projection(aspect: engine.aspectRatio), frustum: viewFrustum), sky: sky)
        shadowsActive = light.shadows != nil

        list.build(items: prep.items, view: viewFrustum, cameraPosition: eye, shadows: nil)
        stats.list = list.stats
        prepareGPUCulling(viewProjection: jittered, eye: eye, reversedZ: camera.reversedZ, size: engine.renderSize)
        buildShadowCasters(light.shadows)

        let previous = previousViewProj ?? viewProj
        previousViewProj = viewProj
        uniforms = makeUniforms(viewProj: jittered, current: viewProj, previous: previous, eye: eye, light: light,
                                environment: environment)
        prepareAtmosphere(sky, environment: environment, eye: eye, view: view, projection: camera.projection(aspect: engine.aspectRatio),
                          previousViewProj: previous, size: engine.renderSize, elapsed: world.time.elapsed)
        prepareEnvironment(environment, light: light)
        uniforms!.environment = environmentLighting.lighting
        prepareWeatherOcclusion(eye: eye)
        applyWeather(to: &uniforms!)
        probes.frameLight = light
        probes.frameEnvironment = environment
        uniforms!.probes = probes.uniform
        skyView = (view, jitteredProjection)
        let size = engine.renderSize
        // Next frame's shell counts by screen size (RenderPrep.furShellCount).
        prep.furPixelScale = camera.projection(aspect: engine.aspectRatio).c1.y * Float(size.height) * 0.5
        prep.furPixelsPerShell = furPixelsPerShell
        // Binned with the projection the pass rasterizes with, so tiles match gl_FragCoord.
        clusters.build(lights: punctualLights, view: view, projection: jitteredProjection)
        clusters.write(to: &lightData)
        stats.lights = clusters.stats
        uniforms!.setClusters(clusters, view: view, size: size)
        if let shadows = light.shadows { uniforms!.shadows = shadows.uniforms(for: clusters) }
        shadowSetup = light.shadows
        // Turns the shadow filter's and contact shadows' noise per frame for a temporal filter (shadows.glsl).
        let noiseFrame = Float((engine.temporalNoiseFrame ?? 0) % 64)
        uniforms!.shadowParams.w = noiseFrame
        prepareContactShadows(light: light, view: view, projection: jitteredProjection, eye: eye, reversedZ: camera.reversedZ,
                              size: size, noiseFrame: noiseFrame, temporal: engine.temporalNoiseFrame != nil)
        debugView = DebugView(viewProjection: jittered, cameraPosition: eye, viewportSize: size, reversedZ: camera.reversedZ,
                              projectionScale: camera.projection(aspect: engine.aspectRatio).c1.y)
        particleView = (jittered, jitteredProjection, eye, size, camera.reversedZ)
        prepareParticles(world: world, cameraPosition: eye)
        prepareWorldText(world: world)
        prepareSprites(world: world)
        prepareVolumetricFog(environment: environment, engine: engine, size: size)
        prepareAerialPerspective(engine: engine, viewProjection: jittered, eye: eye, reversedZ: camera.reversedZ, size: size)
        prepareWater(world: world, engine: engine, viewProjection: jittered, eye: eye, reversedZ: camera.reversedZ, size: size)
        prepareWeatherScreen(engine: engine, viewProjection: jittered, eye: eye, reversedZ: camera.reversedZ, size: size,
                             environment: environment)
        prepareDepthOfField(engine: engine, projection: camera.projection(aspect: engine.aspectRatio), viewProjection: jittered,
                            eye: eye, reversedZ: camera.reversedZ, size: size)
        prepareReflection(view: view, projection: camera.projection(aspect: engine.aspectRatio), reversedZ: camera.reversedZ, eye: eye,
                          size: size, clearColor: camera.clearColor)
        prepareSubsurface(engine: engine, projection: jitteredProjection, viewProjection: jittered, eye: eye,
                          reversedZ: camera.reversedZ, size: size)
        // Last: its history capture runs first on the HDR scene image.
        prepareScreenSpace(engine: engine, view: view, projection: jitteredProjection, eye: eye, reversedZ: camera.reversedZ, size: size)
    }

    /// Sets up the sky and image-based lighting of `environment` for this frame.
    private func prepareEnvironment(_ environment: SceneEnvironment, light: LightSetup) {
        let map = environment.sky == .map ? environment.environmentMap.flatMap { texture($0) } : nil
        environmentLighting.prepare(environment, map: map, toLight: light.toLight, lightColor: light.color * light.intensity)
    }

    /// `viewpoint` is where `MeshLOD` levels are measured from (default: the camera `prepare` uses).
    func gather(_ world: World, viewpoint: Vec3? = nil) {
        defer { findProbes(in: world) }
        graphTime = Float(world.time.elapsed.truncatingRemainder(dividingBy: 3600))
        windState.advance(to: windClock.map { $0.truncatingRemainder(dividingBy: 3600) } ?? graphTime,
                          wind: weatherWind(RenderPrep.findEnvironment(in: world).wind))
        syncAssets()
        syncLineMeshes(world)
        syncRuntimeMeshes(world)
        syncGroomMeshes(world)
        prep.furTime = windState.time
        if world.existingStore(MeshLOD.self) != nil || world.existingStore(GroomRenderer.self) != nil
            || world.existingStore(DrawDistance.self) != nil || world.existingStore(HLODCluster.self) != nil {
            prep.lodViewpoint = viewpoint
                ?? RenderPrep.findCamera(in: world, preferred: camera).map { Vec3($0.world.c3.x, $0.world.c3.y, $0.world.c3.z) }
        }
        prep.lowQuality = quality == .low
        prep.lodScale = quality.detailDistanceScale * max(detailDistanceScale, 1e-3)
        prep.drawDistanceScale = quality.drawDistanceScale
        syncHLOD(world)
        prep.gather(world: world)
        reflections.find(in: world)
        // Upload assets entities started using, then gather again so they draw this frame
        // (only on frames where something new resolved).
        if resolveMissingAssets() { prep.gather(world: world) }
        stepHair()
        PunctualLight.gather(in: world, into: &punctualLights)
        gatherDecals(world: world)
        for key in prep.missingKeys where !reportedMissing.contains(key) && !prep.meshes.contains(key) && !prep.materials.contains(key)
            && (assets == nil || AssetReference(key) == nil || failedAssetKeys.contains(key)) {
            reportedMissing.insert(key)
            print("SceneRenderer: no mesh or material registered as '\(key)'; entities using it are skipped")
        }
    }

    /// The first directional light's parameters and the frame's shadows (`ShadowSetup`: the
    /// light's cascades or fixed map, and the shadowed point / spot lights), set up for `focus`.
    private func lightSetup(world: World, focus: ShadowSetup.Focus, sky: SkyState? = nil) -> LightSetup {
        var setup = LightSetup(toLight: normalize(Vec3(0.5, 0.75, 0.35)), color: .zero, intensity: 0, bias: 0, shadows: nil)
        let found = RenderPrep.findLight(in: world)
        if let (light, lightWorld) = found {
            setup.toLight = -light.travelDirection(world: lightWorld)
            setup.color = light.color
            setup.intensity = light.intensity
            setup.bias = light.shadowBias
            setup.contactLength = light.castsShadows ? max(light.contactShadowLength, 0) : 0
            // The clock moves the light: the sun by day, the moon by night, colored by the air.
            if let sky, sky.clock?.drivesLight == true {
                setup.toLight = sky.lightDirection
                setup.color = sky.lightColor
                setup.intensity = sky.lightIntensity
            }
            // Weather: an overcast or a storm lets less of the sun through.
            setup.intensity *= weatherState.sunlight
        }
        impostorToLight = setup.toLight
        setup.shadows = ShadowSetup.build(light: found?.light, toLight: setup.toLight, focus: focus, lights: &punctualLights,
                                          items: prep.items, quality: quality, showCascades: showsShadowCascades,
                                          filterTaps: shadowFilterTaps)
        stats.shadows = setup.shadows?.stats ?? ShadowStats()
        return setup
    }

    /// Culls and batches casters for every tile of `shadows`, and counts them in `stats.list`.
    private func buildShadowCasters(_ shadows: ShadowSetup?) {
        guard let shadows else { return }
        shadowCasters.build(items: prep.items, tiles: shadows.tiles.map(\.culling))
        stats.list.shadowCasters = shadowCasters.drawn
        stats.list.culledShadowCasters = shadowCasters.culled
        stats.list.drawCalls += shadowCasters.batches.count
    }

    func makeUniforms(viewProj: Mat4, current: Mat4, previous: Mat4, eye: Vec3, light: LightSetup,
                              environment: SceneEnvironment) -> FrameUniforms {
        FrameUniforms(
            viewProj: viewProj,
            lightViewProj: light.shadows.map { $0.tiles.first?.clip ?? .identity } ?? .identity,
            currentViewProj: current,
            previousViewProj: previous,
            lightDir: Vec4(light.toLight, light.intensity),
            lightColor: Vec4(light.color, light.sunShadows ? 1 : 0),
            cameraPos: Vec4(eye, environment.fogBaseHeight),
            fogColor: Vec4(environment.fogColor, environment.fogDensity),
            skyColor: Vec4(environment.skyColor, environment.ambientIntensity),
            groundColor: Vec4(environment.groundColor, environment.fogHeightFalloff),
            shadowParams: Vec4(1 / Float(shadowMap.width), light.bias, Float(quality.shadowFilterRadius), 0))
    }

    static func seconds(since start: ContinuousClock.Instant) -> Double {
        let (s, attoseconds) = (ContinuousClock.now - start).components
        return Double(s) + Double(attoseconds) * 1e-18
    }

    /// An orthographic light projection covering a `2 extent` square around `center`, from
    /// `distance` toward the light to `2 extent` beyond the center. With `snap`, the square
    /// moves in whole shadow-map texels so a following shadow map doesn't shimmer.
    nonisolated static func lightViewProjection(toLight: Vec3, center: Vec3, extent: Float, distance: Float, mapSize: Int, snap: Bool) -> Mat4 {
        let up = abs(toLight.y) > 0.99 ? Vec3(0, 0, 1) : Vec3(0, 1, 0)
        // Oriented along the light, positioned at the origin so snapping works in a fixed frame.
        let view = Mat4.lookAt(eye: toLight, target: .zero, up: up)
        var c = view * Vec4(center, 1)
        if snap {
            let texel = 2 * extent / Float(mapSize)
            c.x = (c.x / texel).rounded() * texel
            c.y = (c.y / texel).rounded() * texel
            c.z = (c.z / texel).rounded() * texel
        }
        // View space looks down -z: depth along the light is -z.
        let projection = Mat4.orthographic(
            left: c.x - extent, right: c.x + extent, bottom: c.y - extent, top: c.y + extent,
            near: -c.z - distance, far: -c.z + extent * 2)
        return projection * view
    }

    /// Uploads this frame's instances once and renders the shadow atlas. Call after `prepare`,
    /// from `Game.renderOffscreen`.
    public func renderShadows(frame: Frame) {
        guard uniforms != nil else { return }
        uploaded = list.instances.isEmpty ? nil : frame.upload(list.instances)
        uploadHair(frame: frame)
        uploadRuntimeVertices(frame: frame)
        atmosphere.render()
        environmentLighting.render()
        if renderProbeBake(frame: frame) { uniforms?.probes = probes.uniform }
        renderShadowAtlas(shadowsActive ? shadowSetup : nil, frame: frame)
        renderReflection(frame: frame)
        renderParticleDepth(frame: frame)
        renderVolumetricDepth(frame: frame)
        renderContactShadows(frame: frame)
        renderScreenSpace(frame: frame)
        renderAtmosphereDepth(frame: frame)
        renderWeatherOcclusion(frame: frame)
        renderWeatherDepth(frame: frame)
        renderWater(frame: frame)
        renderDepthOfFieldDepth(frame: frame)
        renderSubsurfaceDepth(frame: frame)
        renderGPUCulling(frame: frame, sharedDepth: contactShadows.depth.flatMap { depth in
            contactShadows.setup.map { (depth, $0.viewProjection) }
        })
        particles?.simulate(frame: frame)
    }

    /// Renders every tile of `shadows` into the atlas in one depth pass (resizing the atlas to
    /// its layout first). Without shadows, only clears the atlas once, so it's valid to bind.
    func renderShadowAtlas(_ shadows: ShadowSetup?, frame: Frame, casters: ShadowCasterBatches? = nil) {
        let shadowCasters = casters ?? self.shadowCasters
        if let layout = shadows?.layout, layout.width != shadowMap.width || layout.height != shadowMap.height {
            do {
                shadowMap = try device.makeTexture(TextureDescriptor(width: layout.width, height: layout.height, format: .depth32Float))
                shadowMapCleared = false
            } catch {
                print("SceneRenderer: shadow atlas of \(layout.width)x\(layout.height) unavailable: \(error)")
            }
        }
        guard let shadows, shadows.layout.width == shadowMap.width, shadows.layout.height == shadowMap.height else {
            guard !shadowMapCleared else { return }
            shadowMapCleared = true
            frame.depthPass(into: shadowMap) { _ in }
            return
        }
        shadowMapCleared = true
        let instances = shadowCasters.instances.isEmpty ? nil : frame.upload(shadowCasters.instances)
        frame.depthPass(into: shadowMap) { pass in
            guard let instances else { return }
            pass.setPipeline(shadowPipeline)
            for (tile, range) in zip(shadows.tiles, shadowCasters.tileBatches) where !range.isEmpty {
                pass.setScissorRect(ScissorRect(x: tile.rect.x, y: tile.rect.y, width: tile.rect.width, height: tile.rect.height))
                pass.setUniforms(ShadowPassUniforms(viewProj: tile.clip, lightViewProj: tile.clip))
                drawShadows(pass, shadowCasters.batches[range], instances: instances, eye: shadowEye)
            }
        }
    }

    /// The prefix of `Frame` the shadow shaders read (mesh_shadow.vert): the tile's projection.
    private struct ShadowPassUniforms: BitwiseCopyable {
        var viewProj: Mat4
        var lightViewProj: Mat4
    }

    /// Draws the prepared frame into the screen pass: opaque batches, then transparent ones
    /// back to front, particles, world text and sprites, then `debugDraw`.
    public func draw(_ pass: RenderPass) {
        guard let uniforms else { return }
        // Only this view's skin pixels go through the subsurface pass (when it runs this frame).
        subsurface.encodes = subsurface.setup != nil
        defer { subsurface.encodes = false }
        draw(pass, list: list, uniforms: uniforms, instances: uploaded, reversedZ: reversedZ, lights: clusters.isEmpty ? nil : lightData,
             sky: skyView, particleDepth: particleDepth, reflection: reflections.mainTexture, gpuCulled: true,
             water: waterState.post ? nil : waterState.mainUniforms)
        if let debugDraw, let debugView { drawDebug(debugDraw, in: pass, view: debugView) }
    }

    // MARK: - Views

    /// Starts this frame's `renderView` calls: gathers the world's entities, sets up the light
    /// and renders the shared shadow map (all casters in the light's frustum, centered for
    /// `shadowFocus`, by default the camera `prepare` would use). Call once per frame in
    /// `Game.renderOffscreen`, after the world's transforms are current.
    public func beginViews(world: World, frame: Frame, shadowFocus: SceneView? = nil) {
        let start = ContinuousClock.now
        Profiler.begin("render prep")
        defer {
            Profiler.end()
            stats.prepareTime = Self.seconds(since: start)
        }
        gather(world, viewpoint: shadowFocus?.eye)
        uploadHair(frame: frame)
        uploadRuntimeVertices(frame: frame)
        let focus: ShadowSetup.Focus
        if let shadowFocus {
            focus = ShadowSetup.Focus(view: shadowFocus.view, projection: shadowFocus.projection,
                                      frustum: Frustum(viewProjection: shadowFocus.viewProjection))
        } else {
            // The views may look anywhere: no perspective to fit cascades to, no view to cull with.
            let view = RenderPrep.findCamera(in: world, preferred: camera).map { Camera.viewMatrix(world: $0.world) } ?? .identity
            focus = ShadowSetup.Focus(view: view, projection: nil, frustum: nil)
        }
        let viewsEye = shadowFocus?.eye ?? Vec3(focus.view.inverse.c3.x, focus.view.inverse.c3.y, focus.view.inverse.c3.z)
        var environment = RenderPrep.findEnvironment(in: world)
        resolveWeather(world: world, eye: viewsEye, environment: &environment)
        let sky = resolveSky(world: world, environment: &environment, eye: viewsEye)
        applyWeatherLight(to: &environment)
        let light = lightSetup(world: world, focus: focus, sky: sky)
        shadowEye = viewsEye
        views = ViewsFrame(light: light, environment: environment)
        // The atmosphere's clouds follow `shadowFocus` when `atmosphereViewSize` gives its target
        // size (the editor's views); else the sky has no clouds (no single camera).
        let cloudView = shadowFocus.flatMap { focus in atmosphereViewSize.map { (focus, $0) } }
        prepareAtmosphere(sky, environment: environment, eye: viewsEye, view: focus.view,
                          projection: shadowFocus?.projection ?? Mat4.perspective(fovY: 1, aspect: 1, near: 0.1, far: 100),
                          previousViewProj: cloudView?.0.viewProjection ?? .identity, size: cloudView?.1 ?? (0, 0),
                          elapsed: world.time.elapsed, views: cloudView == nil)
        prepareEnvironment(environment, light: light)
        atmosphere.render()
        environmentLighting.render()
        buildShadowCasters(light.shadows)
        probes.frameLight = light
        probes.frameEnvironment = environment
        renderProbeBake(frame: frame)
        renderShadowAtlas(light.shadows, frame: frame)
        prepareWeatherOcclusion(eye: viewsEye)
        renderWeatherOcclusion(frame: frame)
        gatherWater(world: world, eye: viewsEye, frustum: nil)
        prepareParticles(world: world, cameraPosition: shadowFocus?.eye ?? Vec3(focus.view.inverse.c3.x, focus.view.inverse.c3.y,
                                                                                focus.view.inverse.c3.z))
        prepareWorldText(world: world)
        prepareSprites(world: world)
        particles?.sceneDepth = nil  // no single camera: no depth collisions
        particles?.simulate(frame: frame)
    }

    /// Renders the world as gathered by `beginViews` from `view` into `target` (cleared to
    /// `view.clearColor`): culled and batched for this view, opaque then transparent, then
    /// `debugDraw` (if any), then `overlay` for extra drawing into the same pass. `stats.list`
    /// describes the last view rendered.
    public func renderView(_ view: SceneView, into target: RenderTarget, frame: Frame, debugDraw: DebugDraw? = nil,
                           overlay: ((RenderPass) -> Void)? = nil) {
        guard let views else { preconditionFailure("SceneRenderer.renderView called before beginViews") }
        let viewProj = view.viewProjection
        let eye = view.eye
        viewList.build(items: prep.items, view: Frustum(viewProjection: viewProj), cameraPosition: eye, shadows: nil)
        stats.list = viewList.stats
        let instances = viewList.instances.isEmpty ? nil : frame.upload(viewList.instances)
        var uniforms = makeUniforms(viewProj: viewProj, current: viewProj, previous: viewProj, eye: eye, light: views.light,
                                    environment: views.environment)
        viewClusters.build(lights: punctualLights, view: view.view, projection: view.projection)
        if !viewClusters.isEmpty { viewClusters.write(to: &lightData) }
        stats.lights = viewClusters.stats
        uniforms.setClusters(viewClusters, view: view.view, size: (target.width, target.height))
        if let shadows = views.light.shadows { uniforms.shadows = shadows.uniforms(for: viewClusters) }
        uniforms.environment = environmentLighting.lighting
        uniforms.probes = probes.uniform
        applyWeather(to: &uniforms)
        let lights = viewClusters.isEmpty ? nil : lightData
        let particleDepth = renderViewParticleDepth(list: viewList, instances: instances, view: view,
                                                    size: (target.width, target.height), frame: frame)
        let reflection = renderViewReflection(view, uniforms: &uniforms, size: (target.width, target.height), shadows: views.light.shadows,
                                              frame: frame)
        let water = waterState.draws.isEmpty ? nil
            : waterUniforms(viewProjection: viewProj, eye: eye, reversedZ: view.reversedZ, size: (target.width, target.height))
        frame.renderPass(into: target, clearColor: view.clearColor, clearDepth: view.reversedZ ? 0 : 1) { pass in
            draw(pass, list: viewList, uniforms: uniforms, instances: instances, reversedZ: view.reversedZ, lights: lights,
                 sky: (view.view, view.projection), particleDepth: particleDepth, reflection: reflection, water: water)
            if let debugDraw {
                drawDebug(debugDraw, in: pass, view: DebugView(
                    view: view.view, projection: view.projection, viewportSize: (target.width, target.height),
                    reversedZ: view.reversedZ))
            }
            overlay?(pass)
        }
    }

    private func drawDebug(_ debug: DebugDraw, in pass: RenderPass, view: DebugView) {
        guard !debug.isEmpty else { return }
        if debugRenderer == nil {
            do {
                debugRenderer = try DebugDrawRenderer(device: device)
            } catch {
                print("SceneRenderer: debug drawing unavailable: \(error)")
                debugDraw = nil
                return
            }
        }
        debugRenderer?.draw(debug, in: pass, view: view)
    }

    /// Depth-only pipeline configurations: the shadow atlas's (depth bias, standard Z) and the
    /// camera depth prepass's (`renderDepthPrepass`: no bias, the camera's depth direction).
    enum DepthVariant: Hashable {
        case shadow
        case prepass(reversedZ: Bool)
    }

    private struct PrepassKey: Hashable {
        var reversedZ: Bool
        var alphaTested: Bool
        var skinned: Bool
    }

    /// Masked material graphs' depth pipelines: mesh_shadow_graph(_skinned).vert and the graph's
    /// `MaterialGraphProgram.metalDepthFragment` / `spirvDepthFragment`.
    private struct GraphDepthKey: Hashable {
        var variant: DepthVariant
        var skinned: Bool
        var graph: String
    }

    /// The depth pipeline a shadow / prepass batch draws with.
    private struct DepthChoice: Equatable {
        var alphaTested = false
        var skinned = false
        var graph: String?
        /// Sways in the wind (mesh_shadow_wind.vert).
        var wind = false
        /// Fur or hair (mesh_fur_depth: its strands; `Material.fur`).
        var fur = false
        /// An octahedral impostor (mesh_shadow_impostor: the card turned toward the light or camera).
        var impostor = false
    }

    /// The push constants of mesh_graph_depth.frag (its `MaterialGraphPush`: mesh_surface.glsl's
    /// plus the camera position).
    private struct GraphDepthPush: BitwiseCopyable {
        var params: Vec4
        var eye: Vec4
    }

    /// Shadow batches: depth only, except alpha-tested ones, which sample their material's alpha,
    /// and masked material graphs, which run their graph (seeing the camera at `eye`) and cut out
    /// where its opacity is below the cutoff. Skinned casters use the skinning variants with
    /// their joint matrices. The pass starts, and is left, with `variant`'s plain pipeline set.
    func drawShadows(_ pass: RenderPass, _ batches: ArraySlice<RenderBatch>, instances: TransientBuffer,
                             variant: DepthVariant = .shadow, eye: Vec3) {
        guard let plain = depthPipeline(variant, alphaTested: false, skinned: false) else { return }
        var current = DepthChoice()
        for batch in batches {
            let material = batch.material >= 0 ? materials[batch.material].material : nil
            let impostor = material?.impostor == true && material?.graph == nil && batch.skin < 0
            let choice = DepthChoice(alphaTested: material?.masksDepth == true && !impostor, skinned: batch.skin >= 0,
                                     graph: material?.masksDepth == true && !impostor ? material?.graph?.key : nil,
                                     wind: material?.sways == true && batch.skin < 0 && !impostor, fur: material?.fur != nil && !impostor,
                                     impostor: impostor)
            if choice != current {
                guard let pipeline = depthPipeline(variant, choice) else { continue }
                pass.setPipeline(pipeline)
                current = choice
            }
            if let material {
                bindMaterial(batch.material, in: pass, skin: batch.skin)
                if choice.graph != nil {
                    pass.setPushConstants(GraphDepthPush(params: Vec4(graphTime, 1, material.alphaCutoff, 0), eye: Vec4(eye, 0)))
                }
                if choice.impostor {
                    // Shadows: the card faces the light; prepasses: the camera.
                    switch variant {
                    case .shadow: pass.setPushConstants(Vec4(impostorToLight, 0))
                    case .prepass: pass.setPushConstants(Vec4(eye, 1))
                    }
                }
            } else if batch.skin >= 0 {
                bindSkin(batch.skin, material: nil, in: pass)
            }
            draw(pass, batch, instances: instances)
        }
        if current != DepthChoice() { pass.setPipeline(plain) }
    }

    private func depthPipeline(_ variant: DepthVariant, _ choice: DepthChoice) -> RenderPipeline? {
        if choice.impostor { return impostorDepthPipeline(variant) }
        if choice.fur { return furDepthPipeline(variant, skinned: choice.skinned) }
        if choice.wind { return windDepthPipeline(variant, alphaTested: choice.alphaTested) }
        guard let graph = choice.graph else { return depthPipeline(variant, alphaTested: choice.alphaTested, skinned: choice.skinned) }
        return graphDepthPipeline(GraphDepthKey(variant: variant, skinned: choice.skinned, graph: graph))
    }

    /// A depth-only pipeline for octahedral impostors: shadow (biased) or prepass.
    private func impostorDepthPipeline(_ variant: DepthVariant) -> RenderPipeline? {
        if let pipeline = impostorDepthPipelines[variant] { return pipeline }
        do {
            let shader = try ShaderSource.load(named: "mesh_shadow_impostor", bundle: .engineResources)
            var descriptor = PipelineDescriptor(shader: shader, vertexLayout: MeshVertex.layout, instanceLayout: MeshInstance.layout)
            descriptor.target = .depthOnly
            descriptor.depthOnlyFragment = true
            descriptor.cullMode = .none
            switch variant {
            case .shadow: descriptor.depthBias = DepthBias(constant: 1.5, slopeScale: 2.5)
            case .prepass(let reversedZ): descriptor.depthCompare = reversedZ ? .greater : .less
            }
            let pipeline = try device.makePipeline(descriptor)
            impostorDepthPipelines[variant] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: impostor depth pipeline creation failed: \(error)")
            return nil
        }
    }

    private func graphDepthPipeline(_ key: GraphDepthKey) -> RenderPipeline? {
        if let pipeline = graphDepthPipelines[key] { return pipeline }
        guard let program = graphPrograms[key.graph] else { return nil }
        do {
            var shader = try ShaderSource.load(vertex: key.skinned ? "mesh_shadow_graph_skinned" : "mesh_shadow_graph",
                                               fragment: "mesh_graph_depth", bundle: .engineResources)
            guard let metal = program.metalDepthFragment, let spirv = program.spirvDepthFragment else { return nil }
            shader.metalFragmentSource = metal
            shader.metalFragmentColor0Source = nil
            shader.spirvFragment = spirv
            shader.wgslFragment = program.wgslDepthFragment
            shader.glesFragment = program.glesDepthFragment
            var descriptor = PipelineDescriptor(shader: shader, vertexLayout: key.skinned ? SkinnedMeshVertex.layout : MeshVertex.layout,
                                                instanceLayout: MeshInstance.layout)
            descriptor.target = .depthOnly
            descriptor.depthOnlyFragment = true
            descriptor.cullMode = .none
            switch key.variant {
            case .shadow: descriptor.depthBias = DepthBias(constant: 1.5, slopeScale: 2.5)
            case .prepass(let reversedZ): descriptor.depthCompare = reversedZ ? .greater : .less
            }
            let pipeline = try device.makePipeline(descriptor)
            graphDepthPipelines[key] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: material graph depth pipeline creation failed: \(error)")
            return nil
        }
    }

    private func depthPipeline(_ variant: DepthVariant, alphaTested: Bool, skinned: Bool) -> RenderPipeline? {
        switch variant {
        case .shadow:
            skinned ? skinnedShadowPipeline(alphaTested: alphaTested) : alphaTested ? maskedShadowPipeline() : shadowPipeline
        case .prepass(let reversedZ):
            prepassPipeline(PrepassKey(reversedZ: reversedZ, alphaTested: alphaTested, skinned: skinned))
        }
    }

    /// The shadow shaders without depth bias, testing in the camera's depth direction.
    private func prepassPipeline(_ key: PrepassKey) -> RenderPipeline? {
        if let pipeline = prepassPipelines[key] { return pipeline }
        do {
            let shader = switch (key.skinned, key.alphaTested) {
            case (false, false): try ShaderSource.load(named: "mesh_shadow", bundle: .engineResources)
            case (false, true): try ShaderSource.load(named: "mesh_shadow_mask", bundle: .engineResources)
            case (true, false): try ShaderSource.load(named: "mesh_shadow_skinned", bundle: .engineResources)
            case (true, true): try ShaderSource.load(vertex: "mesh_shadow_mask_skinned", fragment: "mesh_shadow_mask", bundle: .engineResources)
            }
            var descriptor = PipelineDescriptor(shader: shader, vertexLayout: key.skinned ? SkinnedMeshVertex.layout : MeshVertex.layout,
                                                instanceLayout: MeshInstance.layout)
            descriptor.target = .depthOnly
            descriptor.depthOnlyFragment = key.alphaTested
            descriptor.cullMode = .none
            descriptor.depthCompare = key.reversedZ ? .greater : .less
            let pipeline = try device.makePipeline(descriptor)
            prepassPipelines[key] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: depth prepass pipeline creation failed: \(error)")
            return nil
        }
    }

    /// Renders the opaque batches of `list` (`instances` uploaded for it), seen with
    /// `viewProjection`, into `target`'s depth (cleared to the far plane): what particles fade
    /// against (`softness`) and collide with (`collidesWithDepth`). Transparent batches don't
    /// occlude and aren't drawn.
    /// `only` keeps just the batches whose material it accepts (the subsurface pass's skin-only prepass).
    func renderDepthPrepass(into target: GPUTexture, list: RenderList, instances: TransientBuffer?, viewProjection: Mat4,
                            eye: Vec3, reversedZ: Bool, frame: Frame, only: ((Material) -> Bool)? = nil) {
        let variant = DepthVariant.prepass(reversedZ: reversedZ)
        // Depth-only batches have no material, alpha-tested ones keep theirs (as for shadows).
        // Fur is left out: its shells would occlude as solid layers.
        let batches = list.opaque.filter {
            let material = materials[$0.material].material
            return material.fur == nil && (only?(material) ?? true)
        }.map { batch -> RenderBatch in
            var batch = batch
            let material = materials[batch.material].material
            if !material.masksDepth && !material.sways && !material.impostor { batch.material = -1 }
            return batch
        }
        frame.depthPass(into: target, clearDepth: reversedZ ? 0 : 1) { pass in
            guard let instances, !batches.isEmpty, let plain = depthPipeline(variant, alphaTested: false, skinned: false) else { return }
            pass.setPipeline(plain)
            pass.setUniforms(ShadowPassUniforms(viewProj: viewProjection, lightViewProj: viewProjection))
            drawShadows(pass, batches[...], instances: instances, variant: variant, eye: eye)
        }
    }

    private func skinnedShadowPipeline(alphaTested: Bool) -> RenderPipeline? {
        if let pipeline = skinnedShadowPipelines[alphaTested] { return pipeline }
        do {
            var descriptor = PipelineDescriptor(
                shader: alphaTested
                    ? try ShaderSource.load(vertex: "mesh_shadow_mask_skinned", fragment: "mesh_shadow_mask", bundle: .engineResources)
                    : try ShaderSource.load(named: "mesh_shadow_skinned", bundle: .engineResources),
                vertexLayout: SkinnedMeshVertex.layout, instanceLayout: MeshInstance.layout)
            descriptor.target = .depthOnly
            descriptor.depthOnlyFragment = alphaTested
            descriptor.cullMode = .none
            descriptor.depthBias = DepthBias(constant: 1.5, slopeScale: 2.5)
            let pipeline = try device.makePipeline(descriptor)
            skinnedShadowPipelines[alphaTested] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: skinned shadow pipeline creation failed: \(error)")
            return nil
        }
    }

    private func maskedShadowPipeline() -> RenderPipeline? {
        if let shadowMaskPipeline { return shadowMaskPipeline }
        do {
            var descriptor = PipelineDescriptor(
                shader: try ShaderSource.load(named: "mesh_shadow_mask", bundle: .engineResources),
                vertexLayout: MeshVertex.layout, instanceLayout: MeshInstance.layout)
            descriptor.target = .depthOnly
            descriptor.depthOnlyFragment = true
            descriptor.cullMode = .none
            descriptor.depthBias = DepthBias(constant: 1.5, slopeScale: 2.5)
            shadowMaskPipeline = try device.makePipeline(descriptor)
        } catch {
            print("SceneRenderer: alpha-tested shadow pipeline creation failed: \(error)")
        }
        return shadowMaskPipeline
    }

    /// Binds the point / spot light buffers 3-7 (copied into the frame's transient memory), or
    /// zeros when there are none (the shader skips the lights then, but Vulkan wants every
    /// declared binding valid).
    func bindLights(_ lights: LightClusters.GPUData?, in pass: RenderPass, stage: ShaderStage = .fragment) {
        guard let lights else {
            for index in 3...7 { pass.setUniformBuffer(emptyLightBuffer, index: index, stage: stage) }
            return
        }
        lights.positions.withUnsafeBytes { pass.setUniformData($0, index: 3, stage: stage) }
        lights.colors.withUnsafeBytes { pass.setUniformData($0, index: 4, stage: stage) }
        lights.directions.withUnsafeBytes { pass.setUniformData($0, index: 5, stage: stage) }
        lights.cells.withUnsafeBytes { pass.setUniformData($0, index: 6, stage: stage) }
        lights.indices.withUnsafeBytes { pass.setUniformData($0, index: 7, stage: stage) }
    }

    /// Binds the skinning uniform block of `prep.skins[skin]` (buffer 2, both stages), with
    /// `material`'s uniforms as its prefix (zeros for nil).
    package func bindSkin(_ skin: Int, material: Int?, in pass: RenderPass) {
        let pose = skin < prep.skins.count ? prep.skins[skin] : nil
        SkinPose.uniformBlock(material: material.map { MaterialUniforms(materials[$0].material) }, pose: pose, into: &skinBlock)
        skinBlock.withUnsafeBytes { pass.setUniformData($0, index: 2, stage: .all) }
    }

    /// Binds a material's uniforms (buffer 2), textures 1-5 and sampler 1. For a skinned batch,
    /// buffer 2 is the skinning block with the material's uniforms as its prefix.
    private func bindMaterial(_ index: Int, in pass: RenderPass, skin: Int = -1, reflection: GPUTexture? = nil) {
        let (material, sampler) = materials[index]
        // PBR materials without an occlusion map receive the planar reflection in that texture slot;
        // material graphs too while their textures leave slot 4 free (three or fewer).
        let reflected = reflection != nil && skin < 0 && material.shading == .pbr && material.occlusionTexture == nil
            && (material.graph?.textures.count ?? 0) < 4
        if let buffer = graphBuffers[index] {
            pass.setStorageBuffer(buffer, index: 0, stage: .fragment)
            pass.setPushConstants(Vec4(graphTime, material.alphaMode == .mask ? 1 : 0, material.alphaCutoff, 0))
        }
        if material.fur != nil {
            bindFur(material, skin: skin, in: pass)
        } else if skin >= 0 {
            bindSkin(skin, material: index, in: pass)
        } else if material.sways, let wind = material.wind {
            bindWind(MaterialUniforms(material, reflected: reflected), wind: wind, in: pass)
        } else {
            pass.setUniformData(MaterialUniforms(material, reflected: reflected), index: 2, stage: .fragment)
        }
        pass.setTexture(material.texture ?? whiteTexture, index: 1)
        pass.setTexture(material.metallicRoughnessTexture ?? whiteTexture, index: 2)
        pass.setTexture(material.normalTexture ?? whiteTexture, index: 3)
        pass.setTexture(reflected ? reflection! : material.occlusionTexture ?? whiteTexture, index: 4)
        pass.setTexture(material.emissiveTexture ?? whiteTexture, index: 5)
        pass.setSampler(sampler, index: 1)
    }

    /// Opaque batches, then the sky (seen from `sky`'s view and projection, if the environment
    /// has one), then transparent batches back to front.
    /// `reflection` is the planar reflection image receivers sample; `drawsParticles: false` leaves the particles out (and the
    /// water); `water` draws the water in this pass with those uniforms (SceneRenderer+Water.swift).
    func draw(_ pass: RenderPass, list: RenderList, uniforms: FrameUniforms, instances uploaded: TransientBuffer?,
              reversedZ: Bool, lights: LightClusters.GPUData?, sky: (view: Mat4, projection: Mat4)?,
              particleDepth: ParticleSceneDepth?, reflection: GPUTexture? = nil, drawsParticles: Bool = true,
              encodesSky: Bool = false, gpuCulled: Bool = false, water: [Vec4]? = nil) {
        pass.setUniforms(uniforms)
        pass.setTexture(shadowMap)
        bindLights(lights, in: pass)
        environmentLighting.bindLighting(in: pass)
        bindProbes(in: pass)
        bindContactShadows(in: pass)
        bindScreenSpace(in: pass)
        bindWeather(in: pass)
        let weatherSurfaces = weatherState.surfacesActive && uniforms.weather != .zero
        // Neither screen-space lighting, contact shadows nor a planar reflection in this pass, and
        // shadows of one tap (no disk, no tent) with no shadowed spot or point lights: plain meshes of
        // lite materials use mesh_lite.
        let shadows = uniforms.shadows
        let liteFrame = uniforms.screenSpace.x < 0.5 && shadows.info.y < 0.5 && reflection == nil
            && shadows.local.z == 0 && shadows.atlas.z == 0 && shadows.info.z == 0 && shadows.info.w == 0
        var current: (pipeline: PipelineKey, material: Int, skin: Int)?
        for (batches, blending) in [(list.opaque, false), (list.transparent, true)] {
            if blending, drawProbeSpheres(in: pass, reversedZ: reversedZ, encoded: encodesSky) { current = nil }
            if blending {
                // Decals paint the opaque surfaces only: after them, before the sky and glass.
                if drawDecals(in: pass, uniforms: uniforms, reversedZ: reversedZ, depth: particleDepth) { current = nil }
            }
            if blending, let sky {
                environmentLighting.drawSky(in: pass, view: sky.view, projection: sky.projection, reversedZ: reversedZ,
                                            encoded: encodesSky)
                bindProbes(in: pass)
                bindContactShadows(in: pass)
                bindScreenSpace(in: pass)
                bindWeather(in: pass)
                current = nil  // the sky replaced the pipeline and the material's bindings
            }
            guard let uploaded else { continue }
            for (index, batch) in batches.enumerated() {
                var key = Self.pipelineKey(for: materials[batch.material].material, blending: blending, reversedZ: reversedZ)
                key.skinned = batch.skin >= 0
                key.painted = !key.skinned && key.graph == nil && !paintUnavailable && meshes[batch.mesh].paintBuffer != nil
                key.probes = uniforms.probes != .zero && key.graph == nil && key.fur == nil
                // Skin and fur have weather variants of their own (Roadmap 9A); vertex-painted skin doesn't.
                key.weather = weatherSurfaces && (key.graph == nil || key.graph == "terrain-splat") && !(key.skin && key.painted)
                if key.weather { key.probes = false }
                if key.impostor {
                    key.painted = false
                    key.probes = false
                    key.weather = false
                }
                key.lite = usesLiteShader && liteFrame && key.isPlain && Self.isLite(materials[batch.material].material)
                if current?.pipeline != key {
                    var made = pipeline(key)
                    if made == nil && key.painted {
                        // No vertex paint on this device: draw the mesh without it.
                        paintUnavailable = true
                        key.painted = false
                        made = pipeline(key)
                    }
                    guard let made else { continue }
                    pass.setPipeline(made)
                }
                if current?.material != batch.material || batch.skin >= 0 || (current?.skin ?? -1) >= 0 {
                    bindMaterial(batch.material, in: pass, skin: batch.skin, reflection: reflection)
                }
                if key.skin && (current?.pipeline != key || current?.material != batch.material) {
                    // Opaque skin in the main view marks its pixels for the subsurface pass.
                    pass.setPushConstants(SkinPushConstants(materials[batch.material].material, mode: subsurface.mode(for: device, quality: quality),
                                                            screenPass: subsurface.encodes && !blending))
                }
                current = (key, batch.material, batch.skin)
                // The main view's opaque batches come from GPU culling when it ran (SceneRenderer+GPUCulling.swift).
                if gpuCulled && !blending && drawCulled(pass, batch: batch, index: index) { continue }
                draw(pass, batch, instances: uploaded)
            }
        }
        guard drawsParticles else { return }
        // Water in the scene pass (the views, or a host without post-processing): after the glass, before particles.
        drawWaterForward(in: pass, uniforms: water, reversedZ: reversedZ)
        if particles?.hasLitEmitters == true {
            // Lit particles are lit per vertex: the vertex stage reads what the meshes' fragments did.
            bindLights(lights, in: pass, stage: .vertex)
            environmentLighting.bindLighting(in: pass, stage: .vertex)
            pass.setTexture(shadowMap, index: 3, stage: .vertex)
        }
        drawParticles(in: pass, uniforms: uniforms, reversedZ: reversedZ, depth: particleDepth)
        drawWeather(in: pass, uniforms: uniforms, reversedZ: reversedZ)
        drawWorldText(in: pass, uniforms: uniforms, view: sky?.view, reversedZ: reversedZ)
        drawSprites(in: pass, viewProjection: uniforms.viewProj, reversedZ: reversedZ)
    }

    private func draw(_ pass: RenderPass, _ batch: RenderBatch, instances: TransientBuffer) {
        let mesh = meshes[batch.mesh]
        pass.setVertexBuffer(mesh.vertexBuffer)
        pass.setIndexBuffer(mesh.indexBuffer, type: .uint32)
        pass.setVertexBuffer(instances.buffer, offset: instances.offset + batch.first * MemoryLayout<MeshInstance>.stride, index: 1)
        if let paint = mesh.paintBuffer { pass.setVertexBuffer(paint, index: 2) }
        pass.drawIndexed(indexCount: mesh.indexCount, instanceCount: batch.count)
    }

    private func pipeline(_ key: PipelineKey) -> RenderPipeline? {
        if let pipeline = pipelines[key] { return pipeline }
        if key.alphaTested && maskShader == nil {
            do {
                maskShader = try ShaderSource.load(vertex: "mesh", fragment: "mesh_mask", bundle: .engineResources)
            } catch {
                print("SceneRenderer: alpha-tested shader unavailable: \(error)")
                return nil
            }
        }
        if key.skinned && skinnedShaders[key.alphaTested] == nil {
            do {
                skinnedShaders[key.alphaTested] = try ShaderSource.load(
                    vertex: "mesh_skinned", fragment: key.alphaTested ? "mesh_mask" : "mesh", bundle: .engineResources)
            } catch {
                print("SceneRenderer: skinning shader unavailable: \(error)")
                return nil
            }
        }
        if key.painted && paintShaders[key.alphaTested] == nil {
            do {
                paintShaders[key.alphaTested] = try ShaderSource.load(
                    vertex: "mesh_paint", fragment: key.alphaTested ? "mesh_paint_mask" : "mesh_paint", bundle: .engineResources)
            } catch {
                print("SceneRenderer: vertex paint shader unavailable: \(error)")
                return nil
            }
        }
        if key.lite && liteShader == nil {
            liteShader = try? ShaderSource.load(vertex: "mesh", fragment: "mesh_lite", bundle: .engineResources)
            if liteShader == nil { print("SceneRenderer: mesh_lite shader unavailable; using mesh") }
        }
        var shader = key.painted ? paintShaders[key.alphaTested]!
            : key.skinned ? skinnedShaders[key.alphaTested]! : key.alphaTested ? maskShader! : key.lite ? liteShader ?? shader : shader
        if key.wind && !key.skinned {
            guard let windShader = windShader(painted: key.painted, alphaTested: key.alphaTested) else { return nil }
            shader = windShader
        }
        if key.fur != nil {
            // Simulated hair cards carry last frame's positions in the paint stream.
            guard let furShader = furShader(skinned: key.skinned, simulated: key.painted, weather: key.weather) else { return nil }
            shader = furShader
        }
        if key.skin {
            guard let skinShader = skinShader(skinned: key.skinned, probes: key.probes, painted: key.painted, weather: key.weather) else {
                return nil
            }
            shader = skinShader
        } else if key.weather && key.graph == nil && key.fur == nil {
            guard let weatherFragment = weatherFragmentShader(painted: key.painted, alphaTested: key.alphaTested) else { return nil }
            shader.metalFragmentSource = weatherFragment.metalFragmentSource
            shader.metalFragmentColor0Source = weatherFragment.metalFragmentColor0Source
            shader.spirvFragment = weatherFragment.spirvFragment
            shader.wgslFragment = weatherFragment.wgslFragment
            shader.glesFragment = weatherFragment.glesFragment
        } else if key.probes {
            guard let probeFragment = probeFragmentShader(painted: key.painted, alphaTested: key.alphaTested) else { return nil }
            shader.metalFragmentSource = probeFragment.metalFragmentSource
            shader.metalFragmentColor0Source = probeFragment.metalFragmentColor0Source
            shader.spirvFragment = probeFragment.spirvFragment
            shader.wgslFragment = probeFragment.wgslFragment
            shader.glesFragment = probeFragment.glesFragment
        }
        if key.impostor {
            if impostorShader == nil {
                do {
                    impostorShader = try ShaderSource.load(vertex: "mesh_impostor", fragment: "mesh_impostor", bundle: .engineResources)
                } catch {
                    print("SceneRenderer: impostor shader unavailable: \(error)")
                    return nil
                }
            }
            shader = impostorShader!
        }
        if let graph = key.graph {
            // The material graph's fragment stage (MaterialGraphCompiler) after the usual vertex stage.
            guard let program = graphPrograms[graph] else { return nil }
            shader.metalFragmentSource = program.metalFragment
            shader.metalFragmentColor0Source = program.metalFragmentColor0
            shader.spirvFragment = program.spirvFragment
            shader.wgslFragment = program.wgslFragment
            shader.glesFragment = program.glesFragment
            if key.weather, let terrain = weatherFragmentShader(painted: false, alphaTested: false, terrain: true) {
                shader.metalFragmentSource = terrain.metalFragmentSource
                shader.metalFragmentColor0Source = terrain.metalFragmentColor0Source
                shader.spirvFragment = terrain.spirvFragment
                shader.wgslFragment = terrain.wgslFragment
                shader.glesFragment = terrain.glesFragment
            }
        }
        var descriptor = PipelineDescriptor(shader: shader, vertexLayout: key.skinned ? SkinnedMeshVertex.layout : MeshVertex.layout,
                                            instanceLayout: MeshInstance.layout)
        descriptor.cullMode = key.doubleSided || key.fur == .cards || key.impostor ? .none : .back
        descriptor.alphaBlending = key.blending
        descriptor.depthWrite = !key.blending
        descriptor.depthCompare = key.reversedZ ? .greater : .less
        if key.painted {
            descriptor.secondVertexLayout = VertexPaint.layout
            if key.blending { descriptor.depthCompare = key.reversedZ ? .greaterEqual : .lessEqual }
        }
        // Blended surfaces keep the motion of what's behind them.
        descriptor.writesMotionVectors = !key.blending
        do {
            let pipeline = try device.makePipeline(descriptor)
            pipelines[key] = pipeline
            return pipeline
        } catch {
            print("SceneRenderer: pipeline creation failed: \(error)")
            return nil
        }
    }
}
