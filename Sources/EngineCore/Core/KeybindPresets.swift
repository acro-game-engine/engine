/// Ready-made keymaps.
extension KeybindMap {
    /// The preset names (`preset(_:)`): "mmo" (World of Doug style, 66 actions) and "empty".
    public static let presetNames = ["mmo", "empty"]

    public static func preset(_ name: String) -> KeybindMap? {
        switch name {
        case "mmo": .mmo
        case "empty": KeybindMap()
        default: nil
        }
    }

    /// The action id of an action bar button: "actionBar1.slot1" … "actionBar5.slot12".
    public static func actionBarAction(bar: Int, slot: Int) -> String { "actionBar\(bar).slot\(slot)" }

    /// A classic MMO keymap (World of Doug): WASD with Q / E strafe, autorun, jump and sit;
    /// Tab targeting, F1–F5 for self and party, focus; two action bars of 12 (1 … = and
    /// Shift+1 … =) with Shift+wheel paging; the windows (C, B, L, P, M, O, K, N); chat (Enter,
    /// R, /); camera zoom and mouse look; screenshot and hide UI. Gamepad bindings too: the left
    /// stick moves, face buttons and LB / RB chords cast. Click-to-move is off. Move Forward,
    /// Rotate Camera and Mouse Look can be switched to toggle (the accessibility screen).
    public static var mmo: KeybindMap {
        var actions: [KeybindAction] = []
        func add(_ id: String, _ name: String, _ category: String, context: String = KeybindContext.gameplay,
                 _ primary: Keybind? = nil, _ secondary: Keybind? = nil, pad: Keybind? = nil, pad2: Keybind? = nil, keywords: String = "",
                 mode: KeybindPressMode? = nil) {
            actions.append(KeybindAction(id, name, category: category, context: context, primary: primary, secondary: secondary,
                                         gamepad: pad, gamepadSecondary: pad2, keywords: keywords, pressMode: mode))
        }
        // Movement.
        add("moveForward", "Move Forward", "movement", .key(.w), Keybind(.mouse(.right), held: [.mouseButton(.left)]),
            pad: .axis(.leftStickY, .positive), keywords: "run walk", mode: .hold)
        add("moveBackward", "Move Backward", "movement", .key(.s), .key(.down), pad: .axis(.leftStickY, .negative))
        add("turnLeft", "Turn Left", "movement", .key(.a), .key(.left))
        add("turnRight", "Turn Right", "movement", .key(.d), .key(.right))
        add("strafeLeft", "Strafe Left", "movement", .key(.q), pad: .axis(.leftStickX, .negative))
        add("strafeRight", "Strafe Right", "movement", .key(.e), pad: .axis(.leftStickX, .positive))
        add("jump", "Jump", "movement", .key(.space), pad: .pad(.south))
        add("autorun", "Toggle Autorun", "movement", .key(.grave), .mouse(.back), pad: .pad(.leftStickClick), keywords: "auto run")
        add("sitStand", "Sit / Stand", "movement", .key(.x), pad: .pad(.dpadDown), keywords: "sit")
        // Targeting.
        add("targetNearestEnemy", "Target Nearest Enemy", "targeting", .key(.tab), pad: .pad(.dpadRight), keywords: "tab")
        add("targetPreviousEnemy", "Target Previous Enemy", "targeting", .key(.tab, .shift), pad: .pad(.dpadLeft))
        add("targetNearestFriend", "Target Nearest Friend", "targeting", .key(.g, .shift))
        add("targetSelf", "Target Self", "targeting", .key(.f1), pad: .pad(.dpadUp))
        for member in 1...4 {
            add("targetParty\(member)", "Target Party Member \(member)", "targeting", .key(Key(rawValue: "f\(member + 1)")!), keywords: "group")
        }
        add("focusTarget", "Set Focus", "targeting", .key(.f, .control), keywords: "focus")
        add("targetFocus", "Target Focus", "targeting", .key(.f), keywords: "focus")
        add("targetLastTarget", "Target Last Target", "targeting", .key(.g))
        // Action bars: 1 … 0 - = and Shift+ the same; on a pad X Y B and RT, then LB+ and RB+ the face buttons.
        let barKeys: [Key] = [.num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9, .num0, .minus, .equal]
        let face: [GamepadButton] = [.west, .north, .east, .south]
        for bar in 1...2 {
            for slot in 1...12 {
                let key = Keybind.key(barKeys[slot - 1], bar == 1 ? [] : .shift)
                var pad: Keybind?
                if bar == 1 {
                    switch slot {
                    case 1...3: pad = .pad(face[slot - 1])
                    case 4: pad = .axis(.rightTrigger, .positive)
                    case 5...8: pad = .pad(face[slot - 5], held: [.leftShoulder])
                    case 9...12: pad = .pad(face[slot - 9], held: [.rightShoulder])
                    default: break
                    }
                } else if slot <= 4 {
                    pad = .pad(face[slot - 1], held: [.leftShoulder, .rightShoulder])
                }
                add(actionBarAction(bar: bar, slot: slot), "Action Bar \(bar) Button \(slot)", "actionBar\(bar)", key, pad: pad,
                    keywords: "ability spell slot")
            }
        }
        add("actionBarNextPage", "Next Action Bar Page", "actionBars", .wheel(.down, .shift), keywords: "page")
        add("actionBarPreviousPage", "Previous Action Bar Page", "actionBars", .wheel(.up, .shift), keywords: "page")
        // Windows.
        add("toggleCharacter", "Character", "windows", .key(.c), keywords: "equipment stats")
        add("toggleBags", "Bags", "windows", .key(.b), pad: .pad(.back), keywords: "inventory")
        add("toggleQuestLog", "Quest Log", "windows", .key(.l))
        add("toggleSpellbook", "Spellbook", "windows", .key(.p), keywords: "abilities")
        add("toggleMap", "World Map", "windows", .key(.m))
        add("toggleSocial", "Social", "windows", .key(.o), keywords: "friends guild")
        add("toggleProfessions", "Professions", "windows", .key(.k), keywords: "skills crafting")
        add("toggleTalents", "Talents", "windows", .key(.n))
        add("gameMenu", "Game Menu", "windows", .key(.escape), pad: .pad(.start), keywords: "options settings")
        // Chat.
        add("chatOpen", "Open Chat", "chat", .key(.enter), keywords: "say talk")
        add("chatReply", "Reply to Whisper", "chat", .key(.r))
        add("chatSlash", "Open Chat with /", "chat", .key(.slash), keywords: "command")
        // Camera.
        add("cameraZoomIn", "Zoom In", "camera", .wheel(.up), .key(.home), pad: .pad(.dpadUp, held: [.leftShoulder]))
        add("cameraZoomOut", "Zoom Out", "camera", .wheel(.down), .key(.end), pad: .pad(.dpadDown, held: [.leftShoulder]))
        add("cameraRotate", "Rotate Camera (hold)", "camera", .mouse(.left), keywords: "look orbit", mode: .hold)
        add("cameraTurn", "Mouse Look and Turn (hold)", "camera", .mouse(.right), keywords: "look steer", mode: .hold)
        // Interface.
        add("screenshot", "Screenshot", "interface", .key(.f9), keywords: "capture")
        add("toggleUI", "Hide / Show Interface", "interface", .key(.z, .alt), keywords: "hud")
        // Menus (exclusive: while a menu is open only these fire).
        add("ui.close", "Close Menu", "interface", context: KeybindContext.ui, .key(.escape), pad: .pad(.east), keywords: "back")
        // Vehicle / mount: these replace gameplay's Space and X while riding.
        add("vehicleBoost", "Boost", "vehicle", context: KeybindContext.vehicle, .key(.space), pad: .pad(.south))
        add("vehicleExit", "Dismount / Exit Vehicle", "vehicle", context: KeybindContext.vehicle, .key(.x), pad: .pad(.dpadDown))

        let categories = [
            KeybindCategory("movement", "Movement"), KeybindCategory("targeting", "Targeting"),
            KeybindCategory("actionBar1", "Action Bar 1"), KeybindCategory("actionBar2", "Action Bar 2"),
            KeybindCategory("actionBars", "Action Bar Paging"), KeybindCategory("windows", "Windows"),
            KeybindCategory("chat", "Chat"), KeybindCategory("camera", "Camera"), KeybindCategory("interface", "Interface"),
            KeybindCategory("vehicle", "Vehicle / Mount"),
        ]
        return KeybindMap(categories: categories, actions: actions, clickToMove: false)
    }
}
