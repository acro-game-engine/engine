#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineScene
import EngineGameplay

// The weather's sounds (ACRO_NEEDS item 25): ambient loops that crossfade with the weather and
// thunder after each lightning flash, delayed by the distance at the speed of sound (343 m/s).
//
// `World.addWeatherAudio(audio)` registers the built-in loops (synthesized once: "builtin:rain",
// "builtin:heavyRain", "builtin:wind", "builtin:sand", "builtin:ash" and "builtin:thunder") and
// adds the "weather.audio" system: one looping `AudioEmitter` per sound the conditions at the
// listener name, kept on the listener, its volume following the blended conditions (so a change
// of weather crossfades its loops over the transition; indoors they are muffled to a third), and
// a thunder emitter per flash. Needs `addSpatialAudio` to play the emitters. A type's `sound` may
// also name an audio asset ("asset:<id>"), played as the emitter's `clip`.

public enum WeatherSounds {
    public static let names = ["rain", "heavyRain", "wind", "sand", "ash", "thunder"]
    static let rate = 22050.0

    /// The synthesized sound `name` (one of `names`), deterministic.
    public static func buffer(_ name: String) -> SoundBuffer? {
        guard names.contains(name) else { return nil }
        var rng = WeatherHash.Generator(seed: WeatherHash.fnv1a("weather.audio." + name))
        func white() -> Float { Float(rng.unit()) * 2 - 1 }
        let seconds: Double = name == "thunder" ? 6 : 4
        let n = Int(seconds * rate)
        var out = [Float](repeating: 0, count: n)
        // One-pole filters.
        var low: Float = 0, low2: Float = 0, high: Float = 0, previous: Float = 0
        func lowpass(_ x: Float, _ a: Float, _ state: inout Float) -> Float { state += a * (x - state); return state }
        for i in 0..<n {
            let t = Float(i) / Float(rate)
            let phase = t / Float(seconds)
            let x = white()
            var s: Float
            switch name {
            case "rain", "heavyRain":
                // Hiss (high-passed noise), a soft body, and drops: short clicks at random.
                let body = lowpass(x, 0.25, &low)
                high = 0.95 * (high + x - previous)
                previous = x
                let dropChance: Float = name == "rain" ? 0.0015 : 0.004
                let drop: Float = rng.unit() < Double(dropChance) ? white() * 3 : 0
                let click = lowpass(drop, 0.6, &low2)
                s = high * 0.25 + body * (name == "rain" ? 0.35 : 0.6) + click * 0.5
                if name == "heavyRain" { s *= 1.3 }
            case "wind", "ash":
                // Low-passed noise swelling slowly (whole cycles over the loop, so it repeats seamlessly).
                let base = lowpass(lowpass(x, 0.02, &low), 0.05, &low2)
                let swell = 0.6 + 0.25 * sinf(2 * .pi * phase * 2) + 0.15 * sinf(2 * .pi * phase * 5 + 1)
                s = base * 6 * swell * (name == "ash" ? 0.5 : 1)
            case "sand":
                // Gritty hiss over the wind.
                let base = lowpass(x, 0.03, &low)
                high = 0.9 * (high + x - previous)
                previous = x
                let swell = 0.7 + 0.3 * sinf(2 * .pi * phase * 3)
                s = (base * 4 + high * 0.35 * Float(rng.unit())) * swell
            default:
                // Thunder: a crack, then a long rumble of low-passed noise in swells.
                let crack = expf(-t / 0.08) * x * 1.2
                let rumbleNoise = lowpass(lowpass(x, 0.015, &low), 0.03, &low2) * 9
                let swells = expf(-t / 2.2) * (0.6 + 0.4 * sinf(t * 5.3) * sinf(t * 1.7 + 0.5))
                s = crack * smoothstep(0, 0.01, t) + rumbleNoise * swells * smoothstep(0, 0.25, t)
            }
            out[i] = max(min(s, 1), -1)
        }
        if name != "thunder" {
            // Crossfade the last 0.25 s into the start, so the loop has no seam.
            let fade = Int(0.25 * rate)
            for i in 0..<fade {
                let w = Float(i) / Float(fade)
                out[i] = out[i] * w + out[n - fade + i] * (1 - w)
            }
            out.removeLast(fade)
        }
        return SoundBuffer(samples: out, channelCount: 1, sampleRate: rate, name: "weather." + name)
    }

    private static func smoothstep(_ a: Float, _ b: Float, _ x: Float) -> Float {
        let t = min(max((x - a) / (b - a), 0), 1)
        return t * t * (3 - 2 * t)
    }
}

@MainActor
final class WeatherAudioState {
    var loops: [String: Entity] = [:]
    var thunder: [(entity: Entity, start: Double, end: Double)] = []
    var heard: Set<Double> = []
}

extension World {
    static func weatherSpatial(min: Float, max: Float) -> SpatialSettings {
        var s = SpatialSettings()
        s.minDistance = min
        s.maxDistance = max
        s.dopplerFactor = 0
        return s
    }

    /// Plays the weather's ambient loops and thunder through `audio` (see WeatherAudio.swift).
    @MainActor public func addWeatherAudio(_ audio: AudioSystem) {
        AudioSystem.registerComponents()
        for name in WeatherSounds.names where audio.sound(named: "builtin:" + name) == nil {
            if let buffer = WeatherSounds.buffer(name) { audio.register(buffer, as: "builtin:" + name) }
        }
        removeSystem(named: "weather.audio")
        let state = WeatherAudioState()
        addSystem("weather.audio", stage: .update) { world in
            guard world.existingStore(WeatherVolume.self) != nil else { return }
            let weather = world.weather
            let c = weather.current
            let at = weather.currentPosition
            let muffle: Float = 0.35 + 0.65 * c.outdoors
            // Ambient loops: one emitter each, on the listener.
            for (key, volume) in c.sounds {
                let entity: Entity
                if let existing = state.loops[key], world.isAlive(existing) {
                    entity = existing
                } else {
                    let builtin = key.hasPrefix("builtin:")
                    entity = world.spawn(Name("Weather sound \(key)"), Transform(position: at),
                                         AudioEmitter(sound: builtin ? key : "", clip: builtin ? "" : key, bus: "sfx", volume: 0, loop: true,
                                                      isPlaying: true, spatial: Self.weatherSpatial(min: 1000, max: 2000)))
                    state.loops[key] = entity
                }
                world.add(Transform(position: at), to: entity)
                world.modify(AudioEmitter.self, for: entity) { $0.volume = volume * c.presence * muffle }
            }
            for (key, entity) in state.loops where c.sounds[key] == nil {
                world.modify(AudioEmitter.self, for: entity) { $0.volume = 0 }
            }
            // Thunder after each flash.
            let now = weather.now
            for flash in weather.flashes(conditions: c, around: now) where !state.heard.contains(flash.time) {
                state.heard.insert(flash.time)
                let toward = Vec3(flash.direction.x, 0, flash.direction.y)
                let entity = world.spawn(Name("Thunder"), Transform(position: at + toward * min(flash.distance, 60)),
                                         AudioEmitter(sound: "builtin:thunder", volume: min(0.4 + flash.strength, 1.2) * muffle, loop: false,
                                                      isPlaying: false, spatial: Self.weatherSpatial(min: 30, max: 2000)))
                state.thunder.append((entity, flash.time + Double(flash.thunderDelay), flash.time + Double(flash.thunderDelay) + 7))
            }
            state.heard = state.heard.filter { $0 > now - 5 }
            state.thunder.removeAll { item in
                if now >= item.end {
                    world.despawn(item.entity)
                    return true
                }
                if now >= item.start, world.get(AudioEmitter.self, for: item.entity)?.isPlaying == false,
                   world.get(Name.self, for: item.entity) != nil, item.start + 0.5 > now {
                    world.modify(AudioEmitter.self, for: item.entity) { $0.isPlaying = true }
                }
                return false
            }
        }
    }
}
