import Testing
@testable import EngineCore
@testable import EngineGraphics
@testable import EngineBackends

// What the iOS runtime (docs/iOS.md) adds to every platform: safe-area insets (zero where there
// is no notch) and Metal as the Apple default backend.
@MainActor
@Suite struct PlatformWindowIOSTests {
    @Test func desktopWindowsHaveNoSafeAreaInsets() {
        let window = HeadlessWindow(title: "t", width: 320, height: 200)
        #expect(window.safeAreaInsets == .zero)
        #expect(SafeAreaInsets(top: 59, bottom: 34) != .zero)
    }

    #if os(macOS) || os(iOS)
    @Test func metalIsTheAppleDefault() {
        #expect(GraphicsBackend.platformDefault == .metal)
        #expect(GraphicsBackend.available.contains(.metal))
    }
    #endif
}
