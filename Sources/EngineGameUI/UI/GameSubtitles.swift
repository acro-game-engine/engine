#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineAudio
import EngineCore
import EngineScene
import EngineUI
import EngineText
import EngineRendering

// Subtitles and captions on the game UI layer (Roadmap 5C). Three sources feed one view at the
// bottom of the screen:
// - timelines' subtitle tracks (`TimelinePlayer.subtitle`, Localization 4C);
// - conversations played as subtitles (`DialoguePlayer.subtitles`; `DialogueDirector.subtitles`);
// - captions for sound effects: an `AudioEmitter` that starts playing a `.sfx` with a `caption`
//   or `tags` (Sound Builder) shows "[Explosion]" while it plays (at least `minimumCaptionTime`),
//   with an arrow on the side it came from; game code adds its own with `caption(_:)`.
// The player's settings style them (`SubtitleStyle`: size, background opacity, speaker colors)
// and turn subtitles and captions on or off (`GameSettings.subtitles`, `.captions`).

/// How subtitles and captions look (the player's settings).
public struct SubtitleStyle: Equatable, Sendable {
    /// Text size factor on the 22 pt default (0.75…2).
    public var size: Float
    /// The box behind each line, 0 (none: text with a shadow) … 1 (opaque).
    public var background: Float
    /// Speaker names in their dialogue color (else in the text color).
    public var speakerColors: Bool

    public init(size: Float = 1, background: Float = 0.55, speakerColors: Bool = true) {
        self.size = size
        self.background = background
        self.speakerColors = speakerColors
    }
}

/// One line the subtitle view shows.
public struct SubtitleLine: Equatable, Sendable {
    public enum Kind: String, Sendable {
        case subtitle, caption
    }

    public var kind: Kind
    /// "" for none.
    public var speaker: String
    public var text: String
    /// The speaker's color, "#RRGGBB" ("" for the text color).
    public var color: String
    /// Captions: where the sound is, -1 (left) … 1 (right); nil when centered or unknown.
    public var direction: Float?

    public init(kind: Kind = .subtitle, speaker: String = "", text: String, color: String = "", direction: Float? = nil) {
        self.kind = kind
        self.speaker = speaker
        self.text = text
        self.color = color
        self.direction = direction
    }

    /// "Ann: Wake up." / "[Explosion]".
    public var line: String { speaker.isEmpty ? text : "\(speaker): \(text)" }
}

/// Draws subtitle and caption lines stacked at the bottom center of its frame: captions above,
/// subtitles below, each in its own box.
@MainActor
public final class SubtitleView: Widget {
    public var lines: [SubtitleLine] = [] { didSet { if lines != oldValue { setNeedsDisplay() } } }
    public var subtitleStyle = SubtitleStyle() { didSet { if subtitleStyle != oldValue { setNeedsDisplay() } } }
    /// Points from the bottom of the frame to the lowest line.
    public var bottomMargin: Float = 48
    /// The widest a line wraps at, points (times the size).
    public var maxLineWidth: Float = 900

    public init() {
        super.init(name: "gameSubtitles")
        isHitTestable = false
        style.position = .absolute(.fill())
    }

    /// The font size lines are drawn at.
    public var fontSize: Float { 22 * min(max(subtitleStyle.size, 0.5), 3) }

    public override func draw(_ list: UIDrawList, theme: UITheme) {
        guard !lines.isEmpty else { return }
        let rect = frame
        let size = fontSize
        let padX = 14 * size / 22, padY = 6 * size / 22
        // Lines wrap at this width and are centered in it (`TextLayout` places them in the box).
        let maxWidth = max(min(maxLineWidth * size / 22, rect.width - 40), 60)
        let ordered = lines.filter { $0.kind == .caption } + lines.filter { $0.kind == .subtitle }
        var layouts: [(SubtitleLine, TextLayout, Int)] = []
        for line in ordered {
            let layout = TextLayout(line.line, font: theme.font, size: size, maxWidth: maxWidth, alignment: .center)
            let prefix = line.speaker.isEmpty ? 0 : TextLayout(line.speaker + ":", font: theme.font, size: size).glyphs.count
            layouts.append((line, layout, prefix))
        }
        var y = rect.y + rect.height - bottomMargin
        let gap = 6 * size / 22
        let alpha = min(max(subtitleStyle.background, 0), 1)
        for (line, layout, prefix) in layouts.reversed() {
            let arrow: Float = line.direction == nil ? 0 : size * 0.9
            let width = layout.width + padX * 2 + arrow
            let height = layout.height + padY * 2
            y -= height
            let box = UIRect(x: rect.x + (rect.width - width) / 2, y: y, width: width, height: height)
            if alpha > 0 { list.fillRect(box, color: UIColor(0, 0, 0, alpha), radii: UICornerRadii(6 * size / 22)) }
            // The widest line starts (maxWidth - width) / 2 into the layout's box.
            var origin = Vec2(box.x + padX - (maxWidth - layout.width) / 2, box.y + padY)
            if let direction = line.direction {
                // A small triangle on the side the sound came from.
                let cy = box.y + box.height / 2, h = size * 0.32
                if direction < 0 {
                    let x = box.x + padX * 0.6
                    list.fillTriangle(Vec2(x, cy), Vec2(x + h * 1.2, cy - h), Vec2(x + h * 1.2, cy + h), color: theme.hudTextColor)
                    origin.x += arrow
                } else {
                    let x = box.x + box.width - padX * 0.6
                    list.fillTriangle(Vec2(x, cy), Vec2(x - h * 1.2, cy - h), Vec2(x - h * 1.2, cy + h), color: theme.hudTextColor)
                }
            }
            let textColor = line.kind == .caption ? UIColor(0.93, 0.95, 1, 1) : UIColor(1, 1, 1, 1)
            if alpha < 0.3 {
                list.drawText(layout, font: theme.font, at: origin + Vec2(1.5, 1.5), color: UIColor(0, 0, 0, 0.85))
            }
            let speakerColor: UIColor? = subtitleStyle.speakerColors ? UIBuild.hexColor(line.color).map { UIColor($0.x, $0.y, $0.z, 1) } : nil
            if prefix > 0, prefix < layout.glyphs.count {
                list.drawText(layout, font: theme.font, at: origin, color: speakerColor ?? textColor, glyphs: 0..<prefix)
                list.drawText(layout, font: theme.font, at: origin, color: textColor, glyphs: prefix..<layout.glyphs.count)
            } else {
                list.drawText(layout, font: theme.font, at: origin, color: textColor)
            }
            y -= gap
        }
    }
}

/// Collects the subtitles and captions the layer shows (see the notes at the top of GameSubtitles.swift).
@MainActor
public final class GameSubtitles {
    /// The view on the layer.
    public let view = SubtitleView()
    /// Subtitles (timelines and subtitle conversations) show.
    public var showsSubtitles = true
    /// Captions for sound effects show.
    public var showsCaptions = false
    /// Only sounds with one of these tags are captioned (empty: every captioned sound).
    public var captionTags: Set<String> = []
    /// The shortest time a caption stays, seconds.
    public var minimumCaptionTime: Double = 1.5
    /// Captions beyond this many meters from the listener aren't shown (0: no limit).
    public var captionRange: Float = 40

    private struct Caption {
        var text: String
        var until: Double
        var entity: Entity?
        var direction: Float?
    }

    private var captions: [Caption] = []
    private var clock: Double = 0
    /// Emitters playing last frame, with the clip they played.
    private var playing: [Entity: String] = [:]
    /// Caption text by clip ("" for a clip without one).
    private var captionByClip: [String: String] = [:]

    public init() {}

    /// Shows a caption for `duration` seconds (game code's own sounds). `direction`: -1 left … 1 right.
    public func caption(_ text: String, duration: Double = 2, direction: Float? = nil) {
        captions.removeAll { $0.text == text && $0.entity == nil }
        captions.append(Caption(text: text, until: clock + max(duration, 0.1), entity: nil, direction: direction))
    }

    /// The lines on screen now.
    public var lines: [SubtitleLine] { view.lines }

    /// Gathers this frame's lines from `world`.
    func update(world: World, assets: AssetDatabase?, dt: Double) {
        clock += max(dt, 0)
        var lines: [SubtitleLine] = []
        if showsSubtitles {
            for subtitle in world.timelineSubtitles() where !subtitle.text.isEmpty {
                lines.append(SubtitleLine(speaker: subtitle.speaker, text: subtitle.text))
            }
            for subtitle in world.dialogues?.subtitles ?? [] where !subtitle.text.isEmpty {
                lines.append(SubtitleLine(speaker: subtitle.speaker, text: subtitle.text, color: subtitle.color))
            }
        }
        updateCaptions(world: world, assets: assets)
        if showsCaptions {
            for caption in captions {
                lines.append(SubtitleLine(kind: .caption, text: caption.text, direction: caption.direction))
            }
        }
        view.lines = lines
    }

    /// Starts captions for emitters that began playing a captioned clip; keeps them while they
    /// play; drops expired ones.
    private func updateCaptions(world: World, assets: AssetDatabase?) {
        var listener: Mat4?
        world.query(AudioListener.self, GlobalTransform.self) { _, _, global in if listener == nil { listener = global.matrix } }
        var now: [Entity: String] = [:]
        world.query(AudioEmitter.self) { entity, emitter in
            if emitter.isPlaying, !emitter.clip.isEmpty { now[entity] = emitter.clip }
        }
        for (entity, clip) in now.sorted(by: { $0.key.index < $1.key.index }) {
            let position = world.get(GlobalTransform.self, for: entity).map { Vec3($0.matrix.c3.x, $0.matrix.c3.y, $0.matrix.c3.z) }
            let direction = position.flatMap { Self.direction(of: $0, listener: listener) }
            if let index = captions.firstIndex(where: { $0.entity == entity }) {
                // Still playing: keep it up and follow the sound around.
                captions[index].until = max(captions[index].until, clock + 0.1)
                captions[index].direction = direction
                continue
            }
            guard playing[entity] != clip, let text = captionText(clip: clip, assets: assets), !text.isEmpty else { continue }
            if captionRange > 0, let position, let listener {
                let ear = Vec3(listener.c3.x, listener.c3.y, listener.c3.z)
                if length(position - ear) > captionRange { continue }
            }
            captions.append(Caption(text: text, until: clock + minimumCaptionTime, entity: entity, direction: direction))
        }
        playing = now
        captions.removeAll { $0.until < clock }
    }

    /// The caption of a clip (an `.sfx`'s caption or first tag, in the player's language), cached.
    private func captionText(clip: String, assets: AssetDatabase?) -> String? {
        if let cached = captionByClip[clip] { return cached.isEmpty ? nil : cached }
        guard let assets, let id = assets.assetID(forTableValue: clip) else { return nil }
        var text = ""
        if let build = assets.soundBuildForGame(id) {
            let tagged = captionTags.isEmpty || build.tags.contains(where: captionTags.contains)
            if tagged { text = build.captionText(localize: { Localization.current.text($0) }) ?? "" }
        }
        captionByClip[clip] = text
        return text.isEmpty ? nil : text
    }

    /// Forget cached captions (the language or the files changed).
    public func clearCache() { captionByClip = [:] }

    /// -1 … 1 for a sound at `position` heard from `listener` (its right is +X); nil when nearly ahead or behind.
    static func direction(of position: Vec3, listener: Mat4?) -> Float? {
        guard let listener else { return nil }
        let ear = Vec3(listener.c3.x, listener.c3.y, listener.c3.z)
        let right = normalize(Vec3(listener.c0.x, listener.c0.y, listener.c0.z))
        let offset = position - ear
        let distance = length(offset)
        guard distance > 0.001 else { return nil }
        let side = dot(offset / distance, right)
        return abs(side) < 0.35 ? nil : side
    }
}
