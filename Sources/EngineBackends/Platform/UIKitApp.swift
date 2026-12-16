#if os(iOS)
import Foundation
import QuartzCore
import UIKit
import EngineCore

/// The iOS app around the engine. UIKit owns the main run loop (`UIApplicationMain` never
/// returns), so instead of a `while engine.tick()` loop the app starts, its window scene connects,
/// `start` makes the engine and the game, and a `CADisplayLink` (`UIKitFrameDriver`) runs one frame
/// per display refresh, the way `requestAnimationFrame` drives the WebAssembly build. Uses the
/// UIScene life cycle (required from iOS 27); the Info.plist needs a `UIApplicationSceneManifest`
/// (docs/iOS.md).
@MainActor
package enum UIKitApp {
    /// The connected window scene; the engine's `UIKitWindow` opens in it.
    package private(set) static var windowScene: UIWindowScene?
    fileprivate static var start: (@MainActor (UIWindowScene) -> Void)?

    /// Runs `UIApplicationMain`. `start` is called once, when the app's window scene connects.
    package static func run(start: @escaping @MainActor (UIWindowScene) -> Void) -> Never {
        self.start = start
        let code = UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AcroAppDelegate.self))
        exit(code)
    }

    fileprivate static func connected(_ scene: UIWindowScene) {
        guard windowScene == nil, let start else { return }
        windowScene = scene
        self.start = nil
        start(scene)
    }

    /// Shows `message` full screen (the game failed to start: there is no console on a phone).
    package static func showError(_ message: String, in scene: UIWindowScene) {
        let window = UIWindow(windowScene: scene)
        let controller = UIViewController()
        let label = UILabel()
        label.text = message
        label.numberOfLines = 0
        label.textColor = .white
        label.font = .monospacedSystemFont(ofSize: 13, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        controller.view.backgroundColor = .black
        controller.view.addSubview(label)
        let guide = controller.view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: guide.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: guide.trailingAnchor, constant: -16),
            label.centerYAnchor.constraint(equalTo: guide.centerYAnchor),
        ])
        window.rootViewController = controller
        window.makeKeyAndVisible()
        errorWindow = window
    }
    private static var errorWindow: UIWindow?
}

@objc(AcroAppDelegate)
private final class AcroAppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, configurationForConnecting session: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let configuration = UISceneConfiguration(name: "Default", sessionRole: session.role)
        configuration.delegateClass = AcroSceneDelegate.self
        return configuration
    }
}

@objc(AcroSceneDelegate)
private final class AcroSceneDelegate: UIResponder, UIWindowSceneDelegate {
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options: UIScene.ConnectionOptions) {
        guard let scene = scene as? UIWindowScene else { return }
        UIKitApp.connected(scene)
    }
}

/// Runs a main loop from a `CADisplayLink`: `tick` once per display refresh until it returns
/// false or throws, then `finish` once. Paused while the app is in the background (Metal can't
/// render there) and resumed in the foreground.
@MainActor
package enum UIKitFrameDriver {
    private static var link: CADisplayLink?
    private static var target: Target?
    private static var observers: [NSObjectProtocol] = []
    private static var tick: (@MainActor () throws -> Bool)?
    private static var finish: (@MainActor (Error?) -> Void)?
    /// Display refreshes that ran `tick`.
    package private(set) static var frames = 0

    /// `finish` gets the error a frame threw, or nil when `tick` returned false.
    package static func start(tick: @escaping @MainActor () throws -> Bool, finish: @escaping @MainActor (Error?) -> Void) {
        precondition(link == nil, "UIKitFrameDriver is already running")
        self.tick = tick
        self.finish = finish
        let target = Target()
        self.target = target
        let link = CADisplayLink(target: target, selector: #selector(Target.frame))
        // As fast as the display goes (ProMotion needs CADisableMinimumFrameDurationOnPhone).
        let maximum = Float(UIKitApp.windowScene?.screen.maximumFramesPerSecond ?? 60)
        link.preferredFrameRateRange = CAFrameRateRange(minimum: min(30, maximum), maximum: maximum, preferred: maximum)
        link.add(to: .main, forMode: .common)
        self.link = link
        let center = NotificationCenter.default
        observers = [
            center.addObserver(forName: UIApplication.didEnterBackgroundNotification, object: nil, queue: .main) { _ in
                MainActor.assumeIsolated { UIKitFrameDriver.link?.isPaused = true }
            },
            center.addObserver(forName: UIApplication.willEnterForegroundNotification, object: nil, queue: .main) { _ in
                MainActor.assumeIsolated { UIKitFrameDriver.link?.isPaused = false }
            },
        ]
    }

    fileprivate static func frame() {
        guard let tick else { return }
        frames += 1
        do {
            if try autoreleasepool(invoking: tick) { return }
            stop(nil)
        } catch {
            stop(error)
        }
    }

    private static func stop(_ error: Error?) {
        link?.invalidate()
        link = nil
        target = nil
        for observer in observers { NotificationCenter.default.removeObserver(observer) }
        observers.removeAll()
        tick = nil
        let finish = self.finish
        self.finish = nil
        finish?(error)
    }

    private final class Target: NSObject {
        @objc func frame() { MainActor.assumeIsolated { UIKitFrameDriver.frame() } }
    }
}
#endif
