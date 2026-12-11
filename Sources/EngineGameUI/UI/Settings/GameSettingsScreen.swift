#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineCore
import EngineScene
import EngineUI
import EngineViewport
import EngineGameplay
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineRendering
import EngineNet

/// The player's general settings (Roadmap 5C basics), saved with `SettingsStore<GameSettings>`.
/// The settings screen applies the UI scale, the audio volumes and click-to-move itself; the
/// game reads the rest (quality, mouse sensitivity, invert Y, subtitles) from
/// `GameSettingsScreen.onChange` or the store.
public struct GameSettings: Settings, Sendable {
    /// The HUD's `uiScale` (0.5–2).
    public var uiScale: Float = 1
    public var masterVolume: Float = 1
    public var musicVolume: Float = 0.8
    public var effectsVolume: Float = 1
    public var voiceVolume: Float = 1
    /// 0 Low … 3 Ultra (`qualityNames`); what it changes is the game's call.
    public var quality: Int = 2
    public var mouseSensitivity: Float = 1
    public var invertY = false
    /// Mirrors the keymap's `clickToMove`.
    public var clickToMove = false
    public var subtitles = true

    public init() {}

    public static let qualityNames = ["Low", "Medium", "High", "Ultra"]
}

/// Runs the settings screen (the `settings` preset): writes its values, applies changes as the
/// player makes them (UI scale on every layout, audio bus volumes: master, and "music",
/// "effects" / "sfx" and "voice" buses when the audio system has them, click-to-move on the
/// keymap), saves them, and opens the keybind screen from its Key Bindings button.
@MainActor
public final class GameSettingsScreen {
    public let view: UIBuildView
    public private(set) var settings: GameSettings
    /// Called after every change (apply quality, sensitivity, invert Y, subtitles here).
    public var onChange: ((GameSettings) -> Void)?
    /// Called when the player closes the screen.
    public var onClose: (() -> Void)?
    private weak var layer: GameUILayer?
    private let store: SettingsStore<GameSettings>?
    private weak var audio: AudioSystem?
    private var closed = false

    public init(view: UIBuildView, layer: GameUILayer?, store: SettingsStore<GameSettings>?, audio: AudioSystem? = nil) {
        self.view = view
        self.layer = layer
        self.store = store
        self.audio = audio
        settings = store?.load() ?? GameSettings()
        if let layer { settings.clickToMove = layer.keybinds.map.clickToMove }
        let previous = view.onEvent
        view.onEvent = { [weak self] event in
            previous?(event)
            self?.handle(event)
        }
        refresh()
        apply()
    }

    /// Per frame: Esc / B close it (when the keybind screen isn't open above it).
    public func update() {
        guard !closed, let layer, layer.keybindSettings == nil, layer.keybinds.wasPressed("ui.close") else { return }
        close()
    }

    public func close() {
        guard !closed else { return }
        closed = true
        store?.values = settings
        try? store?.save()
        onClose?()
    }

    private static func percent(_ value: Float) -> String { "\(Int((value * 100).rounded()))%" }

    /// Writes the settings to the screen's values.
    public func refresh() {
        let s = settings
        var values: [String: JSONValue] = [
            "uiScale": .double(Double(s.uiScale)), "settings.uiScaleText": .string(Self.percent(s.uiScale)),
            "settings.masterVolume": .double(Double(s.masterVolume)), "settings.masterText": .string(Self.percent(s.masterVolume)),
            "settings.musicVolume": .double(Double(s.musicVolume)), "settings.musicText": .string(Self.percent(s.musicVolume)),
            "settings.effectsVolume": .double(Double(s.effectsVolume)), "settings.effectsText": .string(Self.percent(s.effectsVolume)),
            "settings.voiceVolume": .double(Double(s.voiceVolume)), "settings.voiceText": .string(Self.percent(s.voiceVolume)),
            "settings.quality": .int(Int64(s.quality)),
            "settings.qualityName": .string(GameSettings.qualityNames[min(max(s.quality, 0), GameSettings.qualityNames.count - 1)]),
            "settings.mouseSensitivity": .double(Double(s.mouseSensitivity)),
            "settings.mouseSensitivityText": .string(String(format: "%.1f×", s.mouseSensitivity)),
            "settings.invertY": .bool(s.invertY), "settings.clickToMove": .bool(s.clickToMove), "settings.subtitles": .bool(s.subtitles),
        ]
        values["settings.open"] = .bool(true)
        view.set(values)
    }

    private func handle(_ event: UIBuildEvent) {
        guard !closed else { return }
        switch event.name {
        case "settings.changed":
            guard let key = event.key, let value = event.value else { return }
            set(key, value)
        case "settings.keybinds": layer?.showKeybinds()
        case "settings.reset":
            settings = GameSettings()
            apply()
            refresh()
            store?.values = settings
            try? store?.save()
            onChange?(settings)
        case "settings.close": close()
        default: break
        }
    }

    /// Changes one setting by its value key (as the screen's inputs do) and applies it.
    public func set(_ key: String, _ value: JSONValue) {
        let number = Float(UIBuild.number(value) ?? 0)
        switch key {
        case "uiScale": settings.uiScale = min(max(number, 0.5), 2)
        case "settings.masterVolume": settings.masterVolume = number
        case "settings.musicVolume": settings.musicVolume = number
        case "settings.effectsVolume": settings.effectsVolume = number
        case "settings.voiceVolume": settings.voiceVolume = number
        case "settings.quality": settings.quality = Int(number.rounded())
        case "settings.mouseSensitivity": settings.mouseSensitivity = number
        case "settings.invertY": settings.invertY = UIBuild.truthy(value)
        case "settings.clickToMove": settings.clickToMove = UIBuild.truthy(value)
        case "settings.subtitles": settings.subtitles = UIBuild.truthy(value)
        default: return
        }
        apply()
        refresh()
        store?.values = settings
        try? store?.save()
        onChange?(settings)
    }

    /// Applies what the engine can: the UI scale, bus volumes and click-to-move.
    private func apply() {
        if let layer {
            layer.set("uiScale", .double(Double(settings.uiScale)))
            layer.gameplayHUD?.uiScale = settings.uiScale
            if layer.keybinds.map.clickToMove != settings.clickToMove {
                var map = layer.keybinds.map
                map.clickToMove = settings.clickToMove
                layer.keybinds.map = map
            }
        }
        if let audio {
            audio.master.volume = settings.masterVolume
            audio.bus(named: "music")?.volume = settings.musicVolume
            (audio.bus(named: "effects") ?? audio.bus(named: "sfx"))?.volume = settings.effectsVolume
            audio.bus(named: "voice")?.volume = settings.voiceVolume
        }
    }
}
