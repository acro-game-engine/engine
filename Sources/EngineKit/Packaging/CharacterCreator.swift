#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineGameplay
import EngineAssets
import EngineRendering
import EngineUI
import EngineViewport
import EngineGraphics
import EngineBackends
import EngineText
import EnginePhysics
import EngineAudio
import EngineNet

/// The character creator (ACRO_NEEDS 31, Roadmap 18A): a 3D preview of a `CharacterAppearance`
/// that turns with a drag and zooms with the wheel, beside UI kit controls: race, body type and
/// preset pickers, body and face sliders, skin, hair and eye colors (the race's palette), parts
/// per slot and markings. The account create screen (`AcroLoginGame`) shows it; games can put
/// `panel` in their own layout. Each change rebuilds the preview character (the appearance
/// system's last build time is `lastBuildMilliseconds`).
@MainActor
public final class CharacterCreator {
    public let world = World()
    public private(set) var appearance: CharacterAppearance
    public private(set) var races: RaceLibrary
    /// Controls, in a scroll view.
    public let panel: ScrollView
    public var onChange: ((CharacterAppearance) -> Void)?
    /// Turn (radians) and distance factor of the preview camera.
    public var yaw: Float = 0.35
    public var zoom: Float = 1
    /// Where the character sits across the screen (0: middle, 0.5: halfway to the right edge),
    /// leaving room for a panel on the left.
    public var framing: Float = 0.38
    public private(set) var character = Entity.invalid
    private var camera = Entity.invalid
    private let content: VStack
    private let sceneRenderer: SceneRenderer?
    private let assets: AssetDatabase?
    private var aspect: Float = 16.0 / 9.0

    /// `renderer`: draws the preview (nil: headless, for tests). `assets`: the project's races and
    /// their mesh builds.
    public init(renderer: SceneRenderer?, assets: AssetDatabase? = nil, appearance: CharacterAppearance? = nil, ui: UIContext? = nil) {
        sceneRenderer = renderer
        self.assets = assets
        world.addCharacterAppearances(assets: { [weak assets] in assets })
        world.registerEquipmentSamples()
        races = world.appearances.races
        let first = races.ids.first ?? "human"
        let race = races[first] ?? RaceLibrary.builtIn["human"]!
        self.appearance = appearance ?? race.defaultAppearance(id: first)
        content = VStack(spacing: 6, alignment: .stretch, name: "creator.controls")
        panel = ScrollView(content, name: "creator.scroll")
        let sky = Vec3(0.17, 0.19, 0.24)
        camera = world.spawn(Transform.looking(from: Vec3(0, 1.2, 4), at: Vec3(0, 1, 0)),
                             Camera(fovY: 0.55, near: 0.05, far: 60, clearColor: Vec4(sky, 1)))
        _ = world.spawn(SceneEnvironment(skyColor: Vec3(0.5, 0.56, 0.68), groundColor: Vec3(0.22, 0.19, 0.17), ambientIntensity: 0.55))
        _ = world.spawn(Transform(rotation: .lookRotation(forward: -Vec3(-0.45, 0.8, 0.6))),
                        DirectionalLight(color: Vec3(1, 0.96, 0.9), intensity: 2.4, shadowExtent: 3, shadowCenter: Vec3(0, 0.9, 0)))
        _ = world.spawn(Transform(position: Vec3(-1.5, 2, -1.5)), PointLight(color: Vec3(0.55, 0.7, 1), intensity: 6, range: 6))
        _ = world.spawn(Transform(scale: Vec3(3.2, 1, 3.2)), Name("Plinth"), MeshRenderer(mesh: .cylinder, tint: Vec3(0.3, 0.29, 0.31)))
        world.modify(Transform.self, for: world.firstEntity(named: "Plinth")!) { $0 = Transform(position: Vec3(0, -0.04, 0), scale: Vec3(1.6, 0.08, 1.6)) }
        character = world.spawn(Transform(), Name("Preview"), self.appearance)
        rebuildControls()
        world.update(dt: 0)
    }

    /// The appearance as the account service stores it (a JSON object).
    public var appearanceJSON: JSONValue { (try? AssetJSON.value(appearance)) ?? .object([:]) }

    public var lastBuildMilliseconds: Double { world.appearances.lastBuildSeconds * 1000 }

    /// Sets the appearance (validated for its race) and rebuilds the controls.
    public func set(_ new: CharacterAppearance) {
        let id = new.race.lowercased()
        guard let race = races[id] else { return }
        appearance = race.validated(new, id: id).appearance
        world.add(appearance, to: character)
        rebuildControls()
        onChange?(appearance)
    }

    private func change(_ edit: (inout CharacterAppearance) -> Void) {
        edit(&appearance)
        world.add(appearance, to: character)
        onChange?(appearance)
    }

    // MARK: Controls

    private func rebuildControls() {
        content.removeAllChildren()
        let ids = races.ids
        let race = races[appearance.race] ?? RaceLibrary.builtIn["human"]!
        func row(_ label: String, _ control: Widget) -> Widget {
            let title = Label(label, role: .secondary)
            title.style.width = 92
            control.style.grow = 1
            return HStack(spacing: 8, [title, control])
        }
        let racePicker = Dropdown(options: ids.map { races[$0]?.name ?? $0 }, selectedIndex: ids.firstIndex(of: appearance.race) ?? 0,
                                  name: "creator.race") { [unowned self] i in
            guard ids.indices.contains(i), let r = races[ids[i]] else { return }
            set(r.defaultAppearance(id: ids[i], body: min(appearance.body, r.bodyTypes.count - 1)))
        }
        let bodyPicker = Dropdown(options: race.bodyTypes.map(\.name), selectedIndex: appearance.body, name: "creator.body") { [unowned self] i in
            set(race.defaultAppearance(id: appearance.race, body: i))
        }
        let presets = race.presets
        let presetPicker = Dropdown(options: ["Custom"] + presets.map(\.name), selectedIndex: 0, name: "creator.preset") { [unowned self] i in
            guard i > 0 else { return }
            var a = presets[i - 1].appearance
            a.race = appearance.race
            set(a)
        }
        content.addChildren([row("Race", racePicker), row("Body", bodyPicker), row("Preset", presetPicker)])
        if !race.description.isEmpty {
            let about = Label(race.description, role: .caption)
            about.wraps = true
            content.addChild(about)
        }

        content.addChild(Label("Body", role: .heading))
        let titles = ["height": "Height", "build": "Build", "head": "Head", "torso": "Torso", "arms": "Arms", "legs": "Legs", "neck": "Neck",
                      "eyes": "Eyes", "ears": "Ears", "earTips": "Ear tips", "jaw": "Jaw", "nose": "Nose"]
        func slider(_ name: String) -> Widget {
            row(titles[name] ?? name, Slider(value: appearance.slider(name), name: "creator.slider.\(name)") { [unowned self] v in
                change { $0.sliders[name] = v }
            })
        }
        for name in CharacterAppearance.bodySliders { content.addChild(slider(name)) }
        content.addChild(Label("Face", role: .heading))
        for name in CharacterAppearance.faceSliders { content.addChild(slider(name)) }

        content.addChild(Label("Colors", role: .heading))
        func palette(_ title: String, _ name: String, _ colors: [Vec3], current: Vec3?, set: @escaping (inout CharacterAppearance, Vec3) -> Void) -> Widget {
            guard !colors.isEmpty else { return Label("\(title): no palette", role: .caption) }
            let index = current.flatMap { c in colors.firstIndex { length($0 - c) < 0.01 } } ?? 0
            let swatch = ColorSwatch(color: Self.uiColor(current ?? colors[0]), name: "creator.\(name).swatch")
            swatch.showsHexCode = false
            swatch.style.width = 28
            let picker = Slider(value: Float(index), in: 0...Float(max(colors.count - 1, 1)), step: 1, name: "creator.\(name)") { [unowned self, unowned swatch] v in
                let c = colors[min(Int(v.rounded()), colors.count - 1)]
                swatch.setColor(Self.uiColor(c))
                change { set(&$0, c) }
            }
            picker.style.grow = 1
            return row(title, HStack(spacing: 6, [picker, swatch]))
        }
        content.addChild(palette("Skin", "skin", race.skinTones, current: appearance.skin) { $0.skin = $1 })
        content.addChild(palette("Hair", "hairColor", race.hairColors, current: appearance.hairColor) { $0.hairColor = $1 })
        content.addChild(palette("Eyes", "eyeColor", race.eyeColors, current: appearance.eyeColor) { $0.eyeColor = $1 })

        let slots = ["hair", "facialHair"] + race.slots.filter { $0 != "hair" && $0 != "facialHair" }
        var shownSlots = false
        for slot in slots {
            let parts = race.parts(slot: slot, body: appearance.body)
            guard !parts.isEmpty else { continue }
            if !shownSlots { content.addChild(Label("Features", role: .heading)); shownSlots = true }
            let current = appearance.part(slot)
            let picker = Dropdown(options: ["None"] + parts.map(\.displayName), selectedIndex: (parts.firstIndex { $0.id == current } ?? -1) + 1,
                                  name: "creator.part.\(slot)") { [unowned self] i in
                change { $0.setPart(slot, i == 0 ? "" : parts[i - 1].id) }
            }
            let title = slot == "facialHair" ? "Facial hair" : slot.prefix(1).uppercased() + slot.dropFirst()
            content.addChild(row(title, picker))
        }
        if !race.markings.isEmpty {
            content.addChild(Label("Markings", role: .heading))
            for marking in race.markings {
                content.addChild(Checkbox(marking.displayName, isOn: appearance.markings.contains(marking.id), name: "creator.marking.\(marking.id)") { [unowned self] on in
                    change { a in
                        a.markings.removeAll { $0 == marking.id }
                        if on { a.markings.append(marking.id) }
                    }
                })
            }
        }
    }

    static func uiColor(_ srgb: Vec3) -> UIColor {
        let c = MeshBuildColor.linear(fromSRGB: srgb)
        return UIColor(c.x, c.y, c.z, 1)
    }

    // MARK: Running

    /// Turns with a left drag and zooms with the wheel when `pointerFree` (the UI doesn't want
    /// the pointer), then updates the preview world.
    public func update(input: Input?, dt: Float, aspect: Float, pointerFree: Bool) {
        self.aspect = aspect
        if let input, pointerFree {
            if input.isDown(.left as MouseButton) { yaw -= input.mouseDelta.x * 0.01 }
            zoom = min(max(zoom * (1 - input.scrollDelta.y * 0.08), 0.45), 2.2)
        }
        world.update(dt: Double(dt))
        placeCamera()
    }

    private func placeCamera() {
        let height = world.appearances.summary(of: character)?.height ?? 1.8
        let fov: Float = 0.55
        let distance = max(height * 1.25, 1.2) / (2 * tanf(fov / 2)) * zoom
        let target = Vec3(0, height * 0.52, 0)
        let direction = Vec3(sinf(yaw), 0.12, cosf(yaw))
        let eye = target + normalize(direction) * distance
        // Shift the view so the character sits right of center.
        let right = normalize(cross(Vec3(0, 1, 0), normalize(direction)))
        let shift = framing * distance * tanf(fov / 2) * aspect
        world.add(Transform.looking(from: eye - right * shift, at: target - right * shift), to: camera)
        world.propagateTransforms()
    }

    public func renderOffscreen(engine: some SceneRenderHost, frame: Frame) {
        sceneRenderer?.renderOffscreen(world: world, engine: engine, frame: frame)
    }

    public func draw(_ pass: RenderPass) { sceneRenderer?.draw(pass) }
}
