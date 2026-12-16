// Touch and device motion: what phones and tablets report (iOS, Android), and what the editor's
// touch simulation and tests inject. Platform windows call the `package` reporting methods while
// `pollEvents` runs, between `Input.beginFrame()` and `Input.endEvents()`; games read `touches`,
// `touchEvents` and `deviceMotion`. Gestures, virtual sticks and touch bindings in the input action
// system build on this (Roadmap 14C).

/// Where a touch is in its life. A touch is `began` in the frame it went down, `moved` or
/// `stationary` while held, and `ended` or `cancelled` in the frame it lifted (it is gone from
/// `Input.touches` in the next frame).
public enum TouchPhase: String, Hashable, Sendable, Codable {
    case began, moved, stationary, ended, cancelled

    /// Whether the touch lifted this frame (`ended` or `cancelled`).
    public var isFinished: Bool { self == .ended || self == .cancelled }
}

/// One finger (or stylus) on the screen.
public struct Touch: Hashable, Sendable {
    /// Stable for the touch's life; a platform may reuse it after the touch ends.
    public var id: Int
    /// In window points, origin at the top-left (like `Input.mousePosition`).
    public var position: Vec2
    /// Where the touch went down.
    public var startPosition: Vec2
    /// Movement since the previous frame, in points.
    public var delta: Vec2
    public var phase: TouchPhase
    /// 0...1; 1 where the device doesn't measure pressure.
    public var pressure: Float
    /// Seconds since the touch went down.
    public var duration: Double
    /// When it went down (`Double(monotonicNanoseconds()) / 1e9`).
    public var startTime: Double

    public init(id: Int, position: Vec2, startPosition: Vec2? = nil, delta: Vec2 = .zero, phase: TouchPhase,
                pressure: Float = 1, duration: Double = 0, startTime: Double = 0) {
        self.id = id
        self.position = position
        self.startPosition = startPosition ?? position
        self.delta = delta
        self.phase = phase
        self.pressure = pressure
        self.duration = duration
        self.startTime = startTime
    }
}

/// A change to one touch, in the order the platform reported it this frame.
public struct TouchEvent: Hashable, Sendable {
    public var id: Int
    public var phase: TouchPhase
    public var position: Vec2

    public init(id: Int, phase: TouchPhase, position: Vec2) {
        self.id = id
        self.phase = phase
        self.position = position
    }
}

/// The device's motion sensors (accelerometer and gyroscope), in the device's portrait frame:
/// +x right, +y up, +z out of the screen. `isAvailable` is false on machines without them.
public struct DeviceMotion: Equatable, Sendable {
    public var isAvailable: Bool
    /// Gravity's direction and size in g (about (0, -1, 0) held upright).
    public var gravity: Vec3
    /// Acceleration without gravity, in g.
    public var userAcceleration: Vec3
    /// Rotation rate around each axis, radians per second.
    public var rotationRate: Vec3
    /// The device's orientation relative to a reference frame fixed at start-up.
    public var attitude: Quat

    public init(isAvailable: Bool = false, gravity: Vec3 = .zero, userAcceleration: Vec3 = .zero,
                rotationRate: Vec3 = .zero, attitude: Quat = .identity) {
        self.isAvailable = isAvailable
        self.gravity = gravity
        self.userAcceleration = userAcceleration
        self.rotationRate = rotationRate
        self.attitude = attitude
    }
}

/// Touch state that `Input` keeps; see `Input.touches`.
struct TouchState {
    var touches: [Touch] = []
    var events: [TouchEvent] = []
    var motion = DeviceMotion()
    /// Touches a virtual control or UI widget took (`Input.claimTouch`): gestures skip them.
    var claimed = Set<Int>()
    /// The screen's size in points (`Input.screenSize`).
    var screenSize = Vec2.zero
    /// Touches injected events hold down (`Input.releaseInjected` lifts them).
    var injected = Set<Int>()

    /// Drops touches that finished last frame, turns `began`/`moved` into `stationary` and
    /// clears the per-frame deltas and events.
    mutating func beginFrame(now: Double) {
        touches.removeAll { $0.phase.isFinished }
        if !claimed.isEmpty { claimed = claimed.filter { id in touches.contains { $0.id == id } } }
        for i in touches.indices {
            touches[i].delta = .zero
            if touches[i].phase == .began || touches[i].phase == .moved { touches[i].phase = .stationary }
            touches[i].duration = now - touches[i].startTime
        }
        events.removeAll(keepingCapacity: true)
    }

    mutating func report(id: Int, phase: TouchPhase, position: Vec2, pressure: Float, now: Double) {
        events.append(TouchEvent(id: id, phase: phase, position: position))
        if let i = touches.firstIndex(where: { $0.id == id && !$0.phase.isFinished }) {
            var touch = touches[i]
            touch.delta += position - touch.position
            touch.position = position
            touch.pressure = pressure
            touch.duration = now - touch.startTime
            switch phase {
            case .began, .moved: if touch.phase != .began { touch.phase = .moved }
            case .stationary: break
            case .ended, .cancelled: touch.phase = phase
            }
            touches[i] = touch
        } else if phase == .began || phase == .moved || phase == .stationary {
            claimed.remove(id)  // a new touch reusing a lifted one's id
            touches.append(Touch(id: id, position: position, phase: .began, pressure: pressure, startTime: now))
        }
        // An `ended` for a touch never seen (it began before the window had focus) is only an event.
    }
}

extension Input {
    /// The touches on the screen this frame, including those that lifted this frame
    /// (`phase.isFinished`). Empty on machines without a touch screen.
    public var touches: [Touch] { touchState.touches }
    /// The changes this frame, in order: a tap that went down and up within one frame shows
    /// up here as `began` then `ended`.
    public var touchEvents: [TouchEvent] { touchState.events }
    /// The accelerometer and gyroscope; `isAvailable` false where there are none.
    public var deviceMotion: DeviceMotion { touchState.motion }
    /// The touch with `id`, if it is on the screen (or lifted this frame).
    public func touch(id: Int) -> Touch? { touchState.touches.first { $0.id == id } }

    /// Platforms report each touch change (`began`, `moved`, `ended`, `cancelled`) in window
    /// points, origin at the top-left.
    package func reportTouch(id: Int, phase: TouchPhase, position: Vec2, pressure: Float = 1) {
        touchState.report(id: id, phase: phase, position: position, pressure: pressure, now: touchClock())
    }

    /// Platforms with motion sensors report them once per frame.
    package func reportDeviceMotion(_ motion: DeviceMotion) {
        touchState.motion = motion
    }

    /// The screen (window) size in points, for touch regions (`TouchRegion`) and virtual
    /// controls. `Engine` sets it every frame from the window; set it yourself for an `Input`
    /// no window drives (the editor's Game view sets its size). Zero while unknown.
    public var screenSize: Vec2 {
        get { touchState.screenSize }
        set { touchState.screenSize = newValue }
    }

    /// This frame's gestures over the touches nothing claimed (TouchGestures.swift).
    public var gestures: TouchGestures { gestureRecognizer.current }

    /// The recognizer's thresholds (tap time, slop, long-press time, swipe distance…).
    public var gestureSettings: TouchGestureSettings {
        get { gestureRecognizer.settings }
        set { gestureRecognizer.settings = newValue }
    }

    /// Takes touch `id` for a virtual control or a UI widget: from the next frame gesture
    /// recognition, touch drags and `unclaimedTouches` leave it out, until it lifts.
    public func claimTouch(_ id: Int) {
        touchState.claimed.insert(id)
    }

    /// Whether a control or widget took touch `id` (`claimTouch`).
    public func isTouchClaimed(_ id: Int) -> Bool { touchState.claimed.contains(id) }

    /// The touches no virtual control or UI widget took.
    public var unclaimedTouches: [Touch] {
        touchState.claimed.isEmpty ? touchState.touches : touchState.touches.filter { !touchState.claimed.contains($0.id) }
    }

    /// Cancels every touch (the app lost focus or went to the background).
    package func cancelAllTouches() {
        for touch in touchState.touches where !touch.phase.isFinished {
            reportTouch(id: touch.id, phase: .cancelled, position: touch.position, pressure: touch.pressure)
        }
    }
}
