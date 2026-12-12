#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGameplay
import EngineScene

// The achievement toast preset of the UI / HUD Builder (Roadmap 7C): "achievementToast", the
// default `.ui` the game UI layer shows when an achievement unlocks (`AchievementToasts`,
// EngineGameUI). A project replaces it with its own layout (`runtime.achievements.toastLayout`;
// `uiLayout.new {preset: "achievementToast"}` makes an editable copy) that reads the same values:
//
// `achievement.title` ("Achievement Unlocked", localized by the `achievement.unlocked` key),
// `achievement.id`, `achievement.name`, `achievement.description` (localized when the table row
// has keys), `achievement.icon` (an image path, "" for none) and `achievement.hasIcon`.

extension UIBuild {
    /// The achievement toast's sample values (what the UI tab previews).
    static var achievementToastSampleValues: [String: JSONValue] {
        ["achievement.title": .string("Achievement Unlocked"), "achievement.id": .string("collector"),
         "achievement.name": .string("Collector"), "achievement.description": .string("Pick up 100 coins."),
         "achievement.icon": .string(""), "achievement.hasIcon": .bool(false)]
    }

    /// A toast in the top-right corner: the icon (when the achievement has one), "Achievement
    /// Unlocked", the name and the description. It slides in from the right and fades out.
    public static var achievementToast: UIBuild {
        let card = "achievementToastCard"
        let text = "achievementToastText"
        var build = UIBuild(theme: "game", safeArea: 24, scaleMode: .fit,
                            show: UIBuildTransition(kind: .slide, duration: 0.3, from: .right, distance: 60),
                            hide: UIBuildTransition(kind: .fade, duration: 0.4), values: achievementToastSampleValues, widgets: [
            UIBuildWidget(id: card, type: .hstack, anchor: .topRight, offset: Vec2(0, 0), width: 400, padding: 14, spacing: 14,
                          align: .center, background: "panel", borderColor: "accent", cornerRadius: 12),
            UIBuildWidget(id: "achievementToastIcon", type: .image, parent: card, width: 64, height: 64, cornerRadius: 8,
                          bind: "achievement.icon", visibleWhen: "achievement.hasIcon"),
            UIBuildWidget(id: text, type: .vstack, parent: card, grow: 1, spacing: 3, align: .stretch),
            UIBuildWidget(id: "achievementToastTitle", type: .label, parent: text, text: "{achievement.title}", fontSize: 13,
                          color: "accent"),
            UIBuildWidget(id: "achievementToastName", type: .label, parent: text, text: "{achievement.name}", fontSize: 20, shadow: true),
            UIBuildWidget(id: "achievementToastDescription", type: .label, parent: text, text: "{achievement.description}",
                          fontSize: 14, color: "secondaryText", wrap: true, visibleWhen: "achievement.description"),
        ])
        build.size = Vec2(1280, 720)
        return build
    }

    /// The toast's values for `definition` in the player's language.
    public static func achievementToastValues(_ definition: AchievementDefinition,
                                              localization: Localization = .current) -> [String: JSONValue] {
        ["achievement.title": .string(localization.text("achievement.unlocked") ?? "Achievement Unlocked"),
         "achievement.id": .string(definition.id),
         "achievement.name": .string(definition.displayName(localization)),
         "achievement.description": .string(definition.displayDescription(localization)),
         "achievement.icon": .string(definition.icon), "achievement.hasIcon": .bool(!definition.icon.isEmpty)]
    }
}
