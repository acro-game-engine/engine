#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAssets
import EngineCore
import EngineGraphics
import EngineScene

// Drawing a `.tilemap` in a sprite game: its tile set becomes a `SpriteAtlas` (frame n is tile n),
// and `TilemapSpriteDrawer` queues the visible chunks of every visible layer into a `SpriteBatch`
// each frame, with parallax, opacity, flips and turns, and animated tiles played as `SpriteClip`s.
//
// ```swift
// let drawer = try TilemapSpriteDrawer(assets: assets, path: "Levels/level1.tilemap", device: device)
// // each frame:
// drawer?.draw(into: sprites.batch, camera: camera, time: world.time.elapsed)
// sprites.render(into: pass, viewProjection: camera.viewProjection)
// ```

extension TilemapAnimation {
    /// The animation as a sprite clip (frames are tile set indices, which are the atlas frames).
    public var clip: SpriteClip {
        SpriteClip("tile", frames: frames, fps: fps, mode: SpriteLoopMode(rawValue: mode) ?? .loop)
    }
}

extension SpriteAtlas {
    /// One frame per tile of `layout`, named "tile<n>", pivot centered.
    public static func frames(for layout: TilesetLayout) -> [SpriteFrame] {
        (0..<layout.count).map { i in
            let r = layout.rect(i)
            return SpriteAtlasBuilder.makeFrame(name: "tile\(i)", x: r.x, y: r.y, width: r.width, height: r.height, inset: 0,
                                                pivot: Vec2(0.5, 0.5), atlasWidth: layout.imageWidth, atlasHeight: layout.imageHeight)
        }
    }

    /// Uploads a tilemap's tile set (`AssetDatabase.tileset(of:)`) as an atlas whose frame n is tile n.
    public convenience init(device: RenderDevice, tileset image: Image, layout: TilesetLayout, filter: SamplerFilter = .nearest,
                            pixelsPerUnit: Float = 1) throws {
        let texture = try device.makeTexture(image: image, srgb: true, generateMipmaps: false)
        let sampler = try device.makeSampler(SamplerDescriptor(filter: filter, mipFilter: .none, addressMode: .clampToEdge))
        self.init(texture: texture, frames: Self.frames(for: layout), sampler: sampler, pixelsPerUnit: pixelsPerUnit)
    }
}

/// Queues a tilemap's tiles into a `SpriteBatch`, a chunk at a time: only chunks that overlap the
/// camera's view (after each layer's parallax) are drawn, and empty chunks cost nothing.
@MainActor
public final class TilemapSpriteDrawer {
    /// The map (set it again after a hot reload; chunks are rebuilt).
    public var tilemap: Tilemap { didSet { rebuild() } }
    public let atlas: SpriteAtlas
    /// Where the map's origin is in the world: its bottom-left corner, or the center of an isometric map's cell (0, 0).
    public var origin: Vec2 = .zero
    /// Added to every layer's draw order (`Tilemap.order(ofLayer:)`), so sprites can go between layers.
    public var baseOrder: Float = 0
    /// Tiles queued by the last `draw`.
    public private(set) var lastTileCount = 0
    /// Chunks drawn by the last `draw`.
    public private(set) var lastChunkCount = 0

    /// Per layer, per chunk: the indices of its painted cells.
    private var chunks: [[[Int32]]] = []
    private var clips: [Int: SpriteClip] = [:]

    public init(tilemap: Tilemap, atlas: SpriteAtlas) {
        var map = tilemap
        map.normalize()
        self.tilemap = map
        self.atlas = atlas
        rebuild()
    }

    /// The tilemap asset `path` with its imported tile set uploaded to `device` (nil if it isn't a readable tilemap).
    public convenience init?(assets: AssetDatabase, path: String, device: RenderDevice) throws {
        guard let id = assets.id(forPath: TilemapImporter.normalized(path)) else { return nil }
        try self.init(assets: assets, id: id, device: device)
    }

    public convenience init?(assets: AssetDatabase, id: AssetID, device: RenderDevice) throws {
        guard let map = assets.tilemap(id), let tileset = assets.tileset(of: id) else { return nil }
        let atlas = try SpriteAtlas(device: device, tileset: tileset.image, layout: tileset.layout,
                                    filter: map.tileset.filter == "linear" ? .linear : .nearest, pixelsPerUnit: 1 / map.unitsPerPixel)
        self.init(tilemap: map, atlas: atlas)
    }

    private func rebuild() {
        if tilemap.layers.contains(where: { $0.data.count != tilemap.cols * tilemap.rowCount }) { tilemap.normalize() }
        let map = tilemap
        let counts = map.chunkCounts
        let size = map.chunk
        chunks = map.layers.map { layer in
            var lists = [[Int32]](repeating: [], count: counts.x * counts.y)
            for (i, value) in layer.data.enumerated() where value >= 0 {
                let x = i % map.cols, y = i / map.cols
                lists[(y / size) * counts.x + x / size].append(Int32(i))
            }
            return lists
        }
        clips = [:]
        for tile in map.tileset.tiles {
            if let animation = tile.animation, !animation.frames.isEmpty { clips[tile.index] = animation.clip }
        }
    }

    /// The world rectangle a camera sees (grown to cover a rotated view).
    static func visibleRect(_ camera: SpriteCamera) -> (min: Vec2, max: Vec2) {
        var half = camera.viewport / (2 * max(camera.zoom, 0.0001))
        if camera.rotation != 0 { half = Vec2(repeating: (half.x * half.x + half.y * half.y).squareRoot()) }
        return (camera.position - half, camera.position + half)
    }

    /// Queues the visible tiles. `camera` nil draws every chunk with no parallax; `time` (seconds)
    /// steps animated tiles. Returns the number of tiles queued.
    @discardableResult
    public func draw(into batch: SpriteBatch, camera: SpriteCamera? = nil, time: Float = 0) -> Int {
        let map = tilemap
        let view = camera.map(Self.visibleRect)
        var tiles = 0, drawnChunks = 0
        for (li, layer) in map.layers.enumerated() {
            var offset = origin
            if let camera { offset = offset + camera.position * (Vec2(1, 1) - layer.parallax) }
            let drawn = draw(layer: li, into: batch, transform: Mat4(translation: Vec3(offset.x, offset.y, 0), rotation: .identity, scale: .one),
                             order: baseOrder + map.order(ofLayer: li), time: time) { lo, hi in
                guard let view else { return true }
                return lo.x + offset.x <= view.max.x && hi.x + offset.x > view.min.x && lo.y + offset.y < view.max.y && hi.y + offset.y >= view.min.y
            }
            tiles += drawn.tiles
            drawnChunks += drawn.chunks
        }
        lastTileCount = tiles
        lastChunkCount = drawnChunks
        return tiles
    }

    /// Queues one layer with the map's origin at `transform`, all at `order`; `isVisible` says
    /// whether a rectangle of the map (its min and max corners) can be seen. Isometric and `ySort`
    /// layers are sorted by the tiles' height in the world, lower ones in front.
    @discardableResult
    public func draw(layer li: Int, into batch: SpriteBatch, transform world: Mat4, order: Float, time: Float = 0,
                     isVisible: (Vec2, Vec2) -> Bool = { _, _ in true }) -> (tiles: Int, chunks: Int) {
        let map = tilemap
        guard map.layers.indices.contains(li), li < chunks.count, map.layers[li].visible, map.layers[li].opacity > 0 else { return (0, 0) }
        let layer = map.layers[li]
        let counts = map.chunkCounts, size = map.chunk
        let picture = map.pictureRect(x: 0, y: 0).size
        let skirt = map.pictureSkirt * map.unitsPerPixel, skirtUV = map.pictureSkirt / Float(max(atlas.texture.height, 1))
        let sorts = map.isIsometric || layer.ySort
        let tint = Vec4(1, 1, 1, min(max(layer.opacity, 0), 1))
        var tiles = 0, drawnChunks = 0
        for cy in 0..<counts.y {
            for cx in 0..<counts.x {
                let list = chunks[li][cy * counts.x + cx]
                guard !list.isEmpty else { continue }
                let corners = map.outline(cx * size, cy * size, min((cx + 1) * size, map.cols) - 1, min((cy + 1) * size, map.rowCount) - 1)
                let xs = corners.map(\.x), ys = corners.map(\.y)
                // Isometric pictures can stand taller than their cells.
                let extra = max(picture.y - map.cellSize.y, 0)
                guard isVisible(Vec2(xs.min()!, ys.min()!), Vec2(xs.max()!, ys.max()! + extra)) else { continue }
                drawnChunks += 1
                for index in list {
                    let i = Int(index)
                    let c = map.drawn(TileCell(encoded: layer.data[i]))
                    let frame = clips[c.tile]?.frame(at: time) ?? c.tile
                    let x = i % map.cols, y = i / map.cols
                    let center = map.pictureRect(x: x, y: y).min + picture / 2
                    var flip: SpriteFlip = []
                    if c.flipX { flip.insert(.horizontal) }
                    if c.flipY { flip.insert(.vertical) }
                    let local = Mat4(translation: Vec3(center.x, center.y, 0),
                                     rotation: Quat(angle: -Float(c.rotation) * .pi / 2, axis: Vec3(0, 0, 1)), scale: .one)
                    let depth = sorts ? -(world * Vec4(center.x, map.sortHeight(x: x, y: y), 0, 1)).y : 0
                    tiles += 1
                    guard skirt > 0, atlas.frames.indices.contains(frame) else {
                        batch.draw(atlas, frame: frame, transform: world * local, size: picture, pivot: Vec2(0.5, 0.5), tint: tint,
                                   flip: flip, order: order, depth: depth)
                        continue
                    }
                    var (uvMin, uvMax) = (atlas.frames[frame].uvMin, atlas.frames[frame].uvMax)
                    if c.flipY { uvMin.y -= skirtUV } else { uvMax.y += skirtUV }
                    let height = picture.y + skirt
                    batch.draw(texture: atlas.texture, sampler: atlas.sampler, uvMin: uvMin, uvMax: uvMax, size: Vec2(picture.x, height),
                               pivot: Vec2(0.5, (picture.y / 2 + skirt) / height), transform: world * local, tint: tint, flip: flip,
                               order: order, depth: depth)
                }
            }
        }
        return (tiles, drawnChunks)
    }
}
