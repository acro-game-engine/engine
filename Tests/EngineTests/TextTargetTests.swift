import Testing
@testable import EngineCore
@testable import EngineUI

// Input.isTextTarget(at:): browser windows ask it during a tap, so phone browsers can open the
// on-screen keyboard for a text field before the UI focuses it (CanvasWindow).
@MainActor @Suite struct TextTargetTests {
    @Test func tapsOnTextFieldsAreTextTargets() {
        let input = Input()
        let ui = UIContext()
        let size = Vec2(400, 300)
        ui.setViewport(size: size, scale: 1)
        let field = TextField(), button = Button("Go"), disabled = TextField()
        disabled.isEnabled = false
        let stack = VStack(spacing: 10, padding: EdgeInsets(5), [field, button, disabled])
        ui.root.addChild(stack)
        #expect(!input.isTextTarget(at: Vec2(50, 15)), "nothing registered before the UI's first update")
        input.beginFrame()
        input.endEvents()
        ui.update(input: input, dt: 1.0 / 60, viewportSize: size, scale: 1)

        #expect(input.isTextTarget(at: field.frame.center))
        #expect(!input.isTextTarget(at: button.frame.center))
        #expect(!input.isTextTarget(at: disabled.frame.center), "a disabled field opens no keyboard")
        #expect(!input.isTextTarget(at: Vec2(390, 290)))

        // The UI's zoom: window points are divided by it before hit testing.
        ui.uiScale = 2
        ui.update(input: input, dt: 1.0 / 60, viewportSize: size, scale: 1)
        #expect(input.isTextTarget(at: field.frame.center * 2))
    }

    @Test func aGoneContextStopsAnswering() {
        let input = Input()
        do {
            let ui = UIContext()
            ui.setViewport(size: Vec2(200, 100), scale: 1)
            let field = TextField()
            field.style.grow = 1
            ui.root.addChild(VStack([field]))
            ui.update(input: input, dt: 1.0 / 60, viewportSize: Vec2(200, 100), scale: 1)
            #expect(input.isTextTarget(at: field.frame.center))
        }
        #expect(!input.isTextTarget(at: Vec2(100, 10)))
    }
}
