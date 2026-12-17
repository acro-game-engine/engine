import Testing
@testable import EngineCore
@testable import EngineBackends

// How CanvasWindow turns touch and pen Pointer Events into touches (WebTouchMapping.swift), and
// the phone predicate the browser sets (PlatformTraits.swift).
@Suite struct WebTouchTrackerTests {
    @Test func aTapBeginsAndEndsOneTouch() {
        var tracker = WebTouchTracker()
        let down = tracker.handle(.down, pointerId: 17, position: Vec2(10, 20), pressure: 0.5)
        #expect(down == .init(id: 1, phase: .began, position: Vec2(10, 20), pressure: 0.5, primary: true))
        #expect(tracker.count == 1)
        // pointerup reports pressure 0: the last one stays.
        let up = tracker.handle(.up, pointerId: 17, position: Vec2(11, 21), pressure: 0)
        #expect(up == .init(id: 1, phase: .ended, position: Vec2(11, 21), pressure: 0.5, primary: true))
        #expect(tracker.isEmpty)
    }

    @Test func browserPointerIdsBecomeSmallStableIds() {
        var tracker = WebTouchTracker()
        #expect(tracker.handle(.down, pointerId: 301, position: .zero, pressure: 1)?.id == 1)
        #expect(tracker.handle(.down, pointerId: 302, position: .zero, pressure: 1)?.id == 2)
        #expect(tracker.handle(.move, pointerId: 302, position: Vec2(5, 5), pressure: 1)?.id == 2)
        #expect(tracker.handle(.move, pointerId: 301, position: Vec2(6, 6), pressure: 1)?.id == 1)
        // While a finger is down, new ones get new ids; once all lift, ids start at 1 again.
        #expect(tracker.handle(.up, pointerId: 301, position: .zero, pressure: 0)?.id == 1)
        #expect(tracker.handle(.down, pointerId: 303, position: .zero, pressure: 1)?.id == 3)
        _ = tracker.handle(.up, pointerId: 302, position: .zero, pressure: 0)
        _ = tracker.handle(.up, pointerId: 303, position: .zero, pressure: 0)
        #expect(tracker.handle(.down, pointerId: 304, position: .zero, pressure: 1)?.id == 1)
    }

    @Test func theFirstFingerDownIsPrimaryUntilItLifts() {
        var tracker = WebTouchTracker()
        #expect(tracker.handle(.down, pointerId: 1, position: .zero, pressure: 1)?.primary == true)
        #expect(tracker.handle(.down, pointerId: 2, position: .zero, pressure: 1)?.primary == false)
        #expect(tracker.handle(.move, pointerId: 2, position: .zero, pressure: 1)?.primary == false)
        #expect(tracker.handle(.up, pointerId: 1, position: .zero, pressure: 0)?.primary == true)
        // The second finger doesn't take over (as on iOS); the next one down while none is primary does.
        #expect(tracker.handle(.move, pointerId: 2, position: .zero, pressure: 1)?.primary == false)
        #expect(tracker.handle(.down, pointerId: 3, position: .zero, pressure: 1)?.primary == true)
    }

    @Test func pointersThatAreNotDownReportNothing() {
        var tracker = WebTouchTracker()
        // A pen hovering, or a finger that went down outside the canvas.
        #expect(tracker.handle(.move, pointerId: 9, position: .zero, pressure: 0) == nil)
        #expect(tracker.handle(.up, pointerId: 9, position: .zero, pressure: 0) == nil)
        #expect(tracker.handle(.cancel, pointerId: 9, position: .zero, pressure: 0) == nil)
        _ = tracker.handle(.down, pointerId: 9, position: .zero, pressure: 1)
        #expect(tracker.handle(.down, pointerId: 9, position: .zero, pressure: 1) == nil, "a second down of the same pointer")
    }

    @Test func aCancelledPointerEndsWhereItWas() {
        var tracker = WebTouchTracker()
        _ = tracker.handle(.down, pointerId: 4, position: Vec2(1, 2), pressure: 0.8)
        _ = tracker.handle(.move, pointerId: 4, position: Vec2(30, 40), pressure: 0.6)
        let cancel = tracker.handle(.cancel, pointerId: 4, position: .zero, pressure: 0)
        #expect(cancel == .init(id: 1, phase: .cancelled, position: Vec2(30, 40), pressure: 0.6, primary: true))
    }

    @Test func cancelAllEndsEveryTouchInOrder() {
        var tracker = WebTouchTracker()
        _ = tracker.handle(.down, pointerId: 50, position: Vec2(1, 1), pressure: 1)
        _ = tracker.handle(.down, pointerId: 40, position: Vec2(2, 2), pressure: 1)
        _ = tracker.handle(.down, pointerId: 60, position: Vec2(3, 3), pressure: 1)
        let reports = tracker.cancelAll()
        #expect(reports.map(\.id) == [1, 2, 3])
        #expect(reports.allSatisfy { $0.phase == .cancelled })
        #expect(reports.map(\.primary) == [true, false, false])
        #expect(reports.map(\.position) == [Vec2(1, 1), Vec2(2, 2), Vec2(3, 3)])
        #expect(tracker.isEmpty)
        #expect(tracker.cancelAll().isEmpty)
        #expect(tracker.handle(.down, pointerId: 70, position: .zero, pressure: 1)?.id == 1)
        // The cancelled pointers' late events report nothing.
        #expect(tracker.handle(.up, pointerId: 50, position: .zero, pressure: 0) == nil)
    }

    @Test func pressure() {
        #expect(WebTouchTracker.pressure(0.3, last: nil) == 0.3)
        #expect(WebTouchTracker.pressure(1.7, last: nil) == 1)
        #expect(WebTouchTracker.pressure(0, last: nil) == 1)
        #expect(WebTouchTracker.pressure(0, last: 0.4) == 0.4)
        #expect(WebTouchTracker.pressure(.nan, last: 0.4) == 0.4)
    }

    @Test func touchAndPenAreTouchesAndMiceAreNot() {
        #expect(WebTouchTracker.isTouch(pointerType: "touch"))
        #expect(WebTouchTracker.isTouch(pointerType: "pen"))
        #expect(!WebTouchTracker.isTouch(pointerType: "mouse"))
        #expect(!WebTouchTracker.isTouch(pointerType: ""))
    }

    @Test func compatibilityMouseEventsFollowTouches() {
        // While a finger is down every mouse event is the touch's.
        #expect(WebTouchTracker.isCompatibilityMouseEvent(timeStamp: 10_000, lastTouch: nil, touchesDown: true))
        // Shortly after a touch, mouse events are its compatibility events; later ones are a mouse's.
        #expect(WebTouchTracker.isCompatibilityMouseEvent(timeStamp: 1_300, lastTouch: 1_000, touchesDown: false))
        #expect(!WebTouchTracker.isCompatibilityMouseEvent(timeStamp: 1_000 + WebTouchTracker.compatibilityMouseWindow, lastTouch: 1_000, touchesDown: false))
        #expect(!WebTouchTracker.isCompatibilityMouseEvent(timeStamp: 500, lastTouch: nil, touchesDown: false))
    }

    @Test func safeAreaInsetsAreWhereThePagesReachIntoTheCanvas() {
        // A full-viewport canvas on a landscape phone with a notch on the left and a home indicator.
        let page = SafeAreaInsets(top: 0, left: 47, bottom: 21, right: 47)
        let full = WebTouchTracker.safeAreaInsets(pageInsets: page, viewport: Vec2(844, 390), canvasOrigin: .zero, canvasSize: Vec2(844, 390))
        #expect(full == SafeAreaInsets(top: 0, left: 47, bottom: 21, right: 47))
        // A canvas inset by the page already clears part (or all) of them.
        let inset = WebTouchTracker.safeAreaInsets(pageInsets: page, viewport: Vec2(844, 390), canvasOrigin: Vec2(50, 0), canvasSize: Vec2(750, 380))
        #expect(inset == SafeAreaInsets(top: 0, left: 0, bottom: 11, right: 3))
        // No insets: zero.
        #expect(WebTouchTracker.safeAreaInsets(pageInsets: .zero, viewport: Vec2(800, 600), canvasOrigin: .zero, canvasSize: Vec2(800, 600)) == .zero)
    }
}

@Suite struct PlatformTraitsTests {
    @Test func engineDeviceValues() {
        #expect(PlatformTraits.device("phone") == true)
        #expect(PlatformTraits.device("Mobile") == true)
        #expect(PlatformTraits.device("tablet") == true)
        #expect(PlatformTraits.device("desktop") == false)
        #expect(PlatformTraits.device(nil) == nil)
        #expect(PlatformTraits.device("toaster") == nil)
    }

    @Test func nativeDesktopsAreNotPhones() {
        #if os(macOS) || os(Linux) || os(Windows)
        #expect(!PlatformTraits.isPhone)
        #expect(!PlatformTraits.isTouchDevice)
        #endif
    }
}
