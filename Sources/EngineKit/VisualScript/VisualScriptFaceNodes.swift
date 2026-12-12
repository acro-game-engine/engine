#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineScene

// Visual script nodes for faces (Roadmap 8C, Face.swift): set and read the expression, hold a
// viseme, make a character say text (lip sync without a dialogue), and set a blend shape by name.

@MainActor
package enum VisualScriptFaceNodes {
    package static func register() {
        VisualScriptNodes.addProvider("engine.face") {
            for definition in definitions() { VisualScriptNodes.register(definition) }
        }
    }

    static func definitions() -> [VisualScriptNodeDefinition] {
        typealias S = VisualScriptEngineSupport
        let entity = VisualScriptPin("entity", .entity, doc: "The character with the Face (unconnected: this entity or a child)")
        return [
            S.action("face.setExpression", "Set Expression", "Face",
                     "Crossfades `entity`'s face to `expression` (neutral, smile, happy, frown, sad, angry, surprised, blink, wink, browsUp, browsDown, jawOpen, pout, or one of its own) at `intensity` over `blendTime` seconds (negative: the face's own).",
                     [entity, VisualScriptPin("expression", .string, default: .string("smile"), required: true),
                      VisualScriptPin("intensity", .float, default: .float(1)), VisualScriptPin("blendTime", .float, default: .float(-1))]) { c in
                let target = try c.entity(with: Face.self)
                let expression = try c.string("expression"), intensity = try c.float("intensity"), blend = try c.float("blendTime")
                c.world.modify(Face.self, for: target) { face in
                    face.expression = expression
                    face.intensity = min(max(intensity, 0), 1)
                    if blend >= 0 { face.blendTime = blend }
                }
                return .next
            },
            S.pure("face.expression", "Get Expression", "Face", "The expression `entity`'s face shows (or is fading to) and its intensity.",
                   [entity], [VisualScriptPin("expression", .string), VisualScriptPin("intensity", .float)]) { c in
                let face = c.world.get(Face.self, for: try c.entity(with: Face.self))
                c.set("expression", .string(face?.expression ?? ""))
                c.set("intensity", .float(Double(face?.intensity ?? 0)))
            },
            S.action("face.setViseme", "Hold Viseme", "Face",
                     "Holds a mouth shape on `entity`'s face (sil, PP, FF, TH, DD, kk, CH, SS, nn, RR, aa, E, I, O, U; empty lets go).",
                     [entity, VisualScriptPin("viseme", .string, default: .string("aa"))]) { c in
                let target = try c.entity(with: Face.self)
                let name = try c.string("viseme")
                if !name.isEmpty, Viseme(name: name) == nil { throw VisualScriptError("unknown viseme '\(name)'") }
                c.world.modify(Face.self, for: target) { $0.viseme = name }
                return .next
            },
            S.action("face.speak", "Speak (Lip Sync)", "Face",
                     "Makes `entity`'s face mouth `text` over `duration` seconds (0: its speaking time), without a dialogue or a recording.",
                     [entity, VisualScriptPin("text", .string, required: true), VisualScriptPin("duration", .float)],
                     [VisualScriptPin("seconds", .float)]) { c in
                guard let faces = c.world.faces else { throw VisualScriptError("no face system is running") }
                let target = try c.entity(with: Face.self)
                let text = try c.string("text"), duration = try c.float("duration")
                let track = LipSync.track(text: text, duration: duration > 0 ? duration : nil)
                faces.speak(target, track: track, in: c.world)
                c.set("seconds", .float(Double(track.duration)))
                return .next
            },
            S.action("face.stopSpeaking", "Stop Speaking", "Face", "Stops `entity`'s lip sync (and its dialogue voice).", [entity]) { c in
                guard let faces = c.world.faces else { throw VisualScriptError("no face system is running") }
                faces.stopSpeaking(try c.entity(with: Face.self), in: c.world)
                return .next
            },
            S.pure("face.isSpeaking", "Is Speaking", "Face", "Whether `entity`'s face is mouthing a line, and the viseme showing.",
                   [entity], [VisualScriptPin("speaking", .bool), VisualScriptPin("viseme", .string)]) { c in
                let target = try c.entity(with: Face.self)
                let faces = c.world.faces
                c.set("speaking", .bool(faces?.isSpeaking(target) ?? false))
                let visemes = faces?.visemes(of: target) ?? [:]
                c.set("viseme", .string(visemes.max { $0.value < $1.value || $0.value == $1.value && $0.key.rawValue > $1.key.rawValue }?.key.rawValue ?? "sil"))
            },
            S.action("face.setBlendShape", "Set Blend Shape", "Face",
                     "Sets the blend shape (morph target) `name` to `weight` on every mesh at or under `entity` that has it; `count` is how many did.",
                     [VisualScriptPin("entity", .entity, doc: "Unconnected: this entity"), VisualScriptPin("name", .string, required: true),
                      VisualScriptPin("weight", .float, default: .float(1))], [VisualScriptPin("count", .int)]) { c in
                let root = try c.liveEntity("entity")
                let name = try c.string("name"), weight = try c.float("weight")
                var count = 0
                for target in c.world.blendShapeEntities(under: root) {
                    guard let shapes = c.world.get(BlendShapes.self, for: target), shapes.names.isEmpty || shapes.names.contains(name) else { continue }
                    c.world.modify(BlendShapes.self, for: target) { $0.weights[name] = weight }
                    count += 1
                }
                c.set("count", .int(count))
                return .next
            },
        ]
    }
}
