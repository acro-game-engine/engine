#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EnginePhysics
import EngineScene
import EngineGameplay

// Perception in the behavior tree system (Roadmap 7B; the model is EngineGameplay's
// Perception.swift): each frame, before trees and brains tick, the system reports sounds that
// started playing, updates every `Perception` whose turn it is (line of sight through physics),
// and copies what each NPC that updated perceives to its blackboard:
//
// | Key | Value |
// |---|---|
// | `awareness` | its highest awareness, 0…1 |
// | `perceivedTarget` | the entity it is most aware of (removed when that is a sound with no source, or nothing) |
// | `lastKnownPosition` | where that was last sensed (removed once it is forgotten) |
// | `heardPosition` | where the most aware sound it remembers came from (removed when none) |
// | `seesTarget` | something is in sight with awareness at or above `alertThreshold` |
// | `suspicious` | awareness at or above `alertThreshold` |
// | `alerted` | awareness at or above `awareThreshold` |

/// The blackboard keys perception writes (see the notes at the top of PerceptionRuntime.swift).
public enum PerceptionBlackboard {
    public static let awareness = "awareness"
    public static let perceivedTarget = "perceivedTarget"
    public static let lastKnownPosition = "lastKnownPosition"
    public static let heardPosition = "heardPosition"
    public static let seesTarget = "seesTarget"
    public static let suspicious = "suspicious"
    public static let alerted = "alerted"
    public static let all = [awareness, perceivedTarget, lastKnownPosition, heardPosition, seesTarget, suspicious, alerted]
}

extension World {
    /// One frame of perception for the behavior tree system: sounds from audio emitters that
    /// started, `updatePerception` (walls tested with `physics` when the world has no
    /// `targeting.lineOfSight`), and the blackboard copy.
    @MainActor public func runPerception(dt: Float, physics: PhysicsWorld?) {
        reportAudioStarts()
        var lineOfSight: PerceptionLineOfSight?
        if targeting.lineOfSight == nil, let physics {
            lineOfSight = { world, from, to, viewer, target in
                let offset = to - from
                let distance = length(offset)
                guard distance > 1e-3 else { return true }
                for hit in physics.raycastAll(Ray(origin: from, direction: offset / distance), maxDistance: distance) {
                    guard let e = hit.entity else { return false }
                    if world.isPart(e, of: viewer) { continue }
                    if let target, world.isPart(e, of: target) { return true }
                    if hit.distance < distance - 0.05 { return false }
                }
                return true
            }
        }
        updatePerception(dt: dt, lineOfSight: lineOfSight)
        let clock = perception.clock
        var updated: [(Entity, Perception, PerceptionState)] = []
        query(Perception.self, PerceptionState.self) { entity, settings, state in
            if state.lastUpdate == clock { updated.append((entity, settings, state)) }
        }
        for (entity, settings, state) in updated { writePerceptionBlackboard(entity, settings, state) }
    }

    /// Whether `e` is `owner` or under it.
    func isPart(_ e: Entity, of owner: Entity) -> Bool {
        var current: Entity? = e
        while let c = current {
            if c == owner { return true }
            current = parent(of: c)
        }
        return false
    }

    /// Copies what `entity` perceives to its blackboard.
    @MainActor func writePerceptionBlackboard(_ entity: Entity, _ settings: Perception, _ perceived: PerceptionState) {
        let top = perceived.top
        let awareness = perceived.awareness
        let heard = perceived.strongest(.hearing)
        let sees = perceived.stimuli.contains { $0.seen && $0.awareness >= settings.alertThreshold }
        let write: (inout [String: BehaviorValue]) -> Void = { bb in
            bb[PerceptionBlackboard.awareness] = .number(Double(awareness))
            bb[PerceptionBlackboard.perceivedTarget] = top?.source.map { .entity($0) }
            bb[PerceptionBlackboard.lastKnownPosition] = top.map { .vector($0.position) }
            bb[PerceptionBlackboard.heardPosition] = heard.map { .vector($0.position) }
            bb[PerceptionBlackboard.seesTarget] = .bool(sees)
            bb[PerceptionBlackboard.suspicious] = .bool(awareness >= settings.alertThreshold)
            bb[PerceptionBlackboard.alerted] = .bool(awareness >= settings.awareThreshold)
        }
        if has(BehaviorTreeState.self, for: entity) {
            modify(BehaviorTreeState.self, for: entity) { write(&$0.blackboard) }
        } else {
            var state = BehaviorTreeState()
            write(&state.blackboard)
            add(state, to: entity)
        }
    }

    /// Reports every non-looping `AudioEmitter` on the "sfx" bus that started playing since the
    /// last frame as a sound (`perception.audioLoudness` meters at volume 1). Its entity is the
    /// source when it has a `PerceptionTarget` (NPCs then know who made it), else only the spot is.
    @MainActor func reportAudioStarts() {
        let p = perception
        guard p.audioLoudness > 0, count(of: AudioEmitter.self) > 0 else {
            if !p.playingEmitters.isEmpty { p.playingEmitters = [] }
            return
        }
        var playing = Set<Entity>()
        var started: [(Entity, Float)] = []
        query(AudioEmitter.self) { entity, emitter in
            guard emitter.isPlaying, !emitter.loop, emitter.bus == "sfx" else { return }
            playing.insert(entity)
            if !p.playingEmitters.contains(entity) { started.append((entity, emitter.volume)) }
        }
        started.sort { $0.0.index < $1.0.index }
        for (entity, volume) in started where volume > 0 {
            let c = worldMatrix(of: entity).c3
            reportSound(at: Vec3(c.x, c.y, c.z), loudness: p.audioLoudness * volume,
                        source: has(PerceptionTarget.self, for: entity) ? entity : nil, tag: "audio")
        }
        p.playingEmitters = playing
    }
}
