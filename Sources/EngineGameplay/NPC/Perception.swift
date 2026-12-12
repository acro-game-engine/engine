#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// NPC perception (Roadmap 7B): what an NPC sees and hears, and how long it remembers it.
//
// - `Perception` (on the NPC) sets its senses: a sight cone (`sightRange`, `fov` degrees about
//   its -Z, all around within `nearRange`) from `eyeHeight`, tested for line of sight, and
//   `hearing` (a multiplier on how far sounds carry). `PerceptionTarget` (on players, other NPCs,
//   anything that can be noticed) makes an entity visible: `visibility` scales how fast it is
//   noticed (stealth), `height` is where eyes aim at it.
// - Awareness: each stimulus an NPC perceives has an awareness 0…1. A target in sight raises it
//   by `sightGain` per second (times its visibility, half as fast at the edge of the range as up
//   close); a sound sets it to at least 0.5…1 (louder and nearer is higher). Anything not sensed
//   fades by 1 / `memory` per second and is forgotten at 0, so an NPC that lost sight of the
//   player keeps its last known position for a while. `alertThreshold` (suspicious: investigate)
//   and `awareThreshold` (sure: fight) split it into levels.
// - Sounds: `world.reportSound(at:loudness:source:tag:)` from game code (footsteps, gunshots,
//   a thrown bottle); the behavior tree system also reports every non-looping `AudioEmitter` on
//   the "sfx" bus as it starts playing (`world.perception.audioLoudness` meters at volume 1).
//   A wall between the sound and the NPC shortens its reach by `occlusion`.
// - `World.updatePerception(dt:lineOfSight:)` runs every NPC whose turn it is (`tickRate` times a
//   second, staggered by entity so hundreds don't update on the same frame) and keeps the
//   result in `PerceptionState` (not saved). Engine's behavior tree system calls it each frame
//   with a physics raycast and copies the result to the NPC's blackboard (BehaviorTreeRuntime:
//   `awareness`, `perceivedTarget`, `lastKnownPosition`, `heardPosition`, `seesTarget`,
//   `suspicious`), where trees and brains read it; the `perceive` node tests it directly.
//   `MobBehavior.usePerception` makes MMO aggro use it too.
//
// Everything is ordered by entity and has no randomness, so a replay perceives the same things.

/// A sense a stimulus came through.
public enum PerceptionSense: String, Codable, CaseIterable, Sendable {
    case sight, hearing
}

/// What an NPC can see and hear (see the notes at the top of Perception.swift).
public struct Perception: Component, Codable, Equatable, Sendable {
    public static let componentName = "Perception"
    public static var fieldHints: [String: FieldHints] {
        ["sightRange": FieldHints(range: 0...200, step: 0.5, tooltip: "Meters it sees inside its view cone"),
         "fov": FieldHints(range: 0...360, step: 1, tooltip: "The view cone's full angle in degrees, centered on its forward (-Z)"),
         "nearRange": FieldHints(range: 0...20, step: 0.1, tooltip: "Meters within which it notices things all around, behind it too"),
         "eyeHeight": FieldHints(range: 0...5, step: 0.05, tooltip: "Height of its eyes above its origin"),
         "lineOfSight": FieldHints(tooltip: "Colliders between its eyes and a target hide the target"),
         "sightGain": FieldHints(range: 0...20, step: 0.1, tooltip: "Awareness per second of a fully visible target up close (half that at the edge of sight)"),
         "hearing": FieldHints(range: 0...5, step: 0.05, tooltip: "Multiplies how far sounds carry to it (0: deaf)"),
         "occlusion": FieldHints(range: 0...1, step: 0.05, tooltip: "A sound behind a wall carries this fraction as far"),
         "memory": FieldHints(range: 0.1...120, step: 0.5, tooltip: "Seconds for full awareness of something it no longer senses to fade away"),
         "alertThreshold": FieldHints(range: 0...1, step: 0.05, tooltip: "Awareness at which it is suspicious (investigates)"),
         "awareThreshold": FieldHints(range: 0...1, step: 0.05, tooltip: "Awareness at which it is sure (fights)"),
         "team": FieldHints(tooltip: "Ignores targets on this team (empty: its Health team, if any)"),
         "tickRate": FieldHints(range: 0...60, step: 1, tooltip: "Updates per second (0: every frame)")]
    }

    public var sightRange: Float
    public var fov: Float
    public var nearRange: Float
    public var eyeHeight: Float
    public var lineOfSight: Bool
    public var sightGain: Float
    public var hearing: Float
    public var occlusion: Float
    public var memory: Float
    public var alertThreshold: Float
    public var awareThreshold: Float
    public var team: String
    public var tickRate: Float

    public init(sightRange: Float = 15, fov: Float = 110, nearRange: Float = 1.5, eyeHeight: Float = 1.6, lineOfSight: Bool = true,
                sightGain: Float = 2, hearing: Float = 1, occlusion: Float = 0.5, memory: Float = 10, alertThreshold: Float = 0.3,
                awareThreshold: Float = 0.8, team: String = "", tickRate: Float = 10) {
        self.sightRange = sightRange
        self.fov = fov
        self.nearRange = nearRange
        self.eyeHeight = eyeHeight
        self.lineOfSight = lineOfSight
        self.sightGain = sightGain
        self.hearing = hearing
        self.occlusion = occlusion
        self.memory = memory
        self.alertThreshold = alertThreshold
        self.awareThreshold = awareThreshold
        self.team = team
        self.tickRate = tickRate
    }

    private enum CodingKeys: String, CodingKey {
        case sightRange, fov, nearRange, eyeHeight, lineOfSight, sightGain, hearing, occlusion, memory, alertThreshold, awareThreshold, team, tickRate
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = Perception()
        self.init(sightRange: try c.decodeIfPresent(Float.self, forKey: .sightRange) ?? d.sightRange,
                  fov: try c.decodeIfPresent(Float.self, forKey: .fov) ?? d.fov,
                  nearRange: try c.decodeIfPresent(Float.self, forKey: .nearRange) ?? d.nearRange,
                  eyeHeight: try c.decodeIfPresent(Float.self, forKey: .eyeHeight) ?? d.eyeHeight,
                  lineOfSight: try c.decodeIfPresent(Bool.self, forKey: .lineOfSight) ?? d.lineOfSight,
                  sightGain: try c.decodeIfPresent(Float.self, forKey: .sightGain) ?? d.sightGain,
                  hearing: try c.decodeIfPresent(Float.self, forKey: .hearing) ?? d.hearing,
                  occlusion: try c.decodeIfPresent(Float.self, forKey: .occlusion) ?? d.occlusion,
                  memory: try c.decodeIfPresent(Float.self, forKey: .memory) ?? d.memory,
                  alertThreshold: try c.decodeIfPresent(Float.self, forKey: .alertThreshold) ?? d.alertThreshold,
                  awareThreshold: try c.decodeIfPresent(Float.self, forKey: .awareThreshold) ?? d.awareThreshold,
                  team: try c.decodeIfPresent(String.self, forKey: .team) ?? d.team,
                  tickRate: try c.decodeIfPresent(Float.self, forKey: .tickRate) ?? d.tickRate)
    }

    /// How awareness `a` reads: 0 unaware, 1 suspicious, 2 aware.
    public func level(_ a: Float) -> Int { a >= awareThreshold ? 2 : (a >= alertThreshold ? 1 : 0) }
}

/// Makes an entity something NPCs with `Perception` can see.
public struct PerceptionTarget: Component, Codable, Equatable, Sendable {
    public static let componentName = "PerceptionTarget"
    public static var fieldHints: [String: FieldHints] {
        ["visibility": FieldHints(range: 0...2, step: 0.05, tooltip: "How fast it is noticed (1 normal, 0.3 sneaking in shadow, 0 invisible)"),
         "height": FieldHints(range: 0...5, step: 0.05, tooltip: "Height above its origin that eyes look at"),
         "team": FieldHints(tooltip: "NPCs of this team ignore it (empty: its Health team, if any)")]
    }

    public var visibility: Float
    public var height: Float
    public var team: String

    public init(visibility: Float = 1, height: Float = 1, team: String = "") {
        self.visibility = visibility
        self.height = height
        self.team = team
    }

    private enum CodingKeys: String, CodingKey { case visibility, height, team }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        visibility = try c.decodeIfPresent(Float.self, forKey: .visibility) ?? 1
        height = try c.decodeIfPresent(Float.self, forKey: .height) ?? 1
        team = try c.decodeIfPresent(String.self, forKey: .team) ?? ""
    }
}

/// One thing an NPC perceives or remembers.
public struct PerceivedStimulus: Equatable, Sendable {
    /// What it is (nil: a sound with no known source).
    public var source: Entity?
    /// The sense that last refreshed it.
    public var sense: PerceptionSense
    /// Where it was last sensed (a target's feet, a sound's position).
    public var position: Vec3
    /// 0…1: how sure the NPC is.
    public var awareness: Float
    /// `world.perception.clock` when it was last sensed.
    public var sensedAt: Double
    /// In sight on the NPC's last update.
    public var seen: Bool
    /// The sound's tag ("footstep", "gunshot") for hearing; "" for sight.
    public var tag: String

    public init(source: Entity?, sense: PerceptionSense, position: Vec3, awareness: Float, sensedAt: Double, seen: Bool = false, tag: String = "") {
        self.source = source
        self.sense = sense
        self.position = position
        self.awareness = awareness
        self.sensedAt = sensedAt
        self.seen = seen
        self.tag = tag
    }
}

/// What an NPC perceives and remembers, most aware first. Kept by `updatePerception`; not saved.
public struct PerceptionState: Component, Sendable {
    public static let componentName = "PerceptionState"
    public static var isSerialized: Bool { false }
    public static var fieldHints: [String: FieldHints] {
        ["awareness": FieldHints(readOnly: true), "stimuli": FieldHints(readOnly: true)]
    }

    /// Everything it perceives or remembers, most aware first (ties by entity), at most `capacity`.
    public internal(set) var stimuli: [PerceivedStimulus] = []
    /// Updates so far.
    public internal(set) var updates = 0
    /// `world.perception.clock` at the last update (-1: never).
    public internal(set) var lastUpdate: Double = -1
    var nextUpdate: Double = -1
    /// The last sound (`PerceptionWorld` sequence) it has heard through.
    var heardThrough: UInt64 = 0

    /// The most stimuli it keeps.
    public static let capacity = 8

    public init() {}

    /// The stimulus it is most aware of.
    public var top: PerceivedStimulus? { stimuli.first }
    /// Its highest awareness (0: nothing).
    public var awareness: Float { stimuli.first?.awareness ?? 0 }

    /// How aware it is of `entity` (0: not at all).
    public func awareness(of entity: Entity) -> Float {
        stimuli.first { $0.source == entity }?.awareness ?? 0
    }

    /// Whether `entity` is in sight on the last update.
    public func sees(_ entity: Entity) -> Bool { stimuli.contains { $0.source == entity && $0.seen } }

    /// The most aware stimulus through `sense` (nil: any) at or above `awareness`.
    public func strongest(_ sense: PerceptionSense? = nil, atLeast awareness: Float = 0) -> PerceivedStimulus? {
        stimuli.first { (sense == nil || $0.sense == sense) && $0.awareness >= awareness && $0.awareness > 0 }
    }

    private enum CodingKeys: String, CodingKey { case awareness, stimuli }

    /// Encoded for the inspector and tools only (it isn't saved); decoding gives a fresh state.
    public init(from decoder: any Decoder) throws { self.init() }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(awareness, forKey: .awareness)
        try c.encode(stimuli.map { s in
            let who = s.source.map { "entity \($0.index)" } ?? (s.tag.isEmpty ? "noise" : s.tag)
            return "\(who) \(s.sense.rawValue) \(String(format: "%.2f", s.awareness))\(s.seen ? " seen" : "")"
        }.joined(separator: "; "), forKey: .stimuli)
    }
}

/// A sound NPCs can hear (`World.reportSound`).
public struct SoundStimulus: Equatable, Sendable {
    public var position: Vec3
    /// Meters it carries to an NPC with `hearing` 1.
    public var loudness: Float
    /// What made it (nil: unknown, the NPC investigates the spot).
    public var source: Entity?
    public var tag: String
    /// `world.perception.clock` when it was made.
    public var time: Double
    /// Increases with every sound, so each NPC hears each sound once.
    public var sequence: UInt64

    public init(position: Vec3, loudness: Float, source: Entity? = nil, tag: String = "", time: Double = 0, sequence: UInt64 = 0) {
        self.position = position
        self.loudness = loudness
        self.source = source
        self.tag = tag
        self.time = time
        self.sequence = sequence
    }
}

/// What `updatePerception` did on its last run.
public struct PerceptionStats: Equatable, Sendable {
    /// NPCs with `Perception`, and those whose turn it was.
    public var perceivers = 0
    public var updated = 0
    /// Entities with `PerceptionTarget`.
    public var targets = 0
    /// Targets tested against a cone, and line-of-sight tests made.
    public var sightChecks = 0
    public var lineOfSightTests = 0
    /// Sounds heard (NPC × sound).
    public var soundsHeard = 0
}

/// The world's perception state: its clock, recent sounds, settings (`world.perception`).
@MainActor
public final class PerceptionWorld {
    /// Seconds of perception time (advanced by `updatePerception`).
    public internal(set) var clock: Double = 0
    /// Sounds made in the last `soundLifetime` seconds, oldest first.
    public internal(set) var sounds: [SoundStimulus] = []
    /// How long a sound stays to be heard (NPCs updating less often than this miss it).
    public var soundLifetime: Double = 2
    /// Meters a playing `AudioEmitter` carries at volume 1 (the behavior tree system reports
    /// non-looping "sfx" emitters as they start). 0 turns the audio hook off.
    public var audioLoudness: Float = 20
    /// What the last run did.
    public internal(set) var stats = PerceptionStats()
    /// Audio emitters playing on the last audio check (to report each start once).
    public var playingEmitters: Set<Entity> = []
    private var nextSequence: UInt64 = 1

    init() {}

    /// Adds a sound; see `World.reportSound`.
    @discardableResult
    public func report(_ sound: SoundStimulus) -> SoundStimulus {
        var s = sound
        s.time = clock
        s.sequence = nextSequence
        nextSequence += 1
        sounds.append(s)
        if sounds.count > 4096 { sounds.removeFirst(sounds.count - 4096) }
        return s
    }

    func prune() {
        let oldest = clock - soundLifetime
        if let keep = sounds.firstIndex(where: { $0.time >= oldest }) { if keep > 0 { sounds.removeFirst(keep) } } else { sounds.removeAll() }
    }
}

@MainActor
enum PerceptionAttachment {
    private struct Entry {
        weak var world: World?
        let state: PerceptionWorld
    }

    private static var entries: [ObjectIdentifier: Entry] = [:]

    static func state(for world: World) -> PerceptionWorld {
        let key = ObjectIdentifier(world)
        if let entry = entries[key], entry.world === world { return entry.state }
        entries = entries.filter { $0.value.world != nil }
        let state = PerceptionWorld()
        entries[key] = Entry(world: world, state: state)
        return state
    }
}

/// A line-of-sight test: (world, from, to, viewer, target) → nothing blocks the segment.
public typealias PerceptionLineOfSight = (World, Vec3, Vec3, Entity, Entity?) -> Bool

extension World {
    /// The world's perception clock, recent sounds and settings.
    public var perception: PerceptionWorld { PerceptionAttachment.state(for: self) }

    /// Makes a sound NPCs with `Perception` can hear: it reaches `loudness` meters (times each
    /// NPC's `hearing`, shortened by walls). `source` (the player, a thrown bottle's thrower)
    /// lets NPCs know who made it; without one they only know where.
    @discardableResult
    public func reportSound(at position: Vec3, loudness: Float, source: Entity? = nil, tag: String = "") -> SoundStimulus {
        perception.report(SoundStimulus(position: position, loudness: loudness, source: source, tag: tag))
    }

    /// The team an NPC or target belongs to for perception: its own `team`, else its Health team.
    func perceptionTeam(_ entity: Entity, _ own: String) -> String {
        own.isEmpty ? (get(Health.self, for: entity)?.team ?? "") : own
    }

    /// Updates every `Perception` whose turn it is (see the notes at the top of
    /// Perception.swift), advancing `perception.clock` by `dt`. `lineOfSight` tests walls
    /// (default: `targeting.lineOfSight`, which `addGameplay` sets; with neither, nothing blocks).
    public func updatePerception(dt: Float, lineOfSight: PerceptionLineOfSight? = nil) {
        let p = perception
        p.clock += Double(max(dt, 0))
        p.prune()
        var stats = PerceptionStats()
        defer { p.stats = stats }
        guard count(of: Perception.self) > 0 else { return }
        let test: PerceptionLineOfSight? = lineOfSight ?? targeting.lineOfSight

        struct Seen { let entity: Entity; let center: Vec3; let feet: Vec3; let target: PerceptionTarget; let team: String }
        var targets: [Seen] = []
        query(PerceptionTarget.self) { entity, target in
            let c = worldMatrix(of: entity).c3
            let feet = Vec3(c.x, c.y, c.z)
            targets.append(Seen(entity: entity, center: feet + Vec3(0, target.height, 0), feet: feet, target: target,
                                team: perceptionTeam(entity, target.team)))
        }
        targets.sort { $0.entity.index < $1.entity.index }
        stats.targets = targets.count
        // A coarse grid over the targets when there are many (cells of 16 m on XZ).
        let cellSize: Float = 16
        var grid: [Int64: [Int]] = [:]
        func cell(_ v: Float) -> Int32 { Int32(clamping: Int((v / cellSize).rounded(.down).isFinite ? (v / cellSize).rounded(.down) : 0)) }
        func key(_ x: Int32, _ z: Int32) -> Int64 { Int64(x) << 32 | Int64(UInt32(bitPattern: z)) }
        let useGrid = targets.count > 32
        if useGrid { for (i, t) in targets.enumerated() { grid[key(cell(t.center.x), cell(t.center.z)), default: []].append(i) } }

        var perceivers: [(Entity, Perception)] = []
        query(Perception.self) { entity, perception in perceivers.append((entity, perception)) }
        perceivers.sort { $0.0.index < $1.0.index }
        stats.perceivers = perceivers.count
        let now = p.clock
        for (entity, settings) in perceivers {
            var state = get(PerceptionState.self, for: entity) ?? PerceptionState()
            let interval = settings.tickRate > 0 ? 1 / Double(settings.tickRate) : 0
            if state.lastUpdate < 0 {
                // First update now; later ones staggered by entity so they spread over frames.
                state.nextUpdate = now
            }
            guard now >= state.nextUpdate - 1e-9 else { continue }
            let elapsed = Float(state.lastUpdate < 0 ? Double(max(dt, 0)) : now - state.lastUpdate)
            if state.lastUpdate < 0, interval > 0 {
                let phase = Double((UInt32(truncatingIfNeeded: entity.index) &* 2654435761) >> 16) / 65536
                state.nextUpdate = now + interval * (0.5 + phase * 0.5)
            } else {
                state.nextUpdate = max(state.nextUpdate + interval, now)
            }
            state.lastUpdate = now
            state.updates += 1
            stats.updated += 1
            let team = perceptionTeam(entity, settings.team)
            let matrix = worldMatrix(of: entity)
            let origin = Vec3(matrix.c3.x, matrix.c3.y, matrix.c3.z)
            let eye = origin + Vec3(0, settings.eyeHeight, 0)
            var forward = -Vec3(matrix.c2.x, 0, matrix.c2.z)
            forward = length(forward) > 1e-5 ? normalize(forward) : Vec3(0, 0, -1)
            let halfAngle = min(max(settings.fov, 0), 360) * .pi / 360
            let cosHalf = cos(halfAngle)
            var refreshed = Set<Int>()
            for i in state.stimuli.indices { state.stimuli[i].seen = false }

            func stimulusIndex(for source: Entity?, near position: Vec3) -> Int? {
                if let source { return state.stimuli.firstIndex { $0.source == source } }
                return state.stimuli.firstIndex { $0.source == nil && length($0.position - position) < 3 }
            }

            // Sight.
            if settings.sightRange > 0, !targets.isEmpty {
                var candidates: [Int] = []
                if useGrid {
                    let r = Int32(Swift.max(1, Int((settings.sightRange / cellSize).rounded(.up))))
                    let cx = cell(eye.x), cz = cell(eye.z)
                    for x in (cx &- r)...(cx &+ r) { for z in (cz &- r)...(cz &+ r) { candidates += grid[key(x, z)] ?? [] } }
                    candidates.sort()
                } else {
                    candidates = Array(targets.indices)
                }
                for i in candidates {
                    let t = targets[i]
                    guard t.entity != entity, t.target.visibility > 0, isAlive(t.entity) else { continue }
                    if !team.isEmpty, team == t.team { continue }
                    if let health = get(Health.self, for: t.entity), health.dead { continue }
                    let offset = t.center - eye
                    let distance = length(offset)
                    guard distance <= settings.sightRange else { continue }
                    stats.sightChecks += 1
                    if distance > settings.nearRange {
                        let flat = Vec3(offset.x, 0, offset.z)
                        let flatLength = length(flat)
                        if flatLength > 1e-4, halfAngle < .pi, dot(flat / flatLength, forward) < cosHalf { continue }
                    }
                    if settings.lineOfSight, let test {
                        stats.lineOfSightTests += 1
                        if !test(self, eye, t.center, entity, t.entity) { continue }
                    }
                    let closeness = 1 - 0.5 * min(distance / max(settings.sightRange, 1e-3), 1)
                    let gain = settings.sightGain * t.target.visibility * closeness * elapsed
                    if let k = stimulusIndex(for: t.entity, near: t.feet) {
                        state.stimuli[k].awareness = min(1, state.stimuli[k].awareness + gain)
                        state.stimuli[k].position = t.feet
                        state.stimuli[k].sense = .sight
                        state.stimuli[k].sensedAt = now
                        state.stimuli[k].seen = true
                        state.stimuli[k].tag = ""
                        refreshed.insert(k)
                    } else {
                        state.stimuli.append(PerceivedStimulus(source: t.entity, sense: .sight, position: t.feet, awareness: min(1, gain),
                                                               sensedAt: now, seen: true))
                        refreshed.insert(state.stimuli.count - 1)
                    }
                }
            }

            // Hearing.
            if settings.hearing > 0 {
                for sound in p.sounds where sound.sequence > state.heardThrough {
                    if let source = sound.source, source == entity { continue }
                    if let source = sound.source, !team.isEmpty, perceptionTeam(source, get(PerceptionTarget.self, for: source)?.team ?? "") == team { continue }
                    var reach = sound.loudness * settings.hearing
                    let distance = length(sound.position - origin)
                    guard distance <= reach else { continue }
                    if settings.occlusion < 1, let test {
                        stats.lineOfSightTests += 1
                        if !test(self, eye, sound.position + Vec3(0, 0.25, 0), entity, sound.source) {
                            reach *= max(settings.occlusion, 0)
                            guard distance <= reach else { continue }
                        }
                    }
                    stats.soundsHeard += 1
                    let level = 0.5 + 0.5 * (1 - min(distance / max(reach, 1e-3), 1))
                    if let k = stimulusIndex(for: sound.source, near: sound.position) {
                        if !state.stimuli[k].seen {
                            state.stimuli[k].position = sound.position
                            state.stimuli[k].sense = .hearing
                            state.stimuli[k].tag = sound.tag
                        }
                        state.stimuli[k].awareness = max(state.stimuli[k].awareness, level)
                        state.stimuli[k].sensedAt = now
                        refreshed.insert(k)
                    } else {
                        state.stimuli.append(PerceivedStimulus(source: sound.source, sense: .hearing, position: sound.position, awareness: level,
                                                               sensedAt: now, tag: sound.tag))
                        refreshed.insert(state.stimuli.count - 1)
                    }
                }
                if let last = p.sounds.last { state.heardThrough = max(state.heardThrough, last.sequence) }
            } else if let last = p.sounds.last {
                state.heardThrough = max(state.heardThrough, last.sequence)
            }

            // Memory: what wasn't sensed fades; the dead and despawned are forgotten.
            let fade = elapsed / max(settings.memory, 1e-3)
            for i in state.stimuli.indices where !refreshed.contains(i) { state.stimuli[i].awareness -= fade }
            state.stimuli.removeAll { s in
                if s.awareness <= 0 { return true }
                guard let source = s.source else { return false }
                return !isAlive(source) || (get(Health.self, for: source)?.dead ?? false)
            }
            state.stimuli.sort { a, b in
                a.awareness != b.awareness ? a.awareness > b.awareness : (a.source?.index ?? .max) < (b.source?.index ?? .max)
            }
            if state.stimuli.count > PerceptionState.capacity { state.stimuli.removeLast(state.stimuli.count - PerceptionState.capacity) }
            add(state, to: entity)
        }
    }

    /// `entity`'s perception state (nil: it has no `Perception`, or it hasn't updated yet).
    public func perceptionState(of entity: Entity) -> PerceptionState? { get(PerceptionState.self, for: entity) }
}
