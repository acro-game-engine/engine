#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif

// On-screen controls for touch screens (Roadmap 14C): virtual sticks, buttons and look areas.
// The widgets (EngineUI's `VirtualJoystick`, `VirtualButton`, `TouchLookArea`; the `.ui` types
// `virtualStick`, `virtualButton`, `touchArea`) read `Input.touches` while the UI updates, claim
// the touches they take, and write what they read here by name. Input actions read it back:
// `VectorBinding.virtualStick`, `InputSource.virtualButton`, `DeltaBinding.virtualLook`. A
// control that emulates a gamepad stick or button also drives every binding of that stick or
// button (`.stick(stick: .left)`, `.gamepadButton(.south)`, `.gamepadAxis(.leftStickX, …)`), so a
// game written for a gamepad plays on a phone without new bindings.
//
// Values last one frame: the widgets write them every frame (`UIContext.update`, early in the
// game's update), and `Input.beginFrame()` clears them.

/// What the on-screen controls reported this frame (`Input` keeps it).
struct VirtualControlState: Sendable {
    var sticks: [String: Vec2] = [:]
    var buttons = Set<String>()
    var looks: [String: Vec2] = [:]
    var padSticks: [GamepadStick: Vec2] = [:]
    var padButtons = Set<GamepadButton>()

    mutating func beginFrame() {
        if !sticks.isEmpty { sticks.removeAll(keepingCapacity: true) }
        if !buttons.isEmpty { buttons.removeAll(keepingCapacity: true) }
        if !looks.isEmpty { looks.removeAll(keepingCapacity: true) }
        if !padSticks.isEmpty { padSticks.removeAll(keepingCapacity: true) }
        if !padButtons.isEmpty { padButtons.removeAll(keepingCapacity: true) }
    }
}

extension Input {
    /// A virtual stick reports its value (x right, y up, length at most 1) for this frame; with
    /// `emulating` it also counts as that gamepad stick.
    public func setVirtualStick(_ name: String, _ value: Vec2, emulating stick: GamepadStick? = nil) {
        let length = (value.x * value.x + value.y * value.y).squareRoot()
        let value = length > 1 ? value / length : value
        if let old = virtualControls.sticks[name], Self.lengthSquared(old) > Self.lengthSquared(value) { return }
        virtualControls.sticks[name] = value
        if let stick {
            let old = virtualControls.padSticks[stick] ?? .zero
            if Self.lengthSquared(value) >= Self.lengthSquared(old) { virtualControls.padSticks[stick] = value }
        }
    }

    /// A virtual button reports it is held this frame; with `emulating` it also counts as that
    /// gamepad button.
    public func setVirtualButton(_ name: String, emulating button: GamepadButton? = nil) {
        virtualControls.buttons.insert(name)
        if let button { virtualControls.padButtons.insert(button) }
    }

    /// A touch look area reports its finger's movement this frame, in points (y down, like `mouseDelta`).
    public func addVirtualLook(_ name: String, _ delta: Vec2) {
        virtualControls.looks[name, default: .zero] += delta
    }

    /// The virtual stick `name` this frame (zero when it isn't on the screen or not touched).
    public func virtualStick(_ name: String) -> Vec2 { virtualControls.sticks[name] ?? .zero }
    /// Whether the virtual button `name` is held this frame.
    public func isVirtualButtonDown(_ name: String) -> Bool { virtualControls.buttons.contains(name) }
    /// The touch look area `name`'s movement this frame, points (y down).
    public func virtualLook(_ name: String) -> Vec2 { virtualControls.looks[name] ?? .zero }
    /// The strongest virtual stick emulating gamepad `stick` this frame.
    public func virtualPadStick(_ stick: GamepadStick) -> Vec2 { virtualControls.padSticks[stick] ?? .zero }
    /// Whether a virtual button emulating gamepad `button` is held this frame.
    public func isVirtualPadButtonDown(_ button: GamepadButton) -> Bool { virtualControls.padButtons.contains(button) }

    private static func lengthSquared(_ v: Vec2) -> Float { v.x * v.x + v.y * v.y }
}

/// The math of a virtual stick: where the finger is relative to the stick's center, as a
/// gamepad-style value (x right, y up, length at most 1) with a radial deadzone.
public enum VirtualStickMath {
    /// The stick's value for a finger at `touch` (window points, y down) on a stick centered at
    /// `center` with `radius` points of travel.
    public static func value(touch: Vec2, center: Vec2, radius: Float, deadzone: Float) -> Vec2 {
        guard radius > 0 else { return .zero }
        let offset = (touch - center) / radius
        return Gamepad.applyDeadzone(Vec2(offset.x, -offset.y), deadzone: deadzone)
    }

    /// Where a floating stick's center goes when a finger lands at `touch` inside `area`
    /// (x, y, width, height in points): on the finger, moved in so the whole stick (its
    /// `radius`) stays inside the area.
    public static func floatingCenter(touch: Vec2, area: (x: Float, y: Float, width: Float, height: Float), radius: Float) -> Vec2 {
        func clamp(_ v: Float, _ low: Float, _ high: Float) -> Float { low > high ? (low + high) / 2 : min(max(v, low), high) }
        return Vec2(clamp(touch.x, area.x + radius, area.x + area.width - radius),
                    clamp(touch.y, area.y + radius, area.y + area.height - radius))
    }

    /// Where the knob is drawn: the finger, kept within `radius` of the center.
    public static func knobPosition(touch: Vec2, center: Vec2, radius: Float) -> Vec2 {
        let offset = touch - center
        let length = (offset.x * offset.x + offset.y * offset.y).squareRoot()
        return length > radius && length > 0 ? center + offset * (radius / length) : touch
    }
}

/// How a device or a gamepad is held, for gyro aiming: which of its axes is the screen's up
/// and right.
public enum GyroOrientation: String, Hashable, Sendable, Codable, CaseIterable {
    /// A phone upright (and a gamepad held level, whose frame matches: +y up, +x right).
    case portrait
    /// A phone turned so its top points left (landscape with the top on the left).
    case landscapeLeft
    /// A phone turned so its top points right.
    case landscapeRight
}

/// Gyro aiming settings: turning the device (or pad) turns the view.
public struct GyroSettings: Hashable, Sendable, Codable {
    /// View radians per radian the device turns (1: the view follows the device exactly).
    public var sensitivity: Float
    /// Separate vertical sensitivity factor (on top of `sensitivity`).
    public var verticalScale: Float
    public var invertX: Bool
    public var invertY: Bool
    /// Turn rates below this (radians per second) are ignored: hand tremble and sensor drift.
    public var deadzone: Float
    /// Seconds over which the rate is smoothed (0: none). Small values (0.02–0.05) take the
    /// jitter out without feeling late.
    public var smoothing: Float
    public var orientation: GyroOrientation

    public init(sensitivity: Float = 1, verticalScale: Float = 1, invertX: Bool = false, invertY: Bool = false,
                deadzone: Float = 0.02, smoothing: Float = 0.03, orientation: GyroOrientation = .portrait) {
        self.sensitivity = sensitivity
        self.verticalScale = verticalScale
        self.invertX = invertX
        self.invertY = invertY
        self.deadzone = deadzone
        self.smoothing = smoothing
        self.orientation = orientation
    }

    private enum CodingKeys: String, CodingKey { case sensitivity, verticalScale, invertX, invertY, deadzone, smoothing, orientation }

    /// Every key is optional.
    public init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = GyroSettings()
        self.init(sensitivity: try c.decodeIfPresent(Float.self, forKey: .sensitivity) ?? d.sensitivity,
                  verticalScale: try c.decodeIfPresent(Float.self, forKey: .verticalScale) ?? d.verticalScale,
                  invertX: try c.decodeIfPresent(Bool.self, forKey: .invertX) ?? d.invertX,
                  invertY: try c.decodeIfPresent(Bool.self, forKey: .invertY) ?? d.invertY,
                  deadzone: try c.decodeIfPresent(Float.self, forKey: .deadzone) ?? d.deadzone,
                  smoothing: try c.decodeIfPresent(Float.self, forKey: .smoothing) ?? d.smoothing,
                  orientation: try c.decodeIfPresent(GyroOrientation.self, forKey: .orientation) ?? d.orientation)
    }

    /// The turn rate around the screen's up axis (yaw) and right axis (pitch) for a device rate
    /// in its own frame: x is the view turning right, y up (radians per second).
    public func viewRate(_ rate: Vec3) -> Vec2 {
        // The camera looks out of the back (-z): turning about +up looks left, about +right looks up.
        switch orientation {
        case .portrait: Vec2(-rate.y, rate.x)
        case .landscapeLeft: Vec2(-rate.x, rate.y)
        case .landscapeRight: Vec2(rate.x, -rate.y)
        }
    }
}

/// Gyro aiming over time: turns rotation rates into view movement per frame with the settings'
/// deadzone, smoothing, sensitivity and inversion. `InputActions` keeps one per gyro binding.
public struct GyroAim: Sendable {
    public var settings: GyroSettings
    private var smoothed = Vec2.zero

    public init(settings: GyroSettings = GyroSettings()) {
        self.settings = settings
    }

    public mutating func reset() { smoothed = .zero }

    /// The view movement this frame, in radians (x right, y up), for a rotation rate `rate`
    /// (radians per second, the device's frame) over `dt` seconds.
    public mutating func look(rotationRate rate: Vec3, dt: Float) -> Vec2 {
        guard dt > 0 else { return .zero }
        var view = settings.viewRate(rate)
        // Soft deadzone: rates under it vanish, those above lose it, so there is no jump at the edge.
        let speed = (view.x * view.x + view.y * view.y).squareRoot()
        let dz = max(settings.deadzone, 0)
        view = speed > dz && speed > 0 ? view * ((speed - dz) / speed) : .zero
        if settings.smoothing > 0 {
            let k = 1 - expf(-dt / settings.smoothing)
            smoothed += (view - smoothed) * k
            view = smoothed
        } else {
            smoothed = view
        }
        var delta = view * dt * settings.sensitivity
        delta.y *= settings.verticalScale
        if settings.invertX { delta.x = -delta.x }
        if settings.invertY { delta.y = -delta.y }
        return delta
    }
}
