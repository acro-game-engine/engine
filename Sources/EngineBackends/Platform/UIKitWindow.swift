#if os(iOS)
import CoreMotion
import Foundation
import QuartzCore
import UIKit
import EngineCore
import EngineGraphics

/// The iOS window: a full-screen `UIWindow` in the app's window scene whose root view is backed by
/// a `CAMetalLayer`. UIKit owns the run loop (`UIKitApp.run`), so events arrive between frames: the
/// view queues touches, hardware-keyboard presses and typed text, and `pollEvents` hands them to
/// `Input` (touches through `reportTouch`, window points, top-left origin). See docs/iOS.md.
///
/// - Multi-touch is on. Touches are not turned into mouse clicks: the UI (`UIContext`) already
///   treats the first touch no on-screen control took as the pointer, so emulating the mouse too
///   would press twice. `emulatesMouse` turns emulation on for code that reads only the mouse.
/// - Device motion (CoreMotion, 60 Hz, polled) runs while the app is active, where the device has it.
/// - The status bar and home indicator are hidden; system edge gestures are deferred.
/// - `safeAreaInsets` reports the notch / Dynamic Island / home indicator areas in points.
/// - Text input (`Input.startTextInput`) shows the software keyboard; a hardware keyboard reports
///   keys too.
@MainActor
package final class UIKitWindow: NSObject, PlatformWindow {
    package let metalLayer: CAMetalLayer
    package let window: UIWindow
    private let controller: GameViewController
    private let view: MetalView
    package private(set) var shouldClose = false
    package private(set) var closeReason: String?
    package var title: String
    /// The first touch also moves the mouse and holds its left button. Off: `UIContext` maps
    /// touches to its pointer itself (see the type's notes).
    package var emulatesMouse = false
    private let gamepads: GamepadSource?
    private let motion = CMMotionManager()
    private var observers: [NSObjectProtocol] = []
    /// Set by lifecycle notifications; applied to `Input` in the next `pollEvents`.
    private var cancelTouchesPending = false
    private var isActive = true

    package init(scene: UIWindowScene, title: String) {
        self.title = title
        window = UIWindow(windowScene: scene)
        controller = GameViewController()
        view = MetalView(frame: window.bounds)
        metalLayer = view.layer as! CAMetalLayer
        gamepads = makePlatformGamepadSource()
        super.init()

        view.isMultipleTouchEnabled = true
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        controller.view = view
        window.rootViewController = controller
        window.backgroundColor = .black
        updateScale()
        window.makeKeyAndVisible()
        scene.title = title

        let center = NotificationCenter.default
        func observe(_ name: Notification.Name, _ body: @escaping @MainActor (UIKitWindow) -> Void) {
            observers.append(center.addObserver(forName: name, object: nil, queue: .main) { [weak self] _ in
                MainActor.assumeIsolated { if let self { body(self) } }
            })
        }
        observe(UIScene.willDeactivateNotification) { $0.setActive(false) }
        observe(UIScene.didActivateNotification) { $0.setActive(true) }
        observe(UIScene.didDisconnectNotification) { $0.close("the system disconnected the app's scene") }
        startMotion()
    }

    package var framebufferSize: (width: Int, height: Int) {
        let scale = CGFloat(contentScale)
        return (Int((view.bounds.width * scale).rounded()), Int((view.bounds.height * scale).rounded()))
    }

    package var contentScale: Float { Float(view.window?.screen.nativeScale ?? window.screen.nativeScale) }

    /// The screen's top rate: 120 on ProMotion iPhones (Info.plist's
    /// `CADisableMinimumFrameDurationOnPhone` lets apps use it), else 60.
    package var displayRefreshRate: Double? { (UIKitApp.windowScene?.screen.maximumFramesPerSecond).map(Double.init) }
    package var safeAreaInsets: SafeAreaInsets {
        let insets = view.safeAreaInsets
        return SafeAreaInsets(top: Float(insets.top), left: Float(insets.left), bottom: Float(insets.bottom), right: Float(insets.right))
    }

    package func pollEvents(into input: Input) {
        updateScale()
        if cancelTouchesPending {
            cancelTouchesPending = false
            input.cancelAllTouches()
            input.releaseAll()
            view.primaryTouch = nil
        }
        for event in view.takeEvents() {
            switch event {
            case .touch(let id, let phase, let position, let pressure, let primary):
                input.reportTouch(id: id, phase: phase, position: position, pressure: pressure)
                if primary && emulatesMouse {
                    input.mousePosition = position
                    if phase == .began { input.setButton(.left, down: true) }
                    if phase.isFinished { input.setButton(.left, down: false) }
                }
            case .key(let key, let down, let modifiers):
                input.setKey(key, down: down)
                if down {
                    input.recordKeyPress(key, modifiers: modifiers, isRepeat: false)
                    input.textKeyEvent(key, modifiers: modifiers, isRepeat: false)
                }
            case .text(let text):
                input.commitText(text)
            case .textKey(let key):
                input.textKeyEvent(key, modifiers: [], isRepeat: false)
            }
        }
        syncTextInput(input)
        input.setWindowFocused(isActive)
        input.updateGamepads(gamepads?.snapshots() ?? [])
        if let data = motion.deviceMotion {
            let q = data.attitude.quaternion
            input.reportDeviceMotion(DeviceMotion(
                isAvailable: true,
                gravity: Vec3(Float(data.gravity.x), Float(data.gravity.y), Float(data.gravity.z)),
                userAcceleration: Vec3(Float(data.userAcceleration.x), Float(data.userAcceleration.y), Float(data.userAcceleration.z)),
                rotationRate: Vec3(Float(data.rotationRate.x), Float(data.rotationRate.y), Float(data.rotationRate.z)),
                attitude: Quat(Float(q.x), Float(q.y), Float(q.z), Float(q.w))))
        }
    }

    /// Shows the software keyboard while text input is active (the view becomes the first
    /// responder, a `UIKeyInput`), and hides it after.
    private func syncTextInput(_ input: Input) {
        view.textInputActive = input.isTextInputActive
        if input.isTextInputActive, !view.isFirstResponder {
            view.becomeFirstResponder()
        } else if !input.isTextInputActive, view.isFirstResponder {
            view.resignFirstResponder()
        }
    }

    private func updateScale() {
        let scale = CGFloat(contentScale)
        if view.contentScaleFactor != scale { view.contentScaleFactor = scale }
        if metalLayer.contentsScale != scale { metalLayer.contentsScale = scale }
    }

    private func setActive(_ active: Bool) {
        guard active != isActive else { return }
        isActive = active
        if !active { cancelTouchesPending = true }
        if active { startMotion() } else { motion.stopDeviceMotionUpdates() }
    }

    private func startMotion() {
        guard motion.isDeviceMotionAvailable, !motion.isDeviceMotionActive else { return }
        motion.deviceMotionUpdateInterval = 1.0 / 60
        motion.startDeviceMotionUpdates()
    }

    /// iOS has no pointer cursor to set (iPad pointers keep the system's).
    package func applyCursor(_ cursor: CursorShape, captured: Bool) {}

    package func requestClose(reason: String) { close(reason) }

    private func close(_ reason: String) {
        if !shouldClose { closeReason = reason }
        shouldClose = true
    }

    /// The home screen icon comes from the app bundle; nothing to set at run time.
    package func setIcon(_ image: Image) {}

    package func destroy() {
        motion.stopDeviceMotionUpdates()
        for observer in observers { NotificationCenter.default.removeObserver(observer) }
        observers.removeAll()
        view.resignFirstResponder()
        window.isHidden = true
    }

    /// The hardware keyboard keys, by HID usage.
    static let keyMap: [UIKeyboardHIDUsage: Key] = {
        var map: [UIKeyboardHIDUsage: Key] = [
            .keyboardA: .a, .keyboardB: .b, .keyboardC: .c, .keyboardD: .d, .keyboardE: .e, .keyboardF: .f, .keyboardG: .g,
            .keyboardH: .h, .keyboardI: .i, .keyboardJ: .j, .keyboardK: .k, .keyboardL: .l, .keyboardM: .m, .keyboardN: .n,
            .keyboardO: .o, .keyboardP: .p, .keyboardQ: .q, .keyboardR: .r, .keyboardS: .s, .keyboardT: .t, .keyboardU: .u,
            .keyboardV: .v, .keyboardW: .w, .keyboardX: .x, .keyboardY: .y, .keyboardZ: .z,
            .keyboard0: .num0, .keyboard1: .num1, .keyboard2: .num2, .keyboard3: .num3, .keyboard4: .num4,
            .keyboard5: .num5, .keyboard6: .num6, .keyboard7: .num7, .keyboard8: .num8, .keyboard9: .num9,
            .keyboardSpacebar: .space, .keyboardReturnOrEnter: .enter, .keypadEnter: .enter, .keyboardEscape: .escape,
            .keyboardTab: .tab, .keyboardDeleteOrBackspace: .backspace, .keyboardGraveAccentAndTilde: .grave,
            .keyboardOpenBracket: .leftBracket, .keyboardCloseBracket: .rightBracket, .keyboardComma: .comma,
            .keyboardHyphen: .minus, .keyboardEqualSign: .equal, .keyboardSemicolon: .semicolon, .keyboardQuote: .apostrophe,
            .keyboardBackslash: .backslash, .keyboardPeriod: .period, .keyboardSlash: .slash,
            .keypad0: .numpad0, .keypad1: .numpad1, .keypad2: .numpad2, .keypad3: .numpad3, .keypad4: .numpad4,
            .keypad5: .numpad5, .keypad6: .numpad6, .keypad7: .numpad7, .keypad8: .numpad8, .keypad9: .numpad9,
            .keypadPeriod: .numpadDecimal, .keypadPlus: .numpadAdd, .keypadHyphen: .numpadSubtract,
            .keypadAsterisk: .numpadMultiply, .keypadSlash: .numpadDivide, .keypadEqualSign: .numpadEqual,
            .keyboardF1: .f1, .keyboardF2: .f2, .keyboardF3: .f3, .keyboardF4: .f4, .keyboardF5: .f5, .keyboardF6: .f6,
            .keyboardF7: .f7, .keyboardF8: .f8, .keyboardF9: .f9, .keyboardF10: .f10, .keyboardF11: .f11, .keyboardF12: .f12,
            .keyboardDeleteForward: .delete, .keyboardHome: .home, .keyboardEnd: .end,
            .keyboardPageUp: .pageUp, .keyboardPageDown: .pageDown,
            .keyboardLeftArrow: .left, .keyboardRightArrow: .right, .keyboardUpArrow: .up, .keyboardDownArrow: .down,
        ]
        map[.keyboardLeftShift] = .leftShift
        map[.keyboardRightShift] = .rightShift
        map[.keyboardLeftControl] = .leftControl
        map[.keyboardRightControl] = .rightControl
        map[.keyboardLeftAlt] = .leftAlt
        map[.keyboardRightAlt] = .rightAlt
        map[.keyboardLeftGUI] = .leftSuper
        map[.keyboardRightGUI] = .rightSuper
        return map
    }()
}

/// Hides the status bar (unless the Info.plist's `UIStatusBarHidden` is false: `build.mobile.showsStatusBar`)
/// and the home indicator and defers the system's edge gestures (a swipe at the bottom edge has to be
/// repeated to go home), as games do. Any orientation the app's Info.plist allows.
private final class GameViewController: UIViewController {
    override var prefersStatusBarHidden: Bool { Bundle.main.object(forInfoDictionaryKey: "UIStatusBarHidden") as? Bool ?? true }
    override var prefersHomeIndicatorAutoHidden: Bool { true }
    override var preferredScreenEdgesDeferringSystemGestures: UIRectEdge { .all }
}

/// Something the view received between frames, for `UIKitWindow.pollEvents`.
private enum QueuedEvent {
    case touch(id: Int, phase: TouchPhase, position: Vec2, pressure: Float, primary: Bool)
    case key(Key, down: Bool, modifiers: KeyModifiers)
    case text(String)
    /// An editing key from the software keyboard (backspace, return).
    case textKey(Key)
}

/// The CAMetalLayer-backed view. Records touches (with small ids that stay stable while a finger
/// is down), hardware key presses and software-keyboard text until the window's `pollEvents`.
@MainActor
private final class MetalView: UIView, UIKeyInput {
    override class var layerClass: AnyClass { CAMetalLayer.self }

    private var events: [QueuedEvent] = []
    private var touchIDs: [ObjectIdentifier: Int] = [:]
    private var nextTouchID = 1
    /// The touch that drives the emulated mouse: the first finger down while none was.
    var primaryTouch: ObjectIdentifier?
    var textInputActive = false

    func takeEvents() -> [QueuedEvent] {
        defer { events.removeAll(keepingCapacity: true) }
        return events
    }

    private func record(_ touches: Set<UITouch>, _ phase: TouchPhase) {
        for touch in touches {
            let key = ObjectIdentifier(touch)
            let id: Int
            if let known = touchIDs[key] {
                id = known
            } else {
                guard phase == .began else { continue }
                id = nextTouchID
                nextTouchID += 1
                touchIDs[key] = id
                if primaryTouch == nil { primaryTouch = key }
            }
            let point = touch.location(in: self)
            let pressure = touch.maximumPossibleForce > 0 ? Float(touch.force / touch.maximumPossibleForce) : 1
            events.append(.touch(id: id, phase: phase, position: Vec2(Float(point.x), Float(point.y)), pressure: pressure,
                                 primary: primaryTouch == key))
            if phase.isFinished {
                touchIDs[key] = nil
                if primaryTouch == key { primaryTouch = nil }
            }
        }
        if touchIDs.isEmpty { nextTouchID = 1 }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) { record(touches, .began) }
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) { record(touches, .moved) }
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) { record(touches, .ended) }
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) { record(touches, .cancelled) }

    // MARK: Hardware keyboard

    override var canBecomeFirstResponder: Bool { true }

    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        var unhandled = Set<UIPress>()
        for press in presses {
            guard let uiKey = press.key, let key = UIKitWindow.keyMap[uiKey.keyCode] else { unhandled.insert(press); continue }
            let modifiers = Self.modifiers(uiKey.modifierFlags)
            events.append(.key(key, down: true, modifiers: modifiers))
            // While typing, keys that aren't edit keys go on to UIKeyInput as text.
            if textInputActive && !KeyEvent.isRoutedAsKey(key, modifiers: modifiers) { unhandled.insert(press) }
        }
        if !unhandled.isEmpty { super.pressesBegan(unhandled, with: event) }
    }

    override func pressesEnded(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        release(presses)
        super.pressesEnded(presses, with: event)
    }

    override func pressesCancelled(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
        release(presses)
        super.pressesCancelled(presses, with: event)
    }

    private func release(_ presses: Set<UIPress>) {
        for press in presses {
            guard let uiKey = press.key, let key = UIKitWindow.keyMap[uiKey.keyCode] else { continue }
            events.append(.key(key, down: false, modifiers: Self.modifiers(uiKey.modifierFlags)))
        }
    }

    private static func modifiers(_ flags: UIKeyModifierFlags) -> KeyModifiers {
        var modifiers: KeyModifiers = []
        if flags.contains(.shift) { modifiers.insert(.shift) }
        if flags.contains(.control) { modifiers.insert(.control) }
        if flags.contains(.alternate) { modifiers.insert(.alt) }
        if flags.contains(.command) { modifiers.insert(.command) }
        return modifiers
    }

    // MARK: UIKeyInput (the software keyboard)

    var hasText: Bool { true }

    func insertText(_ text: String) {
        if text == "\n" { events.append(.textKey(.enter)) } else { events.append(.text(text)) }
    }

    func deleteBackward() { events.append(.textKey(.backspace)) }

    var autocorrectionType: UITextAutocorrectionType { get { .no } set {} }
    var autocapitalizationType: UITextAutocapitalizationType { get { .none } set {} }
    var spellCheckingType: UITextSpellCheckingType { get { .no } set {} }
}
#endif
