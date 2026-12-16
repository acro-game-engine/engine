#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGraphics

/// Dynamic resolution: the engine lowers the scene's render scale when the GPU can't finish a frame
/// within the display's refresh interval, and raises it back when there's room, so a phone holds
/// its screen's rate (120 FPS where it has a 120 Hz screen) and spends what's left on pixels.
///
/// The scale multiplies `Engine.renderResolution`, which stays the most it renders at (the
/// player's render scale); `minimumScale` is the least, as a share of the window's pixels. A
/// `.fixed` render resolution is left alone. On by default on iOS and Android
/// (`EngineConfig.dynamicResolution`); `ENGINE_DYNAMIC_RESOLUTION=0` turns it off, `=1` on.
public struct DynamicResolution: Equatable, Sendable {
    /// Frames a second to hold; nil follows the display (`120` on a 120 Hz screen, else 60).
    public var targetFrameRate: Double?
    /// The lowest share of the window's width and height the scene renders at.
    public var minimumScale: Float
    /// Share of the frame interval the GPU may use (the rest absorbs spikes and the compositor).
    public var gpuBudget: Double
    /// Scale steps are multiples of this.
    public var step: Float

    public init(targetFrameRate: Double? = nil, minimumScale: Float = 0.5, gpuBudget: Double = 0.85, step: Float = 0.05) {
        self.targetFrameRate = targetFrameRate
        self.minimumScale = minimumScale
        self.gpuBudget = gpuBudget
        self.step = step
    }

    /// The scene's scale (share of the window per side) that `resolution` asks for at most:
    /// 1 for native, 1/factor for scaled; nil for a fixed size, which dynamic resolution leaves alone.
    static func baseScale(_ resolution: RenderResolution) -> Float? {
        switch resolution {
        case .native: 1
        case .scaled(let factor): factor > 0 ? 1 / factor : 1
        case .fixed: nil
        }
    }

    /// `resolution` with its scale multiplied by `scale` (0...1).
    static func apply(_ scale: Float, to resolution: RenderResolution) -> RenderResolution {
        guard scale < 0.999, let base = baseScale(resolution) else { return resolution }
        return .scaled(1 / max(base * scale, 0.01))
    }
}

/// The controller behind `Engine.dynamicResolution`: GPU time in, scale out. Separate from
/// `Engine` so tests can drive it with made-up GPU times.
struct DynamicResolutionController {
    /// The multiplier on the requested resolution's scale (1 = as requested).
    private(set) var scale: Float = 1
    /// Smoothed GPU time per frame, seconds (0 until the first sample after a change).
    private(set) var smoothedGPU: Double = 0
    private var framesSinceChange = 0
    /// Frames to wait after a change: GPU times arrive a frame or two late, and the new size
    /// needs a few frames to show in them.
    static let settleFrames = 20
    /// Frames in a row with room to spare before scaling up (slower up than down: no flicker).
    static let growFrames = 60
    private var roomyFrames = 0

    /// Feeds one frame's GPU time; returns true when `scale` changed.
    mutating func update(gpuSeconds: Double?, frameRate: Double, baseScale: Float, settings: DynamicResolution) -> Bool {
        let minimum = min(1, max(settings.minimumScale / max(baseScale, 0.01), 0.05))
        // The requested resolution may have changed under us (the player's render scale).
        if scale < minimum { scale = minimum; reset(); return true }
        framesSinceChange += 1
        guard let gpu = gpuSeconds, gpu > 0, gpu.isFinite, frameRate > 0 else { return false }
        guard framesSinceChange > Self.settleFrames else { return false }
        smoothedGPU = smoothedGPU == 0 ? gpu : smoothedGPU * 0.85 + gpu * 0.15
        let budget = settings.gpuBudget / frameRate
        let step = max(settings.step, 0.01)
        if smoothedGPU > budget, scale > minimum + 0.001 {
            // GPU time goes roughly with the pixel count, the scale squared.
            let wanted = scale * Float((budget / smoothedGPU).squareRoot())
            let stepped = (wanted / step).rounded(.down) * step
            scale = max(minimum, min(stepped, scale - step))
            reset()
            return true
        }
        // Room for the next step up: its pixels still fit with a margin.
        let next = min(1, scale + step)
        let grown = smoothedGPU * Double((next * next) / (scale * scale))
        if scale < 0.999, grown < budget * 0.9 {
            roomyFrames += 1
            if roomyFrames >= Self.growFrames {
                scale = next
                reset()
                return true
            }
        } else {
            roomyFrames = 0
        }
        return false
    }

    private mutating func reset() {
        framesSinceChange = 0
        roomyFrames = 0
        smoothedGPU = 0
    }
}
