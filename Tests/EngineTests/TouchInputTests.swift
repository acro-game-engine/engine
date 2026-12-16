import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineAssets
@testable import EngineUI
@testable import EngineGameUI

// Touch and gyro input (Roadmap 14C): the touch lifecycle, gesture recognition, touch bindings,
// virtual sticks / buttons / look areas, the UI's touch pointer and gyro aiming.

/// An `Input` with a hand-driven clock, fed one frame at a time.
@MainActor private final class TouchRig {
    let input = Input()
    var now: Double = 100

    init(screen: Vec2 = Vec2(1000, 500)) {
        input.touchClock = { [unowned self] in now }
        input.screenSize = screen
    }

    /// One frame: `events` reported, then the frame ends `dt` seconds after the previous one.
    func frame(_ events: [InputEvent] = [], dt: Double = 1.0 / 60) {
        now += dt
        input.beginFrame()
        for event in events { input.inject(event) }
        input.endEvents()
    }

    func down(_ id: Int, _ p: Vec2) -> InputEvent { .touch(id: id, phase: .began, position: p) }
    func move(_ id: Int, _ p: Vec2) -> InputEvent { .touch(id: id, phase: .moved, position: p) }
    func up(_ id: Int, _ p: Vec2) -> InputEvent { .touch(id: id, phase: .ended, position: p) }

    var kinds: [TouchGestureKind] { input.gestures.events.map(\.kind) }
}

@MainActor @Suite struct TouchInputTests {
    // MARK: Touch state

    @Test func touchesGoFromBeganThroughStationaryToEndedAndAreRemoved() throws {
        let rig = TouchRig()
        rig.frame([rig.down(7, Vec2(10, 20))])
        var touch = try #require(rig.input.touch(id: 7))
        #expect(touch.phase == .began && touch.position == Vec2(10, 20) && touch.startPosition == Vec2(10, 20))
        #expect(rig.input.touchEvents == [TouchEvent(id: 7, phase: .began, position: Vec2(10, 20))])

        rig.frame()
        touch = try #require(rig.input.touch(id: 7))
        #expect(touch.phase == .stationary && touch.delta == .zero && rig.input.touchEvents.isEmpty)
        #expect(abs(touch.duration - 1.0 / 60) < 1e-9)

        rig.frame([rig.move(7, Vec2(15, 20)), rig.move(7, Vec2(18, 24))])
        touch = try #require(rig.input.touch(id: 7))
        #expect(touch.phase == .moved && touch.position == Vec2(18, 24) && touch.delta == Vec2(8, 4))

        rig.frame([rig.up(7, Vec2(18, 24))])
        #expect(rig.input.touch(id: 7)?.phase == .ended, "a lifted touch stays for the frame it lifted in")
        rig.frame()
        #expect(rig.input.touch(id: 7) == nil && rig.input.touches.isEmpty)
    }

    @Test func aTouchThatGoesDownAndUpInOneFrameIsSeenOnce() {
        let rig = TouchRig()
        rig.frame([rig.down(1, Vec2(5, 5)), rig.up(1, Vec2(5, 5))])
        #expect(rig.input.touches.map(\.phase) == [.ended])
        #expect(rig.input.touchEvents.map(\.phase) == [.began, .ended])
        #expect(rig.kinds == [.tap])
        rig.frame()
        #expect(rig.input.touches.isEmpty)
    }

    @Test func cancellingTouchesAndClaimsLastUntilTheTouchLifts() {
        let rig = TouchRig()
        rig.frame([rig.down(1, Vec2(5, 5)), rig.down(2, Vec2(50, 5))])
        rig.input.claimTouch(2)
        #expect(rig.input.unclaimedTouches.map(\.id) == [1])
        rig.frame()
        #expect(rig.input.isTouchClaimed(2))
        rig.input.cancelAllTouches()
        #expect(rig.input.touches.allSatisfy { $0.phase == .cancelled })
        rig.frame()
        #expect(rig.input.touches.isEmpty && !rig.input.isTouchClaimed(2))
    }

    // MARK: Gestures

    @Test func tapsAndDoubleTaps() {
        let rig = TouchRig()
        let p = Vec2(100, 100)
        rig.frame([rig.down(1, p)])
        rig.frame([rig.up(1, p)], dt: 0.1)
        #expect(rig.kinds == [.tap])
        rig.frame([], dt: 0.05)
        #expect(rig.kinds.isEmpty, "gestures last one frame")
        rig.frame([rig.down(2, p + Vec2(5, 0))], dt: 0.05)
        rig.frame([rig.up(2, p + Vec2(5, 0))], dt: 0.05)
        #expect(rig.kinds == [.tap, .doubleTap])
        // A third tap starts over; a slow one isn't a double tap.
        rig.frame([rig.down(3, p)], dt: 0.05)
        rig.frame([rig.up(3, p)], dt: 0.05)
        #expect(rig.kinds == [.tap])
        rig.frame([rig.down(4, p)], dt: 0.6)
        rig.frame([rig.up(4, p)], dt: 0.05)
        #expect(rig.kinds == [.tap])
    }

    @Test func aHeldOrMovedTouchIsNotATap() {
        let rig = TouchRig()
        rig.frame([rig.down(1, Vec2(100, 100))])
        rig.frame([rig.up(1, Vec2(100, 100))], dt: 0.4)
        #expect(rig.kinds.isEmpty, "longer than tapMaxDuration")
        rig.frame([rig.down(2, Vec2(100, 100))])
        rig.frame([rig.move(2, Vec2(130, 100))], dt: 0.05)
        rig.frame([rig.up(2, Vec2(130, 100))], dt: 0.05)
        #expect(!rig.kinds.contains(.tap), "moved past the slop")
    }

    @Test func longPressFiresOnceAndHoldsUntilLifted() {
        let rig = TouchRig()
        let p = Vec2(200, 200)
        rig.frame([rig.down(1, p)])
        rig.frame([], dt: 0.3)
        #expect(rig.kinds.isEmpty && rig.input.gestures.longPresses.isEmpty)
        rig.frame([rig.move(1, p + Vec2(3, 0))], dt: 0.25)
        #expect(rig.kinds == [.longPress])
        #expect(rig.input.gestures.longPresses.map(\.touchID) == [1])
        rig.frame([], dt: 0.2)
        #expect(rig.kinds.isEmpty && rig.input.gestures.longPresses.count == 1)
        rig.frame([rig.up(1, p)], dt: 0.1)
        #expect(rig.kinds.isEmpty && rig.input.gestures.longPresses.isEmpty, "no tap after a long press")
    }

    @Test func swipesReportTheirDirection() {
        let rig = TouchRig()
        let cases: [(Vec2, SwipeDirection)] = [(Vec2(-120, 10), .left), (Vec2(120, -10), .right), (Vec2(5, -90), .up), (Vec2(-5, 90), .down)]
        for (i, (offset, direction)) in cases.enumerated() {
            let start = Vec2(500, 250)
            rig.frame([rig.down(i, start)], dt: 1)
            rig.frame([rig.move(i, start + offset / 2)], dt: 0.05)
            rig.frame([rig.up(i, start + offset)], dt: 0.05)
            let swipe = rig.input.gestures.events.first { $0.kind == .swipe }
            #expect(swipe?.direction == direction && swipe?.startPosition == start)
        }
        // Too slow: a drag, not a swipe.
        rig.frame([rig.down(9, Vec2(0, 0))], dt: 1)
        rig.frame([rig.move(9, Vec2(100, 0))], dt: 0.4)
        rig.frame([rig.up(9, Vec2(200, 0))], dt: 0.4)
        #expect(!rig.kinds.contains(.swipe))
    }

    @Test func dragsBeginPastTheSlopAndEndWithTheTouch() throws {
        let rig = TouchRig()
        rig.frame([rig.down(1, Vec2(100, 100))])
        #expect(rig.input.gestures.drag == nil)
        rig.frame([rig.move(1, Vec2(105, 100))])
        #expect(rig.input.gestures.drag == nil, "inside the slop")
        rig.frame([rig.move(1, Vec2(125, 90))])
        var drag = try #require(rig.input.gestures.drag)
        #expect(drag.phase == .began && drag.delta == Vec2(20, -10) && drag.translation == Vec2(25, -10))
        rig.frame([rig.move(1, Vec2(130, 90))])
        drag = try #require(rig.input.gestures.drag)
        #expect(drag.phase == .moved && drag.delta == Vec2(5, 0))
        rig.frame()
        #expect(rig.input.gestures.drag?.phase == .stationary)
        rig.frame([rig.up(1, Vec2(130, 90))])
        #expect(rig.input.gestures.drag?.phase == .ended)
        rig.frame()
        #expect(rig.input.gestures.drag == nil)
    }

    @Test func twoFingersPinchAndRotateInsteadOfTapping() throws {
        let rig = TouchRig()
        rig.frame([rig.down(1, Vec2(400, 250)), rig.down(2, Vec2(600, 250))])
        var pinch = try #require(rig.input.gestures.pinch)
        #expect(pinch.phase == .began && pinch.scale == 1 && pinch.center == Vec2(500, 250))
        // Spread to twice the distance.
        rig.frame([rig.move(1, Vec2(300, 250)), rig.move(2, Vec2(700, 250))])
        pinch = try #require(rig.input.gestures.pinch)
        #expect(abs(pinch.scale - 2) < 1e-5 && abs(pinch.scaleDelta - 2) < 1e-5 && abs(pinch.rotation) < 1e-5)
        // Turn a quarter clockwise on screen (y down): finger 2 goes below the center.
        rig.frame([rig.move(1, Vec2(500, 50)), rig.move(2, Vec2(500, 450))])
        pinch = try #require(rig.input.gestures.pinch)
        #expect(abs(pinch.rotationDelta - .pi / 2) < 1e-4 && abs(pinch.scaleDelta - 1) < 1e-5)
        rig.frame([rig.up(1, Vec2(500, 50)), rig.up(2, Vec2(500, 450))], dt: 0.05)
        #expect(rig.input.gestures.pinch?.phase == .ended)
        #expect(rig.kinds.isEmpty, "two fingers make no taps, swipes or drags")
        #expect(rig.input.gestures.drag == nil)
        rig.frame()
        #expect(rig.input.gestures.pinch == nil)
    }

    @Test func claimedTouchesMakeNoGesturesAndDontSpoilOthers() throws {
        let rig = TouchRig()
        // The look finger is dragging when a thumb lands on a virtual stick, which claims it.
        rig.frame([rig.down(1, Vec2(800, 250))])
        rig.frame([rig.move(1, Vec2(830, 250))])
        #expect(rig.input.gestures.drag?.touchID == 1)
        rig.frame([rig.move(1, Vec2(840, 250)), rig.down(2, Vec2(100, 400))])
        rig.input.claimTouch(2)
        rig.frame([rig.move(1, Vec2(850, 250)), rig.move(2, Vec2(140, 400))])
        let drag = try #require(rig.input.gestures.drag)
        #expect(drag.touchID == 1 && drag.delta == Vec2(10, 0), "the claimed thumb doesn't turn the drag into a pinch")
        #expect(rig.input.gestures.pinch == nil)
        rig.frame([rig.up(2, Vec2(140, 400))], dt: 0.05)
        #expect(!rig.kinds.contains(.tap))
    }

    // MARK: Bindings

    @Test func touchSourcesEncodeAsShortStrings() throws {
        let sources: [InputSource] = [.touch(.tap), .touch(.swipeLeft, .right), .touch(.press, TouchRegion(x: 0.5, y: 0, width: 0.5, height: 1)),
                                      .touch(.longPress, TouchRegion(x: 0.25, y: 0.5, width: 0.5, height: 0.5)), .virtualButton("fire")]
        let codes = sources.map(\.encoded)
        #expect(codes == ["touch.tap", "touch.swipeLeft@right", "touch.press@right", "touch.longPress@0.25,0.5,0.5,0.5", "virtual.fire"])
        for (source, code) in zip(sources, codes) { #expect(InputSource.parse(code) == source) }
        #expect(InputSource.parse("touch.wiggle") == nil && InputSource.parse("touch.tap@nowhere") == nil && InputSource.parse("virtual.") == nil)
        #expect(InputSource.touch(.swipeLeft, .right).displayName == "Swipe Left (Right)")
        #expect(InputSource.virtualButton("fire").displayName == "Fire")
        #expect(!InputSource.touch(.tap).isGamepad)
    }

    @Test func bindingsWithDeltasRoundTripAndOldFilesStillLoad() throws {
        var map = InputBindings()
        map.buttons.append(.init("jump", [.key(.space), .touch(.tap, .right)]))
        map.vectors.append(.init("move", [.stick(stick: .left), .virtualStick(name: "move")]))
        map.deltas.append(.init("look", [.mouse(scale: 0.003), .touchDrag(region: .right, scale: 0.005), .virtualLook(name: "look", scale: 0.005),
                                         .gyro(settings: GyroSettings(sensitivity: 1.5, invertY: true)), .gamepadGyro(settings: GyroSettings()),
                                         .stick(stick: .right, speed: 3)]))
        map.deltas.append(.init("zoom", [.pinch(scale: 1), .rotate(scale: 1), .twoFingerPan(scale: 1)]))
        let json = try map.json()
        #expect(try InputBindings(json: json) == map)
        #expect(String(decoding: json, as: UTF8.self).contains("\"touch.tap@right\""))

        let plain = InputBindings()
        #expect(!String(decoding: try plain.json(), as: UTF8.self).contains("deltas"), "no deltas key while there are none")
        let old = try InputBindings(json: Data(#"{"buttons": [{"name": "jump", "bindings": ["key.space"]}]}"#.utf8))
        #expect(old.buttons.count == 1 && old.axes.isEmpty && old.deltas.isEmpty)
        let gyro = try JSONDecoder().decode(GyroSettings.self, from: Data(#"{"sensitivity": 2}"#.utf8))
        #expect(gyro.sensitivity == 2 && gyro.smoothing == GyroSettings().smoothing)
    }

    @Test func touchBindingsCountWhereTheTouchStarted() {
        let rig = TouchRig(screen: Vec2(1000, 500))
        var map = InputBindings()
        map.buttons.append(.init("fire", [.touch(.tap, .right)]))
        map.buttons.append(.init("aim", [.touch(.press, .left)]))
        map.buttons.append(.init("dodge", [.touch(.swipeUp)]))
        let actions = InputActions(bindings: map)
        func frame(_ events: [InputEvent] = [], dt: Double = 1.0 / 60) {
            rig.frame(events, dt: dt)
            actions.update(rig.input)
        }
        frame([rig.down(1, Vec2(800, 250))])
        frame([rig.up(1, Vec2(800, 250))], dt: 0.05)
        #expect(actions.wasPressed("fire"))
        frame()
        #expect(!actions.isPressed("fire") && actions.wasReleased("fire"))
        frame([rig.down(2, Vec2(200, 250))])
        frame([rig.up(2, Vec2(200, 250))], dt: 0.05)
        #expect(!actions.wasPressed("fire"), "a tap in the left half")
        frame([rig.down(3, Vec2(100, 100))], dt: 1)
        #expect(actions.isPressed("aim"))
        frame([], dt: 0.5)
        #expect(actions.isPressed("aim"))
        frame([rig.move(3, Vec2(100, 0)), rig.up(3, Vec2(100, 0))], dt: 0.05)
        #expect(!actions.isPressed("aim"))
        frame([rig.down(4, Vec2(500, 400))], dt: 1)
        frame([rig.move(4, Vec2(500, 300))], dt: 0.05)
        frame([rig.up(4, Vec2(500, 250))], dt: 0.05)
        #expect(actions.wasPressed("dodge"))
    }

    @Test func listeningBindsASwipe() {
        let rig = TouchRig()
        var map = InputBindings()
        map.buttons.append(.init("dodge", [.key(.q)]))
        let actions = InputActions(bindings: map)
        #expect(actions.listen(for: .button("dodge", slot: 1)))
        rig.frame(); actions.update(rig.input)
        rig.frame([rig.down(1, Vec2(500, 400))], dt: 1); actions.update(rig.input)
        rig.frame([rig.up(1, Vec2(500, 250))], dt: 0.1); actions.update(rig.input)
        #expect(actions.bindings.buttons[0].bindings == [.key(.q), .touch(.swipeUp)])
        #expect(actions.listeningTarget == nil)
    }

    @Test func pinchAndDragDeltasAddUp() {
        let rig = TouchRig()
        var map = InputBindings()
        map.deltas.append(.init("zoom", [.pinch(scale: 1)]))
        map.deltas.append(.init("look", [.touchDrag(region: .right, scale: 2)]))
        let actions = InputActions(bindings: map)
        rig.frame([rig.down(1, Vec2(400, 250)), rig.down(2, Vec2(600, 250))]); actions.update(rig.input, dt: 1.0 / 60)
        rig.frame([rig.move(1, Vec2(300, 250)), rig.move(2, Vec2(700, 250))]); actions.update(rig.input, dt: 1.0 / 60)
        #expect(abs(actions.delta("zoom").x - logf(2)) < 1e-5)
        #expect(actions.delta("look") == .zero)
        rig.frame([rig.up(1, Vec2(300, 250)), rig.up(2, Vec2(700, 250))]); actions.update(rig.input, dt: 1.0 / 60)
        rig.frame([rig.down(3, Vec2(800, 250))]); actions.update(rig.input, dt: 1.0 / 60)
        rig.frame([rig.move(3, Vec2(820, 240))]); actions.update(rig.input, dt: 1.0 / 60)
        #expect(actions.delta("look") == Vec2(40, 20), "points times scale, y up")
    }

    @Test func keymapsFireOnTouchesAndVirtualButtons() throws {
        var map = KeybindMap.mmo
        let jump = try #require(map.actions.firstIndex { $0.id == "jump" })
        map.actions[jump].secondary = try #require(Keybind("virtual.jump"))
        let interact = try #require(map.actions.firstIndex { $0.id == "sitStand" })
        map.actions[interact].secondary = try #require(Keybind("touch.doubleTap@left"))
        let keybinds = Keybinds(defaults: map)
        let rig = TouchRig()
        rig.frame(); keybinds.update(rig.input)
        rig.input.setVirtualButton("jump")
        keybinds.update(rig.input)
        #expect(keybinds.wasPressed("jump"))
        rig.frame(); keybinds.update(rig.input)
        #expect(!keybinds.isDown("jump"))
        // A pad button emulated on screen fires the gamepad binding (jump: pad.south).
        rig.frame(); rig.input.setVirtualButton("A", emulating: .south); keybinds.update(rig.input)
        #expect(keybinds.wasPressed("jump"))
        let id = map.actions[interact].id
        for (i, x) in [Float(100), 105].enumerated() {
            rig.frame([rig.down(10 + i, Vec2(x, 100))], dt: 0.05); keybinds.update(rig.input)
            rig.frame([rig.up(10 + i, Vec2(x, 100))], dt: 0.05); keybinds.update(rig.input)
        }
        #expect(keybinds.wasPressed(id))
    }

    // MARK: Virtual controls

    @Test func virtualStickMath() {
        let c = Vec2(100, 100)
        #expect(VirtualStickMath.value(touch: c, center: c, radius: 50, deadzone: 0) == .zero)
        #expect(VirtualStickMath.value(touch: Vec2(150, 100), center: c, radius: 50, deadzone: 0) == Vec2(1, 0))
        #expect(VirtualStickMath.value(touch: Vec2(100, 75), center: c, radius: 50, deadzone: 0) == Vec2(0, 0.5), "screen up is +y")
        let far = VirtualStickMath.value(touch: Vec2(300, 100), center: c, radius: 50, deadzone: 0)
        #expect(far == Vec2(1, 0), "clamped to length 1")
        #expect(VirtualStickMath.value(touch: Vec2(104, 100), center: c, radius: 50, deadzone: 0.1) == .zero, "inside the deadzone")
        let edge = VirtualStickMath.value(touch: Vec2(125, 100), center: c, radius: 50, deadzone: 0.2)
        #expect(abs(edge.x - 0.375) < 1e-5 && edge.y == 0, "rescaled past the deadzone")
        #expect(VirtualStickMath.floatingCenter(touch: Vec2(10, 300), area: (0, 0, 400, 400), radius: 60) == Vec2(60, 300))
        #expect(VirtualStickMath.floatingCenter(touch: Vec2(200, 200), area: (0, 0, 400, 400), radius: 60) == Vec2(200, 200))
        #expect(VirtualStickMath.knobPosition(touch: Vec2(300, 100), center: c, radius: 50) == Vec2(150, 100))
    }

    @Test func aVirtualStickDrivesTheSameActionsAsAGamepadStick() {
        let input = Input()
        var map = InputBindings()
        map.vectors.append(.init("move", [.composite(up: .key(.w), down: .key(.s), left: .key(.a), right: .key(.d)), .stick(stick: .left)]))
        map.vectors.append(.init("named", [.virtualStick(name: "move")]))
        map.axes.append(.init("strafe", [.source(input: .gamepadAxis(.leftStickX))]))
        map.buttons.append(.init("jump", [.gamepadButton(.south)]))
        map.buttons.append(.init("fire", [.virtualButton("fire")]))
        let actions = InputActions(bindings: map)
        input.beginFrame()
        input.setVirtualStick("move", Vec2(0.6, 0.8), emulating: .left)
        input.setVirtualButton("A", emulating: .south)
        input.setVirtualButton("fire")
        input.endEvents()
        actions.update(input)
        #expect(actions.vector("move") == Vec2(0.6, 0.8) && actions.vector("named") == Vec2(0.6, 0.8))
        #expect(actions.value("strafe") == 0.6)
        #expect(actions.isPressed("jump") && actions.isPressed("fire"))
        // Values last one frame.
        input.beginFrame()
        input.endEvents()
        actions.update(input)
        #expect(actions.vector("move") == .zero && !actions.isPressed("jump") && actions.wasReleased("fire"))
    }

    @Test func virtualControlsClaimTheirTouchesAndReportByName() {
        let rig = TouchRig()
        let stick = VirtualJoystick(name: "move", mode: .floating, emulating: .left)
        stick.frame = UIRect(x: 0, y: 0, width: 500, height: 500)
        stick.radius = 50
        stick.deadzone = 0
        let button = VirtualButton("Jump", name: "jump", emulating: .south)
        button.frame = UIRect(x: 900, y: 400, width: 80, height: 80)
        var presses = 0
        button.onPress = { presses += 1 }
        let look = TouchLookArea(name: "look")
        look.frame = UIRect(x: 500, y: 0, width: 500, height: 400)
        func update() { for control: any TouchControl in [button, look, stick] { control.updateTouches(rig.input.touches, input: rig.input) } }

        rig.frame([rig.down(1, Vec2(200, 300)), rig.down(2, Vec2(940, 440)), rig.down(3, Vec2(700, 100))])
        update()
        #expect(rig.input.isTouchClaimed(1) && rig.input.isTouchClaimed(2) && rig.input.isTouchClaimed(3))
        #expect(rig.input.virtualStick("move") == .zero, "a floating stick centers under the finger")
        #expect(rig.input.isVirtualButtonDown("jump") && rig.input.isVirtualPadButtonDown(.south) && presses == 1)
        rig.frame([rig.move(1, Vec2(250, 300)), rig.move(3, Vec2(710, 95))])
        update()
        #expect(rig.input.virtualStick("move") == Vec2(1, 0) && rig.input.virtualPadStick(.left) == Vec2(1, 0))
        #expect(rig.input.virtualLook("look") == Vec2(10, -5))
        #expect(rig.input.isVirtualButtonDown("jump") && presses == 1)
        #expect(rig.input.gestures.drag == nil, "claimed touches make no drags")
        rig.frame([rig.up(1, Vec2(250, 300)), rig.up(2, Vec2(940, 440))])
        update()
        #expect(rig.input.virtualStick("move") == .zero && !rig.input.isVirtualButtonDown("jump") && stick.trackedTouch == nil)
        // A touch that starts outside a control is left alone.
        rig.frame([rig.down(4, Vec2(800, 450))])
        update()
        #expect(!rig.input.isTouchClaimed(4))
    }

    @Test func uiBuildTouchControlsRunInAUIContext() throws {
        var build = UIBuild(widgets: [
            UIBuildWidget(id: "move", type: .virtualStick, anchor: .bottomLeft, width: 200, height: 200, variant: "fixed", emulates: "left"),
            UIBuildWidget(id: "jumpButton", type: .virtualButton, anchor: .bottomRight, width: 90, height: 90, text: "Jump", event: "jump", emulates: "south"),
            UIBuildWidget(id: "play", type: .button, anchor: .center, text: "Play"),
        ])
        build.safeArea = 0
        #expect(build.validate().isEmpty)
        let data = try JSONEncoder().encode(build)
        #expect(try JSONDecoder().decode(UIBuild.self, from: data) == build)
        var bad = build
        bad.widgets[0].emulates = "middle"
        bad.widgets[1].emulates = "jump"
        #expect(bad.validate().count == 2)

        let view = UIBuildView(build)
        var events: [String] = []
        view.onEvent = { events.append($0.name) }
        let context = UIContext.gameUI()
        context.root.addChild(view)
        let rig = TouchRig(screen: Vec2(1280, 720))
        func frame(_ e: [InputEvent]) {
            rig.frame(e)
            context.update(input: rig.input, dt: 1.0 / 60, viewportSize: Vec2(1280, 720), scale: 1)
        }
        frame([])
        let stick = try #require(view.widget("move") as? VirtualJoystick)
        #expect(stick.emulating == .left && stick.mode == .fixed && stick.name == "move")
        let jump = try #require(view.widget("jumpButton") as? VirtualButton)
        #expect(jump.name == "jump" && jump.title == "Jump")
        let center = stick.frame.center
        frame([rig.down(1, center), rig.down(2, jump.frame.center)])
        frame([rig.move(1, center + Vec2(100, 0))])
        #expect(rig.input.virtualPadStick(.left).x > 0.99 && rig.input.isVirtualPadButtonDown(.south))
        #expect(events == ["jump"])

        // A touch on a normal button presses it like the mouse; one on empty space stays the game's.
        let play = try #require(view.widget("play"))
        frame([rig.up(1, center), rig.up(2, jump.frame.center), rig.down(3, play.frame.center)])
        #expect(rig.input.isTouchClaimed(3))
        frame([rig.up(3, play.frame.center)])
        #expect(events == ["jump", "play"])
        frame([rig.down(4, Vec2(640, 100))])
        #expect(!rig.input.isTouchClaimed(4))
        frame([rig.up(4, Vec2(640, 100))])
        #expect(events == ["jump", "play"])
    }

    // MARK: Gyro

    @Test func gyroMapsRotationToLookWithDeadzoneInvertAndSmoothing() {
        var aim = GyroAim(settings: GyroSettings(sensitivity: 1, deadzone: 0, smoothing: 0))
        // Portrait: turning about the device's up axis (+y) looks left; about +x looks up.
        var look = aim.look(rotationRate: Vec3(0, 1, 0), dt: 0.1)
        #expect(abs(look.x + 0.1) < 1e-6 && look.y == 0)
        look = aim.look(rotationRate: Vec3(2, 0, 0), dt: 0.1)
        #expect(look.x == 0 && abs(look.y - 0.2) < 1e-6)
        aim.settings.invertY = true
        aim.settings.sensitivity = 2
        look = aim.look(rotationRate: Vec3(1, 0, 0), dt: 0.1)
        #expect(abs(look.y + 0.2) < 1e-6)
        // Landscape: the device's x axis is the screen's up (top to the left).
        aim.settings = GyroSettings(deadzone: 0, smoothing: 0, orientation: .landscapeLeft)
        look = aim.look(rotationRate: Vec3(1, 0, 0), dt: 0.1)
        #expect(abs(look.x + 0.1) < 1e-6)
        aim.settings.orientation = .landscapeRight
        look = aim.look(rotationRate: Vec3(1, 0, 0), dt: 0.1)
        #expect(abs(look.x - 0.1) < 1e-6)
        // The deadzone eats tremble and is subtracted above it.
        aim.settings = GyroSettings(deadzone: 0.05, smoothing: 0)
        #expect(aim.look(rotationRate: Vec3(0.03, 0, 0), dt: 0.1) == .zero)
        look = aim.look(rotationRate: Vec3(0.15, 0, 0), dt: 0.1)
        #expect(abs(look.y - 0.01) < 1e-6)
        // Smoothing eases into a step and settles on it.
        aim = GyroAim(settings: GyroSettings(deadzone: 0, smoothing: 0.05))
        let first = aim.look(rotationRate: Vec3(1, 0, 0), dt: 0.01).y
        #expect(first > 0 && first < 0.01)
        var last: Float = 0
        for _ in 0..<100 { last = aim.look(rotationRate: Vec3(1, 0, 0), dt: 0.01).y }
        #expect(abs(last - 0.01) < 1e-5)
    }

    @Test func gyroDeltasReadTheDeviceAndGamepads() {
        let input = Input()
        var map = InputBindings()
        map.deltas.append(.init("look", [.gyro(settings: GyroSettings(deadzone: 0, smoothing: 0)),
                                         .gamepadGyro(settings: GyroSettings(sensitivity: 2, deadzone: 0, smoothing: 0))]))
        let actions = InputActions(bindings: map)
        input.beginFrame()
        input.inject(.deviceMotion(DeviceMotion(isAvailable: true, rotationRate: Vec3(1, 0, 0))))
        input.endEvents()
        actions.update(input, dt: 0.1)
        #expect(abs(actions.delta("look").y - 0.1) < 1e-6)
        input.beginFrame()
        input.reportDeviceMotion(DeviceMotion())
        input.updateGamepads([GamepadSnapshot(id: 0), GamepadSnapshot(id: 1, motion: GamepadMotion(rotationRate: Vec3(0, -1, 0)))])
        input.endEvents()
        actions.update(input, dt: 0.1)
        #expect(input.gamepads[1].motion?.rotationRate == Vec3(0, -1, 0))
        #expect(abs(actions.delta("look").x - 0.2) < 1e-6 && actions.delta("look").y == 0)
    }
}
