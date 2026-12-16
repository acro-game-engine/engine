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

// Asset packs: what a shipping build loads instead of a project. `AssetCooker` writes one from
// a project (every asset reachable from the chosen scenes, imported with shipping settings);
// `AssetDatabase(mounting:)` resolves asset ids from it read-only, with no importers and no
// source files.
//
// One file, little-endian:
//
// ```
// 0    "SGEPACK\0"                       magic
// 8    UInt32 version (1, or 2 when blobs are compressed)
// 12   UInt32 alignment (64)             every blob starts at a multiple of it
// 16   UInt64 table of contents offset
// 24   UInt64 table of contents size
// 32   16 ASCII hex digits               ContentHash of the table of contents
// 48   zeros up to 64
// 64   blobs, each aligned               mesh / texture bytes as Library/Artifacts stores them,
//                                        scene files, raw files (audio); stored as they are or
//                                        compressed (version 2, see below)
// ...  table of contents (JSON, sorted keys): `AssetPackManifest`
// ```
//
// The table of contents is the manifest: per asset its id, path (informational), importer,
// objects (kinds, names, mesh / texture layout, materials and prefabs inline) and for each
// binary file its blob (offset, size, ContentHash); the scenes, the start scene first. Blobs
// with the same bytes are stored once. A pack is written in one go and only read afterwards;
// nothing in it depends on time, so the same inputs give the same bytes on one machine (the
// compressed blobs depend on the zlib that wrote them).
//
// Version 2 adds compressed blobs: a blob with an `encoding` holds `rawSize` bytes compressed,
// and its hash is of the stored bytes. `deflate` is a zlib stream; `mesh1` is a quantized,
// delta-coded mesh, deflated (PackMeshCodec.swift: about a tenth of the raw size, within 1 mm,
// 0.05° and a quarter texel). Readers hand out the decoded bytes, so nothing above `AssetPack`
// sees the difference. A pack without compressed blobs is written as version 1 (older engines
// read it); version 1 engines reject version 2 packs as too new, and a reader rejects an
// encoding it doesn't know when it opens the pack.

/// Errors from reading packs.
public enum AssetPackError: Error, Equatable, CustomStringConvertible {
    /// The file isn't a pack (no magic).
    case notAPack(String)
    /// The pack was written by a newer engine.
    case unsupportedVersion(Int)
    /// A blob or the table of contents doesn't match its hash or lies outside the file.
    case damaged(String)
    /// The pack was cooked for another vertex layout (`MeshVertex`).
    case incompatible(String)
    /// The pack has no asset with this id (it wasn't reachable from the cooked scenes, or doesn't exist).
    case unknownAsset(AssetID, pack: String)
    /// The asset is in the pack, but holds no objects of its own (audio, other files): use `data(of:)`.
    case noObjects(AssetID, pack: String)
    /// No scene with this path in the pack.
    case unknownScene(String, pack: String, available: [String])

    public var description: String {
        switch self {
        case .notAPack(let path): "\(path) is not an asset pack"
        case .unsupportedVersion(let v): "Asset pack version \(v) is newer than this engine reads (\(AssetPackManifest.currentVersion))"
        case .damaged(let what): "Damaged asset pack: \(what)"
        case .incompatible(let what): "Incompatible asset pack: \(what)"
        case .unknownAsset(let id, let pack):
            "Asset \(id) is not in \(pack): it wasn't reachable from the cooked scenes (cook it with --include) or doesn't exist"
        case .noObjects(let id, let pack): "Asset \(id) in \(pack) has no imported objects (read its bytes with data(of:))"
        case .unknownScene(let path, let pack, let available):
            "No scene '\(path)' in \(pack) (it has: \(available.isEmpty ? "none" : available.joined(separator: ", ")))"
        }
    }
}

/// The platform a pack is cooked for.
public enum CookPlatform: String, Codable, Sendable, CaseIterable {
    case macos, linux, windows
    /// A browser with WebGPU (WebAssembly; GameExporterWeb.swift).
    case web
    /// iPhone and iPad, devices and the Simulator (arm64; GameExporterIOS.swift, docs/iOS.md).
    case ios
    /// Android phones and tablets, devices and the emulator (arm64-v8a; GameExporterAndroid.swift,
    /// docs/Android.md).
    case android

    /// The platform this program runs on.
    public static var current: CookPlatform {
        #if os(macOS)
        .macos
        #elseif os(Windows)
        .windows
        #elseif os(WASI)
        .web
        #elseif os(iOS)
        .ios
        #elseif os(Android)
        .android
        #else
        .linux
        #endif
    }

    /// What menus show: "macOS", "Linux", "Windows".
    public var title: String {
        switch self {
        case .macos: "macOS"
        case .linux: "Linux"
        case .windows: "Windows"
        case .web: "Web"
        case .ios: "iOS"
        case .android: "Android"
        }
    }

    /// The texture family its GPUs are best served by: ASTC on macOS (Apple silicon), iOS (every
    /// Apple GPU since the A8 samples it; BC only Apple silicon iPads) and Android (every Vulkan
    /// phone GPU samples ASTC; BC almost none), BC elsewhere (and the web's pack when only one is
    /// cooked: WebGPU on desktop GPUs, Apple silicon Macs included, has BC).
    public var defaultTextureFamily: TextureFamily { self == .macos || self == .ios || self == .android ? .astc : .bc }

    /// Phones and tablets (an app bundle with an identifier, a version, orientations and an icon:
    /// `MobileAppSettings`).
    public var isMobile: Bool { self == .ios || self == .android }

    /// The families an export ships by default: every one for the web (a page is opened from any
    /// device, so the export has a pack per family and the page downloads the one the GPU samples:
    /// Web/loader.js), this platform's `defaultTextureFamily` for the others.
    public var defaultTextureFamilies: [TextureFamily] { self == .web ? TextureFamily.allCases : [defaultTextureFamily] }
}

/// Which block-compressed formats textures are cooked to.
public enum TextureFamily: String, Codable, Sendable, CaseIterable {
    /// BC7 (BC5 for normal maps, BC6H for HDR images): desktop GPUs (Windows, Linux, Intel and Apple silicon Macs).
    case bc
    /// ASTC 4x4 (two-channel ASTC for normal maps, ASTC 4x4 HDR for HDR images): Apple silicon, mobile.
    case astc

    /// What `TextureCompression.auto` resolves to on this machine.
    public static var machine: TextureFamily { TextureCodec.autoFormat(srgb: true) == .bc7Srgb ? .bc : .astc }

    /// The compressed formats a pack of this family can hold: color (sRGB and linear), normal maps, HDR.
    public var formats: [TextureFormat] {
        switch self {
        case .bc: [.bc7Srgb, .bc7Unorm, .bc5Unorm, .bc6hUfloat]
        case .astc: [.astc4x4Srgb, .astc4x4Unorm, .astc4x4RG, .astc4x4HDR]
        }
    }

    /// The family to load on a GPU that samples the formats `supports` accepts
    /// (`RenderDevice.supports(_:)`), out of `available`, and the formats of it the GPU can't
    /// sample (`RenderDevice.makeTexture(compressedLevels:format:)` decodes those when they load).
    ///
    /// The first family, BC before ASTC, whose 8-bit formats (color and normal maps) are all
    /// sampled; else the one with the most of its formats sampled; with none sampled, BC (BC7
    /// decodes several times faster than ASTC). HDR formats only break ties: WebGPU never has ASTC
    /// HDR, so BC, whose BC6H it samples, comes first on a GPU with both. Web/loader.js makes the
    /// same choice in JavaScript before the pack downloads (`pickTextureFamily`), from the same
    /// WebGPU features and WebGL extensions the devices read.
    public static func choose(from available: [TextureFamily] = allCases,
                              supports: (TextureFormat) -> Bool) -> (family: TextureFamily, decoded: [TextureFormat]) {
        let candidates = allCases.filter(available.contains)
        guard !candidates.isEmpty else { return (.bc, TextureFamily.bc.formats.filter { !supports($0) }) }
        func score(_ family: TextureFamily) -> (ldr: Int, all: Int) {
            let sampled = family.formats.filter(supports)
            return (sampled.filter { !$0.isHDR }.count, sampled.count)
        }
        var family = candidates[0]
        for candidate in candidates.dropFirst() {
            let (best, other) = (score(family), score(candidate))
            if other.ldr > best.ldr || (other.ldr == best.ldr && other.all > best.all) { family = candidate }
        }
        return (family, family.formats.filter { !supports($0) })
    }
}

/// Where one blob lies in a pack.
public struct AssetPackBlob: Codable, Equatable, Hashable, Sendable {
    public var offset: UInt64
    /// Bytes stored in the pack.
    public var size: UInt64
    /// `ContentHash` of the stored bytes (16 hex digits).
    public var hash: String
    /// How the bytes are compressed (`AssetPackFormat.Encoding`); nil: stored as they are.
    public var encoding: String? = nil
    /// The size once decoded; nil when stored as they are.
    public var rawSize: UInt64? = nil

    /// The size of the bytes readers get.
    public var decodedSize: UInt64 { rawSize ?? size }
}

/// A pack's table of contents (see the notes at the top of this file).
public struct AssetPackManifest: Codable, Sendable {
    package init(name: String, platform: CookPlatform, textureFamily: TextureFamily, vertexStride: Int, scenes: [Scene], assets: [Asset], runtime: ProjectRuntimeSettings? = nil, engineVersion: String? = nil) {
        self.name = name
        self.platform = platform
        self.textureFamily = textureFamily
        self.vertexStride = vertexStride
        self.scenes = scenes
        self.assets = assets
        self.runtime = runtime
        self.engineVersion = engineVersion
    }

    public static let format = FileFormat.tag("AssetPack")
    /// 2: blobs may be compressed (`AssetPackBlob.encoding`).
    public static let currentVersion = 2

    public var format = AssetPackManifest.format
    public var version = AssetPackManifest.currentVersion
    /// The project's name.
    public var name: String
    public var platform: CookPlatform
    public var textureFamily: TextureFamily
    /// `MemoryLayout<MeshVertex>.stride` of the engine that cooked it.
    public var vertexStride: Int
    /// The scenes, the start scene first.
    public var scenes: [Scene]
    /// Every asset, sorted by id.
    public var assets: [Asset]
    /// The project's runtime settings (window, physics) when it has any; `GamePlayer` applies them.
    public var runtime: ProjectRuntimeSettings? = nil
    /// The engine version that cooked it (`EngineVersion`); nil in packs from before it was recorded.
    public var engineVersion: String? = nil
    /// Baked navmeshes by bake key (the project's `Library/Navigation` files), which games read
    /// instead of baking; nil when there are none.
    public var navigation: [String: AssetPackBlob]? = nil
    /// Baked light probes by bake key (the project's `Library/Lighting` files), which games read
    /// instead of baking; nil when there are none.
    public var lighting: [String: AssetPackBlob]? = nil
    /// The region packs of streamed worlds (`.world` files), in a base pack: which pack holds
    /// which cell scenes, fetched as the player moves (AssetDatabase+Regions.swift); nil when there are none.
    public var regions: [Region]? = nil
    /// In a region pack: the region it holds (`Region.name`); nil in a base pack.
    public var region: String? = nil

    /// One region pack of a streamed world, as its base pack lists it.
    public struct Region: Codable, Equatable, Sendable {
        public init(name: String, file: String, world: String, region: WorldCell, scenes: [String], size: UInt64, hash: String) {
            self.name = name
            self.file = file
            self.world = world
            self.region = region
            self.scenes = scenes
            self.size = size
            self.hash = hash
        }

        /// "<world path>@<x>_<z>": unique within the game.
        public var name: String
        /// The pack's file name, next to the base pack.
        public var file: String
        /// The `.world` it belongs to (path under `Assets/`).
        public var world: String
        /// The region (`WorldGridLayout.region(of:)`).
        public var region: WorldCell
        /// The cell scenes it holds (paths under `Assets/`).
        public var scenes: [String]
        /// The file's size in bytes, and the hash of its table of contents (its header's), for caches.
        public var size: UInt64
        public var hash: String
    }

    public struct Scene: Codable, Equatable, Sendable {
        package init(path: String, blob: AssetPackBlob) {
            self.path = path
            self.blob = blob
        }

        /// The scene's path relative to `Assets/` (or its file name when it was outside).
        public var path: String
        public var blob: AssetPackBlob
    }

    public struct Asset: Codable, Sendable {
        package init(id: AssetID, path: String, importer: String? = nil, settings: JSONValue? = nil, main: SubAssetID? = nil, objects: [AssetArtifacts.Object], files: [String: AssetPackBlob], data: AssetPackBlob? = nil) {
            self.id = id
            self.path = path
            self.importer = importer
            self.settings = settings
            self.main = main
            self.objects = objects
            self.files = files
            self.data = data
        }

        public var id: AssetID
        /// Its path in the project, relative to `Assets/` (for messages; nothing reads the file).
        public var path: String
        /// The importer that made it; nil for files without one.
        public var importer: String?
        /// The import settings it was cooked with (the shipping settings), for code that reads
        /// them at run time (`AssetDatabase.settings(of:)`, e.g. audio's `stream`).
        public var settings: JSONValue?
        /// The object a reference without a sub-asset means (`ImportedAsset.main`).
        package var main: SubAssetID?
        /// The objects, as `Library/Artifacts/<id>/import.json` lists them.
        package var objects: [AssetArtifacts.Object]
        /// Their binary files ("mesh-0.bin", "texture-1.bin") by name.
        package var files: [String: AssetPackBlob]
        /// The file's own bytes, for assets used as they are (audio, files without an importer).
        public var data: AssetPackBlob?

        /// The objects, as the database lists them.
        public var objectInfos: [AssetObjectInfo] { objects.map { AssetObjectInfo(id: $0.id, name: $0.name, kind: $0.kind) } }
        /// Bytes of its blobs, as stored.
        public var byteCount: UInt64 { files.values.reduce(data?.size ?? 0) { $0 + $1.size } }
    }

    /// The start scene's path.
    public var startScene: String? { scenes.first?.path }

    /// How many textures are stored in each compressed format (uncompressed ones aren't counted).
    public var compressedTextureFormats: [TextureFormat: Int] {
        var counts: [TextureFormat: Int] = [:]
        for asset in assets {
            for object in asset.objects {
                if let format = object.compressedFormat.flatMap(TextureFormat.init(rawValue:)) { counts[format, default: 0] += 1 }
            }
        }
        return counts
    }
}

/// Byte layout constants and the writer.
package enum AssetPackFormat {
    static let magic = Array("SGEPACK\0".utf8)
    static let headerSize = 64
    static let alignment = 64

    /// How a blob's bytes are stored (`AssetPackBlob.encoding`).
    package enum Encoding: String, CaseIterable, Sendable {
        /// A zlib stream (header, deflate, Adler-32).
        case deflate
        /// `PackMeshCodec`'s payload as a zlib stream.
        case mesh1
    }

    /// What `Writer.add` may compress a blob as.
    package enum Compression: Sendable {
        /// Stored as it is.
        case none
        /// Deflated when that saves at least `deflateMinimumSaving` of it.
        case deflate
        /// A mesh file (`AssetArtifacts`' layout): `PackMeshCodec`, or deflated when the mesh can't be quantized.
        case mesh(vertexCount: Int, indexCount: Int, skinned: Bool, painted: Bool)
    }

    /// The smallest fraction deflating a blob must save for it to be stored deflated: below it,
    /// decoding time isn't worth the bytes.
    package static let deflateMinimumSaving = 0.1

    /// How a cook compresses an imported asset's binary file `name` (`AssetArtifacts.Object.file`).
    package static func compression(of name: String, objects: [AssetArtifacts.Object]) -> Compression {
        guard let object = objects.first(where: { $0.file == name }), object.kind == .mesh,
              let vertexCount = object.vertexCount, let indexCount = object.indexCount else { return .deflate }
        return .mesh(vertexCount: vertexCount, indexCount: indexCount, skinned: object.skinned == true, painted: object.painted == true)
    }

    /// Blobs already compressed, by content and compression, for cooks that share them (a Web
    /// export's pack per texture family holds the same meshes: they're compressed once).
    /// Thread-safe.
    package final class PreparedBlobs: @unchecked Sendable {
        private let lock = NSLock()
        private var blobs: [String: Writer.Prepared] = [:]

        package init() {}

        /// `Writer.prepare(bytes, compression:)`, or the result of an earlier call with the same bytes and compression.
        package func prepare(_ bytes: Data, compression: Compression) -> Writer.Prepared {
            let hash = ContentHash.hex(bytes)
            let key = "\(hash):\(bytes.count):\(compression)"
            if let prepared = lock.withLock({ blobs[key] }) { return prepared }
            let prepared = Writer.prepare(bytes, compression: compression, hash: hash)
            lock.withLock { blobs[key] = prepared }
            return prepared
        }
    }

    /// Assembles a pack: blobs appended (deduplicated, aligned), then the table of contents.
    package final class Writer {
        private(set) var body = Data()
        private var blobs: [String: AssetPackBlob] = [:]
        /// Blob bytes before and after compression, by encoding ("none": stored as they are).
        package private(set) var stats: [String: (raw: Int, stored: Int)] = [:]

        package init() {
            body.append(Data(count: headerSize))
        }

        /// Appends `bytes` (or finds identical bytes already appended), compressed as `compression` allows.
        package func add(_ bytes: Data, compression: Compression = .none) -> AssetPackBlob {
            let hash = ContentHash.hex(bytes)
            if let blob = blobs["\(hash):\(bytes.count)"] { return blob }
            return add(Self.prepare(bytes, compression: compression, hash: hash))
        }

        /// A blob ready to append: compressed (the slow part), so callers can prepare many at once.
        package struct Prepared: Sendable {
            let hash: String
            let rawCount: Int
            let stored: Data
            let encoding: Encoding?
        }

        /// `bytes` compressed as `compression` allows. Thread-safe.
        package static func prepare(_ bytes: Data, compression: Compression, hash: String? = nil) -> Prepared {
            var stored = bytes
            var encoding: Encoding?
            switch compression {
            case .none:
                break
            case .deflate:
                if let deflated = deflated(bytes) { stored = deflated; encoding = .deflate }
            case .mesh(let vertexCount, let indexCount, let skinned, let painted):
                if let payload = PackMeshCodec.encode(bytes, vertexCount: vertexCount, indexCount: indexCount, skinned: skinned, painted: painted) {
                    var prefixed = Data()
                    withUnsafeBytes(of: UInt32(payload.count).littleEndian) { prefixed.append(contentsOf: $0) }
                    prefixed.append(contentsOf: Zlib.deflate(payload))
                    stored = prefixed
                    encoding = .mesh1
                } else if let deflated = deflated(bytes) {
                    stored = deflated; encoding = .deflate
                }
            }
            return Prepared(hash: hash ?? ContentHash.hex(bytes), rawCount: bytes.count, stored: stored, encoding: encoding)
        }

        /// Appends a prepared blob (or finds identical bytes already appended).
        package func add(_ prepared: Prepared) -> AssetPackBlob {
            let key = "\(prepared.hash):\(prepared.rawCount)"
            if let blob = blobs[key] { return blob }
            pad()
            let stored = prepared.stored
            var blob = AssetPackBlob(offset: UInt64(body.count), size: UInt64(stored.count),
                                     hash: prepared.encoding == nil ? prepared.hash : ContentHash.hex(stored))
            if let encoding = prepared.encoding {
                blob.encoding = encoding.rawValue
                blob.rawSize = UInt64(prepared.rawCount)
            }
            body.append(stored)
            blobs[key] = blob
            let name = prepared.encoding?.rawValue ?? "none"
            let total = stats[name, default: (0, 0)]
            stats[name] = (total.raw + prepared.rawCount, total.stored + stored.count)
            return blob
        }

        /// `bytes` deflated, when that saves enough.
        private static func deflated(_ bytes: Data) -> Data? {
            guard bytes.count >= 256 else { return nil }
            let deflated = bytes.withUnsafeBytes { Zlib.deflate($0) }
            return Double(deflated.count) <= Double(bytes.count) * (1 - deflateMinimumSaving) ? Data(deflated) : nil
        }

        /// Whether any blob is compressed (the pack is then version 2).
        package var compresses: Bool { stats.keys.contains { $0 != "none" } }

        private func pad() {
            let rest = body.count % alignment
            if rest != 0 { body.append(Data(count: alignment - rest)) }
        }

        /// The finished file: header, blobs, table of contents.
        package func finish(_ manifest: AssetPackManifest) throws -> Data {
            pad()
            // Version 1 when nothing is compressed, so engines from before version 2 read it.
            var manifest = manifest
            manifest.version = compresses ? AssetPackManifest.currentVersion : 1
            let toc = try AssetJSON.encode(manifest)
            let tocOffset = UInt64(body.count)
            body.append(toc)
            var header = Data(magic)
            withUnsafeBytes(of: UInt32(manifest.version).littleEndian) { header.append(contentsOf: $0) }
            withUnsafeBytes(of: UInt32(alignment).littleEndian) { header.append(contentsOf: $0) }
            withUnsafeBytes(of: tocOffset.littleEndian) { header.append(contentsOf: $0) }
            withUnsafeBytes(of: UInt64(toc.count).littleEndian) { header.append(contentsOf: $0) }
            header.append(Data(ContentHash.hex(toc).utf8))
            header.append(Data(count: headerSize - header.count))
            body.replaceSubrange(0..<headerSize, with: header)
            return body
        }
    }
}

/// A pack opened for reading (memory-mapped). Thread-safe: it never changes after `open`.
public final class AssetPack: Sendable {
    public let url: URL
    public let manifest: AssetPackManifest
    /// Whether blob reads check their hash (default true: a damaged file fails clearly
    /// instead of drawing garbage; hashing runs at several GB/s).
    public let verifiesBlobs: Bool
    private let bytes: Data
    private let assetsByID: [AssetID: Int]

    /// Opens and checks the pack at `url`: magic, version, table of contents (hash and
    /// layout), the vertex layout it was cooked for.
    public convenience init(url: URL, verifiesBlobs: Bool = true) throws {
        let data: Data
        do {
            data = try Data(contentsOf: url, options: .alwaysMapped)
        } catch {
            throw AssetPackError.notAPack("\(url.path) (\(error.localizedDescription))")
        }
        try self.init(data: data, url: url, verifiesBlobs: verifiesBlobs)
    }

    /// Opens and checks a pack already in memory (a browser fetches it), with the same checks
    /// as `init(url:)`. `name` is its file name, for messages (`url` becomes a file URL with
    /// that name, in the current folder).
    public convenience init(data: Data, name: String, verifiesBlobs: Bool = true) throws {
        try self.init(data: data, url: URL(fileURLWithPath: name), verifiesBlobs: verifiesBlobs)
    }

    /// `init(data:name:)` with the pack's bytes as an array.
    public convenience init(bytes: [UInt8], name: String, verifiesBlobs: Bool = true) throws {
        try self.init(data: Data(bytes), name: name, verifiesBlobs: verifiesBlobs)
    }

    private init(data: Data, url: URL, verifiesBlobs: Bool) throws {
        self.url = url
        self.verifiesBlobs = verifiesBlobs
        guard data.count >= AssetPackFormat.headerSize, Array(data.prefix(8)) == AssetPackFormat.magic else {
            throw AssetPackError.notAPack(url.path)
        }
        func integer<T: FixedWidthInteger>(_ offset: Int, _: T.Type) -> T {
            data.withUnsafeBytes { T(littleEndian: $0.loadUnaligned(fromByteOffset: offset, as: T.self)) }
        }
        let version = Int(integer(8, UInt32.self))
        guard version <= AssetPackManifest.currentVersion else { throw AssetPackError.unsupportedVersion(version) }
        let tocOffset = integer(16, UInt64.self), tocSize = integer(24, UInt64.self)
        guard tocOffset <= UInt64(data.count), tocSize <= UInt64(data.count) - tocOffset else {
            throw AssetPackError.damaged("the table of contents lies outside the file")
        }
        let toc = data.subdata(in: Int(tocOffset)..<Int(tocOffset + tocSize))
        guard String(decoding: data.subdata(in: 32..<48), as: UTF8.self) == ContentHash.hex(toc) else {
            throw AssetPackError.damaged("the table of contents doesn't match its hash")
        }
        let manifest: AssetPackManifest
        do {
            manifest = try AssetJSON.decoder().decode(AssetPackManifest.self, from: toc)
        } catch {
            throw AssetPackError.damaged("unreadable table of contents: \(error)")
        }
        guard FileFormat.matches(manifest.format, AssetPackManifest.format) else { throw AssetPackError.notAPack(url.path) }
        guard manifest.vertexStride == MemoryLayout<MeshVertex>.stride else {
            throw AssetPackError.incompatible("cooked for \(manifest.vertexStride)-byte vertices; this engine uses \(MemoryLayout<MeshVertex>.stride)")
        }
        // Every blob's encoding is one this engine decodes (checked now, not when a level loads).
        let blobs = manifest.scenes.map(\.blob) + Array((manifest.navigation ?? [:]).values) + Array((manifest.lighting ?? [:]).values)
            + manifest.assets.flatMap { Array($0.files.values) + ($0.data.map { [$0] } ?? []) }
        if let unknown = blobs.lazy.compactMap(\.encoding).first(where: { AssetPackFormat.Encoding(rawValue: $0) == nil }) {
            throw AssetPackError.incompatible("blobs are compressed as '\(unknown)', which this engine doesn't decode (cooked by a newer engine?)")
        }
        self.manifest = manifest
        bytes = data
        assetsByID = Dictionary(manifest.assets.enumerated().map { ($1.id, $0) }, uniquingKeysWith: { first, _ in first })
    }

    /// The pack's file name, for messages.
    public var name: String { url.lastPathComponent }

    /// The hash of its table of contents, as its header records it (16 hex digits): changes whenever anything in it does.
    public var contentHash: String { String(decoding: bytes.subdata(in: 32..<48), as: UTF8.self) }

    /// The file's size in bytes.
    public var byteCount: Int { bytes.count }

    /// The entry for `id`, if the pack has it.
    public func entry(_ id: AssetID) -> AssetPackManifest.Asset? { assetsByID[id].map { manifest.assets[$0] } }

    /// Whether the pack has `id`.
    public func contains(_ id: AssetID) -> Bool { assetsByID[id] != nil }

    /// A blob's bytes (copied, or decoded when it is compressed), checked against its hash when `verifiesBlobs`.
    public func bytes(of blob: AssetPackBlob) throws -> Data {
        guard blob.offset <= UInt64(bytes.count), blob.size <= UInt64(bytes.count) - blob.offset else {
            throw AssetPackError.damaged("a blob lies outside the file")
        }
        let data = bytes.subdata(in: Int(blob.offset)..<Int(blob.offset + blob.size))
        if verifiesBlobs, ContentHash.hex(data) != blob.hash {
            throw AssetPackError.damaged("a blob at offset \(blob.offset) doesn't match its hash")
        }
        guard let name = blob.encoding else { return data }
        guard let rawSize = blob.rawSize, rawSize <= UInt64(Int32.max) else {
            throw AssetPackError.damaged("a compressed blob at offset \(blob.offset) has no valid size")
        }
        let decoded: [UInt8]?
        switch AssetPackFormat.Encoding(rawValue: name) {
        case .deflate:
            decoded = data.withUnsafeBytes { Zlib.inflate($0, size: Int(rawSize)) }
        case .mesh1:
            // UInt32 payload size, then the payload deflated. Payloads are never much larger than the raw mesh.
            decoded = data.withUnsafeBytes { raw -> [UInt8]? in
                guard raw.count >= 4 else { return nil }
                let size = UInt64(UInt32(littleEndian: raw.loadUnaligned(as: UInt32.self)))
                guard size <= rawSize + rawSize / 4 + 4096 else { return nil }
                return Zlib.inflate(UnsafeRawBufferPointer(rebasing: raw[4...]), size: Int(size))
                    .flatMap { PackMeshCodec.decode($0, size: Int(rawSize)) }
            }
        case nil:
            throw AssetPackError.incompatible("a blob is compressed as '\(name)', which this engine doesn't decode")
        }
        guard let decoded else { throw AssetPackError.damaged("a compressed blob at offset \(blob.offset) doesn't decode") }
        return Data(decoded)
    }

    /// The imported objects of `id`, as the asset database would have them.
    public func asset(_ id: AssetID) throws -> ImportedAsset {
        guard let entry = entry(id) else { throw AssetPackError.unknownAsset(id, pack: name) }
        if entry.objects.isEmpty, entry.data != nil { throw AssetPackError.noObjects(id, pack: name) }
        var failure: (any Error)?
        let manifest = AssetArtifacts.Manifest(main: entry.main, objects: entry.objects)
        let asset = AssetArtifacts.decode(manifest) { file in
            guard let blob = entry.files[file] else { return nil }
            do { return try bytes(of: blob) } catch { failure = error; return nil }
        }
        if let failure { throw failure }
        guard let asset else { throw AssetPackError.damaged("asset \(id) (\(entry.path)) doesn't match its table of contents entry") }
        return asset
    }

    /// The file bytes stored for `id` (audio, files without an importer).
    public func data(of id: AssetID) throws -> Data {
        guard let entry = entry(id) else { throw AssetPackError.unknownAsset(id, pack: name) }
        guard let blob = entry.data else { throw AssetPackError.unknownAsset(id, pack: name) }
        return try bytes(of: blob)
    }

    /// The scene file at `path` (relative to `Assets/`; a leading `Assets/` is allowed), or the start scene.
    public func scene(_ path: String? = nil) throws -> Data {
        let scenes = manifest.scenes
        // `path` may also be project-root relative ("Assets/Scenes/X.scene").
        let relative = path.map { $0.hasPrefix("Assets/") ? String($0.dropFirst("Assets/".count)) : $0 }
        guard let scene = relative.map({ p in scenes.first { $0.path == p || ($0.path).pathLastComponent == p } }) ?? scenes.first else {
            throw AssetPackError.unknownScene(path ?? "(start scene)", pack: name, available: scenes.map(\.path))
        }
        return try bytes(of: scene.blob)
    }
}
