#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene

// Cloth (Roadmap 6A): what a `.cloth` file holds. `ClothSimulation` (ClothSolver.swift) is the
// position-based solver; EngineAssets builds the cloth's mesh (`ClothGarment`), binds it to a
// skinned or rigid mesh (`ClothBinding`) and runs every `Cloth` component (ClothSystem.swift).
//
// ```json
// {
//   "shape": "panel", "size": [1.6, 1], "segments": [24, 15], "pin": "left",
//   "mass": 0.2, "stretch": 0.95, "bend": 0.1, "damping": 0.02, "drag": 1, "lift": 0.4, "wind": 1.2,
//   "color": [0.75, 0.12, 0.1]
// }
// ```
//
// Distances are meters, `mass` kg per square meter, colors display (sRGB) values 0...1.
// Stiffnesses are 0...1 on a log scale of XPBD compliance (`ClothParameters`), so they mean the
// same at any resolution and step.

/// What cloth is made of: a generated sheet, or the mesh of the entity it is put on.
public enum ClothShape: String, Codable, CaseIterable, Sendable {
    /// A flat sheet `size.x` wide and `size.y` tall in XY (flags, banners, curtains), top edge at y = 0.
    case panel
    /// A sheet hanging from the shoulders down the back, wider at the hem by `flare` (on a character
    /// it is fitted to the rig).
    case cape
    /// A cone around the hips falling `size.y`, its waist `size.x` around and its hem wider by `flare`.
    case skirt
    /// The mesh of the entity the cloth is put on (its `MeshRenderer`'s, skinned or not).
    case mesh
}

/// Which particles are held (pinned) and follow the entity, a bone or the skinned mesh.
public enum ClothPin: String, Codable, CaseIterable, Sendable {
    /// The highest row (and those within `pinDepth` below it): banners, capes, skirts.
    case top
    /// The column with the lowest x (and those within `pinDepth`): a flag on a pole.
    case left
    /// The column with the highest x.
    case right
    /// The two top corners only: a sheet on a line.
    case corners
    /// Vertices whose vertex paint channel `pinPaint` is at least 0.5 (`mesh` shape).
    case paint
    /// Nothing: the cloth falls freely (it still collides).
    case none
}

/// A sphere (`end` nil) or capsule (from `center` to `end`) cloth keeps out of. On a character
/// `bone` names the bone it rides (positions in that bone's space); elsewhere it is in the cloth
/// entity's space.
public struct ClothColliderShape: Codable, Equatable, Sendable {
    public var bone: String
    public var center: Vec3
    public var radius: Float
    public var end: Vec3?

    public init(bone: String = "", center: Vec3 = .zero, radius: Float = 0.1, end: Vec3? = nil) {
        self.bone = bone
        self.center = center
        self.radius = radius
        self.end = end
    }

    private enum CodingKeys: String, CodingKey { case bone, center, radius, end }

    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = ClothColliderShape()
        self.init(bone: try c.cloth(.bone, d.bone), center: try c.cloth(.center, d.center), radius: try c.cloth(.radius, d.radius),
                  end: try c.decodeIfPresent(Vec3.self, forKey: .end))
    }
}

/// The contents of a `.cloth` file. Every key is optional.
public struct ClothProfile: Codable, Equatable, Sendable {
    public var shape: ClothShape
    /// Width and length in meters (skirt: waist circumference and length).
    public var size: Vec2
    /// Quads across and down (each 1...64).
    public var segments: SIMD2<Int>
    /// How much wider the hem is than the top (capes and skirts), 0...2.
    public var flare: Float
    public var pin: ClothPin
    /// Meters below the pinned edge that are held too (a stiff hem at the pole or collar).
    public var pinDepth: Float
    /// The vertex paint channel ("r", "g", "b" or "a") `pin: paint` reads.
    public var pinPaint: String
    /// The bone a cape's or skirt's pinned edge follows on a character ("": chest for capes, hips for skirts).
    public var bone: String
    /// kg per square meter (cotton ~0.15, canvas ~0.35, leather ~0.8).
    public var mass: Float
    /// 0 stretchy as rubber, 1 doesn't stretch.
    public var stretch: Float
    /// 0 limp silk, 1 stiff card.
    public var bend: Float
    /// Long-range attachments: how far (x the rest distance along the cloth) a particle may get
    /// from its nearest pinned particle; 0 turns them off. 1.02-1.1 keeps long capes from stretching.
    public var tether: Float
    /// Skinned cloth only: meters a particle may move from where the skinned mesh puts it (0: no limit).
    public var maxDistance: Float
    /// 0...1: how quickly motion dies out (on top of the air's drag).
    public var damping: Float
    /// Air drag against the cloth's surface (0 none, 1 typical).
    public var drag: Float
    /// Air lift across the cloth (what makes flags ripple), 0...2.
    public var lift: Float
    /// Scales the scene's wind (and weather's) on this cloth, 0 still.
    public var wind: Float
    /// Scales gravity (1 Earth).
    public var gravity: Float
    /// Meters kept between the cloth and colliders (half the cloth's thickness).
    public var thickness: Float
    /// 0...1: how much the cloth sticks instead of sliding where it touches a collider.
    public var friction: Float
    /// Solver substeps per fixed step (1...32; more is stiffer and steadier).
    public var substeps: Int
    /// Keep the cloth from passing through itself (costs a grid query per particle).
    public var selfCollision: Bool
    /// Collide with `colliders` and character capsules and sphere / capsule colliders nearby.
    public var collide: Bool
    public var colliders: [ClothColliderShape]
    /// A floor at this world height (nil: none).
    public var floor: Float?
    /// Display (sRGB) color of the generated mesh's material.
    public var color: Vec3
    public var roughness: Float
    /// An image (path under `Assets/` or "asset:<id>") for the generated material.
    public var texture: String

    public init(shape: ClothShape = .panel, size: Vec2 = Vec2(1.5, 1), segments: SIMD2<Int> = SIMD2(20, 14), flare: Float = 0,
                pin: ClothPin = .top, pinDepth: Float = 0, pinPaint: String = "r", bone: String = "", mass: Float = 0.25,
                stretch: Float = 0.95, bend: Float = 0.2, tether: Float = 1.05, maxDistance: Float = 0, damping: Float = 0.05,
                drag: Float = 1, lift: Float = 0.3, wind: Float = 1, gravity: Float = 1, thickness: Float = 0.01, friction: Float = 0.3,
                substeps: Int = 8, selfCollision: Bool = false, collide: Bool = true, colliders: [ClothColliderShape] = [],
                floor: Float? = nil, color: Vec3 = Vec3(0.6, 0.6, 0.62), roughness: Float = 0.85, texture: String = "") {
        self.shape = shape
        self.size = size
        self.segments = segments
        self.flare = flare
        self.pin = pin
        self.pinDepth = pinDepth
        self.pinPaint = pinPaint
        self.bone = bone
        self.mass = mass
        self.stretch = stretch
        self.bend = bend
        self.tether = tether
        self.maxDistance = maxDistance
        self.damping = damping
        self.drag = drag
        self.lift = lift
        self.wind = wind
        self.gravity = gravity
        self.thickness = thickness
        self.friction = friction
        self.substeps = substeps
        self.selfCollision = selfCollision
        self.collide = collide
        self.colliders = colliders
        self.floor = floor
        self.color = color
        self.roughness = roughness
        self.texture = texture
    }

    private enum CodingKeys: String, CodingKey {
        case shape, size, segments, flare, pin, pinDepth, pinPaint, bone, mass, stretch, bend, tether, maxDistance, damping, drag, lift
        case wind, gravity, thickness, friction, substeps, selfCollision, collide, colliders, floor, color, roughness, texture
    }

    /// Every key is optional; `segments` may be one number (both ways).
    public init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = ClothProfile()
        var segments = d.segments
        if let pair = try? c.decodeIfPresent([Int].self, forKey: .segments), pair.count >= 2 {
            segments = SIMD2(pair[0], pair[1])
        } else if let one = try? c.decodeIfPresent(Int.self, forKey: .segments) {
            segments = SIMD2(one, one)
        }
        self.init(shape: try c.cloth(.shape, d.shape), size: try c.cloth(.size, d.size), segments: segments, flare: try c.cloth(.flare, d.flare),
                  pin: try c.cloth(.pin, d.pin), pinDepth: try c.cloth(.pinDepth, d.pinDepth), pinPaint: try c.cloth(.pinPaint, d.pinPaint),
                  bone: try c.cloth(.bone, d.bone), mass: try c.cloth(.mass, d.mass), stretch: try c.cloth(.stretch, d.stretch),
                  bend: try c.cloth(.bend, d.bend), tether: try c.cloth(.tether, d.tether), maxDistance: try c.cloth(.maxDistance, d.maxDistance),
                  damping: try c.cloth(.damping, d.damping), drag: try c.cloth(.drag, d.drag), lift: try c.cloth(.lift, d.lift),
                  wind: try c.cloth(.wind, d.wind), gravity: try c.cloth(.gravity, d.gravity), thickness: try c.cloth(.thickness, d.thickness),
                  friction: try c.cloth(.friction, d.friction), substeps: try c.cloth(.substeps, d.substeps),
                  selfCollision: try c.cloth(.selfCollision, d.selfCollision), collide: try c.cloth(.collide, d.collide),
                  colliders: try c.cloth(.colliders, d.colliders), floor: try c.decodeIfPresent(Float.self, forKey: .floor),
                  color: try c.cloth(.color, d.color), roughness: try c.cloth(.roughness, d.roughness), texture: try c.cloth(.texture, d.texture))
    }

    public func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(shape, forKey: .shape)
        try c.encode(size, forKey: .size)
        try c.encode([segments.x, segments.y], forKey: .segments)
        try c.encode(flare, forKey: .flare)
        try c.encode(pin, forKey: .pin)
        try c.encode(pinDepth, forKey: .pinDepth)
        try c.encode(pinPaint, forKey: .pinPaint)
        try c.encode(bone, forKey: .bone)
        try c.encode(mass, forKey: .mass)
        try c.encode(stretch, forKey: .stretch)
        try c.encode(bend, forKey: .bend)
        try c.encode(tether, forKey: .tether)
        try c.encode(maxDistance, forKey: .maxDistance)
        try c.encode(damping, forKey: .damping)
        try c.encode(drag, forKey: .drag)
        try c.encode(lift, forKey: .lift)
        try c.encode(wind, forKey: .wind)
        try c.encode(gravity, forKey: .gravity)
        try c.encode(thickness, forKey: .thickness)
        try c.encode(friction, forKey: .friction)
        try c.encode(substeps, forKey: .substeps)
        try c.encode(selfCollision, forKey: .selfCollision)
        try c.encode(collide, forKey: .collide)
        try c.encode(colliders, forKey: .colliders)
        try c.encodeIfPresent(floor, forKey: .floor)
        try c.encode(color, forKey: .color)
        try c.encode(roughness, forKey: .roughness)
        try c.encode(texture, forKey: .texture)
    }

    public func fileData() throws -> Data { try AssetJSON.encode(self) }

    public static func decode(_ data: Data) throws -> ClothProfile { try AssetJSON.decoder().decode(ClothProfile.self, from: data) }

    public static var fieldHints: [String: FieldHints] {
        ["shape": FieldHints(tooltip: "panel: flags, banners; cape: from the shoulders; skirt: around the hips; mesh: the entity's own mesh"),
         "size": FieldHints(tooltip: "Width and length in meters (skirt: waist circumference and length)"),
         "segments": FieldHints(tooltip: "Quads across and down (more: finer folds, slower)"),
         "flare": FieldHints(range: 0...2, step: 0.05, tooltip: "How much wider the hem is than the top (capes, skirts)"),
         "pin": FieldHints(tooltip: "What is held: top edge, left / right column, the two top corners, vertex paint or nothing"),
         "pinDepth": FieldHints(range: 0...1, step: 0.005, tooltip: "Meters below the pinned edge also held"),
         "pinPaint": FieldHints(tooltip: "Vertex paint channel (r, g, b, a) pin: paint reads"),
         "bone": FieldHints(tooltip: "On a character: the bone the pinned edge follows (empty: chest for capes, hips for skirts)"),
         "mass": FieldHints(range: 0.01...5, step: 0.01, tooltip: "kg per square meter (cotton 0.15, canvas 0.35, leather 0.8)"),
         "stretch": FieldHints(range: 0...1, step: 0.01, tooltip: "0 stretchy, 1 doesn't stretch"),
         "bend": FieldHints(range: 0...1, step: 0.01, tooltip: "0 limp silk, 1 stiff card"),
         "tether": FieldHints(range: 0...2, step: 0.01, tooltip: "Max stretch from the pins along the cloth (1.05: 5%; 0 off)"),
         "maxDistance": FieldHints(range: 0...2, step: 0.01, tooltip: "Skinned cloth: meters a point may leave the skinned pose (0: no limit)"),
         "damping": FieldHints(range: 0...1, step: 0.01, tooltip: "How quickly motion dies out"),
         "drag": FieldHints(range: 0...4, step: 0.05, tooltip: "Air drag on the surface"),
         "lift": FieldHints(range: 0...2, step: 0.05, tooltip: "Air lift across the surface (ripples)"),
         "wind": FieldHints(range: 0...4, step: 0.05, tooltip: "Scales the scene's wind on this cloth"),
         "gravity": FieldHints(range: 0...4, step: 0.05, tooltip: "Scales gravity"),
         "thickness": FieldHints(range: 0.001...0.1, step: 0.001, tooltip: "Meters kept from colliders"),
         "friction": FieldHints(range: 0...1, step: 0.01, tooltip: "Sticks instead of sliding on colliders"),
         "substeps": FieldHints(range: 1...32, step: 1, tooltip: "Solver substeps per fixed step"),
         "selfCollision": FieldHints(tooltip: "Keep the cloth from passing through itself"),
         "collide": FieldHints(tooltip: "Collide with colliders and characters"),
         "color": FieldHints(color: true, srgb: true, tooltip: "Color of the generated cloth"),
         "roughness": FieldHints(range: 0...1, step: 0.01),
         "texture": FieldHints(tooltip: "An image for the generated cloth's material"),
         "colliders": FieldHints(hidden: true), "floor": FieldHints(hidden: true)]
    }

    /// The display color as linear RGB.
    public var linearColor: Vec3 {
        func c(_ x: Float) -> Float {
            let x = min(max(x.isFinite ? x : 0, 0), 1)
            return x <= 0.04045 ? x / 12.92 : powf((x + 0.055) / 1.055, 2.4)
        }
        return Vec3(c(color.x), c(color.y), c(color.z))
    }

    /// `segments` limited to 1...64 each way.
    public var clampedSegments: SIMD2<Int> { SIMD2(min(max(segments.x, 1), 64), min(max(segments.y, 1), 64)) }

    /// `size` limited to 0.05...50 m each way.
    public var clampedSize: Vec2 {
        func c(_ x: Float, _ d: Float) -> Float { x.isFinite ? min(max(x, 0.05), 50) : d }
        return Vec2(c(size.x, 1.5), c(size.y, 1))
    }

    /// Problems with the profile on its own (warnings; nothing here stops it importing).
    public func validationWarnings() -> [String] {
        var out: [String] = []
        func range(_ name: String, _ value: Float, _ r: ClosedRange<Float>) {
            if !value.isFinite || !r.contains(value) { out.append("\(name) \(value) is outside \(r.lowerBound)...\(r.upperBound); it is clamped") }
        }
        range("size.x", size.x, 0.05...50)
        range("size.y", size.y, 0.05...50)
        if segments.x < 1 || segments.x > 64 || segments.y < 1 || segments.y > 64 {
            out.append("segments [\(segments.x), \(segments.y)] are outside 1...64; they are clamped")
        }
        range("flare", flare, 0...2)
        range("pinDepth", pinDepth, 0...10)
        range("mass", mass, 0.01...5)
        for (name, v) in [("stretch", stretch), ("bend", bend), ("damping", damping), ("friction", friction), ("roughness", roughness)] {
            range(name, v, 0...1)
        }
        if tether != 0 { range("tether", tether, 1...2) }
        range("maxDistance", maxDistance, 0...10)
        range("drag", drag, 0...4)
        range("lift", lift, 0...2)
        range("wind", wind, 0...10)
        range("gravity", gravity, -4...4)
        range("thickness", thickness, 0.001...0.1)
        if substeps < 1 || substeps > 32 { out.append("substeps \(substeps) is outside 1...32; it is clamped") }
        if pin == .paint && !["r", "g", "b", "a"].contains(pinPaint.lowercased()) {
            out.append("pinPaint '\(pinPaint)' isn't a channel (r, g, b or a)")
        }
        if pin == .paint && shape != .mesh { out.append("pin 'paint' reads the mesh's vertex paint; a generated \(shape.rawValue) has none, so nothing is pinned") }
        if pin == .none && tether > 0 { out.append("pin 'none' holds nothing: the cloth falls freely and tether does nothing") }
        if maxDistance > 0 && shape == .panel { out.append("maxDistance limits skinned cloth; a panel isn't skinned, so it is ignored") }
        for (i, collider) in colliders.enumerated() where !(collider.radius > 0) {
            out.append("colliders[\(i)] needs a positive radius")
        }
        let quads = clampedSegments.x * clampedSegments.y
        if quads > 2500 { out.append("\(quads) quads is a lot of cloth for the CPU (about \(quads / 900 + 1) ms a frame); fewer segments are cheaper") }
        return out
    }
}

// MARK: Presets

extension ClothProfile {
    /// The built-in cloths (`cloth.presets`, "preset:<name>").
    public static let presetNames = ["cape", "flag", "skirt", "banner"]

    /// What each preset is for.
    public static func presetSummary(_ name: String) -> String {
        switch name {
        case "cape": "A knee-length wool cape hanging from the shoulders, fitted to a character (tethered so it doesn't stretch, colliding with the body). ~400 particles, ~0.15 ms."
        case "flag": "A 1.5 x 1 m cotton flag held along its left edge on a pole, rippling in the wind. ~370 particles, ~0.12 ms."
        case "skirt": "A calf-length skirt around the hips, flaring as the legs move (colliding with the thighs and shins). ~450 particles, ~0.15 ms."
        case "banner": "A heavy 0.8 x 2 m canvas banner hanging from its top edge, swaying slowly. ~300 particles, ~0.1 ms."
        default: ""
        }
    }

    /// A ready-made cloth by name (case-insensitive); nil for an unknown name.
    public static func preset(_ name: String) -> ClothProfile? {
        switch name.lowercased().filter({ $0.isLetter }) {
        case "cape", "cloak":
            return ClothProfile(shape: .cape, size: Vec2(0.62, 1.05), segments: SIMD2(14, 22), flare: 0.6, pin: .top, pinDepth: 0.02,
                                mass: 0.45, stretch: 0.97, bend: 0.25, tether: 1.03, maxDistance: 0, damping: 0.08, drag: 1, lift: 0.2,
                                wind: 0.8, thickness: 0.015, friction: 0.4, substeps: 10, color: Vec3(0.45, 0.08, 0.1), roughness: 0.9)
        case "flag":
            return ClothProfile(shape: .panel, size: Vec2(1.5, 1), segments: SIMD2(24, 15), pin: .left, mass: 0.15, stretch: 0.97,
                                bend: 0.05, tether: 1.05, damping: 0.02, drag: 1, lift: 0.5, wind: 1.3, thickness: 0.005, substeps: 12,
                                color: Vec3(0.82, 0.16, 0.12), roughness: 0.8)
        case "skirt":
            return ClothProfile(shape: .skirt, size: Vec2(0.85, 0.62), segments: SIMD2(28, 14), flare: 0.9, pin: .top, pinDepth: 0.01,
                                mass: 0.3, stretch: 0.96, bend: 0.15, tether: 1.04, maxDistance: 0.35, damping: 0.08, drag: 0.8, lift: 0.1,
                                wind: 0.5, thickness: 0.015, friction: 0.3, substeps: 10, color: Vec3(0.18, 0.25, 0.5), roughness: 0.85)
        case "banner":
            return ClothProfile(shape: .panel, size: Vec2(0.8, 2), segments: SIMD2(12, 24), pin: .top, mass: 0.4, stretch: 0.97,
                                bend: 0.3, tether: 1.03, damping: 0.06, drag: 1.2, lift: 0.2, wind: 0.7, thickness: 0.006,
                                color: Vec3(0.12, 0.2, 0.42), roughness: 0.9)
        default:
            return nil
        }
    }
}

extension KeyedDecodingContainer {
    func cloth<T: Decodable>(_ key: Key, _ fallback: T) throws -> T { try decodeIfPresent(T.self, forKey: key) ?? fallback }
}
