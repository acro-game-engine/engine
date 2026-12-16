#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// Gesture recognition over `Input.touches` (Roadmap 14C): taps, double taps, long presses,
// swipes, one-finger drags and two-finger pinch / rotate. `Input` runs a `TouchGestureRecognizer`
// at the end of every frame's events over the touches no virtual control or UI widget claimed
// (`Input.claimTouch`), and games read the result as `Input.gestures`, or bind actions to it
// (`InputSource.touch`, `DeltaBinding.pinch` / `.rotate` / `.touchDrag`).
//
// ```swift
// for event in engine.input.gestures.events where event.kind == .doubleTap { zoomIn(at: event.position) }
// if let pinch = engine.input.gestures.pinch { cameraDistance /= pinch.scaleDelta }
// ```
//
// Positions are window points, origin at the top-left (like `Input.touches`). A double tap's
// first tap is also reported as a tap (no delay waiting for a second one); games that need the
// two to exclude each other wait `doubleTapInterval` themselves.

/// What a discrete gesture was.
public enum TouchGestureKind: String, Hashable, Sendable, Codable, CaseIterable {
    /// A quick touch and release that barely moved.
    case tap
    /// A second tap soon after and near the first (the second tap also counts as `tap`).
    case doubleTap
    /// A touch held still for `longPressDuration` (reported once, when the time is reached).
    case longPress
    /// A quick flick: far enough, fast enough (see `direction`).
    case swipe
}

/// The way a swipe went, on screen.
public enum SwipeDirection: String, Hashable, Sendable, Codable, CaseIterable {
    case up, down, left, right

    /// The direction of the larger component of `delta` (window points, y down).
    public init(delta: Vec2) {
        if abs(delta.x) >= abs(delta.y) {
            self = delta.x < 0 ? .left : .right
        } else {
            self = delta.y < 0 ? .up : .down
        }
    }
}

/// A gesture recognized this frame.
public struct TouchGestureEvent: Hashable, Sendable {
    public var kind: TouchGestureKind
    /// Where it ended (a long press: where the finger is).
    public var position: Vec2
    /// Where the touch went down.
    public var startPosition: Vec2
    /// A swipe's direction; nil for the others.
    public var direction: SwipeDirection?
    /// The touch that made it.
    public var touchID: Int

    public init(kind: TouchGestureKind, position: Vec2, startPosition: Vec2? = nil, direction: SwipeDirection? = nil, touchID: Int = 0) {
        self.kind = kind
        self.position = position
        self.startPosition = startPosition ?? position
        self.direction = direction
        self.touchID = touchID
    }
}

/// A one-finger drag (pan) in progress, or ending this frame.
public struct TouchDrag: Hashable, Sendable {
    public var touchID: Int
    public var position: Vec2
    public var startPosition: Vec2
    /// Movement this frame, points (y down).
    public var delta: Vec2
    /// `began` the frame the finger moved past the drag threshold, then `moved` / `stationary`,
    /// `ended` or `cancelled` the frame it lifted.
    public var phase: TouchPhase

    /// Movement since the touch went down.
    public var translation: Vec2 { position - startPosition }
}

/// Two fingers on the screen: pinch (scale) and twist (rotation) together.
public struct TouchPinch: Hashable, Sendable {
    /// The two touches (lowest ids first).
    public var touchIDs: [Int]
    /// The point between the fingers.
    public var center: Vec2
    /// The center's movement this frame (two-finger pan), points (y down).
    public var centerDelta: Vec2
    /// Finger distance now / when the second finger went down (above 1: spread apart).
    public var scale: Float
    /// Finger distance now / last frame (multiply a zoom by it).
    public var scaleDelta: Float
    /// Radians the fingers turned since the second finger went down; positive is clockwise on
    /// screen.
    public var rotation: Float
    /// Radians turned this frame, clockwise positive.
    public var rotationDelta: Float
    /// `began` the first frame, then `moved` / `stationary`, `ended` when a finger lifted.
    public var phase: TouchPhase
}

/// What the recognizer saw this frame (`Input.gestures`).
public struct TouchGestures: Hashable, Sendable {
    /// Taps, double taps, long presses and swipes recognized this frame, in order.
    public var events: [TouchGestureEvent] = []
    /// The one-finger drag, if one is going on (or ended this frame).
    public var drag: TouchDrag?
    /// The two-finger pinch / rotate, if one is going on (or ended this frame).
    public var pinch: TouchPinch?
    /// Touches held past `longPressDuration` without moving (they stay listed until they lift).
    public var longPresses: [TouchGestureEvent] = []

    public init() {}

    /// Whether `kind` was recognized this frame (and, given, `where`: inside it).
    public func contains(_ kind: TouchGestureKind, direction: SwipeDirection? = nil, where inside: ((Vec2) -> Bool)? = nil) -> Bool {
        events.contains { $0.kind == kind && (direction == nil || $0.direction == direction) && (inside?($0.startPosition) ?? true) }
    }
}

/// Thresholds of the recognizer. Distances are window points, times seconds.
public struct TouchGestureSettings: Hashable, Sendable, Codable {
    /// Longest touch that still counts as a tap.
    public var tapMaxDuration: Double = 0.3
    /// How far a finger may move and still tap or long-press (also the drag threshold).
    public var slop: Float = 10
    /// Most time between two taps of a double tap (release to release).
    public var doubleTapInterval: Double = 0.3
    /// Furthest two taps of a double tap may be apart.
    public var doubleTapDistance: Float = 40
    /// How long a still finger must be held for a long press.
    public var longPressDuration: Double = 0.5
    /// Shortest swipe.
    public var swipeMinDistance: Float = 50
    /// Longest swipe (slower is a drag).
    public var swipeMaxDuration: Double = 0.5

    public init() {}
}

/// Turns touches into gestures, one frame at a time. `Input` runs one; tests and custom input
/// layers can run their own: call `update(touches:now:)` with each frame's touches.
public struct TouchGestureRecognizer: Sendable {
    public var settings = TouchGestureSettings()
    /// This frame's gestures (the result of the last `update`).
    public private(set) var current = TouchGestures()

    private struct Tracked: Sendable {
        var start: Vec2
        var startTime: Double
        var maxDistance: Float = 0
        /// Another finger was down at some point while this one was: no tap, swipe, long press or drag.
        var multi = false
        var longPressed = false
        var dragging = false
    }

    private var tracked: [Int: Tracked] = [:]
    private var lastUpdate: Double?
    private var lastTap: (position: Vec2, time: Double)?
    private var pinchState: (ids: [Int], startDistance: Float, lastDistance: Float, startAngle: Float, lastAngle: Float, lastCenter: Vec2)?

    public init(settings: TouchGestureSettings = TouchGestureSettings()) {
        self.settings = settings
    }

    /// Forgets every touch in progress (touches were cancelled or the input was reset).
    public mutating func reset() {
        tracked.removeAll()
        lastUpdate = nil
        lastTap = nil
        pinchState = nil
        current = TouchGestures()
    }

    /// Recognizes this frame's gestures from `touches` (the frame's `Input.touches`, without the
    /// claimed ones) at time `now` (seconds, the clock the touches' `startTime` uses).
    public mutating func update(touches: [Touch], now: Double) {
        var result = TouchGestures()
        let live = touches.filter { !$0.phase.isFinished }
        // Forget touches that are gone without an end we saw (claimed meanwhile, or dropped).
        let ids = Set(touches.map(\.id))
        tracked = tracked.filter { ids.contains($0.key) }

        for touch in touches {
            if tracked[touch.id] == nil {
                // Seen first now: it began this frame, or was claimed until now and then let go
                // (that one can't make a gesture of its own).
                let seenBefore = lastUpdate.map { touch.startTime <= $0 } ?? false
                tracked[touch.id] = Tracked(start: touch.startPosition, startTime: touch.startTime, multi: seenBefore)
            }
            var t = tracked[touch.id]!
            // Two fingers make a pinch, not a tap or drag. A finger that only went down this frame
            // doesn't spoil one already down yet: a virtual stick or a widget may still take it
            // (claims count from the next frame).
            if touches.contains(where: { $0.id != touch.id && !$0.phase.isFinished && (touch.phase == .began || $0.phase != .began) }) {
                t.multi = true
            }
            let distance = Self.length(touch.position - t.start)
            t.maxDistance = max(t.maxDistance, distance)
            let held = now - t.startTime

            if !t.multi {
                // Long press: held still long enough.
                if !t.longPressed, !t.dragging, touch.phase != .cancelled, t.maxDistance <= settings.slop, held >= settings.longPressDuration {
                    t.longPressed = true
                    result.events.append(TouchGestureEvent(kind: .longPress, position: touch.position, startPosition: t.start, touchID: touch.id))
                }
                if t.longPressed, !touch.phase.isFinished {
                    result.longPresses.append(TouchGestureEvent(kind: .longPress, position: touch.position, startPosition: t.start, touchID: touch.id))
                }
                // Drag: moved past the slop.
                if t.maxDistance > settings.slop {
                    let phase: TouchPhase = !t.dragging ? (touch.phase.isFinished ? touch.phase : .began) : touch.phase
                    t.dragging = true
                    if result.drag == nil {
                        result.drag = TouchDrag(touchID: touch.id, position: touch.position, startPosition: t.start, delta: touch.delta, phase: phase)
                    }
                }
                if touch.phase == .ended {
                    if !t.longPressed, held <= settings.tapMaxDuration, t.maxDistance <= settings.slop {
                        result.events.append(TouchGestureEvent(kind: .tap, position: touch.position, startPosition: t.start, touchID: touch.id))
                        if let last = lastTap, now - last.time <= settings.doubleTapInterval,
                           Self.length(touch.position - last.position) <= settings.doubleTapDistance {
                            result.events.append(TouchGestureEvent(kind: .doubleTap, position: touch.position, startPosition: t.start, touchID: touch.id))
                            lastTap = nil  // a third tap starts over
                        } else {
                            lastTap = (touch.position, now)
                        }
                    } else if !t.longPressed, held <= settings.swipeMaxDuration, distance >= settings.swipeMinDistance {
                        let delta = touch.position - t.start
                        result.events.append(TouchGestureEvent(kind: .swipe, position: touch.position, startPosition: t.start,
                                                               direction: SwipeDirection(delta: delta), touchID: touch.id))
                    }
                }
            }
            tracked[touch.id] = touch.phase.isFinished ? nil : t
        }

        // Pinch and rotate: the first two touches (by id) while at least two are down.
        let pair = touches.sorted { $0.id < $1.id }
        let livePair = live.sorted { $0.id < $1.id }
        if livePair.count >= 2 {
            let a = livePair[0], b = livePair[1]
            let distance = max(Self.length(b.position - a.position), 0.001)
            let angle = Self.angle(b.position - a.position)
            let center = (a.position + b.position) / 2
            if let state = pinchState, state.ids == [a.id, b.id] {
                let delta = Self.wrapped(angle - state.lastAngle)
                let rotation = Self.wrapped(angle - state.startAngle)
                let phase: TouchPhase = (a.delta == .zero && b.delta == .zero) ? .stationary : .moved
                result.pinch = TouchPinch(touchIDs: [a.id, b.id], center: center, centerDelta: center - state.lastCenter,
                                          scale: distance / state.startDistance, scaleDelta: distance / state.lastDistance,
                                          rotation: rotation, rotationDelta: delta, phase: phase)
                pinchState = ([a.id, b.id], state.startDistance, distance, state.startAngle, angle, center)
            } else {
                // A new pair starts measuring from here (no jump when a third finger swaps in).
                pinchState = ([a.id, b.id], distance, distance, angle, angle, center)
                result.pinch = TouchPinch(touchIDs: [a.id, b.id], center: center, centerDelta: .zero, scale: 1, scaleDelta: 1,
                                          rotation: 0, rotationDelta: 0, phase: .began)
            }
        } else if let state = pinchState {
            // A finger of the pair lifted this frame: report the end once, measured where they let go.
            let ended = pair.filter { state.ids.contains($0.id) }
            if ended.count == 2 {
                let a = ended[0], b = ended[1]
                let distance = max(Self.length(b.position - a.position), 0.001)
                let angle = Self.angle(b.position - a.position)
                let center = (a.position + b.position) / 2
                let phase: TouchPhase = ended.contains { $0.phase == .cancelled } ? .cancelled : .ended
                result.pinch = TouchPinch(touchIDs: state.ids, center: center, centerDelta: center - state.lastCenter,
                                          scale: distance / state.startDistance, scaleDelta: distance / state.lastDistance,
                                          rotation: Self.wrapped(angle - state.startAngle), rotationDelta: Self.wrapped(angle - state.lastAngle),
                                          phase: phase)
            }
            pinchState = nil
        }
        current = result
        lastUpdate = now
    }

    static func length(_ v: Vec2) -> Float { (v.x * v.x + v.y * v.y).squareRoot() }

    /// Screen angle of `v` (y down), so a positive change turns clockwise as seen.
    static func angle(_ v: Vec2) -> Float { atan2f(v.y, v.x) }

    /// `a` brought into -π...π.
    static func wrapped(_ a: Float) -> Float {
        var a = a
        while a > .pi { a -= 2 * .pi }
        while a < -.pi { a += 2 * .pi }
        return a
    }
}

/// A part of the screen, as fractions of its size (0...1, origin at the top-left), for touch
/// bindings that only count where they start ("tap in the right half").
///
/// Encodes as a preset name ("full", "left", "right", "top", "bottom", "topLeft", "topRight",
/// "bottomLeft", "bottomRight") or as "x,y,width,height".
public struct TouchRegion: Hashable, Sendable, Codable, CustomStringConvertible {
    public var x: Float
    public var y: Float
    public var width: Float
    public var height: Float

    public init(x: Float, y: Float, width: Float, height: Float) {
        self.x = x
        self.y = y
        self.width = width
        self.height = height
    }

    public static let full = TouchRegion(x: 0, y: 0, width: 1, height: 1)
    public static let left = TouchRegion(x: 0, y: 0, width: 0.5, height: 1)
    public static let right = TouchRegion(x: 0.5, y: 0, width: 0.5, height: 1)
    public static let top = TouchRegion(x: 0, y: 0, width: 1, height: 0.5)
    public static let bottom = TouchRegion(x: 0, y: 0.5, width: 1, height: 0.5)
    public static let topLeft = TouchRegion(x: 0, y: 0, width: 0.5, height: 0.5)
    public static let topRight = TouchRegion(x: 0.5, y: 0, width: 0.5, height: 0.5)
    public static let bottomLeft = TouchRegion(x: 0, y: 0.5, width: 0.5, height: 0.5)
    public static let bottomRight = TouchRegion(x: 0.5, y: 0.5, width: 0.5, height: 0.5)

    static let presets: [(String, TouchRegion)] = [
        ("full", .full), ("left", .left), ("right", .right), ("top", .top), ("bottom", .bottom),
        ("topLeft", .topLeft), ("topRight", .topRight), ("bottomLeft", .bottomLeft), ("bottomRight", .bottomRight),
    ]

    /// Whether `point` (window points) is inside, on a screen of `screenSize` points. A zero
    /// screen size (unknown) counts everything as inside.
    public func contains(_ point: Vec2, screenSize: Vec2) -> Bool {
        guard screenSize.x > 0, screenSize.y > 0 else { return true }
        let u = point.x / screenSize.x, v = point.y / screenSize.y
        return u >= x && u <= x + width && v >= y && v <= y + height
    }

    /// The preset's name, or "x,y,width,height".
    public var description: String {
        if let preset = Self.presets.first(where: { $0.1 == self }) { return preset.0 }
        return [x, y, width, height].map { Self.number($0) }.joined(separator: ",")
    }

    private static func number(_ f: Float) -> String {
        f == f.rounded() ? String(Int(f)) : String(f)
    }

    /// A preset name or "x,y,width,height".
    public init?(parsing text: String) {
        if let preset = Self.presets.first(where: { $0.0 == text }) {
            self = preset.1
            return
        }
        let parts = text.split(separator: ",").compactMap { Float($0.trimmingCharacters(in: .whitespaces)) }
        guard parts.count == 4 else { return nil }
        self.init(x: parts[0], y: parts[1], width: parts[2], height: parts[3])
    }

    public init(from decoder: Decoder) throws {
        let text = try decoder.singleValueContainer().decode(String.self)
        guard let region = TouchRegion(parsing: text) else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "Unknown touch region \"\(text)\""))
        }
        self = region
    }

    public func encode(to encoder: Encoder) throws {
        var c = encoder.singleValueContainer()
        try c.encode(description)
    }
}
