#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGameplay
import EngineScene
import EngineUI

// The achievement-unlocked toast (Roadmap 7C): the game UI layer watches `world.achievements`
// and shows a toast for every achievement unlocked in this run (not for ones `sync()` took over
// from a platform), one after another, each for `settings.toastSeconds`. The layout is the
// `achievementToast` preset in the project's UI style, or the project's own
// (`runtime.achievements.toastLayout`); UIBuildAchievements.swift lists the values it reads.
// Toasts run on real time, so they finish while the game is paused.

/// Shows achievement toasts on a `GameUILayer` (`layer.achievementToasts`).
@MainActor
public final class AchievementToasts {
    /// The layout, whether toasts show and how long (from `runtime.achievements`).
    public var settings = AchievementSettings()
    /// Above HUDs and subtitles, below the menus (800).
    public var order = 780
    /// The toast on screen now, and those waiting.
    public private(set) var current: AchievementDefinition?
    public private(set) var queue: [AchievementDefinition] = []
    /// Toasts shown so far.
    public private(set) var shownCount = 0
    /// The toast's view while one shows.
    public private(set) var view: UIBuildView?

    private unowned let layer: GameUILayer
    private weak var watched: Achievements?
    private var lastSequence = 0
    private var remaining = 0.0

    init(layer: GameUILayer) {
        self.layer = layer
    }

    public var isEnabled: Bool { settings.toasts ?? true }
    public var seconds: Double { max(settings.toastSeconds ?? 4, 0.5) }

    /// Queues a toast for `definition` (tools and code; unlocks queue theirs on their own).
    public func show(_ definition: AchievementDefinition) {
        queue.append(definition)
        if current == nil { next() }
    }

    /// Watches `achievements` from now on: toasts for what unlocks after this call (hosts call it
    /// when they attach the achievements, so an unlock before the first frame still toasts; without
    /// it the layer starts watching on its first update).
    public func watch(_ achievements: Achievements?) {
        watched = achievements
        lastSequence = achievements?.lastSequence ?? 0
    }

    /// Takes the toast off at once and forgets the queue.
    public func clear() {
        queue = []
        if let view { layer.remove(view) }
        view = nil
        current = nil
    }

    /// Per frame, from `GameUILayer.update`.
    func update(achievements: Achievements?, dt: Double) {
        // Only what unlocks from now on.
        if achievements !== watched { watch(achievements) }
        if let achievements {
            for event in achievements.events(after: lastSequence) where event.kind == .unlocked && isEnabled {
                if let definition = achievements.definition(event.id) { queue.append(definition) }
            }
            lastSequence = achievements.lastSequence
        }
        if current != nil {
            remaining -= dt
            if remaining <= 0 {
                if let view { layer.hide(view) }
                view = nil
                current = nil
            }
        }
        if current == nil, !queue.isEmpty { next() }
    }

    private func next() {
        guard !queue.isEmpty else { return }
        let definition = queue.removeFirst()
        let layout = settings.toastLayout ?? ""
        let shown = layout.isEmpty ? nil : layer.show(layout, order: order)
        let toast = shown ?? layer.show(UIBuild.achievementToast.styled(layer.style), order: order)
        toast.set(UIBuild.achievementToastValues(definition))
        view = toast
        current = definition
        remaining = seconds
        shownCount += 1
    }
}
