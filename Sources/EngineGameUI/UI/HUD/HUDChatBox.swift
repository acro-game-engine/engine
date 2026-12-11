#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene
import EngineGameplay
import EngineText
import EngineUI
import EngineViewport
import EngineBackends
import EnginePhysics
import EngineAudio
import EngineRendering
import EngineNet

/// The chat window of the MMO HUD kit (ACRO_NEEDS 28), the `chatBox` widget.
///
/// Lines: the bound value (`chat`: what `GameplayHUD` writes from the social services, see
/// UIBuildHUD.swift) cut into colored spans: a channel tag, the speaker's name (a player link),
/// the text with its item, quest, ability and player links in their colors. Tabs (`tableColumns`:
/// title, key = comma-separated channels, "combat" for the combat log rows, "all") filter them.
/// Only the lines in view are laid out and drawn (newest at the bottom; the wheel scrolls). The
/// background, tabs and old lines fade when idle (`variant` "noFade" keeps them); "timestamps"
/// shows each line's time; "log" makes a read-only log of the bound rows (the combat log window,
/// with `filter` like a list's).
///
/// Pointer: hovering a link shows its tooltip (the link's `tooltip`); shift-click puts a link in
/// the edit box; clicking a name whispers it, right-clicking opens Whisper / Invite / Add Friend
/// / Ignore; clicking an item, quest or ability link pins its tooltip.
///
/// The edit box (`open`, Enter through `GameplayHUD`): a text field with IME composition, the
/// channel prompt ("Party:"), slash commands and the sticky channel (`ChatInput`), Up / Down
/// history, Tab name completion (`chatNames` and recent speakers), links (`insertLink`), at most
/// `maxLength` (255) characters. Enter sends, Esc closes; while it has focus the game's keys
/// don't fire (the input belongs to text input). Sends the widget's event with
/// {action: "send", channel, target, text, links}, {action: "request", op, target, text} or
/// {action: "roll", low, high}; `GameplayHUD` sends them to the server.
@MainActor
final class HUDChatBox: HUDWidget {
    /// One piece of a laid-out line: text in a color, maybe part of link `link`.
    struct Piece {
        var row: Int
        var x: Float
        var width: Float
        var text: String
        var color: UIColor
        var link: Int?
        var rightToLeft: Bool
    }

    /// A line laid out at a width.
    struct LaidLine {
        var rows: Int
        var pieces: [Piece]
        var links: [JSONValue]
    }

    /// A drawn link: where it is (for hover and clicks).
    struct HitLink {
        var rects: [UIRect]
        var link: JSONValue
        var line: String
    }

    // Options
    let isLog: Bool
    let showsTimestamps: Bool
    let fades: Bool
    let tabs: [UIBuildColumn]
    /// The tab shown.
    private(set) var selectedTab = 0

    // Edit box
    let field: TextField
    private(set) var isEditing = false
    private(set) var chatInput = ChatInput()
    private(set) var history = ChatHistory()
    /// Links put in the edit box (kept when their text is still in the line).
    private(set) var pendingLinks: [ChatLink] = []
    private var openedAt: Double = -1
    private var completion: (text: String, prefix: String)?
    private var closing = false

    // Lines
    private var localLines: [JSONValue] = []
    private var nextLocal = 1
    private var firstSeen: [String: Double] = [:]
    private var lastActivity: Double = 0
    private var clearedAt: Double = -1
    /// Lines scrolled up from the newest.
    private(set) var scrollLines = 0
    /// Lines drawn by the last frame (tests check only what is in view is laid out).
    private(set) var drawnLines = 0
    /// Lines that pass the current tab.
    private(set) var visibleLineCount = 0
    private var cache: [String: LaidLine] = [:]
    private var lastCombatLog: JSONValue?
    /// Links drawn last frame.
    private(set) var hitLinks: [HitLink] = []
    private var menu: (name: String, origin: Vec2)?
    private var press: (point: Vec2, button: MouseButton)?

    /// Seconds without activity before the background and tabs fade.
    var fadeDelay: Double = 10
    /// Seconds a line stays before it fades (while the box isn't hovered or edited).
    var lineLifetime: Double = 45

    static let menuItems = [("whisper", "Whisper"), ("invite", "Invite"), ("friend", "Add Friend"), ("ignore", "Ignore")]

    override init(spec: UIBuildWidget, owner: UIBuildView) {
        let options = Set(spec.variant.split(separator: " ").map(String.init))
        isLog = options.contains("log")
        showsTimestamps = options.contains("timestamps")
        fades = !options.contains("noFade") && !isLog
        tabs = isLog ? [] : (spec.tableColumns.isEmpty ? UIBuildHUD.chatTabs : spec.tableColumns)
        field = TextField(placeholder: spec.placeholder, name: spec.id + ".edit")
        super.init(spec: spec, owner: owner)
        clipsContent = true
        field.maxLength = spec.maxLength > 0 ? spec.maxLength : 255
        field.isHidden = true
        field.onSubmit = { [unowned self] text in submit(text) }
        field.onKey = { [unowned self] key in fieldKey(key) }
        field.onChange = { [unowned self] text in edited(text) }
        field.onEndEditing = { [unowned self] _ in if isEditing, !closing { close() } }
        if !isLog { addChild(field) }
    }

    // MARK: Geometry

    var fontSize: Float { spec.cellSize > 0 ? spec.cellSize : 13 * s }
    var lineHeight: Float { (theme.font.lineHeight * fontSize).rounded(.up) + 1 }
    private var tabHeight: Float { tabs.count > 1 ? 20 * s : 0 }
    private var editHeight: Float { isEditing ? 26 * s : 0 }
    private var pad: Float { 6 * s }

    /// Where the lines go.
    var linesRect: UIRect {
        let f = frame
        return UIRect(x: f.x + pad, y: f.y + tabHeight + pad * 0.5, width: max(f.width - 2 * pad, 1),
                      height: max(f.height - tabHeight - editHeight - pad, 0))
    }

    private func tabRect(_ index: Int) -> UIRect {
        let width = min(96 * s, (frame.width - 2 * pad) / Float(max(tabs.count, 1)))
        return UIRect(x: frame.x + pad + Float(index) * (width + 2 * s), y: frame.y + 2 * s, width: width, height: tabHeight - 2 * s)
    }

    private var promptText: String { chatInput.sticky.prompt(customChannels: chatInput.customChannels) }

    private var promptWidth: Float { layout(promptText, size: fontSize).width + 8 * s }

    override func measureContent(width: Float?) -> Vec2 { Vec2(width ?? 420 * s, 180 * s) }

    override func layoutChildren() {
        guard !isLog else { return }
        let f = frame
        let h = 24 * s
        field.layout(in: UIRect(x: f.x + pad + promptWidth, y: f.maxY - h - 2 * s, width: max(f.width - 2 * pad - promptWidth, 40), height: h))
    }

    // MARK: Values

    override func update(data: JSONValue?, values: [String: JSONValue]) {
        let combat = values["combatLog"]
        let combatChanged = !isLog && tabs.contains { tabKeys($0).contains("combat") } && combat != lastCombatLog
        super.update(data: data, values: values)
        if combatChanged {
            lastCombatLog = combat
            noteNew(combat?.arrayItems ?? [], combat: true)
            setNeedsDisplay()
        }
        if let channels = values["chatChannels"]?.arrayItems {
            chatInput.customChannels = channels.map { UIBuild.display($0) }
        }
    }

    override func dataChanged(from old: JSONValue?) {
        noteNew(items, combat: isLog)
        for line in items where line.text("channel") == "whisper" && !line.flag("echo") {
            chatInput.received(ChatMessage(channel: .whisper, sender: line.text("sender"), text: ""))
        }
    }

    private var now: Double { context?.time ?? 0 }

    private func key(_ line: JSONValue, combat: Bool) -> String {
        if combat { return "c" + (line["sequence"].map(UIBuild.display) ?? line.text("text")) }
        if let local = line["local"] { return "l" + UIBuild.display(local) }
        return "m" + (line["id"].map(UIBuild.display) ?? line.text("text"))
    }

    private func noteNew(_ lines: [JSONValue], combat: Bool) {
        let t = now
        var fresh = false
        for line in lines.suffix(200) {
            let k = key(line, combat: combat)
            if firstSeen[k] == nil { firstSeen[k] = t; fresh = true }
        }
        if fresh { lastActivity = t }
        if firstSeen.count > 4000 { firstSeen = firstSeen.filter { t - $0.value < lineLifetime * 4 } }
        if cache.count > 2000 { cache.removeAll() }
    }

    private func tabKeys(_ tab: UIBuildColumn) -> Set<String> {
        let keys = Set(tab.key.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) })
        return keys.isEmpty ? ["all"] : keys
    }

    /// The lines of the shown tab, oldest first, with whether each is a combat log row.
    func shownLines() -> [(line: JSONValue, combat: Bool)] {
        if isLog {
            let filter = UIBuild.fill(spec.filter, values: values).trimmingCharacters(in: .whitespaces)
            let tokens = filter.split(separator: " ").map(String.init)
            return items.filter { tokens.isEmpty || HUDList.matches($0, tokens: tokens) }.map { ($0, true) }
        }
        let keys = tabs.indices.contains(selectedTab) ? tabKeys(tabs[selectedTab]) : ["all"]
        var out: [(line: JSONValue, combat: Bool)] = []
        if keys.contains("combat") { out += (values["combatLog"]?.arrayItems ?? []).map { ($0, true) } }
        // Local lines (help, errors) show in every tab.
        let chat = (items + localLines).filter { line in
            keys.contains("all") || keys.contains(line.text("channel")) || line["local"] != nil
        }
        let mixed = !out.isEmpty && !chat.isEmpty
        out += chat.map { ($0, false) }
        if mixed {
            // Interleaved by arrival (stable).
            out = out.enumerated().sorted {
                let a = firstSeen[key($0.element.line, combat: $0.element.combat)] ?? 0, b = firstSeen[key($1.element.line, combat: $1.element.combat)] ?? 0
                return a != b ? a < b : $0.offset < $1.offset
            }.map(\.element)
        }
        guard clearedAt >= 0 else { return out }
        return out.filter { (firstSeen[key($0.line, combat: $0.combat)] ?? 0) > clearedAt }
    }

    // MARK: Spans

    struct Run {
        var text: String
        var color: String
        var link: JSONValue?
    }

    /// A chat line as colored runs (see UIBuildHUD.swift for the line shape).
    static func runs(_ line: JSONValue, combat: Bool, timestamps: Bool, customChannels: [String] = []) -> [Run] {
        var runs: [Run] = []
        if timestamps, let time = line.number("time"), time > 0 {
            runs.append(Run(text: "[\(Self.clock(time))] ", color: "#9AA0AA"))
        }
        if combat {
            if let spans = line["spans"]?.arrayItems, !spans.isEmpty {
                for span in spans {
                    runs.append(Run(text: span.text("text"), color: span.text("color").isEmpty ? UIBuildHUD.combatLogColor(line.text("category")) : span.text("color"),
                                    link: span["link"]))
                }
            } else {
                runs.append(Run(text: line.text("text"), color: UIBuildHUD.combatLogColor(line.text("category"))))
            }
            return runs
        }
        let channel = line.text("channel")
        let base = line.text("color").isEmpty ? UIBuildHUD.chatColor(channel) : line.text("color")
        let sender = line.text("sender")
        func name(_ who: String) -> Run {
            Run(text: who, color: base, link: .object(["kind": .string(ChatLinkKind.player), "id": .string(who), "text": .string(who)]))
        }
        if line.flag("gm") { runs.append(Run(text: "<GM> ", color: "#00C8FF")) }
        switch channel {
        case "system", "":
            break
        case "emote":
            runs += [name(sender), Run(text: " ", color: base)]
        case "say":
            runs += [name(sender), Run(text: " says: ", color: base)]
        case "yell":
            runs += [name(sender), Run(text: " yells: ", color: base)]
        case "whisper":
            if line.flag("echo") {
                runs += [Run(text: "To ", color: base), name(line.text("target")), Run(text: ": ", color: base)]
            } else {
                runs += [name(sender), Run(text: " whispers: ", color: base)]
            }
        case "zone", "trade", "custom":
            let channelName = line.text("channelName")
            let tag: String
            if channel == "zone" { tag = "1. General" } else if channel == "trade" { tag = "2. Trade" } else {
                let number = customChannels.firstIndex { $0.lowercased() == channelName.lowercased() }.map { "\($0 + 3). " } ?? ""
                tag = number + channelName
            }
            runs += [Run(text: "[\(tag)] ", color: base), name(sender), Run(text: ": ", color: base)]
        default:
            runs += [Run(text: "[\(channel.prefix(1).uppercased() + channel.dropFirst())] ", color: base), name(sender), Run(text: ": ", color: base)]
        }
        let text = line.text("text")
        let links = line["links"]?.arrayItems ?? []
        let chatLinks = links.map { ChatLink(kind: $0.text("kind"), id: $0.text("id"), text: $0.text("text")) }
        for span in ChatText.spans(text, links: chatLinks) {
            if let index = span.link {
                let link = links[index]
                let color = link.text("color").isEmpty ? UIBuildHUD.linkColor(kind: link.text("kind"), quality: link.text("quality")) : link.text("color")
                runs.append(Run(text: span.text, color: color, link: link))
            } else {
                runs.append(Run(text: span.text, color: base))
            }
        }
        return runs
    }

    /// "HH:MM" in local time.
    static func clock(_ seconds: Double) -> String {
        let date = Date(timeIntervalSince1970: seconds)
        let parts = Calendar.current.dateComponents([.hour, .minute], from: date)
        return String(format: "%02d:%02d", parts.hour ?? 0, parts.minute ?? 0)
    }

    // MARK: Layout of lines

    private func textLayout(_ text: String, rightToLeft: Bool) -> TextLayout {
        rightToLeft ? TextLayout(text, font: theme.font, size: fontSize, rightToLeft: true) : layout(text, size: fontSize)
    }

    /// The advance of `text`, trailing spaces included (a layout drops them).
    private func measure(_ text: String, rightToLeft: Bool = false) -> Float {
        let trailing = text.reversed().prefix { $0 == " " }.count
        let space = theme.font.advance(of: theme.font.glyph(for: " ")) * fontSize
        if trailing == text.count { return Float(trailing) * space }
        return textLayout(text, rightToLeft: rightToLeft).width + Float(trailing) * space
    }

    /// Wraps `runs` into rows of `width`: words move to the next row; a word wider than a row
    /// (CJK text has no spaces) breaks between characters. Runs with right-to-left letters stay
    /// one piece when they fit, shown in visual order.
    func lay(_ runs: [Run], width: Float) -> LaidLine {
        var pieces: [Piece] = []
        var links: [JSONValue] = []
        var row = 0
        var x: Float = 0
        func color(_ text: String) -> UIColor { theme.uiBuildColor(text) ?? UIColor(0.9, 0.9, 0.9) }
        for run in runs where !run.text.isEmpty {
            var linkIndex: Int?
            if let link = run.link { links.append(link); linkIndex = links.count - 1 }
            let c = color(run.color)
            let rtl = run.text.unicodeScalars.contains(where: TextLayout.isRightToLeft)
            func emit(_ text: String, _ w: Float) {
                if let last = pieces.last, last.row == row, last.link == linkIndex, last.color == c, !rtl, !last.rightToLeft {
                    pieces[pieces.count - 1].text += text
                    pieces[pieces.count - 1].width += w
                } else {
                    pieces.append(Piece(row: row, x: x, width: w, text: text, color: c, link: linkIndex, rightToLeft: rtl))
                }
                x += w
            }
            if rtl, measure(run.text, rightToLeft: true) <= width - x || (x == 0 && measure(run.text, rightToLeft: true) <= width) {
                emit(run.text, measure(run.text, rightToLeft: true))
                continue
            }
            if rtl, x > 0, measure(run.text, rightToLeft: true) <= width {
                row += 1; x = 0
                emit(run.text, measure(run.text, rightToLeft: true))
                continue
            }
            // Tokens: words and spaces.
            var tokens: [String] = []
            var current = ""
            for ch in run.text {
                let isSpace = ch == " "
                if let last = current.last, (last == " ") != isSpace { tokens.append(current); current = "" }
                current.append(ch)
            }
            if !current.isEmpty { tokens.append(current) }
            for token in tokens {
                let w = measure(token)
                if token.first == " " {
                    if x == 0, row > 0 { continue }
                    emit(token, w)
                    continue
                }
                if x + w > width, x > 0 { row += 1; x = 0 }
                if w <= width - x {
                    emit(token, w)
                } else {
                    // Breaks between characters.
                    var part = ""
                    for ch in token {
                        let candidate = part + String(ch)
                        if measure(candidate) > width - x, !part.isEmpty {
                            emit(part, measure(part))
                            row += 1; x = 0
                            part = String(ch)
                        } else {
                            part = candidate
                        }
                    }
                    if !part.isEmpty { emit(part, measure(part)) }
                }
            }
        }
        return LaidLine(rows: row + 1, pieces: pieces, links: links)
    }

    private func laid(_ line: JSONValue, combat: Bool, width: Float) -> LaidLine {
        let k = key(line, combat: combat) + "|\(Int(width))|\(fontSize)|\(showsTimestamps)|\(line.text("text").hashValue)"
        if let hit = cache[k] { return hit }
        let result = lay(Self.runs(line, combat: combat, timestamps: showsTimestamps, customChannels: chatInput.customChannels), width: width)
        cache[k] = result
        return result
    }

    // MARK: Fading

    private var isActive: Bool { isEditing || isHovered || menu != nil }

    /// The background's and tabs' opacity (1 while active, fading after `fadeDelay` idle).
    var chromeAlpha: Float {
        guard fades else { return 1 }
        if isActive { lastActivity = now; return 1 }
        return Float(min(max(1 - (now - lastActivity - fadeDelay) / 1.5, 0), 1))
    }

    private func lineAlpha(_ key: String) -> Float {
        guard fades, !isActive else { return 1 }
        let age = now - (firstSeen[key] ?? now)
        return Float(min(max(1 - (age - lineLifetime) / 3, 0), 1))
    }

    // MARK: Drawing

    override func draw(_ list: UIDrawList, theme: UITheme) {
        let chrome = chromeAlpha
        if let background, background.a > 0, chrome > 0 {
            list.fillRect(frame, color: background.fading(chrome), radii: UICornerRadii(cornerRadius))
        }
        if chrome > 0, tabs.count > 1 {
            for (k, tab) in tabs.enumerated() {
                let r = tabRect(k)
                let selected = k == selectedTab
                list.fillRect(r, color: UIColor(0.1, 0.13, 0.19, selected ? 0.9 : 0.55).fading(chrome), radii: UICornerRadii(topLeft: 4 * s, topRight: 4 * s, bottomRight: 0, bottomLeft: 0))
                if selected { list.fillRect(UIRect(x: r.x, y: r.maxY - 2 * s, width: r.width, height: 2 * s), color: theme.accent.fading(chrome)) }
                list.withOpacity(chrome) {
                    drawText(tab.title, in: r.inset(by: EdgeInsets(horizontal: 6 * s, vertical: 0)), size: 11 * s,
                             color: selected ? UIColor(1, 1, 1) : UIColor(0.75, 0.78, 0.85), align: .center, list: list)
                }
            }
        }
        drawLines(list)
        if isEditing {
            let h = 24 * s
            let r = UIRect(x: frame.x + pad, y: frame.maxY - h - 2 * s, width: promptWidth, height: h)
            drawText(promptText, in: r, size: fontSize, color: color(UIBuildHUD.chatColor(chatInput.sticky.channel.rawValue), .white), list: list)
        }
        // Link tooltips: hovered, else pinned.
        if HUDDrag.current == nil, let context, isHovered, let hit = hitLinks.first(where: { $0.rects.contains { $0.contains(context.pointerPosition) } }) {
            let lines = HUDTooltipLine.lines(hit.link["tooltip"])
            if !lines.isEmpty, let rect = hit.rects.first { owner.showTooltip(lines, near: rect) }
        } else if let pinned = owner.pinnedTooltip, pinned.widget == spec.id {
            let withTips = hitLinks.filter { !HUDTooltipLine.lines($0.link["tooltip"]).isEmpty }
            if withTips.indices.contains(pinned.index), let rect = withTips[pinned.index].rects.first {
                owner.showTooltip(HUDTooltipLine.lines(withTips[pinned.index].link["tooltip"]), near: rect)
            }
        }
    }

    override func drawForeground(_ list: UIDrawList, theme: UITheme) {
        guard let menu else { return }
        let r = menuRect(at: menu.origin)
        list.fillRect(r.offsetBy(Vec2(0, 2)), color: UIColor(0, 0, 0, 0.35), radii: UICornerRadii(5 * s))
        list.fillRect(r, color: UIColor(0.06, 0.08, 0.12, 0.97), radii: UICornerRadii(5 * s))
        list.strokeRect(r, color: UIColor(0.6, 0.65, 0.78, 0.5), width: 1, radii: UICornerRadii(5 * s))
        drawText(menu.name, in: menuItemRect(-1, r), size: fontSize, color: UIColor(1, 0.82, 0.2), list: list)
        for (k, item) in Self.menuItems.enumerated() {
            let ir = menuItemRect(k, r)
            if let context, ir.contains(context.pointerPosition) { list.fillRect(ir, color: theme.accent.fading(0.35), radii: UICornerRadii(3 * s)) }
            drawText(item.1, in: ir.inset(by: EdgeInsets(horizontal: 6 * s, vertical: 0)), size: fontSize, color: .white, list: list)
        }
    }

    private func menuRect(at origin: Vec2) -> UIRect {
        let width = 120 * s, height = Float(Self.menuItems.count + 1) * 20 * s + 8 * s
        let x = min(max(origin.x, frame.x), frame.maxX - width), y = min(max(origin.y - height, frame.y), frame.maxY - height)
        return UIRect(x: x, y: y, width: width, height: height)
    }

    /// The center of the open name menu's item `index` (Whisper, Invite, Add Friend, Ignore); nil when closed.
    func menuItemCenter(_ index: Int) -> Vec2? {
        guard let menu else { return nil }
        return menuItemRect(index, menuRect(at: menu.origin)).center
    }

    private func menuItemRect(_ index: Int, _ r: UIRect) -> UIRect {
        UIRect(x: r.x + 4 * s, y: r.y + 4 * s + Float(index + 1) * 20 * s, width: r.width - 8 * s, height: 20 * s)
    }

    private func drawLines(_ list: UIDrawList) {
        let area = linesRect
        let lines = shownLines()
        visibleLineCount = lines.count
        scrollLines = min(scrollLines, max(lines.count - 1, 0))
        var bottom = area.maxY
        var drawn = 0
        var hits: [HitLink] = []
        let hover = context?.pointerPosition
        list.pushClip(area)
        var index = lines.count - 1 - scrollLines
        while index >= 0, bottom > area.y {
            let (line, combat) = lines[index]
            let laid = laid(line, combat: combat, width: area.width)
            let top = bottom - Float(laid.rows) * lineHeight
            let k = key(line, combat: combat)
            let alpha = lineAlpha(k)
            if alpha > 0 {
                var linkRects: [Int: [UIRect]] = [:]
                for piece in laid.pieces {
                    let origin = Vec2(area.x + piece.x, top + Float(piece.row) * lineHeight)
                    let rect = UIRect(x: origin.x, y: origin.y, width: piece.width, height: lineHeight)
                    if let link = piece.link { linkRects[link, default: []].append(rect) }
                    let text = textLayout(piece.text, rightToLeft: piece.rightToLeft)
                    list.drawText(text, font: theme.font, at: origin + Vec2(1, 1), color: theme.hudTextShadow.withAlpha(0.85 * alpha))
                    list.drawText(text, font: theme.font, at: origin, color: piece.color.fading(alpha))
                }
                for (link, rects) in linkRects.sorted(by: { $0.key < $1.key }) {
                    hits.append(HitLink(rects: rects, link: laid.links[link], line: k))
                    if let hover, rects.contains(where: { $0.contains(hover) }) {
                        for r in rects { list.fillRect(UIRect(x: r.x, y: r.maxY - 2, width: r.width, height: 1), color: UIColor(1, 1, 1, 0.7 * alpha)) }
                    }
                }
            }
            drawn += 1
            bottom = top
            index -= 1
        }
        list.popClip()
        drawnLines = drawn
        hitLinks = hits.reversed()
        if scrollLines > 0, chromeAlpha > 0 {
            drawText("\(scrollLines) newer ▾", in: UIRect(x: area.maxX - 90 * s, y: area.maxY - lineHeight, width: 90 * s, height: lineHeight),
                     size: 10 * s, color: UIColor(1, 0.85, 0.4), align: .right, list: list)
        }
    }

    // MARK: Pointer

    func link(at point: Vec2) -> HitLink? { hitLinks.first { $0.rects.contains { $0.contains(point) } } }

    override func hitTest(_ point: Vec2) -> Widget? {
        if menu != nil, !isHidden { return self }
        return super.hitTest(point)
    }

    override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .scroll(let delta, _):
            let step = delta.y > 0 ? 3 : delta.y < 0 ? -3 : 0
            scrollLines = min(max(scrollLines + step, 0), max(visibleLineCount - 1, 0))
            lastActivity = now
            setNeedsDisplay()
            return true
        case .pointerDown(let e):
            press = (e.position, e.button)
            return frame.contains(e.position) || menu != nil
        case .pointerDrag:
            return press != nil
        case .pointerUp(let e):
            guard press != nil else { return false }
            press = nil
            click(at: e.position, button: e.button, shift: e.modifiers.contains(.shift))
            return true
        default:
            return false
        }
    }

    private func click(at point: Vec2, button: MouseButton, shift: Bool) {
        lastActivity = now
        if let open = menu {
            menu = nil
            let r = menuRect(at: open.origin)
            for (k, item) in Self.menuItems.enumerated() where menuItemRect(k, r).contains(point) { menuAction(item.0, name: open.name) }
            setNeedsDisplay()
            return
        }
        for k in tabs.indices where tabs.count > 1 && tabRect(k).contains(point) {
            selectTab(k)
            return
        }
        guard let hit = link(at: point) else { return }
        let kind = hit.link.text("kind")
        if shift {
            if kind == ChatLinkKind.player {
                if !isEditing { open() }
                field.insertText(hit.link.text("id"))
            } else {
                insertLink(ChatLink(kind: kind, id: hit.link.text("id"), text: hit.link.text("text"), data: hit.link.text("data")))
            }
            return
        }
        if kind == ChatLinkKind.player {
            let name = hit.link.text("id")
            if button == .right { menu = (name, point) } else { open(target: ChatTarget(.whisper, name)) }
            setNeedsDisplay()
            return
        }
        // Pin (or unpin) the link's tooltip.
        let withTips = hitLinks.filter { !HUDTooltipLine.lines($0.link["tooltip"]).isEmpty }
        if let index = withTips.firstIndex(where: { $0.line == hit.line && $0.link == hit.link }) {
            owner.pinnedTooltip = owner.pinnedTooltip.map { $0.widget == spec.id && $0.index == index } == true ? nil : (spec.id, index)
        }
        send("link", cell: nil, extra: ["link": hit.link])
    }

    private func menuAction(_ action: String, name: String) {
        switch action {
        case "whisper": open(target: ChatTarget(.whisper, name))
        case "invite": send("request", cell: nil, extra: ["op": .string(SocialOp.groupInvite.rawValue), "target": .string(name)])
        case "friend": send("request", cell: nil, extra: ["op": .string(SocialOp.addFriend.rawValue), "target": .string(name)])
        case "ignore": send("request", cell: nil, extra: ["op": .string(SocialOp.addIgnore.rawValue), "target": .string(name)])
        default: break
        }
    }

    func selectTab(_ index: Int) {
        guard tabs.indices.contains(index) else { return }
        selectedTab = index
        scrollLines = 0
        setNeedsDisplay()
    }

    // MARK: Edit box

    /// Opens the edit box with `text` (the slash key: "/"), on `target` when given (the reply
    /// key, a clicked name), and gives it focus.
    func open(text: String = "", target: ChatTarget? = nil) {
        guard !isLog else { return }
        if let target { chatInput.sticky = target }
        isEditing = true
        field.isHidden = false
        field.setText(text)
        completion = nil
        openedAt = now
        lastActivity = now
        setNeedsLayout()
        context?.focus(field)
    }

    /// Closes the edit box (Esc, after sending).
    func close() {
        guard isEditing else { return }
        closing = true
        isEditing = false
        pendingLinks = []
        field.setText("")
        field.isHidden = true
        if field.isFocused { context?.focus(nil) }
        closing = false
        setNeedsLayout()
    }

    /// Puts `link` in the edit box at the caret (opening it), when it fits `maxLength`.
    @discardableResult
    func insertLink(_ link: ChatLink) -> Bool {
        guard !isLog else { return false }
        if !isEditing { open() }
        let room = (field.maxLength ?? 255) - field.text.count
        guard link.text.count <= room, field.insertText(link.text) else { return false }
        pendingLinks.append(link)
        return true
    }

    /// A line shown only here (help, errors, the /who stub).
    func addLocal(_ text: String) {
        localLines.append(.object(["local": .int(Int64(nextLocal)), "channel": .string("system"), "text": .string(text),
                                   "time": .double(Date().timeIntervalSince1970)]))
        nextLocal += 1
        if localLines.count > 50 { localLines.removeFirst(localLines.count - 50) }
        noteNew(localLines, combat: false)
        setNeedsDisplay()
    }

    private func edited(_ text: String) {
        completion = nil
        // "/p " or "/w Ilsa " switches the box's channel as it is typed.
        guard text.hasPrefix("/"), text.hasSuffix(" ") else { return }
        var trial = chatInput
        if case .switchChannel(let target) = trial.parse(text) {
            let words = text.split(separator: " ")
            let needsName = ["w", "whisper", "t", "tell", "msg", "c", "channel"].contains(words.first.map { $0.dropFirst().lowercased() } ?? "")
            guard !needsName || words.count >= 2 else { return }
            chatInput.sticky = target
            field.setText("")
            setNeedsLayout()
        }
    }

    private func fieldKey(_ key: KeyEvent) -> Bool {
        switch key.key {
        case .up:
            if let line = history.up(field.text) { field.setText(line) }
            return true
        case .down:
            if let line = history.down() { field.setText(line) }
            return true
        case .tab:
            var names = (values["chatNames"]?.arrayItems ?? []).map(UIBuild.display)
            for line in items.suffix(100).reversed() where !line.text("sender").isEmpty { names.append(line.text("sender")) }
            if let result = ChatInput.complete(field.text, caret: field.buffer.caret, names: names, previous: completion?.text, prefix: completion?.prefix) {
                field.setText(result.text, caret: result.caret)
                completion = (result.completion, result.prefix)
            }
            return true
        default:
            return false
        }
    }

    private func submit(_ text: String) {
        // The Enter that opened the box (same frame) isn't a send.
        if text.isEmpty, now == openedAt { return }
        history.add(text)
        let command = chatInput.parse(text)
        switch command {
        case .send(let target, let message):
            let ranges = ChatText.ranges(message, links: pendingLinks)
            let links = zip(pendingLinks, ranges).filter { $0.1 != nil }.map(\.0)
            send("send", cell: nil, extra: ["channel": .string(target.channel.rawValue), "target": .string(target.name), "text": .string(message),
                                            "links": .array(links.map { .object(["kind": .string($0.kind), "id": .string($0.id), "text": .string($0.text),
                                                                                 "data": .string($0.data)]) })])
        case .request(let op, let target, let message):
            send("request", cell: nil, extra: ["op": .string(op.rawValue), "target": .string(target), "text": .string(message)])
        case .roll(let low, let high):
            send("roll", cell: nil, extra: ["low": .int(Int64(low)), "high": .int(Int64(high))])
        case .local(let message):
            addLocal(message)
        case .clear:
            clearedAt = now
            localLines.removeAll()
        case .switchChannel, .none:
            break
        }
        close()
    }
}
