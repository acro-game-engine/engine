import Testing
@testable import Engine
import EngineGraphics

@Suite struct DynamicResolutionTests {
    /// Runs `frames` frames whose GPU time follows the scale (cost at full scale × scale²).
    func run(_ c: inout DynamicResolutionController, fullScaleGPU: Double, frames: Int, rate: Double = 120, base: Float = 1, settings: DynamicResolution = DynamicResolution()) {
        for _ in 0..<frames {
            let gpu = fullScaleGPU * Double(c.scale * c.scale)
            _ = c.update(gpuSeconds: gpu, frameRate: rate, baseScale: base, settings: settings)
        }
    }

    @Test func lowersTheScaleUntilTheGPUFitsTheRefreshRate() {
        var c = DynamicResolutionController()
        // 16 ms at full scale; 120 Hz with an 85% budget allows 7.1 ms.
        run(&c, fullScaleGPU: 0.016, frames: 400)
        #expect(c.scale < 1)
        let gpu = 0.016 * Double(c.scale * c.scale)
        #expect(gpu <= 0.85 / 120)
        // Not much lower than it had to go.
        #expect(c.scale >= 0.55)
    }

    @Test func climbsBackWhenTheLoadDrops() {
        var c = DynamicResolutionController()
        run(&c, fullScaleGPU: 0.016, frames: 400)
        let low = c.scale
        run(&c, fullScaleGPU: 0.004, frames: 2000)
        #expect(c.scale > low)
        #expect(c.scale == 1)
    }

    @Test func staysPutWhenItFits() {
        var c = DynamicResolutionController()
        run(&c, fullScaleGPU: 0.005, frames: 600)
        #expect(c.scale == 1)
    }

    @Test func neverGoesBelowTheMinimumShareOfTheWindow() {
        var c = DynamicResolutionController()
        // The player's 75% is the base: 50% of the window is 0.667 of it.
        run(&c, fullScaleGPU: 0.1, frames: 1000, base: 0.75)
        #expect(abs(c.scale * 0.75 - 0.5) < 0.01)
    }

    @Test func noTimesNoChange() {
        var c = DynamicResolutionController()
        for _ in 0..<500 {
            let changed = c.update(gpuSeconds: nil, frameRate: 120, baseScale: 1, settings: DynamicResolution())
            #expect(!changed)
        }
        #expect(c.scale == 1)
    }

    @Test func scalesTheRequestedResolution() {
        #expect(DynamicResolution.apply(1, to: .native) == .native)
        #expect(DynamicResolution.apply(0.5, to: .native) == .scaled(2))
        #expect(DynamicResolution.apply(0.5, to: .scaled(2)) == .scaled(4))
        #expect(DynamicResolution.apply(0.5, to: .fixed(width: 1280, height: 720)) == .fixed(width: 1280, height: 720))
        #expect(DynamicResolution.baseScale(.scaled(1 / 0.75)).map { abs($0 - 0.75) < 0.0001 } == true)
    }
}
