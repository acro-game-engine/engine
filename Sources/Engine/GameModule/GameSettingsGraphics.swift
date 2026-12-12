import EngineCore
import EngineGameUI
import EngineGraphics

extension GameSettings {
    /// The engine's settings these graphics options choose (Roadmap 5C): `quality` (0 low…3
    /// ultra), `renderScale` (below 1 renders fewer pixels: `RenderResolution.scaled`) and
    /// `vsync`. The colorblind filter and brightness apply through `PlayerDisplaySettings`.
    @MainActor
    public func apply(to engine: Engine) {
        let qualities = RenderQuality.allCases
        let wanted = qualities[min(max(quality, 0), qualities.count - 1)]
        if engine.quality != wanted { engine.quality = wanted }
        let scale = min(max(renderScale, 0.5), 1)
        let resolution: RenderResolution = scale >= 0.999 ? .native : .scaled(1 / scale)
        // A fixed resolution the game chose is kept.
        if case .fixed = engine.renderResolution {} else if engine.renderResolution != resolution { engine.renderResolution = resolution }
        if engine.vsync != vsync { engine.vsync = vsync }
    }
}
