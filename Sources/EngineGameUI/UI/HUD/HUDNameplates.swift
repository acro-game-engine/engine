#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene
import EngineText
import EngineUI
import EngineViewport
import EngineGameplay
import EngineBackends
import EnginePhysics
import EngineAudio
import EngineRendering
import EngineNet

/// Plates over units in the world: name (and level), health bar in the reaction's color, the
/// cast bar while casting, a white outline on the selected target. Plates come as
/// `{x, y, …}` with `x` and `y` the unit's head on screen (0…1 of the widget), `scale` and
/// `alpha` from distance, sorted far to near (`GameplayHUD` projects, culls and caps them).
/// Every plate is drawn in the same pass with no widget per plate, so 200 plates are about a
/// thousand quads. Clicking a plate sends `use` with its unit (`GameplayHUD` targets it);
/// clicks between plates reach the game.
@MainActor
final class HUDNameplates: HUDWidget {
    /// The plates' rects from the last draw (hit testing), nearest last.
    private(set) var plateRects: [(index: Int, rect: UIRect)] = []
    /// Plates drawn by the last frame.
    var drawnPlates: Int { plateRects.count }

    override func measureContent(width: Float?) -> Vec2 { Vec2(width ?? 100, 100) }

    private var plateWidth: Float { spec.cellSize > 0 ? spec.cellSize : 110 * s }

    /// The rect of plate `entry` (bar and name) in `content`.
    private func rect(_ entry: JSONValue, in content: UIRect) -> UIRect {
        let scale = entry.float("scale", 1)
        let w = plateWidth * scale, h = (entry["cast"]?.objectFields == nil ? 26 : 38) * s * scale
        let x = content.x + entry.float("x") * content.width, y = content.y + entry.float("y") * content.height
        return UIRect(x: x - w / 2, y: y - h, width: w, height: h)
    }

    override func hitTest(_ point: Vec2) -> Widget? {
        guard !isHidden, plateRects.contains(where: { $0.rect.contains(point) }) else { return nil }
        return self
    }

    override func cell(at point: Vec2) -> HUDCell? {
        guard let hit = plateRects.last(where: { $0.rect.contains(point) }), items.indices.contains(hit.index) else { return nil }
        return HUDCell(index: hit.index, rect: hit.rect, data: items[hit.index])
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let content = contentRect
        plateRects.removeAll(keepingCapacity: true)
        for (index, entry) in items.enumerated() {
            let box = rect(entry, in: content)
            guard box.maxX > content.x, box.x < content.maxX, box.maxY > content.y, box.y < content.maxY else { continue }
            plateRects.append((index, box))
            let scale = entry.float("scale", 1)
            let alpha = min(max(entry.float("alpha", 1), 0), 1)
            list.pushOpacity(alpha)
            defer { list.popOpacity() }
            let nameSize = 11 * s * scale
            let nameHeight = 13 * s * scale
            let level = entry.text("level")
            let name = level.isEmpty ? entry.text("name") : entry.text("name") + "  " + level
            let hostile = entry.text("reaction") == "hostile"
            drawText(name, in: UIRect(x: box.x - 20 * s, y: box.y, width: box.width + 40 * s, height: nameHeight), size: nameSize,
                     color: hostile ? UIColor(1, 0.72, 0.68) : UIColor(0.92, 0.95, 1), align: .center, list: list)
            let bar = UIRect(x: box.x, y: box.y + nameHeight + 2 * s * scale, width: box.width, height: 8 * s * scale)
            let health = entry.float("health"), healthMax = max(entry.float("healthMax"), 1)
            let unit = JSONValue.object(["reaction": entry["reaction"] ?? .string("hostile"), "dead": .bool(health <= 0)])
            HUDDraw.bar(list, rect: bar, fill: health / healthMax, color: HUDUnitDrawing.healthColor(unit, variant: ""),
                        track: UIColor(0.1, 0.02, 0.02, 0.85), radius: 2 * s * scale)
            if entry.flag("targeted") {
                list.strokeRect(bar.inset(by: -2 * s), color: UIColor(1, 1, 1, 0.95), width: 1.5 * s, radii: UICornerRadii(3 * s * scale))
            }
            if let cast = entry["cast"], cast.objectFields != nil {
                let castBar = UIRect(x: bar.x, y: bar.maxY + 3 * s * scale, width: bar.width, height: 7 * s * scale)
                let progress = cast.float("progress")
                let stopped = cast.text("state") == "interrupted"
                HUDDraw.bar(list, rect: castBar, fill: stopped ? 1 : cast.flag("channeled") ? 1 - progress : progress,
                            color: stopped ? UIColor(0.85, 0.2, 0.15) : UIColor(0.98, 0.74, 0.2), track: UIColor(0, 0, 0, 0.7),
                            radius: 1.5 * s * scale)
                drawText(stopped ? "Interrupted" : cast.text("name"), in: UIRect(x: castBar.x, y: castBar.maxY, width: castBar.width,
                                                                                    height: 10 * s * scale),
                         size: 9 * s * scale, color: .white, align: .center, list: list)
            }
        }
    }
}

/// A modal dialog: dims the screen, blocks clicks to what is behind, and shows the bound
/// object's `title`, `text`, an optional text field (`input`, `placeholder`, `default`) and
/// the `confirm` / `cancel` buttons (`cancel` "" hides it). Sends `confirm` (with the text
/// field's `text`) or `cancel`, with the dialog's `id`. Enter confirms, Escape cancels.
@MainActor
final class HUDDialog: HUDWidget {
    private let panel = Widget(name: "hudDialogPanel")
    private let title = Label("", name: "hudDialogTitle")
    private let message = Label("", name: "hudDialogText")
    private let field = TextField(text: "", placeholder: "", name: "hudDialogField")
    private let confirmButton = Button("OK", role: .primary, name: "hudDialogConfirm")
    private let cancelButton = Button("Cancel", name: "hudDialogCancel")

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
        message.wraps = true
        message.isHitTestable = false
        title.isHitTestable = false
        panel.addChildren([title, message, field, confirmButton, cancelButton])
        addChild(panel)
        confirmButton.action = { [unowned self] in answer(UIBuildHUD.confirm) }
        cancelButton.action = { [unowned self] in answer(UIBuildHUD.cancel) }
        field.onSubmit = { [unowned self] _ in answer(UIBuildHUD.confirm) }
    }

    /// The dialog's text field (tests type into it).
    var textField: TextField { field }

    private func answer(_ action: String) {
        guard let data else { return }
        var extra: [String: JSONValue] = ["id": data["id"] ?? .string("")]
        if data.flag("input") { extra["text"] = .string(field.text) }
        send(action, cell: nil, extra: extra)
    }

    /// Presses a button as the player would.
    func press(_ action: String) { answer(action) }

    override func dataChanged(from old: JSONValue?) {
        guard let data, data.objectFields != nil else { return }
        title.text = data.text("title")
        message.text = data.text("text")
        field.isHidden = !data.flag("input")
        field.placeholder = data.text("placeholder")
        if old?["id"] != data["id"] || old == nil { field.text = data.text("default") }
        confirmButton.title = data.text("confirm").isEmpty ? "OK" : data.text("confirm")
        let cancel = data["cancel"].map(UIBuild.display) ?? "Cancel"
        cancelButton.title = cancel
        cancelButton.isHidden = cancel.isEmpty
        setNeedsLayout()
    }

    override func measureContent(width: Float?) -> Vec2 { Vec2(width ?? 400, 300) }

    override func hitTest(_ point: Vec2) -> Widget? {
        guard !isHidden, data?.objectFields != nil else { return nil }
        // Modal: everything under the dim takes no clicks.
        return super.hitTest(point) ?? self
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .key(let key) where key.key == .escape:
            answer(UIBuildHUD.cancel)
            return true
        case .key(let key) where key.key == .enter:
            answer(UIBuildHUD.confirm)
            return true
        case .pointerDown, .pointerUp, .pointerDrag:
            return true
        default:
            return false
        }
    }

    override func layoutChildren() {
        let theme = theme
        let width = min(380 * s, frame.width - 40 * s)
        let pad = 18 * s
        let inner = width - 2 * pad
        title.fontSize = theme.fontSize * 1.25
        let titleSize = title.measure(width: inner)
        let textSize = message.measure(width: inner)
        let fieldHeight: Float = field.isHidden ? 0 : theme.controlHeight + 10 * s
        let buttonHeight = theme.controlHeight
        let height = pad + titleSize.y + 10 * s + textSize.y + 14 * s + fieldHeight + buttonHeight + pad
        let box = UIRect(x: frame.x + (frame.width - width) / 2, y: frame.y + (frame.height - height) / 2 - 40 * s, width: width, height: height)
        panel.layout(in: box)
        var y = box.y + pad
        title.layout(in: UIRect(x: box.x + pad, y: y, width: inner, height: titleSize.y))
        y += titleSize.y + 10 * s
        message.layout(in: UIRect(x: box.x + pad, y: y, width: inner, height: textSize.y))
        y += textSize.y + 14 * s
        if !field.isHidden {
            field.layout(in: UIRect(x: box.x + pad, y: y, width: inner, height: theme.controlHeight))
            y += fieldHeight
        }
        let confirmWidth = max(confirmButton.measure().x, 90 * s), cancelWidth = max(cancelButton.measure().x, 90 * s)
        confirmButton.layout(in: UIRect(x: box.maxX - pad - confirmWidth, y: y, width: confirmWidth, height: buttonHeight))
        cancelButton.layout(in: UIRect(x: box.maxX - pad - confirmWidth - 8 * s - cancelWidth, y: y, width: cancelWidth, height: buttonHeight))
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        guard data?.objectFields != nil else { return }
        list.fillRect(frame, color: UIColor(0, 0, 0, 0.45))
        let box = panel.frame
        list.fillRect(box.offsetBy(Vec2(0, 4 * s)), color: UIColor(0, 0, 0, 0.4), radii: UICornerRadii(10 * s))
        list.fillRect(box, color: theme.panelBackground.withAlpha(0.98), radii: UICornerRadii(10 * s))
        list.strokeRect(box, color: theme.panelBorder, width: 1, radii: UICornerRadii(10 * s))
    }
}
