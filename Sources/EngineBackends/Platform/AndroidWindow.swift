#if os(Android)
import CAndroid
import CVulkan
import Foundation
import EngineCore
import EngineGraphics

/// The Android window: the activity's `ANativeWindow`, full screen, presented to by Vulkan
/// (`VK_KHR_android_surface`). Input arrives between frames on the main thread's looper
/// (`AndroidApp`); the window queues it and `pollEvents` hands it to `Input`. See docs/Android.md.
///
/// - Touch: every pointer of a touchscreen `AMotionEvent` is reported through `reportTouch`, in
///   window points (pixels / (density / 160)), top-left origin, with Android's pointer ids (small,
///   stable while the finger is down). Touches don't emulate the mouse: `UIContext` treats the
///   first touch no control took as its pointer. A real mouse (`AINPUT_SOURCE_MOUSE`) moves the
///   mouse and presses its buttons.
/// - Keys: hardware keyboards report keys (`isDown`, `wasPressed`); the system Back button (or
///   gesture) is `Key.escape`. While text input is active the soft keyboard shows, and typed
///   characters come from `KeyEvent.getUnicodeChar` (JNI). Soft keyboards that send whole words
///   (`ACTION_MULTIPLE`) or compose aren't read: NativeActivity doesn't pass their text on.
/// - Gamepads: Android's gamepad key codes and joystick axes (`AndroidGamepads`).
/// - Device motion: gravity, linear acceleration, gyroscope and game rotation vector sensors at
///   60 Hz while the app is resumed (`Input.deviceMotion`, iOS's sign conventions).
/// - Safe area: the display cutout and any system bars still showing (`safeAreaInsets`).
/// - Life cycle: losing focus or pausing cancels touches and releases keys; a destroyed native
///   window releases the Vulkan surface and a new one gets a new surface.
@MainActor
package final class AndroidWindow: PlatformWindow, VulkanSurfaceProvider {
    package private(set) var shouldClose = false
    package private(set) var closeReason: String?
    package var title: String
    /// The device whose surface follows the native window (set by `Engine`).
    package weak var device: VulkanRenderDevice?
    private var events: [QueuedEvent] = []
    private var cancelTouchesPending = false
    private var scale: Float = 1
    private var insets = SafeAreaInsets.zero
    private var keyboardShown = false
    private let motion = AndroidMotionSensors()
    private let gamepads = AndroidGamepads()
    /// Android pointer id → whether it is a touch we reported `began` for.
    private var activeTouches = Set<Int>()

    package init(title: String) throws {
        guard AndroidApp.nativeWindow != nil else {
            throw GraphicsError("On Android the engine starts inside the app: create it in Engine.runApp's closure")
        }
        self.title = title
        AndroidApp.window = self
        configurationChanged()
        layoutChanged()
        lifecycleChanged()
    }

    // MARK: PlatformWindow

    package var framebufferSize: (width: Int, height: Int) {
        guard let window = AndroidApp.nativeWindow else { return (0, 0) }
        return (Int(ANativeWindow_getWidth(window)), Int(ANativeWindow_getHeight(window)))
    }

    package var contentScale: Float { scale }

    package var safeAreaInsets: SafeAreaInsets { insets }
    package var displayRefreshRate: Double? { AndroidApp.refreshRate > 0 ? Double(AndroidApp.refreshRate) : nil }

    package func pollEvents(into input: Input) {
        if cancelTouchesPending {
            cancelTouchesPending = false
            activeTouches.removeAll()
            input.cancelAllTouches()
            input.releaseAll()
        }
        let queued = events
        events.removeAll(keepingCapacity: true)
        for event in queued {
            switch event {
            case .touch(let id, let phase, let position, let pressure):
                if phase == .began { activeTouches.insert(id) }
                guard activeTouches.contains(id) else { continue }
                if phase.isFinished { activeTouches.remove(id) }
                // `debug.acro.log input=debug` (AndroidApp): each touch's start and end, e.g. to see taps arrive.
                if phase == .began || phase.isFinished, EngineLog.isEnabled(.debug, category: .input) {
                    EngineLog.debug("touch #\(id) \(phase) at \(Int(position.x)), \(Int(position.y)) pt", category: .input)
                }
                input.reportTouch(id: id, phase: phase, position: position, pressure: pressure)
            case .mouseMove(let position):
                input.mousePosition = position
            case .mouseButton(let button, let down):
                input.setButton(button, down: down)
            case .scroll(let delta):
                input.addScroll(delta)
            case .key(let key, let down, let modifiers, let isRepeat):
                if !isRepeat { input.setKey(key, down: down) }
                if down {
                    input.recordKeyPress(key, modifiers: modifiers, isRepeat: isRepeat)
                    input.textKeyEvent(key, modifiers: modifiers, isRepeat: isRepeat)
                }
            case .text(let text):
                input.commitText(text)
            }
        }
        syncSoftKeyboard(input)
        input.setWindowFocused(AndroidApp.hasFocus && AndroidApp.isResumed)
        input.updateGamepads(gamepads.snapshots())
        if let reading = motion.reading() { input.reportDeviceMotion(reading) }
    }

    /// Android has no pointer cursor to set for touch; a mouse keeps the system's arrow.
    package func applyCursor(_ cursor: CursorShape, captured: Bool) {}

    package func requestClose(reason: String) {
        if !shouldClose { closeReason = reason }
        shouldClose = true
    }

    /// The launcher icon comes from the APK; nothing to set at run time.
    package func setIcon(_ image: Image) {}

    package func destroy() {
        motion.stop()
        if keyboardShown, let activity = AndroidApp.activity { acro_android_set_soft_keyboard(activity, 0) }
        if AndroidApp.window === self { AndroidApp.window = nil }
    }

    // MARK: VulkanSurfaceProvider

    package var requiredInstanceExtensions: [String] { ["VK_KHR_surface", "VK_KHR_android_surface"] }

    package func createSurface(instance: VkInstance) throws -> VkSurfaceKHR {
        guard let window = AndroidApp.nativeWindow else { throw GraphicsError("The app has no window") }
        var info = VkAndroidSurfaceCreateInfoKHR()
        info.sType = VK_STRUCTURE_TYPE_ANDROID_SURFACE_CREATE_INFO_KHR
        info.window = window
        var surface: VkSurfaceKHR?
        try vkCheck(vkCreateAndroidSurfaceKHR(instance, &info, nil, &surface), "vkCreateAndroidSurfaceKHR")
        return surface!
    }

    // MARK: Changes from AndroidApp

    /// The native window was destroyed or replaced: release the old surface, make a new one.
    func nativeWindowChanged() {
        guard let device else { return }
        if AndroidApp.nativeWindow == nil {
            device.surfaceLost()
            EngineLog.info("Android: the window went away; released the Vulkan surface", category: .engine)
        } else {
            do {
                try device.replaceSurface(from: self)
                EngineLog.info("Android: a new window; made a new Vulkan surface", category: .engine)
            } catch {
                EngineLog.error("Android: a Vulkan surface for the new window failed: \(error)", category: .engine)
                requestClose(reason: "the Vulkan surface couldn't be recreated (\(error))")
            }
        }
        layoutChanged()
    }

    /// Density (content scale) from the configuration.
    func configurationChanged() {
        guard let activity = AndroidApp.activity, let configuration = AConfiguration_new() else { return }
        defer { AConfiguration_delete(configuration) }
        AConfiguration_fromAssetManager(configuration, activity.pointee.assetManager)
        let density = AConfiguration_getDensity(configuration)
        // ACONFIGURATION_DENSITY_DEFAULT (0) / NONE / ANY: treat as mdpi.
        scale = density > 0 && density < 0xfffe ? Float(density) / 160 : 1
        layoutChanged()
    }

    /// Window size or system bars changed: the safe area in points.
    func layoutChanged() {
        guard let activity = AndroidApp.activity else { return }
        var pixels: [Int32] = [0, 0, 0, 0]
        guard acro_android_safe_insets(activity, &pixels) != 0 else { return }
        let points = pixels.map { Float($0) / scale }
        insets = SafeAreaInsets(top: points[0], left: points[1], bottom: points[2], right: points[3])
    }

    /// Resumed / paused / focus: sensors run while resumed; touches end when focus goes.
    func lifecycleChanged() {
        if AndroidApp.isResumed { motion.start() } else { motion.stop() }
        if !AndroidApp.hasFocus || !AndroidApp.isResumed { cancelTouchesPending = true }
    }

    private func syncSoftKeyboard(_ input: Input) {
        guard input.isTextInputActive != keyboardShown, let activity = AndroidApp.activity else { return }
        keyboardShown = input.isTextInputActive
        acro_android_set_soft_keyboard(activity, keyboardShown ? 1 : 0)
    }

    // MARK: Input events

    /// Queues `event` for the next `pollEvents`. True when the engine used it (false lets Android
    /// handle it: volume keys, for one).
    func handle(_ event: OpaquePointer) -> Bool {
        switch AInputEvent_getType(event) {
        case Int32(AINPUT_EVENT_TYPE_MOTION): return handleMotion(event)
        case Int32(AINPUT_EVENT_TYPE_KEY): return handleKey(event)
        default: return false
        }
    }

    private func handleMotion(_ event: OpaquePointer) -> Bool {
        let source = UInt32(bitPattern: AInputEvent_getSource(event))
        if gamepads.handleMotion(event, source: source) { return true }
        let action = AMotionEvent_getAction(event)
        let masked = action & Int32(AMOTION_EVENT_ACTION_MASK)
        let index = Int((action & Int32(AMOTION_EVENT_ACTION_POINTER_INDEX_MASK)) >> Int32(AMOTION_EVENT_ACTION_POINTER_INDEX_SHIFT))
        func position(_ i: Int) -> Vec2 {
            Vec2(AMotionEvent_getX(event, i), AMotionEvent_getY(event, i)) / scale
        }
        if source & UInt32(AINPUT_SOURCE_MOUSE) == UInt32(AINPUT_SOURCE_MOUSE) {
            events.append(.mouseMove(position(0)))
            switch masked {
            case Int32(AMOTION_EVENT_ACTION_DOWN), Int32(AMOTION_EVENT_ACTION_UP), Int32(AMOTION_EVENT_ACTION_BUTTON_PRESS),
                 Int32(AMOTION_EVENT_ACTION_BUTTON_RELEASE):
                let state = AMotionEvent_getButtonState(event)
                for (button, mask) in [(MouseButton.left, AMOTION_EVENT_BUTTON_PRIMARY), (.right, AMOTION_EVENT_BUTTON_SECONDARY),
                                       (.middle, AMOTION_EVENT_BUTTON_TERTIARY), (.back, AMOTION_EVENT_BUTTON_BACK),
                                       (.forward, AMOTION_EVENT_BUTTON_FORWARD)] {
                    events.append(.mouseButton(button, down: state & Int32(mask) != 0))
                }
            case Int32(AMOTION_EVENT_ACTION_SCROLL):
                let x = AMotionEvent_getAxisValue(event, Int32(AMOTION_EVENT_AXIS_HSCROLL), 0)
                let y = AMotionEvent_getAxisValue(event, Int32(AMOTION_EVENT_AXIS_VSCROLL), 0)
                // Android reports wheel notches; the engine's scroll is in points (a notch ~ 40).
                events.append(.scroll(Vec2(-x, y) * 40))
            default: break
            }
            return true
        }
        guard source & UInt32(AINPUT_SOURCE_TOUCHSCREEN) == UInt32(AINPUT_SOURCE_TOUCHSCREEN) else { return false }
        let count = AMotionEvent_getPointerCount(event)
        func report(_ i: Int, _ phase: TouchPhase) {
            events.append(.touch(id: Int(AMotionEvent_getPointerId(event, i)), phase: phase, position: position(i),
                                 pressure: min(max(AMotionEvent_getPressure(event, i), 0), 1)))
        }
        switch masked {
        case Int32(AMOTION_EVENT_ACTION_DOWN), Int32(AMOTION_EVENT_ACTION_POINTER_DOWN):
            report(index, .began)
        case Int32(AMOTION_EVENT_ACTION_UP), Int32(AMOTION_EVENT_ACTION_POINTER_UP):
            report(index, .ended)
        case Int32(AMOTION_EVENT_ACTION_MOVE):
            for i in 0..<count { report(i, .moved) }
        case Int32(AMOTION_EVENT_ACTION_CANCEL):
            for i in 0..<count { report(i, .cancelled) }
        default:
            return false
        }
        return true
    }

    private func handleKey(_ event: OpaquePointer) -> Bool {
        let code = AKeyEvent_getKeyCode(event)
        let action = AKeyEvent_getAction(event)
        let source = UInt32(bitPattern: AInputEvent_getSource(event))
        if gamepads.handleKey(event, code: code, action: action, source: source) { return true }
        guard action == Int32(AKEY_EVENT_ACTION_DOWN) || action == Int32(AKEY_EVENT_ACTION_UP) else { return false }
        let down = action == Int32(AKEY_EVENT_ACTION_DOWN)
        let isRepeat = down && AKeyEvent_getRepeatCount(event) > 0
        let meta = AKeyEvent_getMetaState(event)
        var modifiers: KeyModifiers = []
        if meta & Int32(AMETA_SHIFT_ON) != 0 { modifiers.insert(.shift) }
        if meta & Int32(AMETA_CTRL_ON) != 0 { modifiers.insert(.control) }
        if meta & Int32(AMETA_ALT_ON) != 0 { modifiers.insert(.alt) }
        if meta & Int32(AMETA_META_ON) != 0 { modifiers.insert(.command) }
        let key = Self.keyMap[code]
        if let key { events.append(.key(key, down: down, modifiers: modifiers, isRepeat: isRepeat)) }
        // Typed characters, for text input (the soft keyboard's letter keys arrive this way too).
        if down, keyboardShown, let activity = AndroidApp.activity, key.map({ !KeyEvent.isRoutedAsKey($0, modifiers: modifiers) }) ?? true {
            let character = acro_android_unicode_char(activity, code, meta)
            if character > 0, let scalar = Unicode.Scalar(UInt32(character)) { events.append(.text(String(Character(scalar)))) }
        }
        // Volume, power and the like stay with Android.
        return key != nil
    }

    /// Android key codes (`AKEYCODE_*`) to engine keys. Back (the button or the gesture) is Escape.
    static let keyMap: [Int32: Key] = {
        var map: [Int32: Key] = [
            Int32(AKEYCODE_BACK): .escape, Int32(AKEYCODE_ESCAPE): .escape,
            Int32(AKEYCODE_SPACE): .space, Int32(AKEYCODE_ENTER): .enter, Int32(AKEYCODE_NUMPAD_ENTER): .enter,
            Int32(AKEYCODE_TAB): .tab, Int32(AKEYCODE_DEL): .backspace, Int32(AKEYCODE_FORWARD_DEL): .delete,
            Int32(AKEYCODE_GRAVE): .grave, Int32(AKEYCODE_LEFT_BRACKET): .leftBracket, Int32(AKEYCODE_RIGHT_BRACKET): .rightBracket,
            Int32(AKEYCODE_COMMA): .comma, Int32(AKEYCODE_MINUS): .minus, Int32(AKEYCODE_EQUALS): .equal,
            Int32(AKEYCODE_SEMICOLON): .semicolon, Int32(AKEYCODE_APOSTROPHE): .apostrophe, Int32(AKEYCODE_BACKSLASH): .backslash,
            Int32(AKEYCODE_PERIOD): .period, Int32(AKEYCODE_SLASH): .slash,
            Int32(AKEYCODE_NUMPAD_DOT): .numpadDecimal, Int32(AKEYCODE_NUMPAD_ADD): .numpadAdd,
            Int32(AKEYCODE_NUMPAD_SUBTRACT): .numpadSubtract, Int32(AKEYCODE_NUMPAD_MULTIPLY): .numpadMultiply,
            Int32(AKEYCODE_NUMPAD_DIVIDE): .numpadDivide, Int32(AKEYCODE_NUMPAD_EQUALS): .numpadEqual,
            Int32(AKEYCODE_MOVE_HOME): .home, Int32(AKEYCODE_MOVE_END): .end,
            Int32(AKEYCODE_PAGE_UP): .pageUp, Int32(AKEYCODE_PAGE_DOWN): .pageDown,
            Int32(AKEYCODE_DPAD_LEFT): .left, Int32(AKEYCODE_DPAD_RIGHT): .right,
            Int32(AKEYCODE_DPAD_UP): .up, Int32(AKEYCODE_DPAD_DOWN): .down,
            Int32(AKEYCODE_SHIFT_LEFT): .leftShift, Int32(AKEYCODE_SHIFT_RIGHT): .rightShift,
            Int32(AKEYCODE_CTRL_LEFT): .leftControl, Int32(AKEYCODE_CTRL_RIGHT): .rightControl,
            Int32(AKEYCODE_ALT_LEFT): .leftAlt, Int32(AKEYCODE_ALT_RIGHT): .rightAlt,
            Int32(AKEYCODE_META_LEFT): .leftSuper, Int32(AKEYCODE_META_RIGHT): .rightSuper,
        ]
        let letters: [Key] = [.a, .b, .c, .d, .e, .f, .g, .h, .i, .j, .k, .l, .m, .n, .o, .p, .q, .r, .s, .t, .u, .v, .w, .x, .y, .z]
        for (i, key) in letters.enumerated() { map[Int32(AKEYCODE_A) + Int32(i)] = key }
        let digits: [Key] = [.num0, .num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9]
        for (i, key) in digits.enumerated() { map[Int32(AKEYCODE_0) + Int32(i)] = key }
        let numpad: [Key] = [.numpad0, .numpad1, .numpad2, .numpad3, .numpad4, .numpad5, .numpad6, .numpad7, .numpad8, .numpad9]
        for (i, key) in numpad.enumerated() { map[Int32(AKEYCODE_NUMPAD_0) + Int32(i)] = key }
        let functions: [Key] = [.f1, .f2, .f3, .f4, .f5, .f6, .f7, .f8, .f9, .f10, .f11, .f12]
        for (i, key) in functions.enumerated() { map[Int32(AKEYCODE_F1) + Int32(i)] = key }
        return map
    }()
}

/// Something that arrived between frames, for `AndroidWindow.pollEvents`.
private enum QueuedEvent {
    case touch(id: Int, phase: TouchPhase, position: Vec2, pressure: Float)
    case mouseMove(Vec2)
    case mouseButton(MouseButton, down: Bool)
    case scroll(Vec2)
    case key(Key, down: Bool, modifiers: KeyModifiers, isRepeat: Bool)
    case text(String)
}

/// The motion sensors on the main looper. Android's axes are the device's natural (portrait, on
/// phones) frame, as `DeviceMotion` wants; gravity and acceleration are negated and divided by g
/// to match CoreMotion's convention ((0, -1, 0) held upright). Gravity and linear acceleration
/// come from the fused sensors, or the raw accelerometer (low-pass filtered) where they're
/// missing; the attitude from the game rotation vector (no magnetometer: drifts in yaw, doesn't
/// jump near metal), relative to where the sensor started.
@MainActor
final class AndroidMotionSensors {
    private var queue: OpaquePointer?
    private var sensors: [(type: Int32, sensor: OpaquePointer)] = []
    private var running = false
    private var gravity = Vec3.zero
    private var linear: Vec3?
    private var accelerometer = Vec3.zero
    private var rotationRate = Vec3.zero
    private var attitude = Quat.identity
    private var received = false

    func start() {
        guard !running else { return }
        if queue == nil { create() }
        guard let queue else { return }
        running = true
        for (_, sensor) in sensors {
            // 60 Hz, delivered without batching.
            ASensorEventQueue_registerSensor(queue, sensor, 16_667, 0)
        }
    }

    func stop() {
        guard running, let queue else { return }
        running = false
        for (_, sensor) in sensors { ASensorEventQueue_disableSensor(queue, sensor) }
    }

    private func create() {
        guard let manager = ASensorManager_getInstanceForPackage(nil) else { return }
        for type in [ASENSOR_TYPE_GRAVITY, ASENSOR_TYPE_LINEAR_ACCELERATION, ASENSOR_TYPE_GYROSCOPE,
                     ASENSOR_TYPE_GAME_ROTATION_VECTOR, ASENSOR_TYPE_ACCELEROMETER] {
            if let sensor = ASensorManager_getDefaultSensor(manager, Int32(type)) { sensors.append((Int32(type), sensor)) }
        }
        guard !sensors.isEmpty else { return }
        queue = ASensorManager_createEventQueue(manager, AndroidApp.mainLooper, AndroidApp.sensorLooperIdent, { _, _, data in
            guard let data else { return 1 }
            MainActor.assumeIsolated { Unmanaged<AndroidMotionSensors>.fromOpaque(data).takeUnretainedValue().drain() }
            return 1
        }, Unmanaged.passUnretained(self).toOpaque())
    }

    private func drain() {
        guard let queue else { return }
        var event = ASensorEvent()
        while ASensorEventQueue_getEvents(queue, &event, 1) > 0 {
            let v = withUnsafeBytes(of: &event) { raw in
                (0..<4).map { raw.load(fromByteOffset: 24 + $0 * 4, as: Float.self) }
            }
            let g: Float = 9.80665
            received = true
            switch event.type {
            case Int32(ASENSOR_TYPE_GRAVITY): gravity = Vec3(-v[0], -v[1], -v[2]) / g
            case Int32(ASENSOR_TYPE_LINEAR_ACCELERATION): linear = Vec3(-v[0], -v[1], -v[2]) / g
            case Int32(ASENSOR_TYPE_GYROSCOPE): rotationRate = Vec3(v[0], v[1], v[2])
            case Int32(ASENSOR_TYPE_GAME_ROTATION_VECTOR):
                // x, y, z are sin(θ/2)·axis; w (values[3]) is cos(θ/2).
                attitude = Quat(v[0], v[1], v[2], v[3])
            case Int32(ASENSOR_TYPE_ACCELEROMETER):
                accelerometer = Vec3(-v[0], -v[1], -v[2]) / g
            default: break
            }
        }
    }

    /// The latest values, or nil before the first sensor event.
    func reading() -> DeviceMotion? {
        guard received else { return nil }
        let hasGravitySensor = sensors.contains { $0.type == Int32(ASENSOR_TYPE_GRAVITY) }
        if !hasGravitySensor { gravity = gravity * 0.9 + accelerometer * 0.1 }
        let user = linear ?? (accelerometer - gravity)
        return DeviceMotion(isAvailable: true, gravity: gravity, userAcceleration: user, rotationRate: rotationRate, attitude: attitude)
    }
}

/// Gamepads from Android's input events: buttons are key events with gamepad key codes, sticks
/// and triggers are joystick motion events. One snapshot per input device id.
@MainActor
final class AndroidGamepads {
    private var pads: [Int32: GamepadSnapshot] = [:]
    private var order: [Int32] = []

    func snapshots() -> [GamepadSnapshot] { order.compactMap { pads[$0] } }

    private static let gamepadSources = UInt32(AINPUT_SOURCE_GAMEPAD) | UInt32(AINPUT_SOURCE_JOYSTICK)

    private static let buttons: [Int32: GamepadButton] = [
        Int32(AKEYCODE_BUTTON_A): .south, Int32(AKEYCODE_BUTTON_B): .east, Int32(AKEYCODE_BUTTON_X): .west,
        Int32(AKEYCODE_BUTTON_Y): .north, Int32(AKEYCODE_BUTTON_L1): .leftShoulder, Int32(AKEYCODE_BUTTON_R1): .rightShoulder,
        Int32(AKEYCODE_BUTTON_THUMBL): .leftStickClick, Int32(AKEYCODE_BUTTON_THUMBR): .rightStickClick,
        Int32(AKEYCODE_DPAD_UP): .dpadUp, Int32(AKEYCODE_DPAD_DOWN): .dpadDown,
        Int32(AKEYCODE_DPAD_LEFT): .dpadLeft, Int32(AKEYCODE_DPAD_RIGHT): .dpadRight,
        Int32(AKEYCODE_BUTTON_START): .start, Int32(AKEYCODE_BUTTON_SELECT): .back, Int32(AKEYCODE_BUTTON_MODE): .guide,
    ]

    private func pad(_ event: OpaquePointer) -> Int32 {
        let id = AInputEvent_getDeviceId(event)
        if pads[id] == nil {
            pads[id] = GamepadSnapshot(id: Int(id), name: "Gamepad")
            order.append(id)
        }
        return id
    }

    func handleKey(_ event: OpaquePointer, code: Int32, action: Int32, source: UInt32) -> Bool {
        guard source & UInt32(AINPUT_SOURCE_GAMEPAD) == UInt32(AINPUT_SOURCE_GAMEPAD), let button = Self.buttons[code] else { return false }
        let id = pad(event)
        if action == Int32(AKEY_EVENT_ACTION_DOWN) { pads[id]?.buttons.insert(button) }
        if action == Int32(AKEY_EVENT_ACTION_UP) { pads[id]?.buttons.remove(button) }
        return true
    }

    func handleMotion(_ event: OpaquePointer, source: UInt32) -> Bool {
        guard source & UInt32(AINPUT_SOURCE_JOYSTICK) == UInt32(AINPUT_SOURCE_JOYSTICK) else { return false }
        let id = pad(event)
        func axis(_ a: Int32) -> Float { AMotionEvent_getAxisValue(event, a, 0) }
        // Android's sticks have y down; the engine's have y up.
        pads[id]?.leftStick = Vec2(axis(Int32(AMOTION_EVENT_AXIS_X)), -axis(Int32(AMOTION_EVENT_AXIS_Y)))
        pads[id]?.rightStick = Vec2(axis(Int32(AMOTION_EVENT_AXIS_Z)), -axis(Int32(AMOTION_EVENT_AXIS_RZ)))
        pads[id]?.leftTrigger = max(axis(Int32(AMOTION_EVENT_AXIS_LTRIGGER)), axis(Int32(AMOTION_EVENT_AXIS_BRAKE)))
        pads[id]?.rightTrigger = max(axis(Int32(AMOTION_EVENT_AXIS_RTRIGGER)), axis(Int32(AMOTION_EVENT_AXIS_GAS)))
        // The d-pad as a hat.
        let hatX = axis(Int32(AMOTION_EVENT_AXIS_HAT_X)), hatY = axis(Int32(AMOTION_EVENT_AXIS_HAT_Y))
        for (button, on) in [(GamepadButton.dpadLeft, hatX < -0.5), (.dpadRight, hatX > 0.5), (.dpadUp, hatY < -0.5), (.dpadDown, hatY > 0.5)] {
            if on { pads[id]?.buttons.insert(button) } else { pads[id]?.buttons.remove(button) }
        }
        return true
    }
}
#endif
