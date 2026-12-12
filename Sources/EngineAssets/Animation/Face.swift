#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineScene

// Faces (Roadmap 8C). A `Face` on a character (its root, usually) drives the `BlendShapes` of every
// mesh under it: an expression (FaceExpressions.swift) crossfaded over `blendTime` when it
// changes, automatic blinks, a held viseme, and speech, a `VisemeTrack` (LipSync.swift) played in
// time. `FaceSystem` (`World.addFaces`, ScenePlayback adds it) runs in `.update` after animation:
//
// - Dialogue lines (`DialogueDirector.onLine`) make the speaking character talk: the face whose
//   `speaker` is the line's speaker id (else whose entity is named like the speaker, else the one
//   on or under the entity running the conversation). A line with a voice recording
//   (`DialogueNode.audio`) plays it from a "Voice" child (`AudioEmitter`) and lip-syncs to its
//   samples; without one, to its text, timed at a speaking rate. The mouth rests when the line goes.
// - An `Animator` state with an `expression` (`.animgraph` states) sets `Face.expression` when it starts.
// - Code, Visual Script (`face.*` nodes) and the editor set `expression`, `viseme` and so on directly.
//
// The face's weights are over standard shape names; each mesh gets them through a
// `FaceShapeMatcher` (its own names matched loosely, `shapeMap` for the rest), visemes through the
// mesh's own `viseme_` shapes when it has them. They land in `BlendShapes.faceWeights`, added to
// the animated weights and clamped to 0...1 per shape.

/// A character's face (see the notes at the top of Face.swift).
public struct Face: Component, Codable, Equatable, Sendable {
    public static let componentName = "Face"
    public static var fieldHints: [String: FieldHints] {
        ["expression": FieldHints(tooltip: "neutral, smile, happy, frown, sad, angry, surprised, blink, wink, browsUp, browsDown, jawOpen, pout, or one of `expressions`"),
         "intensity": FieldHints(range: 0...1, step: 0.01, tooltip: "How far into the expression"),
         "blendTime": FieldHints(range: 0...2, step: 0.01, tooltip: "Seconds to crossfade to a new expression"),
         "viseme": FieldHints(tooltip: "A mouth shape to hold (sil, PP, FF, TH, DD, kk, CH, SS, nn, RR, aa, E, I, O, U; empty: none)"),
         "speaker": FieldHints(tooltip: "The dialogue speaker id this face speaks for (empty: matched by entity name, or the conversation's own entity)"),
         "autoBlink": FieldHints(tooltip: "Blink every few seconds"),
         "lipSync": FieldHints(tooltip: "Move the mouth to dialogue lines this character speaks"),
         "lipSyncStrength": FieldHints(range: 0...1.5, step: 0.01),
         "expressions": FieldHints(tooltip: "Expressions of your own (or overriding the built-in ones): name to blend shape weights"),
         "shapeMap": FieldHints(tooltip: "Standard shape name (jawOpen, eyeBlinkLeft, …) to the model's own blend shape name")]
    }

    /// The expression to show: a built-in one (`FaceExpressions.presets`) or one of `expressions`.
    public var expression: String
    /// How far into the expression (0 to 1).
    public var intensity: Float
    /// Seconds a change of expression takes (eased).
    public var blendTime: Float
    /// A viseme to hold (previews, code); "" for none.
    public var viseme: String
    /// The dialogue speaker id this face speaks for.
    public var speaker: String
    public var autoBlink: Bool
    public var lipSync: Bool
    /// Scales the visemes' weights.
    public var lipSyncStrength: Float
    /// Expressions of the game's own, by name: weights over standard shape names or the model's own.
    public var expressions: [String: [String: Float]]
    /// Standard shape names to the model's own, where loose matching can't tell.
    public var shapeMap: [String: String]

    public init(expression: String = "neutral", intensity: Float = 1, blendTime: Float = 0.3, viseme: String = "", speaker: String = "",
                autoBlink: Bool = true, lipSync: Bool = true, lipSyncStrength: Float = 1, expressions: [String: [String: Float]] = [:],
                shapeMap: [String: String] = [:]) {
        self.expression = expression
        self.intensity = intensity
        self.blendTime = blendTime
        self.viseme = viseme
        self.speaker = speaker
        self.autoBlink = autoBlink
        self.lipSync = lipSync
        self.lipSyncStrength = lipSyncStrength
        self.expressions = expressions
        self.shapeMap = shapeMap
    }

    private enum CodingKeys: String, CodingKey {
        case expression, intensity, blendTime, viseme, speaker, autoBlink, lipSync, lipSyncStrength, expressions, shapeMap
    }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.init(expression: try c.decodeIfPresent(String.self, forKey: .expression) ?? "neutral",
                  intensity: try c.decodeIfPresent(Float.self, forKey: .intensity) ?? 1,
                  blendTime: try c.decodeIfPresent(Float.self, forKey: .blendTime) ?? 0.3,
                  viseme: try c.decodeIfPresent(String.self, forKey: .viseme) ?? "",
                  speaker: try c.decodeIfPresent(String.self, forKey: .speaker) ?? "",
                  autoBlink: try c.decodeIfPresent(Bool.self, forKey: .autoBlink) ?? true,
                  lipSync: try c.decodeIfPresent(Bool.self, forKey: .lipSync) ?? true,
                  lipSyncStrength: try c.decodeIfPresent(Float.self, forKey: .lipSyncStrength) ?? 1,
                  expressions: try c.decodeIfPresent([String: [String: Float]].self, forKey: .expressions) ?? [:],
                  shapeMap: try c.decodeIfPresent([String: String].self, forKey: .shapeMap) ?? [:])
    }

    /// The weights of `name` (this face's `expressions` first, then the built-in ones).
    public func weights(of name: String) -> [String: Float]? { FaceExpressions.weights(name, custom: expressions) }
}

/// A line's recording ready to lip-sync: the track from its samples and the clip to play.
public struct FaceVoice: Sendable {
    public var track: VisemeTrack
    /// An `AudioEmitter.clip` key ("asset:<id>"), "" to play nothing.
    public var clip: String
    public var duration: Double

    public init(track: VisemeTrack, clip: String, duration: Double) {
        self.track = track
        self.clip = clip
        self.duration = duration
    }

    /// The voice of a decoded recording.
    public init(buffer: SoundBuffer, clip: String) {
        self.init(track: LipSync.track(samples: buffer.samples, channelCount: buffer.channelCount, sampleRate: buffer.sampleRate),
                  clip: clip, duration: buffer.duration)
    }
}

/// Runs every `Face` of a world (see the notes at the top of Face.swift).
@MainActor
public final class FaceSystem {
    public static let systemName = "faces"

    /// One face's running state.
    struct State {
        /// The expression (and intensity) faded to, and the weights it started from.
        var target = ""
        var from: [String: Float] = [:]
        var fade: Float = 1
        /// Expression weights showing now (standard or the model's own names).
        var shown: [String: Float] = [:]
        var blinkTime: Float = 0
        var nextBlink: Float = 0
        var blinkCount: UInt64 = 0
        var track: VisemeTrack?
        var trackTime: Float = 0
        /// The conversation it speaks for and its voice emitter.
        var conversation: Entity?
        var voice: Entity?
        var animatorState: String?
        /// Weights over standard shape names and visemes from the last update.
        var weights: [String: Float] = [:]
        var visemes: [Viseme: Float] = [:]
    }

    /// Resolves a line's `audio` (a path under `Assets/` or "asset:<id>") to its voice; nil lip-syncs to the text.
    public var voices: (String) -> FaceVoice?
    private var states: [Entity: State] = [:]
    private var voiceCache: [String: FaceVoice?] = [:]
    private weak var director: DialogueDirector?
    private var lineListener: DialogueListener?

    public init(voices: @escaping (String) -> FaceVoice? = { _ in nil }) {
        self.voices = voices
    }

    // MARK: Speech

    /// Makes `entity`'s face mouth `track` from now (and play `clip`, an `AudioEmitter.clip` key, from a "Voice" child).
    public func speak(_ entity: Entity, track: VisemeTrack, clip: String = "", in world: World) {
        var state = states[entity] ?? State()
        state.track = track
        state.trackTime = 0
        if !clip.isEmpty {
            let voice = state.voice.flatMap { world.isAlive($0) ? $0 : nil } ?? {
                let child = world.spawn(Transform(), Name("Voice"))
                world.setParent(child, to: entity)
                return child
            }()
            world.add(AudioEmitter(clip: clip, loop: false, isPlaying: true), to: voice)
            state.voice = voice
        }
        states[entity] = state
    }

    /// Makes `entity`'s face mouth `text` over `duration` seconds (default: its speaking time).
    public func speak(_ entity: Entity, text: String, duration: Float? = nil, in world: World) {
        speak(entity, track: LipSync.track(text: text, duration: duration), in: world)
    }

    /// Stops `entity`'s speech (and its voice).
    public func stopSpeaking(_ entity: Entity, in world: World) {
        guard var state = states[entity] else { return }
        state.track = nil
        state.conversation = nil
        if let voice = state.voice, world.isAlive(voice) {
            world.modify(AudioEmitter.self, for: voice) { $0.isPlaying = false }
        }
        states[entity] = state
    }

    /// Whether `entity`'s face is mouthing a track.
    public func isSpeaking(_ entity: Entity) -> Bool {
        guard let state = states[entity], let track = state.track else { return false }
        return state.trackTime < track.duration
    }

    /// The track `entity` is mouthing and how far into it, if any.
    public func speech(of entity: Entity) -> (track: VisemeTrack, time: Float)? {
        guard let state = states[entity], let track = state.track else { return nil }
        return (track, state.trackTime)
    }

    /// The weights over standard shape names (expression, blinks and composed visemes) `entity`'s
    /// face showed in the last update, and its visemes.
    public func weights(of entity: Entity) -> [String: Float] { states[entity]?.weights ?? [:] }
    public func visemes(of entity: Entity) -> [Viseme: Float] { states[entity]?.visemes ?? [:] }

    /// The face that says `line` of the conversation `entity` runs (see the notes at the top of Face.swift).
    public func speakingFace(for line: DialogueLine, conversation entity: Entity, in world: World) -> Entity? {
        var bySpeaker: Entity?, byName: Entity?
        let id = line.speakerID.lowercased(), display = line.speaker?.displayName.lowercased() ?? id
        world.query(Face.self) { face, component in
            guard component.lipSync else { return }
            if bySpeaker == nil, !id.isEmpty, component.speaker.lowercased() == id { bySpeaker = face }
            if byName == nil, !id.isEmpty, let name = world.get(Name.self, for: face)?.value.lowercased(), name == id || name == display {
                byName = face
            }
        }
        if let found = bySpeaker ?? byName { return found }
        // The conversation's own character: on it, under it, or above it.
        var stack = [entity]
        while let next = stack.popLast() {
            if world.get(Face.self, for: next)?.lipSync == true { return next }
            stack += world.children(of: next)
        }
        var up = world.parent(of: entity)
        while let current = up {
            if world.get(Face.self, for: current)?.lipSync == true { return current }
            up = world.parent(of: current)
        }
        return nil
    }

    /// Lip-syncs to a line a conversation shows (nil: it stopped showing one).
    func handleLine(_ line: DialogueLine?, conversation entity: Entity, in world: World) {
        for (face, state) in states where state.conversation == entity { stopSpeaking(face, in: world) }
        guard let line, let face = speakingFace(for: line, conversation: entity, in: world) else { return }
        if !line.audio.isEmpty, let voice = voice(line.audio) {
            speak(face, track: voice.track, clip: voice.clip, in: world)
        } else {
            speak(face, text: line.text, in: world)
        }
        states[face]?.conversation = entity
    }

    /// The voice of `audio`, resolved once.
    func voice(_ audio: String) -> FaceVoice? {
        if let cached = voiceCache[audio] { return cached }
        let resolved = voices(audio)
        voiceCache[audio] = resolved
        return resolved
    }

    // MARK: Update

    /// Advances every face by `dt` seconds and writes the weights of the meshes under it.
    public func update(_ world: World, dt: Float) {
        if let dialogues = world.dialogues, dialogues !== director {
            director = dialogues
            lineListener = dialogues.onLine { [weak self, weak world] entity, line in
                guard let self, let world else { return }
                handleLine(line, conversation: entity, in: world)
            }
            dialogues.voiceDuration = { [weak self] line in self?.voice(line.audio)?.duration }
        }
        let step = max(dt, 0)
        var seen = Set<Entity>()
        var writes: [(Entity, [String: Float])] = []
        var faceChanges: [(Entity, Face)] = []
        world.query(Face.self) { entity, face in
            seen.insert(entity)
            var face = face
            var state = states[entity] ?? State()
            if states[entity] == nil {
                state.nextBlink = Self.blinkInterval(entity: entity, count: 0)
            }
            // An animation state with an expression sets it as it starts.
            if let animator = world.get(Animator.self, for: entity) {
                let current = animator.currentState
                if current != state.animatorState {
                    state.animatorState = current
                    if let current, let index = animator.stateMachine.index(of: current),
                       let expression = animator.stateMachine.states[index].expression, !expression.isEmpty, expression != face.expression {
                        face.expression = expression
                        faceChanges.append((entity, face))
                    }
                }
            }
            // Expression, crossfaded.
            let intensity = face.intensity.isFinite ? min(max(face.intensity, 0), 1) : 1
            let targetKey = "\(face.expression)@\(intensity)"
            var goal: [String: Float] = [:]
            for (shape, weight) in face.weights(of: face.expression) ?? [:] { goal[shape] = weight * intensity }
            if targetKey != state.target {
                state.from = state.shown
                state.fade = 0
                state.target = targetKey
            }
            state.fade = face.blendTime > 0 ? min(state.fade + step / face.blendTime, 1) : 1
            let u = state.fade * state.fade * (3 - 2 * state.fade)
            var shown: [String: Float] = [:]
            for shape in Set(goal.keys).union(state.from.keys) {
                let value = (state.from[shape] ?? 0) + ((goal[shape] ?? 0) - (state.from[shape] ?? 0)) * u
                if value != 0 { shown[shape] = value }
            }
            state.shown = shown
            var weights = shown
            // Blinks: about every 2 to 5.5 s, 0.16 s each.
            if face.autoBlink {
                state.blinkTime += step
                if state.blinkTime >= state.nextBlink {
                    let into = state.blinkTime - state.nextBlink
                    let blink: Float = into < 0.16 ? 1 - abs(into / 0.08 - 1) : 0
                    for shape in [FaceShape.eyeBlinkLeft, FaceShape.eyeBlinkRight] { weights[shape] = max(weights[shape] ?? 0, blink) }
                    if into >= 0.16 {
                        state.blinkCount += 1
                        state.blinkTime = 0
                        state.nextBlink = Self.blinkInterval(entity: entity, count: state.blinkCount)
                    }
                }
            }
            // Speech and a held viseme.
            var visemes: [Viseme: Float] = [:]
            if let track = state.track {
                state.trackTime += step
                if state.trackTime > track.duration + 0.5 {
                    state.track = nil
                    state.conversation = nil
                } else if face.lipSync {
                    let strength = face.lipSyncStrength.isFinite ? max(face.lipSyncStrength, 0) : 1
                    for (viseme, weight) in track.sample(at: state.trackTime) { visemes[viseme, default: 0] += weight * strength }
                }
            }
            if let held = Viseme(name: face.viseme), held != .sil { visemes[held] = max(visemes[held] ?? 0, 1) }
            state.visemes = visemes
            var composed = weights
            for (viseme, weight) in visemes {
                for (shape, w) in FaceExpressions.visemes[viseme] ?? [:] { composed[shape, default: 0] += w * weight }
            }
            state.weights = composed.mapValues { min(max($0, -1), 1) }
            // Every mesh under the face, through its own names.
            for target in world.blendShapeEntities(under: entity) {
                guard let shapes = world.get(BlendShapes.self, for: target) else { continue }
                let names = shapes.names
                guard !names.isEmpty else { continue }
                let matcher = FaceShapeMatcher(names: names, shapeMap: face.shapeMap)
                var out: [String: Float] = [:]
                var meshWeights = weights
                for (viseme, weight) in visemes {
                    if let own = matcher.target(for: viseme) {
                        out[own, default: 0] += weight
                    } else {
                        for (shape, w) in FaceExpressions.visemes[viseme] ?? [:] { meshWeights[shape, default: 0] += w * weight }
                    }
                }
                for (shape, weight) in meshWeights {
                    guard let name = matcher.target(for: shape) else { continue }
                    out[name, default: 0] += weight
                }
                out = out.mapValues { min(max($0, -1), 1) }.filter { $0.value != 0 }
                if out != shapes.faceWeights { writes.append((target, out)) }
            }
            states[entity] = state
        }
        for (entity, face) in faceChanges { world.add(face, to: entity) }
        for (entity, weights) in writes { world.modify(BlendShapes.self, for: entity) { $0.faceWeights = weights } }
        for entity in states.keys where !seen.contains(entity) { states[entity] = nil }
    }

    /// Seconds until blink `count` + 1 of `entity`'s face: 2 to 5.5, the same for the same entity every run.
    static func blinkInterval(entity: Entity, count: UInt64) -> Float {
        var h = UInt64(entity.index) &* 0x9E37_79B9_7F4A_7C15 &+ count &* 0xBF58_476D_1CE4_E5B9
        h ^= h >> 31
        h = h &* 0x94D0_49BB_1331_11EB
        h ^= h >> 29
        return 2 + Float(h % 1000) / 1000 * 3.5
    }
}

@MainActor
enum FaceSystemAttachment {
    struct Weak { weak var system: FaceSystem? }
    static var byWorld: [ObjectIdentifier: Weak] = [:]

    static func set(_ system: FaceSystem?, for world: World) {
        byWorld = byWorld.filter { $0.value.system != nil }
        byWorld[ObjectIdentifier(world)] = system.map { Weak(system: $0) }
    }

    static func system(for world: World) -> FaceSystem? { byWorld[ObjectIdentifier(world)]?.system }
}

extension World {
    /// Adds the system that runs `Face`s (see the notes at the top of Face.swift), in `.update`,
    /// with voice recordings from `assets`. Add it after the animation and dialogue systems.
    /// Returns it (also `world.faces`); calling it again replaces the previous one.
    @discardableResult
    public func addFaces(assets: @escaping @MainActor () -> AssetDatabase?) -> FaceSystem {
        ComponentRegistry.register(Face.self, BlendShapes.self)
        let system = FaceSystem(voices: { audio in
            guard let assets = assets() else { return nil }
            return FaceSystem.loadVoice(audio, assets: assets)
        })
        FaceSystemAttachment.set(system, for: self)
        removeSystem(named: FaceSystem.systemName)
        addSystem(FaceSystem.systemName, stage: .update) { world in
            guard world.existingStore(Face.self) != nil else { return }
            system.update(world, dt: world.time.delta)
        }
        return system
    }

    /// The face system, when one was added.
    public var faces: FaceSystem? { FaceSystemAttachment.system(for: self) }
}

extension FaceSystem {
    /// Decodes the recording `audio` names (a path under `Assets/` or "asset:<id>") and analyzes
    /// it. Voice lines are short, so this runs where it's asked (the first time a line plays).
    public static func loadVoice(_ audio: String, assets: AssetDatabase) -> FaceVoice? {
        guard let id = assets.assetID(forTableValue: audio) else {
            EngineLog.warning("dialogue voice '\(audio)' is not an asset", category: .audio)
            return nil
        }
        do {
            let buffer: SoundBuffer
            if assets.pack != nil {
                buffer = try SoundBuffer(data: try assets.fileData(of: id))
            } else if let url = assets.sourceURL(of: id) {
                buffer = try SoundBuffer(decoder: AudioFile.decoder(contentsOf: url))
            } else {
                return nil
            }
            return FaceVoice(buffer: buffer, clip: AssetReference(id).description)
        } catch {
            EngineLog.warning("dialogue voice '\(audio)' couldn't be read: \(error)", category: .audio)
            return nil
        }
    }
}
