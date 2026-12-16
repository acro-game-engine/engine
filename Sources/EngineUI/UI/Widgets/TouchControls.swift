import EngineCore
import EngineText

// On-screen controls for touch screens (Roadmap 14C): a virtual joystick (fixed or floating),
// virtual buttons and a touch look area. They are widgets like any other, and `UIContext.update`
// hands them the frame's touches before it does anything else: each takes (claims) the touch
// that went down on it and reports what it reads to `Input` by name (VirtualControls.swift), so
// input actions read it (`VectorBinding.virtualStick`, `InputSource.virtualButton`,
// `DeltaBinding.virtualLook`). A stick or button that `emulates` a gamepad stick or button also
// drives that stick's or button's bindings.
//
// ```swift
// let stick = VirtualJoystick(name: "move", mode: .floating, emulating: .left)  // drives .stick(stick: .left)
// stick.style.width = 360; stick.style.height = 360
// let jump = VirtualButton("Jump", name: "jump", emulating: .south)
// let look = TouchLookArea(name: "look")                                       // DeltaBinding.virtualLook
// ```
//
// The controls only respond to touches (the mouse passes through them to the game); the
// editor's touch simulation turns the mouse into touches to try them.

/// A widget that reads touches directly (virtual sticks, buttons, look areas). `UIContext.update`
/// calls `updateTouches` once per frame for every visible, enabled one, topmost first.
@MainActor
public protocol TouchControl: AnyObject {
    /// This frame's touches, positions in the context's points (`UIContext` maps them like the
    /// pointer). Claim the ones you take with `input.claimTouch` so later controls, the UI's
    /// pointer and gesture recognition leave them alone.
    func updateTouches(_ touches: [Touch], input: Input)
    /// The control is hidden, disabled or gone from the tree: let go of its touch.
    func releaseTouches()
}

/// Hands a frame's touches to the touch controls in widget trees, topmost first, and lets go of
/// the ones that were hidden, disabled or removed since the last frame. `UIContext.update` runs
/// one over its tree; a host that shows game widgets inside another UI (the editor's Game view)
/// runs one with the game's `Input`.
@MainActor
public final class TouchControlDriver {
    private var controls: [any TouchControl] = []

    public init() {}

    /// Whether some control was handed touches last frame (it must hear about the touch lifting).
    public var isActive: Bool { !controls.isEmpty }

    /// `touches` must be in the trees' points.
    public func update(roots: [Widget], touches: [Touch], input: Input) {
        var found: [any TouchControl] = []
        func collect(_ widget: Widget) {
            guard !widget.isHidden, widget.isEnabled else { return }
            if let control = widget as? any TouchControl { found.append(control) }
            for child in widget.children { collect(child) }
        }
        for root in roots { collect(root) }
        for old in controls where !found.contains(where: { $0 === old }) { old.releaseTouches() }
        controls = found
        for control in found.reversed() { control.updateTouches(touches, input: input) }
    }
}

/// Shared touch tracking: follows one touch that went down inside the control.
@MainActor
open class TouchControlWidget: Widget, TouchControl {
    /// The touch the control follows, if any.
    public private(set) var trackedTouch: Int?
    /// How far outside the frame a touch may land and still be taken, points (fingers are blunt).
    public var touchSlop: Float = 8

    public override init(name: String = "") {
        super.init(name: name)
        isHitTestable = false
    }

    /// Whether a touch landing at `point` is this control's (by default: inside the frame plus `touchSlop`).
    open func accepts(_ point: Vec2) -> Bool {
        let f = frame
        return point.x >= f.x - touchSlop && point.x <= f.maxX + touchSlop && point.y >= f.y - touchSlop && point.y <= f.maxY + touchSlop
    }

    public func updateTouches(_ touches: [Touch], input: Input) {
        if let id = trackedTouch {
            guard let touch = touches.first(where: { $0.id == id }) else {
                trackedTouch = nil
                touchEnded(cancelled: true, input: input)
                setNeedsDisplay()
                return
            }
            if touch.phase.isFinished {
                trackedTouch = nil
                touchEnded(cancelled: touch.phase == .cancelled, input: input)
            } else {
                touchMoved(touch, input: input)
            }
            setNeedsDisplay()
            return
        }
        guard let touch = touches.first(where: { $0.phase == .began && !input.isTouchClaimed($0.id) && accepts($0.position) }) else {
            idle(input: input)
            return
        }
        input.claimTouch(touch.id)
        trackedTouch = touch.id
        touchBegan(touch, input: input)
        if touch.phase.isFinished {
            trackedTouch = nil
            touchEnded(cancelled: false, input: input)
        }
        setNeedsDisplay()
    }

    public func releaseTouches() {
        guard trackedTouch != nil else { return }
        trackedTouch = nil
        touchReleased()
        setNeedsDisplay()
    }

    /// A touch went down on the control (it is claimed already).
    open func touchBegan(_ touch: Touch, input: Input) { touchMoved(touch, input: input) }
    /// The tracked touch is still down this frame (moved or not).
    open func touchMoved(_ touch: Touch, input: Input) {}
    /// The tracked touch lifted (or was cancelled).
    open func touchEnded(cancelled: Bool, input: Input) { touchReleased() }
    /// No touch is on the control this frame.
    open func idle(input: Input) {}
    /// Forget the touch (hidden, disabled, ended).
    open func touchReleased() {}
}

/// An on-screen joystick. `fixed` sits in the middle of its frame; `floating` appears under the
/// finger wherever it lands in its frame (make the frame big: the left half of the screen).
/// Reports to `Input.setVirtualStick` as `name`, x right and y up, length at most 1.
@MainActor
public final class VirtualJoystick: TouchControlWidget {
    public enum Mode: String, Sendable, CaseIterable {
        case fixed, floating
    }

    public var mode: Mode { didSet { setNeedsDisplay() } }
    /// The gamepad stick it also drives (nil: only `name`).
    public var emulating: GamepadStick?
    /// Points of travel from the center to full deflection (nil: half the frame's smaller side;
    /// floating sticks: 60).
    public var radius: Float?
    /// Radial deadzone, a fraction of the travel.
    public var deadzone: Float = 0.1
    /// The knob's color (nil: the theme's accent).
    public var knobColor: UIColor?
    /// The base ring's fill (nil: translucent white).
    public var baseColor: UIColor?
    /// Opacity while untouched (a floating stick shows where it waits).
    public var idleOpacity: Float = 0.5
    /// The value this frame.
    public private(set) var value = Vec2.zero
    private var center: Vec2?
    private var finger: Vec2?

    public init(name: String, mode: Mode = .fixed, emulating: GamepadStick? = nil) {
        self.mode = mode
        self.emulating = emulating
        super.init(name: name)
    }

    public override func measureContent(width: Float?) -> Vec2 { Vec2(160, 160) }

    /// Travel in points.
    public var travel: Float {
        if let radius { return max(radius, 1) }
        return mode == .floating ? 60 : max(min(frame.width, frame.height) / 2, 1)
    }

    /// Where the stick rests (the middle of the frame).
    var restCenter: Vec2 { frame.center }

    public override func touchBegan(_ touch: Touch, input: Input) {
        center = mode == .fixed ? restCenter
            : VirtualStickMath.floatingCenter(touch: touch.position, area: (frame.x, frame.y, frame.width, frame.height), radius: travel)
        touchMoved(touch, input: input)
    }

    public override func touchMoved(_ touch: Touch, input: Input) {
        let c = center ?? restCenter
        finger = touch.position
        value = VirtualStickMath.value(touch: touch.position, center: c, radius: travel, deadzone: deadzone)
        input.setVirtualStick(name, value, emulating: emulating)
    }

    public override func touchReleased() {
        value = .zero
        center = nil
        finger = nil
    }

    public override func idle(input: Input) {
        value = .zero
    }

    public override func draw(_ list: UIDrawList, theme: UITheme) {
        super.draw(list, theme: theme)
        let r = travel
        let c = center ?? restCenter
        let active = trackedTouch != nil
        let alpha: Float = active ? 1 : idleOpacity
        let base = UIRect(x: c.x - r, y: c.y - r, width: r * 2, height: r * 2)
        list.fillRect(base, color: (baseColor ?? UIColor(1, 1, 1, 0.12)).fading(alpha), radii: UICornerRadii(r))
        list.strokeRect(base, color: UIColor(1, 1, 1, 0.35 * alpha), width: 2, radii: UICornerRadii(r))
        let knobRadius = r * 0.45
        let k = finger.map { VirtualStickMath.knobPosition(touch: $0, center: c, radius: r) } ?? c
        let knob = UIRect(x: k.x - knobRadius, y: k.y - knobRadius, width: knobRadius * 2, height: knobRadius * 2)
        list.fillRect(knob, color: (knobColor ?? theme.accent).withAlpha(0.85 * alpha), radii: UICornerRadii(knobRadius))
    }
}

/// An on-screen button: held while a finger that went down on it stays down. Reports to
/// `Input.setVirtualButton` as `name` and calls `onPress` when it goes down.
@MainActor
public final class VirtualButton: TouchControlWidget {
    public var title: String { didSet { setNeedsDisplay() } }
    /// The gamepad button it also drives (nil: only `name`).
    public var emulating: GamepadButton?
    /// Called when a finger goes down on it.
    public var onPress: (() -> Void)?
    public var color: UIColor?
    public var textColor: UIColor?
    public var fontSize: Float?
    public private(set) var isHeld = false

    public init(_ title: String = "", name: String, emulating: GamepadButton? = nil) {
        self.title = title
        self.emulating = emulating
        super.init(name: name)
    }

    public override func measureContent(width: Float?) -> Vec2 { Vec2(72, 72) }

    public override func touchBegan(_ touch: Touch, input: Input) {
        isHeld = true
        input.setVirtualButton(name, emulating: emulating)
        onPress?()
    }

    public override func touchMoved(_ touch: Touch, input: Input) {
        isHeld = true
        input.setVirtualButton(name, emulating: emulating)
    }

    public override func touchReleased() { isHeld = false }

    public override func draw(_ list: UIDrawList, theme: UITheme) {
        super.draw(list, theme: theme)
        let r = min(frame.width, frame.height) / 2
        let c = frame.center
        let circle = UIRect(x: c.x - r, y: c.y - r, width: r * 2, height: r * 2)
        let fill = color ?? UIColor(1, 1, 1, 0.16)
        list.fillRect(circle, color: isHeld ? fill.mixed(with: theme.accent, 0.6).withAlpha(max(fill.a, 0.6)) : fill, radii: UICornerRadii(r))
        list.strokeRect(circle, color: UIColor(1, 1, 1, isHeld ? 0.8 : 0.4), width: 2, radii: UICornerRadii(r))
        guard !title.isEmpty else { return }
        let size = fontSize ?? max(min(r * 0.5, 22), 10)
        list.drawText(title, at: Vec2(frame.x, c.y - size * 0.62), size: size, color: textColor ?? theme.hudTextColor,
                      maxWidth: frame.width, alignment: .center)
    }
}

/// A touch area for camera look: a finger dragging in it moves the view. Reports its movement
/// (points, y down) to `Input.addVirtualLook` as `name`. Invisible unless it has a background.
@MainActor
public final class TouchLookArea: TouchControlWidget {
    /// The finger's movement this frame, points (y down).
    public private(set) var delta = Vec2.zero

    public override init(name: String) {
        super.init(name: name)
        touchSlop = 0
    }

    public override func measureContent(width: Float?) -> Vec2 { Vec2(200, 200) }

    public override func touchBegan(_ touch: Touch, input: Input) { delta = .zero }

    public override func touchMoved(_ touch: Touch, input: Input) {
        delta = touch.delta
        if delta != .zero { input.addVirtualLook(name, delta) }
    }

    public override func touchReleased() { delta = .zero }

    public override func idle(input: Input) { delta = .zero }
}
