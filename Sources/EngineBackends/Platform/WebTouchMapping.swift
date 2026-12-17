import EngineCore

/// How the browser's touch and pen Pointer Events become the engine's touches, and how the page's
/// safe-area insets become the canvas's. Plain Swift (no JavaScriptKit), so it builds and is
/// unit-tested on every platform; `CanvasWindow` uses it in WebAssembly builds.
///
/// Touches behave as on iOS and Android (UIKitWindow, AndroidWindow): small ids, stable while the
/// finger is down and counted from 1 again once every finger has lifted; positions in CSS pixels
/// (window points) from the canvas's top-left; the first finger down while no other is the
/// primary one. Pointers the tracker never saw go down (a pen hovering, a finger that went down
/// outside the canvas) report nothing.
package struct WebTouchTracker {
    /// A Pointer Event of a touch or pen pointer, as `CanvasWindow` reads it.
    package enum Action: Equatable, Sendable {
        case down, move, up, cancel
    }

    /// A change to report through `Input.reportTouch`.
    package struct Report: Equatable, Sendable {
        package var id: Int
        package var phase: TouchPhase
        package var position: Vec2
        package var pressure: Float
        /// The touch that drives the emulated mouse when the window emulates one.
        package var primary: Bool

        package init(id: Int, phase: TouchPhase, position: Vec2, pressure: Float, primary: Bool) {
            self.id = id
            self.phase = phase
            self.position = position
            self.pressure = pressure
            self.primary = primary
        }
    }

    private struct Active {
        var id: Int
        var position: Vec2
        var pressure: Float
    }

    /// Pointer id → the touch it is.
    private var active: [Int: Active] = [:]
    /// The pointer id of the primary touch.
    private var primaryPointer: Int?
    private var nextID = 1

    package init() {}

    /// Whether any finger or pen is down.
    package var isEmpty: Bool { active.isEmpty }
    /// How many are down.
    package var count: Int { active.count }

    /// The report for a Pointer Event of pointer `pointerId` at `position` (canvas CSS pixels),
    /// or nil when there is nothing to report (a move of a pointer that isn't down, a second
    /// `down` of one that is).
    package mutating func handle(_ action: Action, pointerId: Int, position: Vec2, pressure: Float) -> Report? {
        switch action {
        case .down:
            guard active[pointerId] == nil else { return nil }
            let id = nextID
            nextID += 1
            let touch = Active(id: id, position: position, pressure: Self.pressure(pressure, last: nil))
            active[pointerId] = touch
            if primaryPointer == nil { primaryPointer = pointerId }
            return Report(id: id, phase: .began, position: position, pressure: touch.pressure, primary: primaryPointer == pointerId)
        case .move:
            guard var touch = active[pointerId] else { return nil }
            touch.position = position
            touch.pressure = Self.pressure(pressure, last: touch.pressure)
            active[pointerId] = touch
            return Report(id: touch.id, phase: .moved, position: position, pressure: touch.pressure, primary: primaryPointer == pointerId)
        case .up, .cancel:
            guard let touch = active.removeValue(forKey: pointerId) else { return nil }
            let primary = primaryPointer == pointerId
            if primary { primaryPointer = nil }
            if active.isEmpty { nextID = 1 }
            // `pointercancel` carries no useful position: the touch ends where it was.
            let at = action == .up ? position : touch.position
            return Report(id: touch.id, phase: action == .up ? .ended : .cancelled, position: at,
                          pressure: Self.pressure(pressure, last: touch.pressure), primary: primary)
        }
    }

    /// Cancels every touch that is down (the page lost focus or was hidden), primary last.
    package mutating func cancelAll() -> [Report] {
        let reports = active.sorted { $0.value.id < $1.value.id }.map { pointer, touch in
            Report(id: touch.id, phase: .cancelled, position: touch.position, pressure: touch.pressure, primary: pointer == primaryPointer)
        }
        active.removeAll()
        primaryPointer = nil
        nextID = 1
        return reports
    }

    /// A Pointer Event's `pressure` as the engine's (0...1, 1 where unmeasured): browsers report 0
    /// for a pointer with no buttons down (a lifting finger), which keeps the last value.
    package static func pressure(_ raw: Float, last: Float?) -> Float {
        guard raw.isFinite, raw > 0 else { return last ?? 1 }
        return min(raw, 1)
    }

    /// Whether a Pointer Event's `pointerType` is a touch screen's finger or a pen (reported as
    /// touches); "mouse" (and anything unknown) stays the mouse.
    package static func isTouch(pointerType: String) -> Bool {
        pointerType == "touch" || pointerType == "pen"
    }

    /// Mouse events this soon (ms, by `Event.timeStamp`) after a touch or pen event are the
    /// browser's compatibility events for it, which the engine drops so a tap doesn't press
    /// twice. (Cancelling `pointerdown` stops most of them already; this catches the rest.)
    package static let compatibilityMouseWindow: Double = 800

    /// Whether a mouse event at `timeStamp` is a touch's compatibility event (`lastTouch` is the
    /// time stamp of the last touch or pen event, nil when there was none).
    package static func isCompatibilityMouseEvent(timeStamp: Double, lastTouch: Double?, touchesDown: Bool) -> Bool {
        if touchesDown { return true }
        guard let lastTouch else { return false }
        return timeStamp - lastTouch >= 0 && timeStamp - lastTouch < compatibilityMouseWindow
    }

    /// The canvas's safe-area insets in CSS pixels: how far the page's safe area (the viewport
    /// less CSS `env(safe-area-inset-*)`, given as `top`, `left`, `bottom`, `right`) lies inside
    /// each edge of the canvas (at `canvasOrigin`, `canvasSize`, in a viewport of `viewport`).
    package static func safeAreaInsets(pageInsets: SafeAreaInsets, viewport: Vec2, canvasOrigin: Vec2, canvasSize: Vec2) -> SafeAreaInsets {
        let safeMin = Vec2(pageInsets.left, pageInsets.top)
        let safeMax = viewport - Vec2(pageInsets.right, pageInsets.bottom)
        let canvasMax = canvasOrigin + canvasSize
        func clamp(_ value: Float) -> Float { value.isFinite ? max(0, value) : 0 }
        return SafeAreaInsets(top: clamp(safeMin.y - canvasOrigin.y), left: clamp(safeMin.x - canvasOrigin.x),
                              bottom: clamp(canvasMax.y - safeMax.y), right: clamp(canvasMax.x - safeMax.x))
    }
}
