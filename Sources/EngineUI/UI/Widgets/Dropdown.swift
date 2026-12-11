#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineBackends
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene
import EngineText

/// A list of choices shown as an overlay (above every other widget), anchored below a widget
/// (above it when there is no room). Hover or Up/Down highlight, click or Enter picks, a press
/// outside or Esc closes it. Used by `Dropdown`; usable alone as a context menu
/// (`UIContext.presentOverlay`). A menu taller than the window is cut to fit and scrolls (the
/// wheel, and the highlight moved with the keys stays in view).
public final class PopupMenu: Widget {
    public var items: [String] { didSet { setNeedsLayout() } }
    public var highlightedIndex: Int? { didSet { setNeedsDisplay(); revealHighlight() } }
    /// How far the items are scrolled up (points), when the menu is cut to fit the window.
    public private(set) var scrollOffset: Float = 0
    /// The item that gets a check mark.
    public var checkedIndex: Int?
    /// More items with a check mark (a menu of several choices: a theme and a zoom).
    public var checkedIndices: Set<Int> = [] { didSet { setNeedsDisplay() } }

    /// Items that can't be picked: drawn in the theme's disabled colour, skipped by the keys,
    /// ignored by the pointer and reported disabled by `ui.snapshot`.
    public var disabledIndices: Set<Int> = [] {
        didSet {
            setNeedsDisplay()
            if let i = highlightedIndex, disabledIndices.contains(i) { highlightedIndex = nil }
        }
    }

    private func isEnabled(_ i: Int) -> Bool { items.indices.contains(i) && !disabledIndices.contains(i) }
    private func isChecked(_ i: Int) -> Bool { i == checkedIndex || checkedIndices.contains(i) }
    /// The widget the menu hangs from (its frame is re-read on every layout, so it follows scrolling).
    public weak var anchor: Widget?
    /// The rectangle to hang from when there is no anchor widget (window points).
    public var anchorRect: UIRect?
    public var onSelect: ((Int) -> Void)?
    /// Called when the menu closes for any reason.
    public var onDismiss: (() -> Void)?
    /// The command each item runs, by index (introspection; see UIAccessibility.swift). Items
    /// without one report the menu's `command` (a dropdown's menu gets the dropdown's).
    public var itemCommandIDs: [String?] = []
    /// An icon per item, by index (nil or missing: none). When any item has one, every title
    /// moves right to line up after an icon column.
    public var itemIcons: [VectorIcon?] = [] { didSet { setNeedsLayout() } }

    /// The icon column's width (icon and gap), 0 when no item has an icon.
    private var iconColumn: Float { itemIcons.contains { $0 != nil } ? theme.iconSize + 6 : 0 }

    /// Items that open another menu beside this one, by index: hovering, clicking or Right opens
    /// it (Left or Esc closes it); picking in it closes every menu of the chain.
    public var submenus: [Int: () -> PopupMenu] = [:] { didSet { setNeedsLayout() } }
    /// Items that get a thin rule above them, to group the menu.
    public var separatorsBefore: Set<Int> = [] { didSet { setNeedsLayout() } }
    /// Right-aligned secondary text per item, by index (a shortcut: "⌘G", "Home").
    public var itemShortcuts: [String?] = [] { didSet { setNeedsLayout() } }
    /// The menu this one opened from (a submenu's), and the submenu open now.
    public private(set) weak var parentMenu: PopupMenu?
    public private(set) var openSubmenu: (index: Int, menu: PopupMenu)?
    /// A submenu sits beside its item instead of under its anchor.
    private var opensBeside = false
    private let separatorGap: Float = 9

    private func shortcut(_ i: Int) -> String? { itemShortcuts.indices.contains(i) ? itemShortcuts[i] : nil }
    /// The space right of the titles: the widest shortcut, and a chevron when there are submenus.
    private var trailingColumn: Float {
        let shortcuts = itemShortcuts.compactMap { $0 }.map { cachedLayout($0, size: theme.smallFontSize).width }.max().map { $0 + 16 } ?? 0
        return shortcuts + (submenus.isEmpty ? 0 : 14)
    }
    /// How far down item `i` starts (rows, plus the gaps of the separators above it).
    private func offset(of i: Int) -> Float {
        Float(i) * rowHeight + Float(separatorsBefore.filter { $0 > 0 && $0 <= i && $0 < items.count }.count) * separatorGap
    }
    private var contentHeight: Float { offset(of: items.count) }

    public init(items: [String], anchor: Widget? = nil, name: String = "menu") {
        self.items = items
        self.anchor = anchor
        super.init(name: name)
        padding = EdgeInsets(4)
        clipsContent = true  // items scrolled out of a cut-short menu are off screen
    }

    public override func scrollToReveal(_ rect: UIRect) -> Bool {
        let content = contentRect
        guard maxScroll > 0, rect.y < content.y || rect.maxY > content.maxY else { return false }
        scrollOffset += rect.y < content.y ? rect.y - content.y : rect.maxY - content.maxY
        scrollOffset = min(max(scrollOffset, 0), maxScroll)
        setNeedsDisplay()
        return true
    }

    private var rowHeight: Float { theme.rowHeight + 2 }

    public override func measureContent(width: Float?) -> Vec2 {
        let theme = theme
        var widest: Float = 0
        for item in items { widest = max(widest, cachedLayout(item, size: theme.fontSize).width) }
        return Vec2((widest * scale).rounded(.up) / scale + 2 * theme.controlPaddingX + 16 + iconColumn + trailingColumn, contentHeight)
    }

    public override func overlayFrame(in viewport: UIRect) -> UIRect {
        let size = measure()
        if opensBeside, let row = anchorRect {
            // Beside the item that opened it (left of it without room on the right), its first
            // item level with that one, moved up to fit.
            let width = size.x, height = min(size.y, viewport.height - 8)
            let x = row.maxX + width + 2 <= viewport.maxX ? row.maxX + 2 : max(viewport.x, row.x - width - 2)
            let y = min(max(row.y - padding.top, viewport.y + 4), viewport.maxY - 4 - height)
            return UIRect(x: x, y: y, width: width, height: height)
        }
        let anchor = self.anchor?.frame ?? anchorRect ?? UIRect(x: viewport.center.x, y: viewport.center.y, width: 0, height: 0)
        let width = max(size.x, anchor.width)
        var y = anchor.maxY + 2
        var height = size.y
        if y + height > viewport.maxY {
            if anchor.y - 2 - height >= viewport.y {
                y = anchor.y - 2 - height
            } else {
                // Fits neither below nor above: use the taller side and scroll.
                let below = viewport.maxY - 4 - y, above = anchor.y - 2 - (viewport.y + 4)
                height = max(rowHeight + padding.vertical, min(height, max(below, above)))
                y = below >= above ? y : anchor.y - 2 - height
            }
        }
        let x = min(max(anchor.x, viewport.x), max(viewport.x, viewport.maxX - width))
        return UIRect(x: x, y: y, width: width, height: height)
    }

    /// Items' total height beyond what shows.
    private var maxScroll: Float { max(0, contentHeight - contentRect.height) }

    public override func layoutChildren() {
        super.layoutChildren()
        scrollOffset = min(max(scrollOffset, 0), maxScroll)
    }

    private func rowRect(_ i: Int) -> UIRect {
        let content = contentRect
        return UIRect(x: content.x, y: content.y + offset(of: i) - scrollOffset, width: content.width, height: rowHeight)
    }

    private func revealHighlight() {
        guard let i = highlightedIndex, maxScroll > 0 else { return }
        let row = rowRect(i), content = contentRect
        if row.y < content.y { scrollOffset -= content.y - row.y }
        if row.maxY > content.maxY { scrollOffset += row.maxY - content.maxY }
        scrollOffset = min(max(scrollOffset, 0), maxScroll)
    }

    public override func overlayDismissed() {
        if let parentMenu, parentMenu.openSubmenu?.menu === self { parentMenu.openSubmenu = nil }
        openSubmenu = nil
        onDismiss?()
    }

    /// Opens item `index`'s submenu beside it (closing another one); `highlightFirst` for the keys.
    public func openSubmenu(_ index: Int, highlightFirst: Bool = false) {
        guard let make = submenus[index], let context else { return }
        if let open = openSubmenu {
            if open.index == index {
                if highlightFirst { open.menu.moveHighlight(by: 1) }
                return
            }
            closeSubmenu()
        }
        let menu = make()
        menu.parentMenu = self
        menu.opensBeside = true
        // The item's row across the whole menu, so the submenu sits clear of its edge.
        let row = rowRect(index)
        menu.anchorRect = UIRect(x: frame.x, y: row.y, width: frame.width, height: row.height)
        openSubmenu = (index, menu)
        context.presentOverlay(menu)
        if highlightFirst { menu.moveHighlight(by: 1) }
    }

    public func closeSubmenu() {
        guard let open = openSubmenu else { return }
        openSubmenu = nil
        context?.dismissOverlay(open.menu)
    }

    /// The first menu of the chain this one is in.
    private var rootMenu: PopupMenu {
        var menu = self
        while let parent = menu.parentMenu { menu = parent }
        return menu
    }

    public override var accessibilityRole: UIAccessibilityRole { .menu }

    public override var accessibilityItems: [UIAccessibilityItem] {
        return items.enumerated().map { i, item in
            UIAccessibilityItem(key: "item:\(item)", role: .menuItem, label: item,
                                frame: rowRect(i),
                                isSelected: isChecked(i), isEnabled: isEnabled(i),
                                command: itemCommandIDs.indices.contains(i) ? itemCommandIDs[i] ?? effectiveCommand : effectiveCommand)
        }
    }

    /// The item under a window point.
    public func item(at point: Vec2) -> Int? {
        let content = contentRect
        guard content.contains(point) else { return nil }
        return items.indices.first { rowRect($0).contains(point) }
    }

    /// Picks `index`: closes the menu and calls `onSelect`.
    public func choose(_ index: Int) {
        guard isEnabled(index) else { return }
        if submenus[index] != nil {
            openSubmenu(index, highlightFirst: true)
            return
        }
        let select = onSelect
        // Closes the whole chain (a submenu's menus above and below it).
        context?.dismissOverlay(rootMenu)
        select?(index)
    }

    /// Moves the highlight by `step` (wrapping).
    public func moveHighlight(by step: Int) {
        guard !items.isEmpty else { return }
        var current = highlightedIndex ?? (step > 0 ? -1 : items.count)
        for _ in 0..<items.count {
            current = ((current + step) % items.count + items.count) % items.count
            if isEnabled(current) { highlightedIndex = current; return }
        }
    }

    public override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .pointerMove(let e), .pointerDrag(let e):
            highlightedIndex = item(at: e.position).flatMap { isEnabled($0) ? $0 : nil }
            // Hovering an item with a submenu opens it; another item closes it.
            if let index = highlightedIndex, submenus[index] != nil {
                openSubmenu(index)
            } else if highlightedIndex != nil, openSubmenu != nil {
                closeSubmenu()
            }
            return true
        case .pointerDown:
            return true
        case .pointerUp(let e):
            if let index = item(at: e.position) { choose(index) }
            return true
        case .scroll(let delta, _):
            scrollOffset = min(max(scrollOffset - delta.y * rowHeight * 3, 0), maxScroll)
            setNeedsDisplay()
            return true
        case .key(let e):
            switch e.key {
            case .up: moveHighlight(by: -1)
            case .down: moveHighlight(by: 1)
            case .home: highlightedIndex = items.indices.first(where: isEnabled)
            case .end: highlightedIndex = items.indices.last(where: isEnabled)
            case .enter, .space: if let index = highlightedIndex { choose(index) }
            case .right:
                guard let index = highlightedIndex, submenus[index] != nil else { return false }
                openSubmenu(index, highlightFirst: true)
            case .left:
                guard parentMenu != nil else { return false }
                context?.dismissOverlay(self)
            case .escape: context?.dismissOverlay(self)
            default: return false
            }
            return true
        default:
            return false
        }
    }

    public override func draw(_ list: UIDrawList, theme: UITheme) {
        let radii = UICornerRadii(theme.popupCornerRadius)
        // A soft drop shadow from a few stacked translucent rects.
        for i in 1...3 {
            let grow = Float(i) * 2
            list.fillRect(UIRect(x: frame.x - grow / 2, y: frame.y + grow, width: frame.width + grow, height: frame.height),
                          color: theme.shadow.withAlpha(theme.shadow.a / 3), radii: UICornerRadii(theme.popupCornerRadius - 1 + grow))
        }
        list.fillRect(frame, color: theme.popupBackground, radii: radii)
        list.strokeRect(frame, color: theme.popupBorder, width: theme.borderWidth, radii: radii)
        let content = contentRect
        list.pushClip(content)
        defer { list.popClip() }
        for (i, item) in items.enumerated() {
            let row = rowRect(i)
            if i > 0, separatorsBefore.contains(i) {
                let y = row.y - separatorGap / 2
                list.fillRect(UIRect(x: row.x + 6, y: y, width: row.width - 12, height: 1 / scale), color: theme.popupBorder)
            }
            guard row.maxY > content.y, row.y < content.maxY else { continue }
            let enabled = isEnabled(i)
            let highlighted = enabled && (i == highlightedIndex || openSubmenu?.index == i)
            let plain = enabled ? theme.textColor : theme.disabledTextColor
            if highlighted { list.fillRect(row, color: theme.accent, radii: UICornerRadii(theme.cornerRadius - 1)) }
            if isChecked(i) {
                let c = Vec2(row.x + 9, row.center.y)
                let color = highlighted ? theme.accentText : plain
                list.drawLine(from: c + Vec2(-3.5, 0), to: c + Vec2(-1, 2.5), width: theme.iconStrokeWidth, color: color, cap: .round)
                list.drawLine(from: c + Vec2(-1, 2.5), to: c + Vec2(4, -3), width: theme.iconStrokeWidth, color: color, cap: .round)
            }
            let column = iconColumn
            if column > 0, itemIcons.indices.contains(i), let icon = itemIcons[i] {
                let edge = theme.iconSize
                list.drawIcon(icon, in: UIRect(x: row.x + 18, y: row.center.y - edge / 2, width: edge, height: edge),
                              color: highlighted ? theme.accentText : enabled ? theme.secondaryTextColor : theme.disabledTextColor)
            }
            let layout = cachedLayout(item, size: theme.fontSize)
            let trailing = trailingColumn
            let textRect = UIRect(x: row.x + 18 + column, y: row.y, width: row.width - 18 - column - trailing, height: row.height)
            drawLine(layout, font: theme.font, in: textRect, color: highlighted ? theme.accentText : plain, list: list)
            let secondary = highlighted ? theme.accentText : enabled ? theme.secondaryTextColor : theme.disabledTextColor
            if let shortcut = shortcut(i) {
                let small = cachedLayout(shortcut, size: theme.smallFontSize)
                let right = row.maxX - 8 - (submenus.isEmpty ? 0 : 14)
                drawLine(small, font: theme.font, in: UIRect(x: right - small.width, y: row.y, width: small.width + 1, height: row.height),
                         color: secondary, list: list)
            }
            if submenus[i] != nil {
                let c = Vec2(row.maxX - 10, row.center.y)
                list.drawLine(from: c + Vec2(-1.5, -3.5), to: c + Vec2(2, 0), width: theme.iconStrokeWidth, color: secondary, cap: .round)
                list.drawLine(from: c + Vec2(2, 0), to: c + Vec2(-1.5, 3.5), width: theme.iconStrokeWidth, color: secondary, cap: .round)
            }
        }
    }
}

/// A button showing the selected option; it opens a `PopupMenu` of all options. Click, Space,
/// Enter or Down opens it; while open Up/Down move, Enter/Space pick, Esc closes.
public final class Dropdown: Widget {
    public var options: [String] { didSet { setNeedsLayout() } }
    public private(set) var selectedIndex: Int
    /// Called when the user picks an option.
    public var onChange: ((Int) -> Void)?
    /// Options shown but not pickable (group headings), and options with a separator line above.
    public var disabledIndices: Set<Int> = []
    public var separatorsBefore: Set<Int> = []
    public private(set) var menu: PopupMenu?
    private var cache = CachedTextLayout()

    public init(options: [String], selectedIndex: Int = 0, name: String = "", onChange: ((Int) -> Void)? = nil) {
        self.options = options
        self.selectedIndex = min(max(selectedIndex, 0), max(options.count - 1, 0))
        self.onChange = onChange
        super.init(name: name)
    }

    public override var acceptsFocus: Bool { true }
    public override var accessibilityRole: UIAccessibilityRole { .dropdown }
    public override var accessibilityValue: String? { selectedOption }
    public var isOpen: Bool { menu != nil }

    public var selectedOption: String? { options.indices.contains(selectedIndex) ? options[selectedIndex] : nil }

    /// Selects an option in code (no `onChange`).
    public func select(_ index: Int) {
        guard options.indices.contains(index), index != selectedIndex else { return }
        selectedIndex = index
        setNeedsDisplay()
    }

    public func open() {
        guard let context, menu == nil, !options.isEmpty else { return }
        let menu = PopupMenu(items: options, anchor: self)
        menu.disabledIndices = disabledIndices
        menu.separatorsBefore = separatorsBefore
        menu.highlightedIndex = selectedIndex
        menu.checkedIndex = selectedIndex
        menu.command = effectiveCommand
        menu.onSelect = { [weak self] index in
            guard let self else { return }
            let changed = index != self.selectedIndex
            self.select(index)
            if changed { self.onChange?(index) }
        }
        menu.onDismiss = { [weak self] in self?.menu = nil; self?.setNeedsDisplay() }
        self.menu = menu
        context.presentOverlay(menu)
    }

    public func close() {
        if let menu { context?.dismissOverlay(menu) }
    }

    public override func focusChanged(_ focused: Bool) {
        if !focused { close() }
    }

    public override func measureContent(width: Float?) -> Vec2 {
        let theme = theme
        var widest: Float = 0
        for option in options { widest = max(widest, cachedLayout(option, size: theme.fontSize).width) }
        return Vec2((widest * scale).rounded(.up) / scale + 2 * theme.controlPaddingX + 18, theme.controlHeight)
    }

    public override func handleEvent(_ event: UIEvent) -> Bool {
        switch event {
        case .pointerDown(let e) where e.button == .left:
            if isOpen { close() } else { open() }
            return true
        case .pointerUp, .pointerDrag:
            return true
        case .key(let e):
            if let menu {
                if e.key == .tab { close(); return false }
                return menu.handleEvent(event)
            }
            switch e.key {
            case .space, .enter, .down: open()
            case .up: open()
            default: return false
            }
            return true
        default:
            return false
        }
    }

    /// Where the selected option's title goes: left of the chevron. Longer titles end in "…".
    var textRect: UIRect {
        UIRect(x: frame.x + theme.controlPaddingX, y: frame.y, width: max(0, frame.width - 2 * theme.controlPaddingX - 14),
               height: frame.height)
    }

    /// Its own `tooltip`, else the selected option's full title when it is cut off.
    public override func tooltip(at point: Vec2) -> String? {
        if let tooltip { return tooltip }
        guard !isOpen, let option = selectedOption else { return nil }
        return truncatedText(option, size: theme.fontSize, width: textRect.width)
    }

    public override func draw(_ list: UIDrawList, theme: UITheme) {
        let enabled = isEffectivelyEnabled
        let fill = !enabled ? theme.controlBackground.fading(0.5)
            : (isPressed || isOpen) ? theme.controlPressed : isHovered ? theme.controlHover : theme.controlBackground
        let radii = UICornerRadii(theme.cornerRadius)
        list.fillRect(frame, color: fill, radii: radii)
        list.strokeRect(frame, color: isOpen ? theme.accent : theme.controlBorder, width: theme.borderWidth, radii: radii)
        let color = enabled ? theme.textColor : theme.disabledTextColor
        if let option = selectedOption {
            let layout = cache.get(option, font: theme.font, size: theme.fontSize)
            drawEllipsized(option, layout: layout, size: theme.fontSize, in: textRect, color: color, list: list)
        }
        // Chevron.
        let c = Vec2(frame.maxX - theme.controlPaddingX - 4, frame.center.y)
        let s: Float = 3.5
        let dy: Float = isOpen ? -1 : 1
        list.drawLine(from: c + Vec2(-s, -s / 2 * dy), to: c + Vec2(0, s / 2 * dy), width: theme.iconStrokeWidth, color: theme.secondaryTextColor,
                      cap: .round)
        list.drawLine(from: c + Vec2(0, s / 2 * dy), to: c + Vec2(s, -s / 2 * dy), width: theme.iconStrokeWidth, color: theme.secondaryTextColor,
                      cap: .round)
    }
}
