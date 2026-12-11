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

// The MMO HUD widgets (see HUDKit.swift for the shared base): action bars, cast bars, unit
// frames and grids, aura rows, item grids, floating combat text and roll popups. Lists,
// nameplates and dialogs are in their own files.

@MainActor
enum HUDWidgets {
    /// The engine widget for a HUD widget of a layout.
    static func make(_ spec: UIBuildWidget, owner: UIBuildView) -> HUDWidget {
        switch spec.type {
        case .actionBar: HUDActionBar(spec: spec, owner: owner)
        case .castBar: HUDCastBar(spec: spec, owner: owner)
        case .unitFrame: HUDUnitFrame(spec: spec, owner: owner)
        case .unitGrid: HUDUnitGrid(spec: spec, owner: owner)
        case .auraRow: HUDAuraRow(spec: spec, owner: owner)
        case .itemGrid: HUDItemGrid(spec: spec, owner: owner)
        case .list: HUDList(spec: spec, owner: owner)
        case .combatText: HUDCombatText(spec: spec, owner: owner)
        case .nameplates: HUDNameplates(spec: spec, owner: owner)
        case .dialog: HUDDialog(spec: spec, owner: owner)
        case .rollFrame: HUDRollFrame(spec: spec, owner: owner)
        case .keybindList: HUDKeybindList(spec: spec, owner: owner)
        case .minimap: HUDMinimap(spec: spec, owner: owner)
        case .worldMap: HUDWorldMap(spec: spec, owner: owner)
        case .chatBox: HUDChatBox(spec: spec, owner: owner)
        default: HUDWidget(spec: spec, owner: owner)
        }
    }
}

/// Cells in a grid of `columns`, each `size` with `gap` between them, from the top-left of `origin`.
struct HUDGrid {
    var count: Int
    var columns: Int
    var size: Vec2
    var gap: Float

    var rows: Int { count == 0 ? 0 : (count + columns - 1) / columns }
    var extent: Vec2 {
        let cols = Swift.min(columns, count)
        return Vec2(Float(cols) * (size.x + gap) - (cols > 0 ? gap : 0), Float(rows) * (size.y + gap) - (rows > 0 ? gap : 0))
    }

    func rect(_ index: Int, origin: Vec2) -> UIRect {
        UIRect(x: origin.x + Float(index % columns) * (size.x + gap), y: origin.y + Float(index / columns) * (size.y + gap),
               width: size.x, height: size.y)
    }

    func index(at point: Vec2, origin: Vec2) -> Int? {
        let local = point - origin
        guard local.x >= 0, local.y >= 0 else { return nil }
        let col = Int(local.x / (size.x + gap)), row = Int(local.y / (size.y + gap))
        guard col < columns, col * columns >= 0 else { return nil }
        let index = row * columns + col
        guard index < count, rect(index, origin: origin).contains(point) else { return nil }
        return index
    }
}

// MARK: Action bar

/// Ability and item slots: icon, cooldown sweep with the time left, GCD sweep, keybind,
/// charges or count, and tints when it can't be used (no resource: blue; out of range: red).
@MainActor
final class HUDActionBar: HUDWidget {
    private var slotCount: Int { spec.slots > 0 ? spec.slots : max(items.count, 1) }
    private var grid: HUDGrid {
        let size = spec.cellSize > 0 ? spec.cellSize : 40 * s
        return HUDGrid(count: slotCount, columns: spec.columns > 0 ? spec.columns : slotCount, size: Vec2(size, size), gap: 4 * s)
    }
    private lazy var keys: [String] = spec.keybinds.split(separator: " ").map(String.init)

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
    }

    override func dataChanged(from old: JSONValue?) {
        if spec.slots == 0, (old?.arrayItems?.count ?? -1) != items.count { setNeedsLayout() }
    }

    override func measureContent(width: Float?) -> Vec2 { grid.extent }

    private func slot(_ index: Int) -> JSONValue {
        var slot = items.indices.contains(index) ? items[index] : .object([:])
        if slot.objectFields == nil { slot = .object([:]) }
        return slot
    }

    private func isEmpty(_ slot: JSONValue) -> Bool { slot.text("ability").isEmpty && slot.text("item").isEmpty }

    override func cell(at point: Vec2) -> HUDCell? {
        guard let index = grid.index(at: point, origin: Vec2(contentRect.x, contentRect.y)) else { return nil }
        return HUDCell(index: index, rect: grid.rect(index, origin: Vec2(contentRect.x, contentRect.y)), data: slot(index))
    }

    override func cellForPin(_ index: Int) -> HUDCell? {
        index < slotCount ? HUDCell(index: index, rect: grid.rect(index, origin: Vec2(contentRect.x, contentRect.y)), data: slot(index)) : nil
    }

    override func canDrag(_ cell: HUDCell) -> Bool { !isEmpty(cell.data) }
    override func dropCell(at point: Vec2) -> HUDCell? { cell(at: point) }

    override func handleEvent(_ event: UIEvent) -> Bool {
        // An empty slot does nothing on click (it still takes drops).
        if case .pointerDown(let e) = event, let cell = cell(at: e.position), isEmpty(cell.data) { return true }
        return super.handleEvent(event)
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let origin = Vec2(contentRect.x, contentRect.y)
        let grid = grid
        let hovered = context.flatMap { isHovered ? grid.index(at: $0.pointerPosition, origin: origin) : nil }
        for index in 0..<grid.count {
            let rect = grid.rect(index, origin: origin)
            drawSlot(slot(index), index: index, rect: rect, hovered: hovered == index, list: list, theme: theme)
        }
    }

    private func drawSlot(_ slot: JSONValue, index: Int, rect: UIRect, hovered: Bool, list: UIDrawList, theme: UITheme) {
        let radius = rect.width * 0.1
        list.fillRect(rect.inset(by: -2 * s), color: UIColor(0, 0, 0, 0.55), radii: UICornerRadii(radius + 2 * s))
        list.fillRect(rect, color: UIColor(0.1, 0.11, 0.14, 0.9), radii: UICornerRadii(radius))
        let small = max(9, rect.height * 0.27)
        // The keymap's label when the HUD writes one (even "" for an unbound slot), else the layout's `keybinds` text.
        let key = slot["keybind"] != nil ? slot.text("keybind") : (keys.indices.contains(index) ? keys[index] : "")
        guard !isEmpty(slot) else {
            drawText(key, in: UIRect(x: rect.x + 3 * s, y: rect.y + 2 * s, width: rect.width - 6 * s, height: small + 2),
                     size: small, color: UIColor(0.6, 0.6, 0.62, 0.7), align: .right, list: list)
            return
        }
        let usable = slot.flag("usable", default: true)
        let inRange = slot.flag("inRange", default: true)
        let resource = slot.flag("enoughResource", default: true)
        let cooling = (slot.number("cooldown") ?? 0) > 0 && (slot.number("cooldownDuration") ?? 0) > 0
        drawIcon(slot, in: rect, list: list, dimmed: (!usable && resource && inRange) || cooling)
        if !resource { list.fillRect(rect, color: UIColor(0.15, 0.25, 0.85, 0.45), radii: UICornerRadii(radius)) }
        if !inRange { list.fillRect(rect, color: UIColor(0.85, 0.1, 0.1, 0.42), radii: UICornerRadii(radius)) }
        // Sweeps: the ability's own cooldown, else the global cooldown (lighter, no text).
        let cooldown = slot.number("cooldown") ?? 0, cooldownDuration = slot.number("cooldownDuration") ?? 0
        let gcd = slot.number("gcd") ?? 0, gcdDuration = slot.number("gcdDuration") ?? 0
        if cooldown > 0, cooldownDuration > 0, cooldown >= gcd {
            list.withClip(rect) { HUDDraw.cooldownSweep(list, rect: rect, remaining: Float(cooldown / cooldownDuration)) }
            drawText(HUDFormat.time(cooldown), in: rect, size: rect.height * 0.36, color: UIColor(1, 0.95, 0.7), align: .center, list: list)
        } else if gcd > 0, gcdDuration > 0 {
            list.withClip(rect) {
                HUDDraw.cooldownSweep(list, rect: rect, remaining: Float(gcd / gcdDuration), color: UIColor(0, 0, 0, 0.55), edge: false)
            }
        }
        if slot.flag("active") {
            list.strokeRect(rect.inset(by: -1), color: UIColor(1, 0.85, 0.3, 0.95), width: 2 * s, radii: UICornerRadii(radius))
        }
        if hovered { list.fillRect(rect, color: UIColor(1, 1, 1, 0.12), radii: UICornerRadii(radius)) }
        drawText(key, in: UIRect(x: rect.x + 3 * s, y: rect.y + 2 * s, width: rect.width - 6 * s, height: small + 2), size: small,
                 color: UIColor(0.92, 0.92, 0.95), align: .right, list: list)
        // Charges (more than one) or an item's count, bottom right.
        var corner = ""
        if let maxCharges = slot.number("maxCharges"), maxCharges > 1 { corner = slot.text("charges") }
        if let count = slot.number("count"), !slot.text("item").isEmpty { corner = String(Int(count)) }
        if !corner.isEmpty {
            drawText(corner, in: UIRect(x: rect.x + 2 * s, y: rect.maxY - small - 4 * s, width: rect.width - 5 * s, height: small + 2),
                     size: small * 1.1, color: .white, align: .right, list: list)
        }
    }
}

// MARK: Cast bar

/// A cast or channel: the bar fills as it casts (empties as it channels), with the spell's name
/// and the time left; red with "Interrupted" when stopped, a white flash on pushback, gray
/// with a lock when it can't be interrupted.
@MainActor
final class HUDCastBar: HUDWidget {
    private var flashUntil: Double = 0
    private var lastProgress: Float = 0
    private var lastID = ""

    override func measureContent(width: Float?) -> Vec2 { Vec2(220 * s, 20 * s) }

    /// The cast: the bound value, or its `cast` when it is a unit.
    private var cast: JSONValue? {
        guard let data else { return nil }
        if let inner = data["cast"] { return inner.objectFields == nil ? nil : inner }
        return data.objectFields == nil || data["exists"] != nil ? nil : data
    }

    override func dataChanged(from old: JSONValue?) {
        guard let cast else { return }
        let id = cast.text("id") + cast.text("name")
        let progress = cast.float("progress")
        if id == lastID, (cast.flag("pushback") || (!cast.flag("channeled") && progress < lastProgress - 0.01)) {
            flashUntil = (context?.time ?? 0) + 0.25
        }
        lastID = id
        lastProgress = progress
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        guard let cast else { return }
        let rect = contentRect
        let state = cast.text("state")
        let stopped = state == "interrupted" || state == "failed"
        let channel = cast.flag("channeled")
        let protected = cast["interruptible"].map { !UIBuild.truthy($0) } ?? false
        let progress = min(max(cast.float("progress"), 0), 1)
        let fill: Float = stopped || state == "done" ? 1 : channel ? 1 - progress : progress
        let color: UIColor = stopped ? UIColor(0.85, 0.18, 0.15) : state == "done" ? UIColor(0.3, 0.85, 0.35)
            : protected ? UIColor(0.6, 0.6, 0.64) : channel ? UIColor(0.35, 0.8, 0.45) : UIColor(0.98, 0.74, 0.2)
        list.fillRect(rect.inset(by: -2 * s), color: UIColor(0, 0, 0, 0.6), radii: UICornerRadii(4 * s))
        HUDDraw.bar(list, rect: rect, fill: fill, color: color, track: UIColor(0.08, 0.08, 0.1, 0.9), radius: 3 * s)
        if let now = context?.time, now < flashUntil {
            list.fillRect(rect, color: UIColor(1, 1, 1, Float((flashUntil - now) / 0.25) * 0.5), radii: UICornerRadii(3 * s))
            setNeedsDisplay()
        }
        let size = max(10, rect.height * 0.55)
        var name = cast.text("name")
        if stopped { name = state == "interrupted" ? "Interrupted" : "Failed" }
        if protected, !stopped { name = "\u{2022} " + name }
        let pad = 6 * s
        drawText(name, in: UIRect(x: rect.x + pad, y: rect.y, width: rect.width * 0.72, height: rect.height), size: size, color: .white,
                 list: list)
        if !stopped, state != "done", let remaining = cast.number("remaining") {
            drawText(String(format: "%.1f", remaining), in: UIRect(x: rect.x, y: rect.y, width: rect.width - pad, height: rect.height),
                     size: size, color: UIColor(1, 1, 1, 0.9), align: .right, list: list)
        }
        if protected {
            list.strokeRect(rect.inset(by: -1), color: UIColor(0.85, 0.85, 0.9, 0.8), width: 1.5 * s, radii: UICornerRadii(3 * s))
        }
    }
}

// MARK: Units

/// Draws a unit (frames and grids share it).
@MainActor
enum HUDUnitDrawing {
    static func healthColor(_ unit: JSONValue, variant: String) -> UIColor {
        if unit.flag("dead") { return UIColor(0.4, 0.4, 0.42) }
        switch unit.text("reaction") {
        case "hostile": return UIColor(0.82, 0.16, 0.12)
        case "neutral": return UIColor(0.92, 0.78, 0.18)
        default: return UIColor(0.18, 0.75, 0.28)
        }
    }

    static func powerColor(_ type: String) -> UIColor {
        switch type {
        case "rage": UIColor(0.85, 0.15, 0.15)
        case "energy": UIColor(0.95, 0.85, 0.2)
        case "focus": UIColor(0.95, 0.55, 0.2)
        case "runes", "runicPower": UIColor(0.2, 0.75, 0.9)
        default: UIColor(0.2, 0.42, 0.95)
        }
    }

    static func threatColor(_ level: Int) -> UIColor? {
        switch level {
        case 1: UIColor(0.95, 0.9, 0.3)
        case 2: UIColor(0.98, 0.55, 0.15)
        case 3...: UIColor(0.95, 0.15, 0.12)
        default: nil
        }
    }

    /// The height of a unit drawn as `variant` at `width` (scale `s`).
    static func height(variant: String, s: Float, auras: Bool) -> Float {
        switch variant {
        case "small": 40 * s
        case "party": 50 * s
        case "raid": 40 * s
        default: (auras ? 100 : 66) * s
        }
    }

    static func draw(_ unit: JSONValue, in rect: UIRect, variant: String, widget: HUDWidget, list: UIDrawList, hovered: Bool) {
        let s = widget.s
        let exists = unit.flag("exists", default: unit.objectFields != nil)
        let radius = 5 * s
        list.fillRect(rect, fill: .linearGradient(start: UIColor(0.09, 0.1, 0.14, 0.88), end: UIColor(0.04, 0.05, 0.08, 0.88)),
                      radii: UICornerRadii(radius))
        guard exists else { return }
        let threat = Int(unit.number("threat") ?? 0)
        let border = unit.flag("targeted") ? UIColor(1, 1, 1, 0.9) : threatColor(threat) ?? UIColor(0.5, 0.52, 0.6, 0.45)
        list.strokeRect(rect, color: border, width: (threat > 0 || unit.flag("targeted") ? 2 : 1) * s, radii: UICornerRadii(radius))
        if hovered { list.fillRect(rect, color: UIColor(1, 1, 1, 0.06), radii: UICornerRadii(radius)) }
        let dead = unit.flag("dead")
        let health = unit.float("health"), healthMax = max(unit.float("healthMax"), 1)
        let power = unit.float("power"), powerMax = unit.float("powerMax")
        let nameColor: UIColor = dead ? UIColor(0.6, 0.6, 0.6) : unit.text("reaction") == "hostile" ? UIColor(1, 0.55, 0.5) : .white
        let pad = 6 * s
        if variant == "raid" {
            let inner = rect.inset(by: 2 * s)
            let fill = UIRect(x: inner.x, y: inner.y, width: inner.width * min(health / healthMax, 1), height: inner.height)
            if !dead { list.fillRect(fill, color: healthColor(unit, variant: variant).withAlpha(0.7), radii: UICornerRadii(3 * s)) }
            widget.drawText(unit.text("name"), in: UIRect(x: inner.x + 3 * s, y: inner.y + 2 * s, width: inner.width - 6 * s, height: inner.height * 0.5),
                            size: 11 * s, color: nameColor, list: list)
            let status = dead ? "Dead" : health < healthMax ? "-" + HUDFormat.amount(Double(healthMax - health)) : ""
            widget.drawText(status, in: UIRect(x: inner.x + 3 * s, y: inner.y + inner.height * 0.5, width: inner.width - 6 * s,
                                               height: inner.height * 0.5), size: 10 * s, color: UIColor(1, 0.8, 0.8), list: list)
            if powerMax > 0 {
                HUDDraw.bar(list, rect: UIRect(x: inner.x, y: inner.maxY - 3 * s, width: inner.width, height: 3 * s), fill: power / powerMax,
                            color: powerColor(unit.text("powerType")), track: UIColor(0, 0, 0, 0.5), radius: 0)
            }
            drawCombat(unit, rect: rect, s: s, list: list)
            return
        }
        let big = variant == "player" || variant == "target" || variant.isEmpty
        let nameSize: Float = (big ? 14 : 12) * s
        let nameHeight: Float = (big ? 20 : 16) * s
        let level = unit.text("level")
        let levelWidth: Float = level.isEmpty ? 0 : 30 * s
        widget.drawText(unit.text("name"), in: UIRect(x: rect.x + pad, y: rect.y + 3 * s, width: rect.width - 2 * pad - levelWidth, height: nameHeight),
                        size: nameSize, color: nameColor, list: list)
        if !level.isEmpty {
            widget.drawText(level, in: UIRect(x: rect.maxX - pad - levelWidth, y: rect.y + 3 * s, width: levelWidth, height: nameHeight),
                            size: nameSize * 0.9, color: UIColor(1, 0.85, 0.4), align: .right, list: list)
        }
        let barHeight: Float = (big ? 20 : variant == "party" ? 15 : 13) * s
        let healthRect = UIRect(x: rect.x + pad, y: rect.y + 3 * s + nameHeight, width: rect.width - 2 * pad, height: barHeight)
        HUDDraw.bar(list, rect: healthRect, fill: dead ? 0 : health / healthMax, color: healthColor(unit, variant: variant),
                    track: UIColor(0.15, 0.04, 0.04, 0.9), radius: 3 * s)
        let healthText = dead ? "Dead" : big ? "\(HUDFormat.amount(Double(health))) / \(HUDFormat.amount(Double(healthMax)))"
            : "\(Int((health / healthMax * 100).rounded()))%"
        widget.drawText(healthText, in: healthRect, size: barHeight * 0.66, color: .white, align: .center, list: list)
        var bottom = healthRect.maxY
        if powerMax > 0, variant != "small" {
            let powerRect = UIRect(x: healthRect.x, y: healthRect.maxY + 3 * s, width: healthRect.width, height: (big ? 11 : 6) * s)
            HUDDraw.bar(list, rect: powerRect, fill: power / max(powerMax, 1), color: powerColor(unit.text("powerType")),
                        track: UIColor(0.03, 0.04, 0.1, 0.9), radius: 2 * s)
            if big { widget.drawText("\(Int(power)) / \(Int(powerMax))", in: powerRect, size: 9 * s, color: .white, align: .center, list: list) }
            bottom = powerRect.maxY
        }
        // Target frames (and party frames) show auras under the bars: debuffs first for party.
        if variant == "target" || variant == "party" {
            let auras = (unit["auras"]?.arrayItems ?? []).filter { variant == "target" || $0.flag("harmful") }
            let size: Float = (variant == "target" ? 22 : 14) * s
            var x = healthRect.x
            let y = variant == "target" ? bottom + 4 * s : rect.y + 3 * s
            // Party: debuffs right to left, left of the level.
            if variant == "party" { x = rect.maxX - pad - levelWidth - size - 2 * s }
            for aura in auras.prefix(variant == "target" ? 9 : 3) {
                let box = UIRect(x: x, y: y, width: size, height: size)
                widget.drawIcon(aura, in: box, list: list)
                if let remaining = aura.number("remaining"), aura.float("duration") > 0, variant == "target" {
                    widget.drawText(HUDFormat.time(remaining), in: UIRect(x: box.x - 4 * s, y: box.maxY, width: box.width + 8 * s, height: 11 * s),
                                    size: 9.5 * s, color: UIColor(1, 0.92, 0.5), align: .center, list: list)
                }
                let stacks = Int(aura.number("stacks") ?? 1)
                if stacks > 1 {
                    widget.drawText("\(stacks)", in: UIRect(x: box.x, y: box.maxY - size * 0.45, width: box.width, height: size * 0.45),
                                    size: size * 0.42, color: UIColor(1, 0.9, 0.5), align: .right, list: list)
                }
                x += variant == "party" ? -(size + 2 * s) : size + 3 * s
            }
        }
        drawCombat(unit, rect: rect, s: s, list: list)
    }

    /// A small red crossed mark in the top-left corner while the unit is in combat.
    static func drawCombat(_ unit: JSONValue, rect: UIRect, s: Float, list: UIDrawList) {
        guard unit.flag("inCombat"), !unit.flag("dead") else { return }
        let c = Vec2(rect.x + 1 * s, rect.y + 1 * s)
        let r = 5 * s
        list.fillTriangle(c + Vec2(0, -r), c + Vec2(r, 0), c + Vec2(0, r), color: UIColor(0.95, 0.2, 0.15))
        list.fillTriangle(c + Vec2(0, -r), c + Vec2(-r, 0), c + Vec2(0, r), color: UIColor(0.95, 0.2, 0.15))
        list.drawLine(from: c + Vec2(-r * 0.5, -r * 0.5), to: c + Vec2(r * 0.5, r * 0.5), width: 1.2 * s, color: .white)
        list.drawLine(from: c + Vec2(r * 0.5, -r * 0.5), to: c + Vec2(-r * 0.5, r * 0.5), width: 1.2 * s, color: .white)
    }
}

/// One unit: name, level, health and power bars, combat and threat state, and (target) its auras.
@MainActor
final class HUDUnitFrame: HUDWidget {
    private var variant: String { spec.variant.isEmpty ? "target" : spec.variant }

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
    }

    override func measureContent(width: Float?) -> Vec2 {
        Vec2(width ?? 220 * s, HUDUnitDrawing.height(variant: variant, s: s, auras: variant == "target"))
    }

    override func cell(at point: Vec2) -> HUDCell? {
        guard let data, contentRect.contains(point) else { return nil }
        return HUDCell(index: 0, rect: contentRect, data: data)
    }

    override func cellForPin(_ index: Int) -> HUDCell? { data.map { HUDCell(index: 0, rect: contentRect, data: $0) } }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        guard let data, data.objectFields != nil else { return }
        HUDUnitDrawing.draw(data, in: contentRect, variant: variant, widget: self, list: list, hovered: isHovered)
    }
}

/// Party (a column of five) or raid (a grid of 25) frames.
@MainActor
final class HUDUnitGrid: HUDWidget {
    private var variant: String { spec.variant.isEmpty ? "party" : spec.variant }
    private var count: Int { spec.slots > 0 ? min(spec.slots, max(items.count, 0)) : items.count }

    private func grid(width: Float?) -> HUDGrid {
        let raid = variant == "raid"
        let cellWidth = spec.cellSize > 0 ? spec.cellSize : raid ? 72 * s : (width ?? 170 * s)
        let columns = spec.columns > 0 ? spec.columns : raid ? 5 : 1
        return HUDGrid(count: count, columns: max(columns, 1),
                       size: Vec2(cellWidth, HUDUnitDrawing.height(variant: variant, s: s, auras: false)), gap: (raid ? 3 : 6) * s)
    }

    override func dataChanged(from old: JSONValue?) {
        if (old?.arrayItems?.count ?? -1) != items.count { setNeedsLayout() }
    }

    override func measureContent(width: Float?) -> Vec2 {
        let g = grid(width: width)
        return Vec2(max(g.extent.x, spec.columns > 0 || variant == "raid" ? 0 : width ?? 0), g.extent.y)
    }

    override func cell(at point: Vec2) -> HUDCell? {
        let g = grid(width: contentRect.width)
        guard let index = g.index(at: point, origin: Vec2(contentRect.x, contentRect.y)) else { return nil }
        return HUDCell(index: index, rect: g.rect(index, origin: Vec2(contentRect.x, contentRect.y)), data: items[index])
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let g = grid(width: contentRect.width)
        let origin = Vec2(contentRect.x, contentRect.y)
        let hovered = context.flatMap { isHovered ? g.index(at: $0.pointerPosition, origin: origin) : nil }
        for index in 0..<g.count {
            HUDUnitDrawing.draw(items[index], in: g.rect(index, origin: origin), variant: variant, widget: self, list: list,
                                hovered: hovered == index)
        }
    }
}

// MARK: Auras

/// Buff or debuff icons with the time left under each and stacks in the corner; debuffs have a
/// border in their dispel type's color.
@MainActor
final class HUDAuraRow: HUDWidget {
    private var auras: [JSONValue] {
        let all = data?["auras"]?.arrayItems ?? items
        let filtered: [JSONValue] = switch spec.filter {
        case "buffs": all.filter { !$0.flag("harmful") }
        case "debuffs": all.filter { $0.flag("harmful") }
        case "mine": all.filter { $0.flag("mine") }
        default: all
        }
        return spec.slots > 0 ? Array(filtered.prefix(spec.slots)) : filtered
    }

    private var grid: HUDGrid {
        let size = spec.cellSize > 0 ? spec.cellSize : 28 * s
        let count = spec.slots > 0 ? spec.slots : max(auras.count, 1)
        return HUDGrid(count: auras.count, columns: spec.columns > 0 ? spec.columns : count, size: Vec2(size, size + 13 * s), gap: 4 * s)
    }

    override func dataChanged(from old: JSONValue?) { setNeedsLayout() }

    override func measureContent(width: Float?) -> Vec2 {
        let size = spec.cellSize > 0 ? spec.cellSize : 28 * s
        let columns = spec.columns > 0 ? spec.columns : max(spec.slots, auras.count, 1)
        let full = HUDGrid(count: max(spec.slots, auras.count, 1), columns: columns, size: Vec2(size, size + 13 * s), gap: 4 * s)
        return Vec2(full.extent.x, max(grid.extent.y, size + 13 * s))
    }

    /// Icons fill from the right edge when the widget is anchored right (player buffs by the minimap).
    private var origin: Vec2 {
        let g = grid
        let rightAligned = [.topRight, .right, .bottomRight].contains(spec.anchor)
        return Vec2(rightAligned ? contentRect.maxX - g.extent.x : contentRect.x, contentRect.y)
    }

    override func cell(at point: Vec2) -> HUDCell? {
        let g = grid
        guard let index = g.index(at: point, origin: origin) else { return nil }
        return HUDCell(index: index, rect: g.rect(index, origin: origin), data: auras[index])
    }

    override func cellForPin(_ index: Int) -> HUDCell? {
        auras.indices.contains(index) ? HUDCell(index: index, rect: grid.rect(index, origin: origin), data: auras[index]) : nil
    }

    static func dispelColor(_ type: String) -> UIColor {
        switch type {
        case "magic": UIColor(0.2, 0.6, 1)
        case "curse": UIColor(0.6, 0, 1)
        case "poison": UIColor(0, 0.6, 0)
        case "disease": UIColor(0.6, 0.4, 0)
        default: UIColor(0.8, 0, 0)
        }
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let g = grid
        let origin = origin
        for (index, aura) in auras.enumerated() {
            let cell = g.rect(index, origin: origin)
            let icon = UIRect(x: cell.x, y: cell.y, width: cell.width, height: cell.width)
            drawIcon(aura, in: icon, list: list)
            if aura.flag("harmful") {
                list.strokeRect(icon.inset(by: -1), color: Self.dispelColor(aura.text("dispelType")), width: 2 * s,
                                radii: UICornerRadii(icon.width * 0.1))
            }
            let stacks = Int(aura.number("stacks") ?? 1)
            if stacks > 1 {
                drawText("\(stacks)", in: UIRect(x: icon.x, y: icon.maxY - icon.height * 0.45, width: icon.width - 2 * s, height: icon.height * 0.45),
                         size: icon.height * 0.4, color: UIColor(1, 0.95, 0.6), align: .right, list: list)
            }
            if aura.float("duration") > 0, let remaining = aura.number("remaining") {
                let low = remaining < 5
                drawText(HUDFormat.time(remaining), in: UIRect(x: cell.x - 6 * s, y: icon.maxY, width: cell.width + 12 * s, height: 13 * s),
                         size: 10.5 * s, color: low ? UIColor(1, 0.45, 0.35) : UIColor(1, 0.92, 0.5), align: .center, list: list)
            }
        }
    }
}

// MARK: Item grid

/// Item slots (bags, equipment, a loot window): icon with its quality border, count, an empty
/// equipment slot's name. Drag items between slots and windows; right click uses or equips.
@MainActor
final class HUDItemGrid: HUDWidget {
    private var count: Int { max(spec.slots, items.count) }
    private var grid: HUDGrid {
        let size = spec.cellSize > 0 ? spec.cellSize : 38 * s
        return HUDGrid(count: count, columns: spec.columns > 0 ? spec.columns : max(count, 1), size: Vec2(size, size), gap: 4 * s)
    }

    override func dataChanged(from old: JSONValue?) {
        if (old?.arrayItems?.count ?? -1) != items.count { setNeedsLayout() }
    }

    override func measureContent(width: Float?) -> Vec2 { grid.extent }

    private func item(_ index: Int) -> JSONValue { items.indices.contains(index) ? items[index] : .object(["empty": .bool(true)]) }
    private func isEmpty(_ item: JSONValue) -> Bool { item.flag("empty") || item.text("item").isEmpty }

    override func cell(at point: Vec2) -> HUDCell? {
        let origin = Vec2(contentRect.x, contentRect.y)
        guard let index = grid.index(at: point, origin: origin) else { return nil }
        return HUDCell(index: index, rect: grid.rect(index, origin: origin), data: item(index))
    }

    override func cellForPin(_ index: Int) -> HUDCell? {
        index < count ? HUDCell(index: index, rect: grid.rect(index, origin: Vec2(contentRect.x, contentRect.y)), data: item(index)) : nil
    }

    override func canDrag(_ cell: HUDCell) -> Bool { !isEmpty(cell.data) }
    override func dropCell(at point: Vec2) -> HUDCell? { cell(at: point) }

    override func handleEvent(_ event: UIEvent) -> Bool {
        if case .pointerDown(let e) = event, let cell = cell(at: e.position), isEmpty(cell.data) { return true }
        return super.handleEvent(event)
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let g = grid
        let origin = Vec2(contentRect.x, contentRect.y)
        let hovered = context.flatMap { isHovered ? g.index(at: $0.pointerPosition, origin: origin) : nil }
        let dragging = HUDDrag.current
        for index in 0..<g.count {
            let rect = g.rect(index, origin: origin)
            let item = item(index)
            list.fillRect(rect, color: UIColor(0.07, 0.08, 0.1, 0.92), radii: UICornerRadii(rect.width * 0.1))
            list.strokeRect(rect, color: UIColor(0.35, 0.37, 0.44, 0.7), width: 1, radii: UICornerRadii(rect.width * 0.1))
            if isEmpty(item) {
                let slot = item.text("slot")
                if !slot.isEmpty {
                    drawText(Self.slotLabel(slot), in: rect.inset(by: 2 * s), size: rect.height * 0.22, color: UIColor(0.5, 0.52, 0.58),
                             align: .center, shadow: false, list: list)
                }
            } else {
                let isSource = dragging?.source === self && UIBuild.number(dragging?.payload["index"]).map { Int($0) } == index
                drawIcon(item, in: rect, list: list, dimmed: isSource || item.flag("locked"))
                if let count = item.number("count"), count > 1 {
                    drawText(String(Int(count)), in: UIRect(x: rect.x, y: rect.maxY - rect.height * 0.42, width: rect.width - 3 * s,
                                                            height: rect.height * 0.4), size: rect.height * 0.32, color: .white, align: .right, list: list)
                }
            }
            if hovered == index {
                list.fillRect(rect, color: UIColor(1, 1, 1, dragging == nil ? 0.12 : 0.22), radii: UICornerRadii(rect.width * 0.1))
            }
        }
    }

    /// A short name for an equipment slot ("mainHand" → "Main", "finger1" → "Ring").
    static func slotLabel(_ slot: String) -> String {
        switch slot {
        case "mainHand": "Main"
        case "offHand": "Off"
        case "finger1", "finger2": "Ring"
        case "trinket1", "trinket2": "Trink"
        case "shoulders": "Shoul"
        default: slot.hasPrefix("bag") ? "Bag" : String(slot.prefix(5)).capitalized
        }
    }
}

// MARK: Floating combat text

/// Numbers that float up and fade: damage on the target to the right, damage and heals on the
/// player to the left, crits bigger, misses gray. New entries (by `id`) start floating when
/// they first appear.
@MainActor
final class HUDCombatText: HUDWidget {
    /// Seconds a number floats.
    static let lifetime: Double = 1.6
    private var started: [String: Double] = [:]

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        super.init(spec: spec, owner: owner)
        isHitTestable = false
    }

    override func measureContent(width: Float?) -> Vec2 { Vec2(400 * s, 300 * s) }

    /// Entries floating now and how far along each is (0…1), for drawing and tests.
    func active(now: Double) -> [(entry: JSONValue, age: Double)] {
        var result: [(JSONValue, Double)] = []
        var seen = Set<String>()
        for entry in items {
            let id = entry.text("id")
            seen.insert(id)
            let start = started[id] ?? now
            if started[id] == nil { started[id] = now }
            let age = (now - start) / Self.lifetime
            if age < 1 { result.append((entry, age)) }
        }
        started = started.filter { seen.contains($0.key) }
        return result
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let now = context?.time ?? 0
        let floating = active(now: now)
        guard !floating.isEmpty else { return }
        setNeedsDisplay()
        let center = contentRect.center
        var lanes: [Bool: Int] = [:]
        for (entry, age) in floating.reversed() {
            let kind = entry.text("kind")
            let crit = entry.flag("crit")
            let onPlayer = entry.text("target") == "player"
            // The newest at the start of the path; older ones a step further along, alternating sides.
            let slot = lanes[onPlayer, default: 0]
            lanes[onPlayer] = slot + 1
            let lane = Float(slot % 2 == 0 ? 1 : -1) * Float(min(slot, 3)) * 14 * s
            let rise = Float(age) * 90 * s + Float(slot) * 4 * s
            let origin = Vec2(center.x + (onPlayer ? -150 : 150) * s + lane, center.y - 40 * s - rise)
            let pop: Float = crit ? 1 + 0.5 * max(0, 1 - Float(age) * 6) : 1
            let size = (crit ? 30 : 20) * s * pop
            let color: UIColor = switch kind {
            case "heal": UIColor(0.35, 1, 0.4)
            case "miss": UIColor(0.75, 0.75, 0.78)
            default: onPlayer ? UIColor(1, 0.3, 0.25) : crit ? UIColor(1, 0.85, 0.2) : UIColor(1, 1, 1)
            }
            let alpha = Float(age < 0.7 ? 1 : (1 - age) / 0.3)
            let line = layout(entry.text("text"), size: size)
            let at = Vec2(origin.x - line.width / 2, origin.y - line.height / 2)
            list.drawText(line, font: theme.font, at: at + Vec2(1.5, 1.5) * s, color: UIColor(0, 0, 0, 0.75 * alpha))
            list.drawText(line, font: theme.font, at: at, color: color.withAlpha(alpha))
        }
    }
}

// MARK: Roll popups

/// Need / greed / pass popups for group loot rolls: the item, a timer bar and three buttons
/// (need is off when the player's class can't use it).
@MainActor
final class HUDRollFrame: HUDWidget {
    private var rowHeight: Float { (spec.cellSize > 0 ? spec.cellSize : 40 * s) + 16 * s }
    private var width: Float { spec.width ?? 340 * s }

    override func dataChanged(from old: JSONValue?) {
        if (old?.arrayItems?.count ?? -1) != items.count { setNeedsLayout() }
    }

    override func measureContent(width: Float?) -> Vec2 {
        Vec2(self.width, max(Float(items.count) * (rowHeight + 6 * s) - 6 * s, 0))
    }

    private func rowRect(_ k: Int) -> UIRect {
        UIRect(x: contentRect.x, y: contentRect.y + Float(k) * (rowHeight + 6 * s), width: width, height: rowHeight)
    }

    private func buttons(in row: UIRect) -> [(action: String, title: String, rect: UIRect)] {
        let w = 52 * s, h = 22 * s, y = row.y + 8 * s
        return [(UIBuildHUD.need, "Need", UIRect(x: row.maxX - 3 * (w + 4 * s) - 4 * s, y: y, width: w, height: h)),
                (UIBuildHUD.greed, "Greed", UIRect(x: row.maxX - 2 * (w + 4 * s) - 4 * s, y: y, width: w, height: h)),
                (UIBuildHUD.pass, "Pass", UIRect(x: row.maxX - (w + 4 * s) - 4 * s, y: y, width: w, height: h))]
    }

    override func cell(at point: Vec2) -> HUDCell? {
        for (k, roll) in items.enumerated() {
            let row = rowRect(k)
            guard row.contains(point) else { continue }
            if roll.text("choice").isEmpty {
                for button in buttons(in: row) where button.rect.contains(point) {
                    if button.action == UIBuildHUD.need, !roll.flag("canNeed", default: true) { return nil }
                    return HUDCell(index: k, rect: button.rect, data: roll, action: button.action)
                }
            }
            let icon = UIRect(x: row.x + 8 * s, y: row.y + 8 * s, width: rowHeight - 16 * s, height: rowHeight - 16 * s)
            if icon.contains(point) { return HUDCell(index: k, rect: icon, data: roll) }
        }
        return nil
    }

    override func cellForPin(_ index: Int) -> HUDCell? {
        guard items.indices.contains(index) else { return nil }
        let row = rowRect(index)
        return HUDCell(index: index, rect: UIRect(x: row.x + 8 * s, y: row.y + 8 * s, width: rowHeight - 16 * s, height: rowHeight - 16 * s),
                       data: items[index])
    }

    override func drawContent(_ list: UIDrawList, theme: UITheme) {
        let pointer = context?.pointerPosition
        for (k, roll) in items.enumerated() {
            let row = rowRect(k)
            list.fillRect(row, fill: .linearGradient(start: UIColor(0.1, 0.11, 0.16, 0.95), end: UIColor(0.05, 0.06, 0.09, 0.95)),
                          radii: UICornerRadii(6 * s))
            list.strokeRect(row, color: UIColor(0.6, 0.62, 0.7, 0.5), width: 1, radii: UICornerRadii(6 * s))
            let iconSize = rowHeight - 16 * s
            drawIcon(roll, in: UIRect(x: row.x + 8 * s, y: row.y + 8 * s, width: iconSize, height: iconSize), list: list)
            let quality = UIBuild.hexColor(UIBuildHUD.qualityColor(roll.text("quality"))).map { UIColor($0.x, $0.y, $0.z, 1) } ?? .white
            let textX = row.x + iconSize + 16 * s
            let buttons = buttons(in: row)
            let nameWidth = (buttons.first?.rect.x ?? row.maxX) - textX - 6 * s
            var name = roll.text("name")
            if let count = roll.number("count"), count > 1 { name = "\(Int(count)) x " + name }
            drawText(name, in: UIRect(x: textX, y: row.y + 8 * s, width: nameWidth, height: 22 * s), size: 13 * s, color: quality, list: list)
            let timeout = max(roll.float("timeout"), 0.001)
            HUDDraw.bar(list, rect: UIRect(x: textX, y: row.maxY - 14 * s, width: row.maxX - textX - 8 * s, height: 6 * s),
                        fill: roll.float("remaining") / timeout, color: UIColor(0.95, 0.75, 0.2), track: UIColor(0, 0, 0, 0.6), radius: 2 * s)
            let choice = roll.text("choice")
            if !choice.isEmpty {
                drawText("You chose \(choice.capitalized)", in: UIRect(x: buttons[0].rect.x, y: buttons[0].rect.y,
                                                                    width: row.maxX - buttons[0].rect.x - 8 * s, height: 22 * s),
                         size: 12 * s, color: UIColor(0.8, 0.82, 0.88), align: .right, list: list)
                continue
            }
            for button in buttons {
                let enabled = button.action != UIBuildHUD.need || roll.flag("canNeed", default: true)
                let hover = pointer.map { button.rect.contains($0) } ?? false
                let fill: UIColor = button.action == UIBuildHUD.need ? UIColor(0.2, 0.45, 0.2) : button.action == UIBuildHUD.greed
                    ? UIColor(0.5, 0.42, 0.12) : UIColor(0.3, 0.3, 0.34)
                list.fillRect(button.rect, color: enabled ? (hover ? fill.mixed(with: .white, 0.2) : fill) : UIColor(0.2, 0.2, 0.22, 0.6),
                              radii: UICornerRadii(4 * s))
                drawText(button.title, in: button.rect, size: 11.5 * s, color: enabled ? .white : UIColor(0.55, 0.55, 0.58), align: .center,
                         list: list)
            }
        }
    }
}
