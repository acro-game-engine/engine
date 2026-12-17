#if canImport(JavaScriptKit)
import JavaScriptKit
import EngineCore
import EngineGraphics

/// The browser's "window": an HTML canvas the page created (WebAssembly builds).
///
/// DOM events are queued by JS listeners as they arrive and replayed into `Input` in
/// `pollEvents(into:)`, as GLFW queues OS events until `glfwPollEvents`. Keyboard events are
/// listened for on the page's `window` (so the canvas needn't have keyboard focus), mouse
/// presses on the canvas, and moves and releases on `window` (drags that leave the canvas keep
/// reporting). Events aimed at a form field (`<input>`, `<textarea>`, editable content) are
/// left to it.
///
/// Sizes: window points are CSS pixels. `framebufferSize` is the canvas's CSS size times
/// `devicePixelRatio`, checked every poll; the canvas's `width` / `height` attributes are set
/// to match. The page sizes the canvas with CSS (`width: 100vw; height: 100vh`, say): its
/// attributes are the drawing buffer, so an unstyled canvas would grow every frame.
///
/// Touch screens and pens arrive as Pointer Events (`pointerType` "touch" or "pen") and are
/// reported as touches (`Input.touches`), as on iOS and Android: small ids stable while the finger
/// is down, window points from the canvas's top-left, pressure where the device measures it, every
/// finger at once (`WebTouchTracker`). Like the native phone windows, touches don't press the mouse:
/// `UIContext` already treats the first touch no control took as its pointer, so emulating the
/// mouse too would press twice. `emulatesMouse` turns emulation on for code that reads only the
/// mouse. The canvas captures each touch's pointer (`setPointerCapture`), so a finger that slides
/// off the canvas still ends its touch, and cancels `pointerdown` so the browser sends no
/// compatibility mouse events (any that come anyway within `compatibilityMouseWindow` of a touch
/// are dropped). Losing focus or visibility cancels every touch. Mice keep the mouse events.
///
/// `safeAreaInsets` are the page's CSS `env(safe-area-inset-*)` (a notch or rounded corners under
/// a `viewport-fit=cover` page) where they reach into the canvas, measured when the viewport changes.
///
/// For the page and tests, `globalThis.acro.input` counts what the window reported:
/// `{ touchesBegan, touchesEnded, touchesCancelled, touchesDown, maxTouches, mouseDowns, lastTouch: { x, y } }`.
///
/// Capturing the mouse uses the Pointer Lock API, which browsers only grant in a user gesture,
/// so a capture is requested on the next click or key press in the page. While it is pending
/// the cursor is hidden and motion is reported raw as usual. When the user ends the lock
/// (Esc, switching tabs) the engine's capture ends too.
@MainActor
package final class CanvasWindow: PlatformWindow {
    /// The `<canvas>` element.
    package let canvas: JSObject

    /// A DOM event, with the values `pollEvents` needs copied out of it.
    private enum Event {
        case key(code: String, key: String, down: Bool, isRepeat: Bool, modifiers: KeyModifiers)
        case move(clientX: Float, clientY: Float, movementX: Float, movementY: Float)
        case button(Int, down: Bool, clientX: Float, clientY: Float)
        case wheel(deltaX: Double, deltaY: Double, mode: Int)
        /// A touch or pen Pointer Event.
        case touch(WebTouchTracker.Action, pointerId: Int, clientX: Float, clientY: Float, pressure: Float)
        case focus(Bool)
        /// The IME's marked text changed (`compositionupdate`).
        case composition(String)
        /// Text the IME committed (`compositionend`) or another source inserted (`input`).
        case commit(String)
        /// An editing key an on-screen keyboard sent only as an `input` event (Backspace, Delete, Enter).
        case fieldKey(Key)
    }

    /// A hidden `<textarea>` that has keyboard focus while the engine wants text input, so the
    /// browser runs input methods (composition events, the candidate window at the caret) for it.
    private var imeField: JSObject?
    /// Frames the IME field stays focused without text input: it was focused during a tap on a
    /// text field (`focusIMEFieldInGesture`), and the UI starts text input a frame later.
    private var imeGraceFrames = 0
    /// The `Input` the last poll filled, asked during taps whether they land on a text field.
    private weak var input: Input?

    private var events: [Event] = []
    private var listeners: [(target: JSObject, type: String, closure: JSClosure, capture: Bool)] = []
    private let document: JSObject
    private let global = JSObject.global

    private var currentTitle: String
    private var requestedCloseReason: String?
    package private(set) var shouldClose = false
    package var closeReason: String? { shouldClose ? requestedCloseReason ?? "the page asked to close" : nil }

    private var size: (width: Int, height: Int) = (1, 1)
    private var scale: Float = 1
    /// The canvas's position in the viewport (CSS pixels), read once per poll.
    private var origin = Vec2.zero
    private var lastPosition = Vec2.zero

    private var focused = true
    /// Whether the page had focus at the last poll (and was visible).
    package var isFocused: Bool { focused }
    /// Keys and buttons the page saw go down, so losing focus can release them.
    private var keysDown = Set<Key>()

    private var captured = false
    private var appliedCursor: CursorShape?
    /// The engine wants pointer lock and it hasn't been granted yet: asked for in the next gesture.
    private var wantsPointerLock = false
    /// The lock was granted during the current capture (so losing it means the user ended it).
    private var hadPointerLock = false

    private let gamepads = makePlatformGamepadSource()

    /// The primary touch also moves the mouse and holds its left button. Off, as on iOS and
    /// Android: `UIContext` maps touches to its pointer itself (see the type's notes).
    package var emulatesMouse = false
    private var touches = WebTouchTracker()
    /// `Event.timeStamp` of the last touch or pen event (compatibility mouse events follow it).
    private var lastTouchTimeStamp: Double?
    /// Pointers the canvas captured for a touch (released when it ends).
    private var touchPointers = Set<Int>()

    private var insets = SafeAreaInsets.zero
    /// A hidden element padded by `env(safe-area-inset-*)`, read for the page's insets.
    private var safeAreaProbe: JSObject?
    private var safeAreaDirty = true
    private var lastViewport = Vec2.zero
    private var lastCanvasRect = (origin: Vec2.zero, size: Vec2.zero)

    /// What `acro.input` shows.
    private struct InputCounts: Equatable {
        var touchesBegan = 0, touchesEnded = 0, touchesCancelled = 0, touchesDown = 0, maxTouches = 0, mouseDowns = 0
        var lastTouch = Vec2.zero
    }
    private var counts = InputCounts()
    private var publishedCounts: InputCounts?

    /// The canvas the page put on `globalThis.acro.canvas`.
    package convenience init() throws {
        guard let acro = JSObject.global.acro.object else {
            throw GraphicsError("globalThis.acro is not set: the page must set globalThis.acro = { canvas } before starting the engine")
        }
        guard let canvas = acro.canvas.object else {
            throw GraphicsError("globalThis.acro.canvas is not set: the page must put its <canvas> element there")
        }
        self.init(canvas: canvas)
    }

    /// Wraps `canvas`, an HTML `<canvas>` element sized by CSS.
    package init(canvas: JSObject) {
        self.canvas = canvas
        document = JSObject.global.document.object!
        currentTitle = document.title.string ?? ""
        // Focusable, so clicking it takes focus away from other elements on the page; no outline.
        if canvas.getAttribute!("tabindex").isNull { canvas.tabIndex = .number(0) }
        canvas.style.object?.outline = .string("none")
        // The browser's touch gestures (panning, zooming) would steal pointer events.
        canvas.style.object?.touchAction = .string("none")
        focused = document.hasFocus!().boolean ?? true
        updateSize()
        installListeners()
    }

    package var title: String {
        get { currentTitle }
        set {
            currentTitle = newValue
            document.title = .string(newValue)
        }
    }

    package var framebufferSize: (width: Int, height: Int) { size }
    package var contentScale: Float { scale }
    package var safeAreaInsets: SafeAreaInsets { insets }

    /// Whether the page holds a pointer lock on the canvas.
    package var hasPointerLock: Bool {
        guard let element = document.pointerLockElement.object else { return false }
        return element == canvas
    }

    /// Reads the canvas's CSS size and the device pixel ratio, and resizes the drawing buffer
    /// (the canvas's `width` / `height`) when they changed.
    private func updateSize() {
        let ratio = Float(global.devicePixelRatio.number ?? 1)
        scale = ratio > 0 ? ratio : 1
        let rect = canvas.getBoundingClientRect!().object!
        origin = Vec2(Float(rect.left.number ?? 0), Float(rect.top.number ?? 0))
        let cssWidth = Float(rect.width.number ?? 0), cssHeight = Float(rect.height.number ?? 0)
        let width = max(1, Int((cssWidth * scale).rounded()))
        let height = max(1, Int((cssHeight * scale).rounded()))
        if canvas.width.number.map(Int.init) != width { canvas.width = .number(Double(width)) }
        if canvas.height.number.map(Int.init) != height { canvas.height = .number(Double(height)) }
        size = (width, height)
        let viewport = Vec2(Float(global.innerWidth.number ?? 0), Float(global.innerHeight.number ?? 0))
        let canvasSize = Vec2(cssWidth, cssHeight)
        if safeAreaDirty || viewport != lastViewport || origin != lastCanvasRect.origin || canvasSize != lastCanvasRect.size {
            safeAreaDirty = false
            lastViewport = viewport
            lastCanvasRect = (origin, canvasSize)
            insets = WebTouchTracker.safeAreaInsets(pageInsets: pageSafeAreaInsets(), viewport: viewport,
                                                    canvasOrigin: origin, canvasSize: canvasSize)
        }
    }

    /// The page's `env(safe-area-inset-*)` in CSS pixels (zero where the browser has none).
    private func pageSafeAreaInsets() -> SafeAreaInsets {
        let probe: JSObject
        if let existing = safeAreaProbe {
            probe = existing
        } else {
            probe = document.createElement!("div").object!
            _ = probe.setAttribute!("aria-hidden", "true")
            _ = probe.setAttribute!("style", "position: fixed; left: 0; top: 0; width: 0; height: 0; visibility: hidden; pointer-events: none; "
                                    + "padding: env(safe-area-inset-top, 0px) env(safe-area-inset-right, 0px) "
                                    + "env(safe-area-inset-bottom, 0px) env(safe-area-inset-left, 0px)")
            guard let body = document.body.object else { return .zero }
            _ = body.appendChild!(probe)
            safeAreaProbe = probe
        }
        guard let style = global.getComputedStyle!(probe).object else { return .zero }
        // "12px" (or "0px"): the number before the unit.
        func px(_ value: JSValue) -> Float { Float(value.string.flatMap { Double($0.hasSuffix("px") ? String($0.dropLast(2)) : $0) } ?? 0) }
        return SafeAreaInsets(top: px(style.paddingTop), left: px(style.paddingLeft), bottom: px(style.paddingBottom), right: px(style.paddingRight))
    }

    package func pollEvents(into input: Input) {
        self.input = input
        updateSize()
        let queued = events
        events.removeAll(keepingCapacity: true)
        for event in queued { replay(event, into: input) }
        publishCounts()
        if captured, hadPointerLock, !hasPointerLock {
            // The user ended the lock (Esc, or the browser took it away): end the capture too,
            // as losing focus does. The game asks again to get it back.
            input.isMouseCaptured = false
            hadPointerLock = false
            wantsPointerLock = false
        }
        if !captured { input.mousePosition = lastPosition }
        syncIME(input)
        input.setWindowFocused(focused)
        input.updateGamepads(gamepads?.snapshots() ?? [])
    }

    private func replay(_ event: Event, into input: Input) {
        switch event {
        case .key(let code, let key, let down, let isRepeat, let modifiers):
            guard let engineKey = WebInputMapping.key(forCode: code) else {
                // A key the engine has no case for can still type text ("." or "é").
                if down, let text = WebInputMapping.typedText(key: key, modifiers: modifiers) { input.commitText(text) }
                return
            }
            if down {
                keysDown.insert(engineKey)
                input.setKey(engineKey, down: true)
                input.recordKeyPress(engineKey, modifiers: modifiers, isRepeat: isRepeat)
                input.textKeyEvent(engineKey, modifiers: modifiers, isRepeat: isRepeat)
                if let text = WebInputMapping.typedText(key: key, modifiers: modifiers) { input.commitText(text) }
            } else {
                keysDown.remove(engineKey)
                input.setKey(engineKey, down: false)
            }
        case .move(let clientX, let clientY, let movementX, let movementY):
            lastPosition = Vec2(clientX, clientY) - origin
            input.addMouseMotion(Vec2(movementX, movementY))
        case .button(let index, let down, let clientX, let clientY):
            lastPosition = Vec2(clientX, clientY) - origin
            if !captured { input.mousePosition = lastPosition }
            if let button = WebInputMapping.mouseButton(index) {
                if down && button == MouseButton.left && !input.isDown(MouseButton.left) { counts.mouseDowns += 1 }
                input.setButton(button, down: down)
            }
        case .touch(let action, let pointerId, let clientX, let clientY, let pressure):
            let position = Vec2(clientX, clientY) - origin
            guard let report = touches.handle(action, pointerId: pointerId, position: position, pressure: pressure) else { return }
            reportTouch(report, into: input)
        case .composition(let text):
            input.setComposition(text, selectedUTF16: text.utf16.count..<text.utf16.count)
        case .commit(let text):
            input.commitText(text)
        case .fieldKey(let key):
            input.recordKeyPress(key, modifiers: [], isRepeat: false)
            input.textKeyEvent(key, modifiers: [], isRepeat: false)
        case .wheel(let deltaX, let deltaY, let mode):
            input.addScroll(WebInputMapping.scroll(deltaX: deltaX, deltaY: deltaY, mode: mode, pageHeight: Float(size.height) / scale))
        case .focus(let focused):
            self.focused = focused
            if !focused {
                // Key-ups that happen elsewhere never arrive: release everything now.
                keysDown.removeAll()
                cancelTouches(into: input)
                input.releaseAll()
            }
        }
    }

    private func reportTouch(_ report: WebTouchTracker.Report, into input: Input) {
        input.reportTouch(id: report.id, phase: report.phase, position: report.position, pressure: report.pressure)
        switch report.phase {
        case .began: counts.touchesBegan += 1
        case .ended: counts.touchesEnded += 1
        case .cancelled: counts.touchesCancelled += 1
        default: break
        }
        counts.touchesDown = touches.count
        counts.maxTouches = max(counts.maxTouches, touches.count)
        counts.lastTouch = report.position
        if report.primary && emulatesMouse {
            input.mousePosition = report.position
            lastPosition = report.position
            if report.phase == .began { input.setButton(.left, down: true) }
            if report.phase.isFinished { input.setButton(.left, down: false) }
        }
    }

    /// Cancels every touch that is down and lets go of the pointers the canvas captured.
    private func cancelTouches(into input: Input) {
        for report in touches.cancelAll() { reportTouch(report, into: input) }
        for pointer in touchPointers where canvas.hasPointerCapture!(pointer).boolean == true {
            _ = canvas.releasePointerCapture!(pointer)
        }
        touchPointers.removeAll()
        // Touches the window reported before the tracker knew them (none) or injected ones stay.
        input.cancelAllTouches()
    }

    /// Updates `acro.input` when the counts changed.
    private func publishCounts() {
        guard counts != publishedCounts, let acro = global.acro.object else { return }
        publishedCounts = counts
        let object = JSObject.global.Object.function!.new()
        object.touchesBegan = .number(Double(counts.touchesBegan))
        object.touchesEnded = .number(Double(counts.touchesEnded))
        object.touchesCancelled = .number(Double(counts.touchesCancelled))
        object.touchesDown = .number(Double(counts.touchesDown))
        object.maxTouches = .number(Double(counts.maxTouches))
        object.mouseDowns = .number(Double(counts.mouseDowns))
        let last = JSObject.global.Object.function!.new()
        last.x = .number(Double(counts.lastTouch.x))
        last.y = .number(Double(counts.lastTouch.y))
        object.lastTouch = .object(last)
        acro.input = .object(object)
    }

    package func applyCursor(_ cursor: CursorShape, captured: Bool) {
        if captured != self.captured {
            self.captured = captured
            hadPointerLock = false
            if captured {
                wantsPointerLock = true
            } else {
                wantsPointerLock = false
                if hasPointerLock { _ = document.exitPointerLock!() }
            }
            appliedCursor = nil
        }
        let shape: CursorShape = captured ? .hidden : cursor
        guard shape != appliedCursor else { return }
        appliedCursor = shape
        canvas.style.object?.cursor = .string(WebInputMapping.cssCursor(shape))
    }

    /// In a user gesture (click, key press): asks for the pointer lock a capture is waiting for.
    private func userGesture() {
        guard wantsPointerLock, !hasPointerLock else { return }
        let result = canvas.requestPointerLock!()
        // Newer browsers return a Promise that rejects when the lock is refused: keep waiting
        // for the next gesture instead of reporting an unhandled rejection.
        if let promise = result.object, promise.then.function != nil {
            let ignore = JSClosure { _ in .undefined }
            _ = promise.catch!(ignore)
        }
    }

    package func requestClose(reason: String) {
        if !shouldClose { requestedCloseReason = reason }
        shouldClose = true
    }

    /// Sets the page's favicon to `image` (as a PNG data URL).
    package func setIcon(_ image: Image) {
        guard image.width > 0, image.height > 0 else { return }
        let canvas = document.createElement!("canvas").object!
        canvas.width = .number(Double(image.width))
        canvas.height = .number(Double(image.height))
        guard let context = canvas.getContext!("2d").object,
              let imageData = context.createImageData!(image.width, image.height).object else { return }
        _ = imageData.data.object!.set!(JSTypedArray<UInt8>(image.pixels))
        _ = context.putImageData!(imageData, 0, 0)
        let url = canvas.toDataURL!("image/png")
        var link = document.querySelector!("link[rel~='icon']").object
        if link == nil {
            link = document.createElement!("link").object
            link?.rel = .string("icon")
            _ = document.head.object?.appendChild!(link!)
        }
        link?.href = url
    }

    package func destroy() {
        for listener in listeners {
            _ = listener.target.removeEventListener!(listener.type, listener.closure, listener.capture)
            listener.closure.release()
        }
        listeners.removeAll()
        events.removeAll()
        if hasPointerLock { _ = document.exitPointerLock!() }
        canvas.style.object?.cursor = .string("")
        if let probe = safeAreaProbe { _ = probe.remove!() }
        safeAreaProbe = nil
    }

    // MARK: Listeners

    private func listen(_ target: JSObject, _ type: String, passive: Bool = true, capture: Bool = false,
                        _ handler: @escaping @MainActor (CanvasWindow, JSObject) -> Void) {
        let closure = JSClosure { [weak self] arguments in
            guard let event = arguments.first?.object else { return .undefined }
            // JS calls listeners on the one (main) thread the engine runs on.
            MainActor.assumeIsolated {
                if let self { handler(self, event) }
            }
            return .undefined
        }
        let options: JSObject = ["passive": .boolean(passive), "capture": .boolean(capture)]
        _ = target.addEventListener!(type, closure, options)
        listeners.append((target, type, closure, capture))
    }

    // MARK: IME

    /// Focuses the hidden IME field at the caret while text input is on, and gives focus back to
    /// the canvas when it ends.
    private func syncIME(_ input: Input) {
        if input.isTextInputActive {
            let field = imeField ?? makeIMEField()
            let r = input.textInputRect
            if let style = field.style.object {
                style.left = .string("\(origin.x + r.x)px")
                style.top = .string("\(origin.y + r.y)px")
                style.height = .string("\(max(r.height, 1))px")
            }
            imeGraceFrames = 0
            if !(document.activeElement.object.map { $0 == field } ?? false) { _ = field.focus!() }
        } else if imeGraceFrames > 0 {
            imeGraceFrames -= 1
        } else if let field = imeField, document.activeElement.object.map({ $0 == field }) ?? false {
            resetIMEField(field)
            _ = field.blur!()
            _ = canvas.focus!()
        }
    }

    /// Puts the field back to its resting text (`WebInputMapping.fieldSentinel`), caret at the end.
    private func resetIMEField(_ field: JSObject) {
        let sentinel = WebInputMapping.fieldSentinel
        field.value = .string(sentinel)
        let end = Double(sentinel.utf16.count)
        _ = field.setSelectionRange!(end, end)
    }

    /// Focuses the IME field while a tap on a text field is still being handled, the only time
    /// phone browsers open the on-screen keyboard for it. Refocusing after a blur reopens a
    /// keyboard the player closed. The UI starts text input a frame later; until then
    /// `syncIME` leaves the focus alone (`imeGraceFrames`).
    private func focusIMEFieldInGesture() {
        let field = imeField ?? makeIMEField()
        if document.activeElement.object.map({ $0 == field }) ?? false { _ = field.blur!() }
        let options: JSObject = ["preventScroll": .boolean(true)]
        _ = field.focus!(options)
        resetIMEField(field)
        imeGraceFrames = 3
    }

    private func makeIMEField() -> JSObject {
        let field = document.createElement!("textarea").object!
        _ = field.setAttribute!("data-acro-ime", "1")
        _ = field.setAttribute!("autocomplete", "off")
        _ = field.setAttribute!("autocapitalize", "off")
        _ = field.setAttribute!("spellcheck", "false")
        _ = field.setAttribute!("aria-hidden", "true")
        if let style = field.style.object {
            for (key, value) in [("position", "fixed"), ("left", "0px"), ("top", "0px"), ("width", "2px"), ("height", "16px"), ("opacity", "0"),
                                 ("fontSize", "16px"),  // smaller text makes iOS Safari zoom the page when the field gets focus
                                 ("border", "0"), ("padding", "0"), ("margin", "0"), ("resize", "none"), ("overflow", "hidden"),
                                 ("pointerEvents", "none"), ("background", "transparent"), ("color", "transparent"),
                                 ("caretColor", "transparent"), ("outline", "none")] {
                style[dynamicMember: key] = .string(value)
            }
        }
        _ = document.body.object?.appendChild!(field)
        resetIMEField(field)
        listen(field, "compositionupdate") { this, event in this.events.append(.composition(event.data.string ?? "")) }
        listen(field, "compositionend") { this, event in
            this.events.append(.commit(event.data.string ?? ""))
            if let field = this.imeField { this.resetIMEField(field) }
        }
        // Text that arrives without a key press (an on-screen keyboard, dictation, a test's
        // insertText); typed keys are committed from keydown and their input is cancelled there.
        // On-screen keyboards send their Backspace and Enter this way too (`WebInputMapping.fieldEdit`).
        listen(field, "input") { this, event in
            let composing = event.isComposing.boolean == true
            switch WebInputMapping.fieldEdit(inputType: event.inputType.string ?? "", data: event.data.string, isComposing: composing) {
            case .text(let text): this.events.append(.commit(text))
            case .key(let key): this.events.append(.fieldKey(key))
            case .none: break
            }
            if !composing, let field = this.imeField { this.resetIMEField(field) }
        }
        imeField = field
        return field
    }

    /// Whether `event` is aimed at a form field or editable element, which keeps its keys (the
    /// engine's own IME field doesn't: its keys are the game's).
    private static func targetsEditable(_ event: JSObject) -> Bool {
        guard let target = event.target.object else { return false }
        if !target.getAttribute!("data-acro-ime").isNull { return false }
        if target.isContentEditable.boolean == true { return true }
        let tag = target.tagName.string?.uppercased() ?? ""
        return tag == "INPUT" || tag == "TEXTAREA" || tag == "SELECT"
    }

    private static func modifiers(_ event: JSObject) -> KeyModifiers {
        WebInputMapping.modifiers(shift: event.shiftKey.boolean ?? false, control: event.ctrlKey.boolean ?? false,
                                  alt: event.altKey.boolean ?? false, meta: event.metaKey.boolean ?? false)
    }

    /// Whether a mouse event is the browser's compatibility event for a touch (see the type's notes).
    private func isCompatibilityMouseEvent(_ event: JSObject) -> Bool {
        // Chrome says so outright: the mouse event came from touch events.
        if event.sourceCapabilities.object?.firesTouchEvents.boolean == true { return true }
        return WebTouchTracker.isCompatibilityMouseEvent(timeStamp: event.timeStamp.number ?? 0, lastTouch: lastTouchTimeStamp,
                                                         touchesDown: !touchPointers.isEmpty)
    }

    /// Touch and pen Pointer Events on the canvas (mice keep the mouse events).
    private func installTouchListeners() {
        func touchEvent(_ action: WebTouchTracker.Action, _ this: CanvasWindow, _ event: JSObject) {
            this.lastTouchTimeStamp = event.timeStamp.number
            let pointer = Int(event.pointerId.number ?? 0)
            this.events.append(.touch(action, pointerId: pointer, clientX: Float(event.clientX.number ?? 0),
                                      clientY: Float(event.clientY.number ?? 0), pressure: Float(event.pressure.number ?? 0)))
        }
        func isTouch(_ event: JSObject) -> Bool { WebTouchTracker.isTouch(pointerType: event.pointerType.string ?? "") }
        listen(canvas, "pointerdown", passive: false) { this, event in
            guard isTouch(event) else { return }
            // No compatibility mouse events, text selection or long-press menu for this touch.
            _ = event.preventDefault!()
            let pointer = Int(event.pointerId.number ?? 0)
            // A finger that slides off the canvas keeps sending it its moves and its end.
            _ = this.canvas.setPointerCapture!(pointer)
            this.touchPointers.insert(pointer)
            // (Cancelling the event keeps the canvas from taking focus; the IME field keeps it while typing.)
            let focused = this.document.activeElement.object
            if focused != this.canvas && (this.imeField == nil || focused != this.imeField) {
                let options: JSObject = ["preventScroll": .boolean(true)]
                _ = this.canvas.focus!(options)
            }
            touchEvent(.down, this, event)
        }
        listen(canvas, "pointermove") { this, event in
            guard isTouch(event), this.touchPointers.contains(Int(event.pointerId.number ?? 0)) else { return }
            touchEvent(.move, this, event)
        }
        for (type, action) in [("pointerup", WebTouchTracker.Action.up), ("pointercancel", .cancel), ("lostpointercapture", .cancel)] {
            listen(canvas, type) { this, event in
                guard isTouch(event), this.touchPointers.remove(Int(event.pointerId.number ?? 0)) != nil else { return }
                touchEvent(action, this, event)
                if action == .up {
                    let point = Vec2(Float(event.clientX.number ?? 0), Float(event.clientY.number ?? 0)) - this.origin
                    if this.input?.isTextTarget(at: point) == true { this.focusIMEFieldInGesture() }
                }
            }
        }
    }

    private func installListeners() {
        let window = global
        for (type, down) in [("keydown", true), ("keyup", false)] {
            listen(window, type, passive: false) { this, event in
                guard !Self.targetsEditable(event) else { return }
                // Keys that drive an IME composition belong to it (no preventDefault, no key event):
                // the field's composition events carry the text.
                if event.isComposing.boolean == true || event.key.string == "Process" || event.keyCode.number == 229 { return }
                let code = event.code.string ?? ""
                let modifiers = Self.modifiers(event)
                if down {
                    if let key = WebInputMapping.key(forCode: code), WebInputMapping.preventsDefault(key, modifiers: modifiers) {
                        _ = event.preventDefault!()
                    }
                    // Esc isn't a user activation, and it ends a capture rather than starting one.
                    if code != "Escape" { this.userGesture() }
                }
                // Composing with an IME: the keys belong to the composition (see Known gaps).
                if event.isComposing.boolean == true { return }
                this.events.append(.key(code: code, key: event.key.string ?? "", down: down,
                                        isRepeat: event.repeat.boolean ?? false, modifiers: modifiers))
            }
        }
        listen(canvas, "mousedown", passive: false) { this, event in
            _ = event.preventDefault!()  // no text selection or drag start
            if this.isCompatibilityMouseEvent(event) { return }
            _ = this.canvas.focus!()
            this.userGesture()
            this.events.append(.button(Int(event.button.number ?? 0), down: true,
                                       clientX: Float(event.clientX.number ?? 0), clientY: Float(event.clientY.number ?? 0)))
        }
        listen(window, "mouseup", passive: false) { this, event in
            // The side buttons would navigate the tab's history (back / forward).
            if WebInputMapping.preventsDefault(mouseButton: Int(event.button.number ?? 0)) { _ = event.preventDefault!() }
            if this.isCompatibilityMouseEvent(event) { return }
            this.events.append(.button(Int(event.button.number ?? 0), down: false,
                                       clientX: Float(event.clientX.number ?? 0), clientY: Float(event.clientY.number ?? 0)))
        }
        listen(window, "mousemove") { this, event in
            if this.isCompatibilityMouseEvent(event) { return }
            this.events.append(.move(clientX: Float(event.clientX.number ?? 0), clientY: Float(event.clientY.number ?? 0),
                                     movementX: Float(event.movementX.number ?? 0), movementY: Float(event.movementY.number ?? 0)))
        }
        listen(canvas, "wheel", passive: false) { this, event in
            _ = event.preventDefault!()  // the page doesn't scroll under the game
            this.events.append(.wheel(deltaX: event.deltaX.number ?? 0, deltaY: event.deltaY.number ?? 0,
                                      mode: Int(event.deltaMode.number ?? 0)))
        }
        listen(canvas, "contextmenu", passive: false) { _, event in _ = event.preventDefault!() }
        listen(canvas, "auxclick", passive: false) { _, event in
            if WebInputMapping.preventsDefault(mouseButton: Int(event.button.number ?? 0)) { _ = event.preventDefault!() }
        }
        installTouchListeners()
        listen(window, "resize") { this, _ in this.safeAreaDirty = true }
        listen(window, "orientationchange") { this, _ in this.safeAreaDirty = true }
        listen(window, "focus") { this, _ in this.events.append(.focus(true)) }
        listen(window, "blur") { this, _ in this.events.append(.focus(false)) }
        listen(document, "visibilitychange") { this, _ in
            let visible = this.document.visibilityState.string != "hidden"
            this.events.append(.focus(visible && (this.document.hasFocus!().boolean ?? true)))
        }
        listen(document, "pointerlockchange") { this, _ in
            if this.hasPointerLock {
                this.hadPointerLock = true
                this.wantsPointerLock = false
            }
        }
    }
}
#endif
