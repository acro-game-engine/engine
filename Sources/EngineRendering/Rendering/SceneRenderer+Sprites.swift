#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

/// `SceneRenderer`'s sprite hook: `prepare` / `beginViews` note the world's `Sprite`s and load
/// the `.sprite` assets they name (from `assets`, a project's database or a cooked pack, reloaded
/// when the file changes), and each view draws them after the world text, in the same pass,
/// depth-tested against the scene but not writing depth. A sprite's atlas key is the path of a
/// `.sprite` asset (as `SpriteAssetLibrary.handle(path:)` gives it) or a key game code
/// registered with `registerSpriteAtlas`. The sprite renderers are made with the first `Sprite`;
/// a world without any costs one count per frame.
extension SceneRenderer {
    /// Names `atlas` so `Sprite` components whose atlas key is `key` draw with it (atlases that
    /// aren't `.sprite` assets, built by game code at run time).
    public func registerSpriteAtlas(_ atlas: SpriteAtlas, key: String) {
        sprites.registered[key] = atlas
        for renderer in sprites.renderers.values { renderer.registerAtlas(atlas, key: key) }
    }

    /// Sprites, vertices and draw calls of the last view drawn.
    public var spriteStats: SpriteBatchStats { sprites.stats }

    func prepareSprites(world: World) {
        guard drawsSprites, world.count(of: Sprite.self) > 0 else {
            sprites.world = nil
            return
        }
        sprites.world = world
        if let assets {
            if sprites.library?.assets !== assets { sprites.library = SpriteAssetLibrary(assets: assets, device: device) }
            sprites.library?.update()
        } else {
            sprites.library = nil
        }
        sprites.keys.removeAll(keepingCapacity: true)
        world.query(Sprite.self) { _, sprite in sprites.keys.insert(sprite.atlas.key) }
        guard let library = sprites.library else { return }
        // Cached by file revision, so this is a lookup once loaded.
        for key in sprites.keys where sprites.registered[key] == nil {
            sprites.atlases[key] = library.atlas(path: key)
        }
    }

    func drawSprites(in pass: RenderPass, viewProjection: Mat4, reversedZ: Bool) {
        guard let world = sprites.world, let renderer = spriteRenderer(reversedZ: reversedZ) else { return }
        for key in sprites.keys {
            if let atlas = sprites.registered[key] ?? sprites.atlases[key] { renderer.registerAtlas(atlas, key: key) }
        }
        renderer.draw(world: world)
        sprites.stats = renderer.render(into: pass, viewProjection: viewProjection)
    }

    private func spriteRenderer(reversedZ: Bool) -> SpriteRenderer? {
        if let renderer = sprites.renderers[reversedZ] { return renderer }
        guard !sprites.unavailable else { return nil }
        do {
            let renderer = try SpriteRenderer(device: device, depth: .tested(reversedZ: reversedZ))
            for (key, atlas) in sprites.registered { renderer.registerAtlas(atlas, key: key) }
            sprites.renderers[reversedZ] = renderer
            return renderer
        } catch {
            sprites.unavailable = true
            print("SceneRenderer: sprites unavailable: \(error)")
            return nil
        }
    }
}

/// `SceneRenderer`'s sprite state (SceneRenderer+Sprites.swift).
@MainActor
final class SceneSprites {
    /// One renderer per depth direction (views may differ).
    var renderers: [Bool: SpriteRenderer] = [:]
    var library: SpriteAssetLibrary?
    /// Atlases loaded from `.sprite` assets, by key.
    var atlases: [String: SpriteAtlas] = [:]
    /// Atlases game code registered (`registerSpriteAtlas`), by key; these win over assets.
    var registered: [String: SpriteAtlas] = [:]
    /// The gathered world when it has sprites (nil: nothing to draw), and the keys its sprites use.
    var world: World?
    var keys = Set<String>()
    var stats = SpriteBatchStats()
    var unavailable = false
}
