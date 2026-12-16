/// A rendering quality preset. The engine applies `sampleCount`; the other settings
/// are hints for game code (read them from `Engine.quality`).
import EngineCore

public enum RenderQuality: String, Sendable, CaseIterable {
    case low, medium, high, ultra

    /// MSAA samples for the screen pass (backends clamp to what the GPU supports).
    public var sampleCount: Int {
        switch self {
        case .low: 1
        case .medium: 2
        case .high: 4
        case .ultra: 8
        }
    }

    /// Suggested shadow-map resolution (square): `SceneRenderer` uses it per shadow cascade.
    public var shadowMapSize: Int {
        switch self {
        case .low: 1024
        case .medium, .high: 2048
        case .ultra: 4096
        }
    }

    /// Suggested tent PCF kernel radius in texels: 0 is a single (hardware 2x2) tap, 1 is 3x3, 2 is 5x5.
    /// `SceneRenderer` uses it only where `shadowFilterTaps` is 0 (and for its skin transmittance lookups).
    public var shadowFilterRadius: Int {
        switch self {
        case .low: 0
        case .medium, .high: 1
        case .ultra: 2
        }
    }

    /// Hardware comparison taps of `SceneRenderer`'s disk PCF (a Vogel spiral turned per pixel,
    /// see shadows.glsl) for the sun's and local lights' shadows; 0 uses the tent of
    /// `shadowFilterRadius` instead. Low keeps it cheap with four, and on phones with none: a
    /// single hardware 2x2 tap (each of the four cost an Adreno 710 about 0.4 ms a frame at
    /// 1800x810).
    public var shadowFilterTaps: Int {
        switch self {
        case .low: Self.lowShadowFilterTaps
        case .medium: 8
        case .high: 12
        case .ultra: 16
        }
    }

    #if os(iOS) || os(Android)
    private static let lowShadowFilterTaps = 0
    #else
    private static let lowShadowFilterTaps = 4
    #endif

    /// Radius of that disk in shadow-map texels (each tap adds its own bilinear texel). Wide
    /// enough that a magnified shadow map's texel grid doesn't show as stair steps on close-ups.
    public var shadowFilterSoftness: Float {
        switch self {
        case .low: 1.5
        case .medium: 2
        case .high: 2.5
        case .ultra: 3
        }
    }

    /// Ray-march samples of `SceneRenderer`'s sun contact shadows (screen-space shadows from
    /// the camera's depth prepass toward the sun, `DirectionalLight.contactShadowLength` long,
    /// for the millimeter shadows of noses, ears, lips, fingers and props that the shadow map's
    /// texels are too coarse for); 0 turns them off. Off on low (it saves the depth prepass and
    /// the march), 8 / 12 / 16 samples on medium / high / ultra. Below ultra one ray covers 2x2
    /// pixels (the lit shaders upsample by depth).
    public var contactShadowSteps: Int {
        switch self {
        case .low: 0
        case .medium: 8
        case .high: 12
        case .ultra: 16
        }
    }

    /// Shadow cascades `SceneRenderer` splits a following `DirectionalLight`'s shadow into
    /// (unless the light sets `cascadeCount`).
    public var shadowCascades: Int {
        switch self {
        case .low: 2
        case .medium: 3
        case .high, .ultra: 4
        }
    }

    /// Whether post-processing bloom runs (`PostProcessSettings.bloom`); off on low.
    public var bloom: Bool { self != .low }

    /// Horizon-search directions per pixel of `SceneRenderer`'s screen-space ambient occlusion
    /// (GTAO, `PostProcessSettings.ambientOcclusion`); 0 turns it off. Off on low, 2 / 3 / 4 on
    /// medium / high / ultra (the directions turn every frame and are averaged over frames).
    public var ambientOcclusionSlices: Int {
        switch self {
        case .low: 0
        case .medium: 2
        case .high: 3
        case .ultra: 4
        }
    }

    /// Depth samples per direction and side of the ambient occlusion's horizon search.
    public var ambientOcclusionSteps: Int {
        switch self {
        case .low: 0
        case .medium: 4
        case .high: 6
        case .ultra: 8
        }
    }

    /// Rays per pixel of the screen-space indirect diffuse light (`PostProcessSettings.screenSpaceGI`);
    /// 0 turns it off. Off on low, 1 / 2 / 3 on medium / high / ultra (accumulated over frames).
    public var screenSpaceGIRays: Int {
        switch self {
        case .low: 0
        case .medium: 1
        case .high: 2
        case .ultra: 3
        }
    }

    /// Depth samples along each indirect diffuse ray.
    public var screenSpaceGISteps: Int {
        switch self {
        case .low: 0
        case .medium: 12
        case .high: 16
        case .ultra: 24
        }
    }

    /// Depth samples along each screen-space reflection ray (`PostProcessSettings.screenSpaceReflections`,
    /// then a binary search of the hit); 0 turns them off. Off on low, 24 / 32 / 48 on medium / high / ultra.
    public var screenSpaceReflectionSteps: Int {
        switch self {
        case .low: 0
        case .medium: 24
        case .high: 32
        case .ultra: 48
        }
    }

    /// Whether the screen-space lighting effects trace one pixel of each 2x2 (upsampled by depth in
    /// the lit shaders): below ultra.
    public var screenSpaceHalfResolution: Bool { self != .ultra }

    /// What `SceneRenderer` multiplies the draw distances of `DrawDistanceSettings` by: 0.5 on low
    /// (the web player on integrated graphics), 0.75 on medium, 1 on high, 1.5 on ultra.
    public var drawDistanceScale: Float {
        switch self {
        case .low: 0.5
        case .medium: 0.75
        case .high: 1
        case .ultra: 1.5
        }
    }

    /// What `SceneRenderer` multiplies `MeshLOD` and `HLODCluster` distances by: coarser levels
    /// come sooner on low (0.6); 1 otherwise.
    public var detailDistanceScale: Float { self == .low ? 0.6 : 1 }
}
