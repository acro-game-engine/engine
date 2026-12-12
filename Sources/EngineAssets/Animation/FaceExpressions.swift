#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// Facial expressions (Roadmap 8C) are weights over a standard set of blend shape names, a subset
// of Apple's ARKit names (eyeBlinkLeft, jawOpen, mouthSmileLeft, …), which most face rigs and
// avatar exports use. A model's own shape names are matched to them loosely (case, separators and
// Left / L / _l suffixes ignored; `Face.shapeMap` for anything else), so presets work on any
// model whose shapes are named sensibly. Visemes compose from the same shapes unless the model
// has its own (`viseme_aa`, …), which then win.

/// The standard blend shape names faces are built from.
public enum FaceShape {
    public static let eyeBlinkLeft = "eyeBlinkLeft", eyeBlinkRight = "eyeBlinkRight"
    public static let eyeWideLeft = "eyeWideLeft", eyeWideRight = "eyeWideRight"
    public static let jawOpen = "jawOpen"
    public static let mouthClose = "mouthClose"
    public static let mouthSmileLeft = "mouthSmileLeft", mouthSmileRight = "mouthSmileRight"
    public static let mouthFrownLeft = "mouthFrownLeft", mouthFrownRight = "mouthFrownRight"
    public static let mouthPucker = "mouthPucker", mouthFunnel = "mouthFunnel"
    public static let mouthStretchLeft = "mouthStretchLeft", mouthStretchRight = "mouthStretchRight"
    public static let mouthRollLower = "mouthRollLower"
    public static let browInnerUp = "browInnerUp"
    public static let browDownLeft = "browDownLeft", browDownRight = "browDownRight"
    public static let browOuterUpLeft = "browOuterUpLeft", browOuterUpRight = "browOuterUpRight"

    /// Every standard name, in a stable order (the Character Builder's face rig makes all of them).
    public static let all = [
        eyeBlinkLeft, eyeBlinkRight, eyeWideLeft, eyeWideRight, jawOpen, mouthClose, mouthSmileLeft, mouthSmileRight,
        mouthFrownLeft, mouthFrownRight, mouthPucker, mouthFunnel, mouthStretchLeft, mouthStretchRight, mouthRollLower,
        browInnerUp, browDownLeft, browDownRight, browOuterUpLeft, browOuterUpRight,
    ]

    /// `name` reduced for loose matching: the part after the last "." (exporters prefix
    /// "blendShape1."), lowercased, without separators, a Left / Right suffix as l / r.
    public static func matchKey(_ name: String) -> String {
        var s = name.split(separator: ".").last.map(String.init) ?? name
        s = s.lowercased().filter { $0.isLetter || $0.isNumber }
        if s.hasSuffix("left") { s = String(s.dropLast(4)) + "l" } else if s.hasSuffix("right") { s = String(s.dropLast(5)) + "r" }
        return s
    }

    /// Other common names of the standard shapes (match keys).
    static let aliases: [String: [String]] = [
        "eyeblinkl": ["blinkl", "eyeclosedl", "eyeclosel"],
        "eyeblinkr": ["blinkr", "eyeclosedr", "eyecloser"],
        "jawopen": ["mouthopen", "jawdown", "openmouth"],
        "mouthsmilel": ["smilel"], "mouthsmiler": ["smiler"],
        "mouthfrownl": ["frownl"], "mouthfrownr": ["frownr"],
        "browinnerup": ["browsup", "browup"],
    ]
}

/// The built-in expressions and visemes, as weights over `FaceShape` names.
public enum FaceExpressions {
    /// The presets' names, in menu order.
    public static let presetNames = ["neutral", "smile", "happy", "frown", "sad", "angry", "surprised", "blink", "wink", "browsUp",
                                     "browsDown", "jawOpen", "pout"]

    /// Named expressions. `Face.expressions` adds to and overrides them.
    public static let presets: [String: [String: Float]] = [
        "neutral": [:],
        "smile": [FaceShape.mouthSmileLeft: 0.9, FaceShape.mouthSmileRight: 0.9, FaceShape.browOuterUpLeft: 0.1, FaceShape.browOuterUpRight: 0.1],
        "happy": [FaceShape.mouthSmileLeft: 1, FaceShape.mouthSmileRight: 1, FaceShape.jawOpen: 0.15, FaceShape.browOuterUpLeft: 0.25,
                  FaceShape.browOuterUpRight: 0.25],
        "frown": [FaceShape.mouthFrownLeft: 0.8, FaceShape.mouthFrownRight: 0.8, FaceShape.browDownLeft: 0.5, FaceShape.browDownRight: 0.5],
        "sad": [FaceShape.mouthFrownLeft: 0.6, FaceShape.mouthFrownRight: 0.6, FaceShape.browInnerUp: 0.85, FaceShape.eyeBlinkLeft: 0.15,
                FaceShape.eyeBlinkRight: 0.15],
        "angry": [FaceShape.browDownLeft: 1, FaceShape.browDownRight: 1, FaceShape.mouthFrownLeft: 0.4, FaceShape.mouthFrownRight: 0.4,
                  FaceShape.mouthStretchLeft: 0.3, FaceShape.mouthStretchRight: 0.3, FaceShape.eyeBlinkLeft: 0.2, FaceShape.eyeBlinkRight: 0.2],
        "surprised": [FaceShape.browInnerUp: 1, FaceShape.browOuterUpLeft: 1, FaceShape.browOuterUpRight: 1, FaceShape.eyeWideLeft: 1,
                      FaceShape.eyeWideRight: 1, FaceShape.jawOpen: 0.45, FaceShape.mouthFunnel: 0.2],
        "blink": [FaceShape.eyeBlinkLeft: 1, FaceShape.eyeBlinkRight: 1],
        "wink": [FaceShape.eyeBlinkLeft: 1, FaceShape.mouthSmileLeft: 0.4],
        "browsUp": [FaceShape.browInnerUp: 1, FaceShape.browOuterUpLeft: 1, FaceShape.browOuterUpRight: 1],
        "browsDown": [FaceShape.browDownLeft: 1, FaceShape.browDownRight: 1],
        "jawOpen": [FaceShape.jawOpen: 1],
        "pout": [FaceShape.mouthPucker: 1],
    ]

    /// The built-in expression names, sorted.
    public static var names: [String] { presets.keys.sorted() }

    /// Each viseme composed from standard shapes, for models without `viseme_` shapes.
    public static let visemes: [Viseme: [String: Float]] = [
        .sil: [:],
        .PP: [FaceShape.mouthClose: 0.6, FaceShape.mouthPucker: 0.15],
        .FF: [FaceShape.jawOpen: 0.1, FaceShape.mouthRollLower: 0.7, FaceShape.mouthStretchLeft: 0.2, FaceShape.mouthStretchRight: 0.2],
        .TH: [FaceShape.jawOpen: 0.2, FaceShape.mouthStretchLeft: 0.2, FaceShape.mouthStretchRight: 0.2],
        .DD: [FaceShape.jawOpen: 0.25, FaceShape.mouthStretchLeft: 0.3, FaceShape.mouthStretchRight: 0.3],
        .kk: [FaceShape.jawOpen: 0.3, FaceShape.mouthStretchLeft: 0.2, FaceShape.mouthStretchRight: 0.2],
        .CH: [FaceShape.jawOpen: 0.2, FaceShape.mouthFunnel: 0.5, FaceShape.mouthPucker: 0.2],
        .SS: [FaceShape.jawOpen: 0.1, FaceShape.mouthStretchLeft: 0.5, FaceShape.mouthStretchRight: 0.5],
        .nn: [FaceShape.jawOpen: 0.2, FaceShape.mouthStretchLeft: 0.2, FaceShape.mouthStretchRight: 0.2],
        .RR: [FaceShape.jawOpen: 0.2, FaceShape.mouthFunnel: 0.3, FaceShape.mouthPucker: 0.3],
        .aa: [FaceShape.jawOpen: 0.7],
        .E: [FaceShape.jawOpen: 0.4, FaceShape.mouthStretchLeft: 0.6, FaceShape.mouthStretchRight: 0.6],
        .I: [FaceShape.jawOpen: 0.25, FaceShape.mouthStretchLeft: 0.7, FaceShape.mouthStretchRight: 0.7, FaceShape.mouthSmileLeft: 0.2,
             FaceShape.mouthSmileRight: 0.2],
        .O: [FaceShape.jawOpen: 0.5, FaceShape.mouthFunnel: 0.7],
        .U: [FaceShape.jawOpen: 0.2, FaceShape.mouthPucker: 0.9],
    ]

    /// The weights of expression `name` (`custom` first, then the presets; nil when unknown).
    public static func weights(_ name: String, custom: [String: [String: Float]] = [:]) -> [String: Float]? {
        if let own = custom[name] { return own }
        if let preset = presets[name] { return preset }
        let key = name.lowercased()
        return custom.first { $0.key.lowercased() == key }?.value ?? presets.first { $0.key.lowercased() == key }?.value
    }
}

/// Maps names (standard, viseme or the model's own) to one mesh's morph target names.
public struct FaceShapeMatcher: Sendable {
    /// The mesh's target names.
    public let names: [String]
    private var byKey: [String: String] = [:]

    public init(names: [String], shapeMap: [String: String] = [:]) {
        self.names = names
        let own = Set(names)
        exact = own
        var keys: [String: String] = [:]
        for name in names where keys[FaceShape.matchKey(name)] == nil { keys[FaceShape.matchKey(name)] = name }
        for (standard, aliasList) in FaceShape.aliases where keys[standard] == nil {
            for alias in aliasList {
                if let hit = keys[alias] { keys[standard] = hit; break }
            }
        }
        for (from, to) in shapeMap where own.contains(to) { keys[FaceShape.matchKey(from)] = to }
        byKey = keys
    }

    private let exact: Set<String>

    /// The mesh's target for `name`: the same name, else a loose match (nil when it has none).
    public func target(for name: String) -> String? {
        exact.contains(name) ? name : byKey[FaceShape.matchKey(name)]
    }

    /// The mesh's own shape for `viseme` (`viseme_aa`, `aa`, …), if it has one.
    public func target(for viseme: Viseme) -> String? {
        guard viseme != .sil else { return byKey["visemesil"] }
        return byKey["viseme" + viseme.rawValue.lowercased()]
    }
}
