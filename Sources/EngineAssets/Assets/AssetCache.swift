#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineAudio
import EngineCore
import EngineGraphics
import EnginePhysics
import EngineScene

// The import cache in `Library/`:
//
// ```
// Library/
//   AssetDatabase.json            index: per asset id its path, importer + version, source hash,
//                                 size, mtime, settings and object list (decides what to reimport)
//   Artifacts/<id>/import.json    the imported objects: materials and prefabs inline, meshes and
//                                 textures in binary files next to it (mesh-N.bin, texture-N.bin;
//                                 a skinned mesh's joint influences follow its indices, then a
//                                 painted mesh's `VertexPaint`s)
//   Artifacts/<id>/files/         the importer's own artifacts (ImportContext.artifactsDirectory)
//   Artifacts/<id>/cache/         the importer's cache that outlives reimports (ImportContext.cacheDirectory;
//                                 e.g. the texture importer's compressed mip chains)
// ```
//
// Everything in `Library/` can be deleted; it is rebuilt by importing again. Binary files are
// raw little-endian memory (vertex stride recorded, checked on load), so a cache made on another
// architecture is simply rebuilt.

/// The Library index (`Library/AssetDatabase.json`).
package struct LibraryIndex: Codable {
    static let currentVersion = 1
    var version = LibraryIndex.currentVersion
    var assets: [String: Entry] = [:]

    package struct Entry: Codable, Equatable {
        package var path: String
        var importer: String?
        var importerVersion: Int
        var sourceHash: String
        var size: Int64
        var modified: Double
        /// Canonical JSON of the effective settings.
        package var settings: String
        var objects: [AssetObjectInfo]
        /// The last import failed with this message (and `objects` are from the import before).
        package var error: String?
        /// Other files the import read (`ImportContext.readDependency`); it is out of date when one changes.
        var dependencies: [Dependency]?
    }

    /// A file an import depended on: its path relative to `Assets/` and what it looked like.
    package struct Dependency: Codable, Equatable, Sendable {
        package var path: String
        package var hash: String
        var size: Int64
        var modified: Double
    }

    static func load(from url: URL) -> LibraryIndex {
        guard let data = FileManager.default.contents(atPath: url.path),
              let index = try? AssetJSON.decoder().decode(LibraryIndex.self, from: data),
              index.version == currentVersion else { return LibraryIndex() }
        return index
    }

    func save(to url: URL) throws {
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
        try AssetJSON.encode(self).write(to: url, options: .engineAtomic)
    }
}

/// One imported object as the database lists it (without its data).
public struct AssetObjectInfo: Equatable, Sendable, Codable {
    public var id: SubAssetID
    public var name: String
    public var kind: AssetKind

    public init(id: SubAssetID, name: String, kind: AssetKind) {
        self.id = id
        self.name = name
        self.kind = kind
    }
}

/// Reads and writes `Library/Artifacts/<id>/import.json` and its binary files.
package enum AssetArtifacts {
    static let manifestName = "import.json"

    package struct Manifest: Codable, Sendable {
        static let currentVersion = 1
        var version = Manifest.currentVersion
        var vertexStride = MemoryLayout<MeshVertex>.stride
        package var main: SubAssetID?
        package var objects: [Object]
    }

    package struct Object: Codable, Sendable {
        var id: SubAssetID
        var name: String
        var kind: AssetKind
        package var file: String?
        var vertexCount: Int?
        var indexCount: Int?
        /// The mesh's file ends with one `SkinInfluence` per vertex (4 × UInt16 joints, 4 × Float weights).
        var skinned: Bool?
        /// The mesh's file ends with one `VertexPaint` per vertex (8 × Float), after any skin.
        var painted: Bool?
        /// The mesh's morph targets, in their own file (`MorphTargetCodec`); packs store it like any file.
        package var morphFile: String?
        var width: Int?
        var height: Int?
        var srgb: Bool?
        var mipmaps: Bool?
        /// The texture's file holds 32-bit float RGBA.
        var hdr: Bool?
        /// The texture's file holds this compressed format's mip chain (`TextureFormat` raw
        /// value), `mipLevels` levels from level 0 down, each `format.byteCount` bytes.
        var compressedFormat: String?
        var mipLevels: Int?
        package var material: MaterialAsset?
        package var prefab: PrefabAsset?
        package var animation: AnimationClip?
        package var animationGraph: AnimationGraph?
    }

    package static func write(_ asset: ImportedAsset, to directory: URL) throws {
        let (manifest, files) = encode(asset)
        try write(manifest: manifest, files: files, to: directory)
    }

    /// Writes an encoded import (`encode`) to `directory`.
    package static func write(manifest: Manifest, files: [String: Data], to directory: URL) throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        for (name, data) in files.sorted(by: { $0.key < $1.key }) {
            try data.write(to: directory.appendingPathComponent(name))
        }
        try AssetJSON.encode(manifest).write(to: directory.appendingPathComponent(manifestName), options: .engineAtomic)
    }

    /// The import as a manifest plus its binary files by name: what `write` stores, and what
    /// asset packs store (AssetPack.swift).
    package static func encode(_ asset: ImportedAsset) -> (manifest: Manifest, files: [String: Data]) {
        var objects: [Object] = []
        var files: [String: Data] = [:]
        for (n, object) in asset.objects.enumerated() {
            var entry = Object(id: object.id, name: object.name, kind: object.kind)
            switch object.value {
            case .mesh(let geometry):
                let file = "mesh-\(n).bin"
                var data = Data()
                geometry.vertices.withUnsafeBytes { data.append(contentsOf: $0) }
                geometry.indices.withUnsafeBytes { data.append(contentsOf: $0) }
                if let skin = geometry.skin {
                    for influence in skin {
                        withUnsafeBytes(of: influence.joints) { data.append(contentsOf: $0) }
                        withUnsafeBytes(of: influence.weights) { data.append(contentsOf: $0.prefix(16)) }
                    }
                    entry.skinned = true
                }
                if let paint = geometry.paint, paint.count == geometry.vertices.count {
                    paint.withUnsafeBytes { data.append(contentsOf: $0) }
                    entry.painted = true
                }
                files[file] = data
                entry.file = file
                entry.vertexCount = geometry.vertices.count
                entry.indexCount = geometry.indices.count
                if let targets = geometry.morphTargets, !targets.isEmpty {
                    let morphFile = "morph-\(n).bin"
                    files[morphFile] = MorphTargetCodec.encode(targets)
                    entry.morphFile = morphFile
                }
            case .texture(let texture):
                let file = "texture-\(n).bin"
                switch texture.pixels {
                case .rgba8(let image):
                    files[file] = Data(image.pixels)
                case .rgbaFloat(let image):
                    files[file] = image.pixels.withUnsafeBytes { Data($0) }
                    entry.hdr = true
                case .compressed(let format, let levels):
                    var data = Data(capacity: texture.gpuByteCount)
                    for level in levels { data.append(contentsOf: level.pixels) }
                    files[file] = data
                    entry.compressedFormat = format.rawValue
                    entry.mipLevels = levels.count
                }
                entry.file = file
                entry.width = texture.width
                entry.height = texture.height
                entry.srgb = texture.isSRGB
                entry.mipmaps = texture.generatesMipmaps
            case .material(let material):
                entry.material = material
            case .prefab(let prefab):
                entry.prefab = prefab
            case .animation(let clip):
                entry.animation = clip
            case .animationGraph(let graph):
                entry.animationGraph = graph
            }
            objects.append(entry)
        }
        return (Manifest(main: asset.main, objects: objects), files)
    }

    /// Bytes of one cached `SkinInfluence`: four UInt16 joints, four Float weights.
    static let influenceBytes = 24

    /// The manifest in `directory`, if it is of this format version and vertex layout.
    package static func readManifest(from directory: URL) -> Manifest? {
        guard let data = FileManager.default.contents(atPath: directory.appendingPathComponent(manifestName).path),
              let manifest = try? AssetJSON.decoder().decode(Manifest.self, from: data),
              manifest.version == Manifest.currentVersion, manifest.vertexStride == MemoryLayout<MeshVertex>.stride else { return nil }
        return manifest
    }

    /// The cached import, or nil if it is missing, from another format version or damaged.
    static func read(from directory: URL) -> ImportedAsset? {
        guard let manifest = readManifest(from: directory) else { return nil }
        return decode(manifest) { FileManager.default.contents(atPath: directory.appendingPathComponent($0).path) }
    }

    /// The import `manifest` describes, its binary files read by `contents` (nil: missing);
    /// nil when a file doesn't fit the manifest.
    static func decode(_ manifest: Manifest, file contents: (String) -> Data?) -> ImportedAsset? {
        var asset = ImportedAsset(main: manifest.main)
        for entry in manifest.objects {
            let value: AssetObject
            switch entry.kind {
            case .mesh:
                guard let file = entry.file, let vertexCount = entry.vertexCount, let indexCount = entry.indexCount,
                      let bytes = contents(file) else { return nil }
                let vertexBytes = vertexCount * MemoryLayout<MeshVertex>.stride
                let indexEnd = vertexBytes + indexCount * 4
                let skinBytes = entry.skinned == true ? vertexCount * Self.influenceBytes : 0
                let paintBytes = entry.painted == true ? vertexCount * MemoryLayout<VertexPaint>.stride : 0
                guard bytes.count == indexEnd + skinBytes + paintBytes else { return nil }
                var vertices = [MeshVertex](repeating: MeshVertex(position: .zero, normal: .zero), count: vertexCount)
                var indices = [UInt32](repeating: 0, count: indexCount)
                var skin: [SkinInfluence]?
                var paint: [VertexPaint]?
                if paintBytes > 0 {
                    var values = [VertexPaint](repeating: .none, count: vertexCount)
                    bytes.withUnsafeBytes { raw in
                        values.withUnsafeMutableBytes {
                            $0.copyMemory(from: UnsafeRawBufferPointer(rebasing: raw[(indexEnd + skinBytes)..<(indexEnd + skinBytes + paintBytes)]))
                        }
                    }
                    paint = values
                }
                bytes.withUnsafeBytes { raw in
                    vertices.withUnsafeMutableBytes { $0.copyMemory(from: UnsafeRawBufferPointer(rebasing: raw[0..<vertexBytes])) }
                    indices.withUnsafeMutableBytes { $0.copyMemory(from: UnsafeRawBufferPointer(rebasing: raw[vertexBytes..<indexEnd])) }
                    guard skinBytes > 0 else { return }
                    skin = (0..<vertexCount).map { v in
                        let base = indexEnd + v * Self.influenceBytes
                        let joints = SIMD4<UInt16>((0..<4).map { raw.loadUnaligned(fromByteOffset: base + $0 * 2, as: UInt16.self) })
                        let weights = Vec4((0..<4).map { raw.loadUnaligned(fromByteOffset: base + 8 + $0 * 4, as: Float.self) })
                        return SkinInfluence(joints: joints, weights: weights)
                    }
                }
                var geometry = MeshGeometry(vertices: vertices, indices: indices, skin: skin, paint: paint)
                if let morphFile = entry.morphFile {
                    guard let data = contents(morphFile), let targets = MorphTargetCodec.decode(data),
                          targets.allSatisfy({ $0.isValid(vertexCount: vertexCount) }) else { return nil }
                    geometry.morphTargets = targets
                }
                value = .mesh(geometry)
            case .texture:
                guard let file = entry.file, let width = entry.width, let height = entry.height,
                      let bytes = contents(file) else { return nil }
                if let name = entry.compressedFormat {
                    guard let format = TextureFormat(rawValue: name), format.isCompressed, let count = entry.mipLevels,
                          count >= 1, count <= MipChain.levelCount(width: width, height: height) else { return nil }
                    var levels: [TextureMipLevel] = []
                    var offset = 0
                    for level in 0..<count {
                        let size = MipChain.size(width: width, height: height, level: level)
                        let length = format.byteCount(width: size.width, height: size.height)
                        guard offset + length <= bytes.count else { return nil }
                        levels.append(TextureMipLevel(width: size.width, height: size.height,
                                                      pixels: [UInt8](bytes[offset..<offset + length])))
                        offset += length
                    }
                    guard offset == bytes.count else { return nil }
                    value = .texture(TextureAsset(compressedLevels: levels, format: format))
                } else if entry.hdr == true {
                    guard bytes.count == width * height * 16 else { return nil }
                    var pixels = [Float](repeating: 0, count: width * height * 4)
                    bytes.withUnsafeBytes { source in pixels.withUnsafeMutableBytes { $0.copyMemory(from: source) } }
                    value = .texture(TextureAsset(floatImage: FloatImage(width: width, height: height, pixels: pixels),
                                                  generatesMipmaps: entry.mipmaps ?? true))
                } else {
                    guard bytes.count == width * height * 4 else { return nil }
                    value = .texture(TextureAsset(image: Image(width: width, height: height, pixels: [UInt8](bytes)),
                                                  isSRGB: entry.srgb ?? true, generatesMipmaps: entry.mipmaps ?? true))
                }
            case .material:
                guard let material = entry.material else { return nil }
                value = .material(material)
            case .prefab:
                guard let prefab = entry.prefab else { return nil }
                value = .prefab(prefab)
            case .animation:
                guard let clip = entry.animation else { return nil }
                value = .animation(clip)
            case .animationGraph:
                guard let graph = entry.animationGraph else { return nil }
                value = .animationGraph(graph)
            }
            asset.objects.append(ImportedObject(id: entry.id, name: entry.name, value: value))
        }
        return asset
    }
}

/// A fast non-cryptographic 64-bit hash of file contents, as 16 hex digits (decides whether a
/// source changed; not for security).
package enum ContentHash {
    package static func hex(_ data: Data) -> String {
        var h: UInt64 = 0x9E37_79B9_7F4A_7C15 ^ UInt64(data.count)
        data.withUnsafeBytes { raw in
            let words = raw.count / 8
            for i in 0..<words {
                let w = UInt64(littleEndian: raw.loadUnaligned(fromByteOffset: i * 8, as: UInt64.self))
                h = mix(h ^ w)
            }
            var tail: UInt64 = 0
            for i in (words * 8)..<raw.count { tail = tail << 8 | UInt64(raw[i]) }
            h = mix(h ^ tail)
        }
        let s = String(h, radix: 16)
        return String(repeating: "0", count: 16 - s.count) + s
    }

    @inline(__always) private static func mix(_ x: UInt64) -> UInt64 {
        var z = x &* 0xBF58_476D_1CE4_E5B9
        z = (z ^ (z >> 31)) &* 0x94D0_49BB_1331_11EB
        return z ^ (z >> 29)
    }

    package static func hex(contentsOf url: URL) throws -> String {
        try hex(Data(contentsOf: url, options: .mappedIfSafe))
    }
}

/// The binary form of a mesh's morph targets in the import cache and packs: a UInt32 count, then
/// per target its UTF-8 name (UInt32 length first), default weight (Float32), vertex count n (UInt32)
/// and flags (UInt32: 1 normals, 2 tangents), then n UInt32 indices and n position offsets (3 ×
/// Float32), then normal and tangent offsets when flagged. Little-endian, unaligned.
enum MorphTargetCodec {
    static func encode(_ targets: [MorphTarget]) -> Data {
        var data = Data()
        func u32(_ value: Int) { withUnsafeBytes(of: UInt32(value).littleEndian) { data.append(contentsOf: $0) } }
        func f32(_ value: Float) { withUnsafeBytes(of: value.bitPattern.littleEndian) { data.append(contentsOf: $0) } }
        func vectors(_ values: [Vec3]) { for v in values { f32(v.x); f32(v.y); f32(v.z) } }
        u32(targets.count)
        for target in targets {
            let name = Array(target.name.utf8)
            u32(name.count)
            data.append(contentsOf: name)
            f32(target.defaultWeight)
            u32(target.indices.count)
            u32((target.normals != nil ? 1 : 0) | (target.tangents != nil ? 2 : 0))
            for index in target.indices { u32(Int(index)) }
            vectors(target.positions)
            if let normals = target.normals { vectors(normals) }
            if let tangents = target.tangents { vectors(tangents) }
        }
        return data
    }

    static func decode(_ data: Data) -> [MorphTarget]? {
        let bytes = [UInt8](data)
        var offset = 0
        func u32() -> Int? {
            guard offset + 4 <= bytes.count else { return nil }
            defer { offset += 4 }
            return Int(bytes[offset]) | Int(bytes[offset + 1]) << 8 | Int(bytes[offset + 2]) << 16 | Int(bytes[offset + 3]) << 24
        }
        func f32() -> Float? { u32().map { Float(bitPattern: UInt32($0)) } }
        func vectors(_ n: Int) -> [Vec3]? {
            guard offset + n * 12 <= bytes.count else { return nil }
            var out: [Vec3] = []
            out.reserveCapacity(n)
            for _ in 0..<n {
                guard let x = f32(), let y = f32(), let z = f32() else { return nil }
                out.append(Vec3(x, y, z))
            }
            return out
        }
        guard let count = u32(), count <= bytes.count else { return nil }
        var targets: [MorphTarget] = []
        for _ in 0..<count {
            guard let nameLength = u32(), offset + nameLength <= bytes.count else { return nil }
            let name = String(decoding: bytes[offset..<(offset + nameLength)], as: UTF8.self)
            offset += nameLength
            guard let weight = f32(), let n = u32(), let flags = u32(), offset + n * 4 <= bytes.count else { return nil }
            var indices: [UInt32] = []
            indices.reserveCapacity(n)
            for _ in 0..<n { indices.append(UInt32(u32()!)) }
            guard let positions = vectors(n) else { return nil }
            let normals = flags & 1 != 0 ? vectors(n) : nil
            let tangents = flags & 2 != 0 ? vectors(n) : nil
            if flags & 1 != 0 && normals == nil || flags & 2 != 0 && tangents == nil { return nil }
            targets.append(MorphTarget(name: name, defaultWeight: weight, indices: indices, positions: positions,
                                       normals: normals, tangents: tangents))
        }
        return offset == bytes.count ? targets : nil
    }
}
