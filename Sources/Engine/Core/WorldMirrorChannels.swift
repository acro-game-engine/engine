#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// The world-level state the engine's modules keep outside components, as `WorldMirrorChannel`s
// (EngineNet's NetMirror.swift): what a mirrored world (the editor's out-of-process play) needs
// for its renderer and panels to show what the source world shows. Components, the hierarchy,
// sibling order and `world.time` (which the water's waves follow) are mirrored already.
//
// - "weather": `world.weather`'s clock offset, the server's and GM overrides and the surfaces'
//   wetness and snow (the schedule itself follows from the volumes and the clock).

extension WorldMirror {
    /// Registers the engine's channels (idempotent). Call it in both processes before making
    /// a `WorldMirrorSource` or `WorldMirrorTarget`.
    @MainActor public static func registerStandardChannels() {
        register(WorldMirrorChannel(name: "weather", capture: { world in
            guard world.existingStore(WeatherVolume.self) != nil, let bytes = try? NetBinaryEncoder().encode(world.weather.mirrorState) else { return [:] }
            return ["weather": bytes]
        }, apply: { world, changed, _ in
            guard let bytes = changed["weather"], let state = try? NetBinaryDecoder().decode(WeatherNode.MirrorState.self, from: bytes) else { return }
            world.weather.applyMirror(state)
        }))
    }
}
