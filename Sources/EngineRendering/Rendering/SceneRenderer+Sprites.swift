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
        guard drawsSprites, world.count(of: Sprite.self) > 0 || world.count(of: TilemapLayerSprites.self) > 0 else {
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
        prepareTilemapLayers(world: world)
        // Tiles sorted among the sprites need the sprites sorted too.
        sprites.sortsByY = !sprites.tilemaps.isEmpty || RenderPrep.findCamera(in: world)?.camera.sortsSpritesByY == true
        world.query(Sprite.self) { _, sprite in sprites.keys.insert(sprite.atlas.key) }
        guard let library = sprites.library else { return }
        // Cached by file revision, so this is a lookup once loaded.
        for key in sprites.keys where sprites.registered[key] == nil {
            sprites.atlases[key] = library.atlas(path: key)
        }
    }

    /// Loads the maps `TilemapLayerSprites` name, again when their file changes, and drops the others.
    private func prepareTilemapLayers(world: World) {
        guard let assets, world.count(of: TilemapLayerSprites.self) > 0 else {
            sprites.tilemaps = [:]
            return
        }
        var used = Set<AssetID>()
        world.query(TilemapLayerSprites.self) { _, layer in used.insert(layer.tilemap.asset) }
        sprites.tilemaps = sprites.tilemaps.filter { used.contains($0.key) }
        for id in used {
            let revision = assets.revision(of: id)
            if let loaded = sprites.tilemaps[id], loaded.revision == revision, loaded.assets === assets { continue }
            do {
                sprites.tilemaps[id] = (revision, assets, try TilemapSpriteDrawer(assets: assets, id: id, device: device))
            } catch {
                sprites.tilemaps[id] = (revision, assets, nil)
                print("SceneRenderer: tilemap \(id) can't be drawn: \(error)")
            }
        }
    }

    func drawSprites(in pass: RenderPass, viewProjection: Mat4, reversedZ: Bool) {
        guard let world = sprites.world, let renderer = spriteRenderer(reversedZ: reversedZ) else { return }
        for key in sprites.keys {
            if let atlas = sprites.registered[key] ?? sprites.atlases[key] { renderer.registerAtlas(atlas, key: key) }
        }
        let time = Float(world.time.elapsed)
        // Before the sprites: one standing on a tile's own height is in front of it.
        world.query(TilemapLayerSprites.self, GlobalTransform.self) { _, layer, global in
            guard let drawer = sprites.tilemaps[layer.tilemap.asset]?.drawer else { return }
            let toClip = viewProjection * global.matrix
            drawer.draw(layer: layer.layer, into: renderer.batch, transform: global.matrix, order: 0, time: time) { lo, hi in
                let corners = [lo, Vec2(hi.x, lo.y), hi, Vec2(lo.x, hi.y)].map { toClip * Vec4($0.x, $0.y, 0, 1) }
                return !(corners.allSatisfy { $0.x < -$0.w } || corners.allSatisfy { $0.x > $0.w }
                    || corners.allSatisfy { $0.y < -$0.w } || corners.allSatisfy { $0.y > $0.w })
            }
        }
        renderer.draw(world: world, sortsByY: sprites.sortsByY)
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
    /// The maps with layers drawn among the sprites (`TilemapLayerSprites`); a nil drawer didn't load.
    var tilemaps: [AssetID: (revision: Int, assets: AssetDatabase, drawer: TilemapSpriteDrawer?)] = [:]
    var sortsByY = false
    var stats = SpriteBatchStats()
    var unavailable = false
}
