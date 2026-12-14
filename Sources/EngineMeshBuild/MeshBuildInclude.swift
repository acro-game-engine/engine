#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// Sub-builds: a part of shape `include` draws another `.meshbuild` file's parts as its children,
// so a wheel, a lamp or a bolt is modelled once and reused.
//
// ```json
// {"name": "Front Wheel", "shape": "include", "build": "Props/Wheel.meshbuild", "parent": "Body",
//  "position": [0.8, 0.35, -1.2], "rotation": [0, 0, 90], "size": [1.2, 1.2, 1.2],
//  "overrides": {"Tyre": {"color": [0.1, 0.1, 0.1]}}, "mirror": "x"}
// ```
//
// - `build` names the file: a path under `Assets/` ("Props/Wheel.meshbuild", "Assets/…" works
//   too) or "asset:<id>". The included build's parts become parts of this one named
//   "<include part>/<part>" ("Front Wheel/Tyre"), its root parts hanging from the include part,
//   so the include part's position and rotation place the whole thing. Its `size` scales it
//   (default [1, 1, 1]: as built): positions, sizes, anchors and the meters of profiles, paths and
//   cages scale with it, exactly when the scale is uniform or the included parts are turned by
//   right angles (otherwise each part takes the scale along its nearest axes). Bevels, tube
//   walls and melt radii scale by the average.
// - `overrides` (included part name → fields) changes included parts as `meshBuild.edit`'s
//   `updateParts` would: {"Tyre": {"color": [0.1, 0.1, 0.1]}}. An unknown name warns.
// - The included build's animations play too: their tracks join this build's animations of the
//   same name (or new ones).
// - Includes nest. A build that includes itself (directly or through others) warns and the loop
//   is skipped. A missing or unreadable file warns and draws nothing.
// - Includes are written out first, before attach, mirror and repeat, so a mirrored or repeated
//   include part copies the whole included model, and parts can attach to included parts
//   ("Front Wheel/Tyre").
// - Included files are read through `MeshBuild.includeLoader` (a task-local). Every importer that
//   builds a mesh build (the mesh build, character and terrain importers; grid maps run the mesh
//   build importer on their pieces) sets it from its `ImportContext` (`context.withMeshBuildIncludes`
//   or `build.expansion(in: context, path:)`), so included files are read as dependencies of that
//   asset: editing one reimports every build, character, terrain and grid map that uses it,
//   through any depth of includes. The editor (its commands and the Mesh Builder view) and the
//   runtime character appearance system read them through the project's `AssetDatabase`
//   (`assets.withMeshBuildIncludes`). Without a loader (code building a `MeshBuild` with no
//   assets) include parts draw nothing and one warning names the caller.

/// A build with its `include` parts written out (`MeshBuild.inliningIncludes`).
public struct MeshBuildInlined: Sendable {
    public var build: MeshBuild
    /// Each included part's name → the name of the include part of the outer build it comes from.
    public var included: [String: String]
    /// Each include part → the file it read (path under `Assets/`).
    public var files: [String: String]
    public var warnings: [String]
}

extension MeshBuild {
    /// Whether any part is an `include`.
    public var hasIncludes: Bool { parts.contains { $0.shape == .include } }

    /// `self` with every `include` part's build added as its children (see the notes at the top
    /// of MeshBuildInclude.swift), read with `loader` (default: `MeshBuild.includeLoader`).
    /// `file` and `line` name the caller in the warning given when there is no loader.
    public func inliningIncludes(loader: MeshBuildIncludeLoader? = MeshBuild.includeLoader,
                                 file: StaticString = #fileID, line: UInt = #line) -> MeshBuildInlined {
        var warnings: [String] = []
        var files: [String: String] = [:]
        var included: [String: String] = [:]
        guard let loader else {
            // Genuinely loader-less (no project): one warning saying what to do.
            let unread = parts.filter { $0.shape == .include }
            for part in unread where (part.build ?? "").trimmingCharacters(in: .whitespaces).isEmpty {
                warnings.append("include part '\(part.name)' has no `build` (a .meshbuild path under Assets/ or \"asset:<id>\")")
            }
            let named = unread.filter { !($0.build ?? "").trimmingCharacters(in: .whitespaces).isEmpty }
            if !named.isEmpty {
                let list = named.map { "'\($0.name)' ('\($0.build ?? "")')" }.joined(separator: ", ")
                warnings.append("include part\(named.count == 1 ? "" : "s") \(list) \(named.count == 1 ? "isn't" : "aren't") drawn: "
                                + "this build was expanded with no include loader (from \(file):\(line)). Importers set it with "
                                + "`context.withMeshBuildIncludes { }`, editor and game code with `assets.withMeshBuildIncludes { }` "
                                + "(or `MeshBuild.$includeLoader.withValue(loader) { }`)")
            }
            return MeshBuildInlined(build: self, included: included, files: files, warnings: warnings)
        }
        let stack = loader.root.map { [Self.normalizedIncludePath($0)] } ?? []
        let build = inlined(loader: loader, stack: stack, depth: 0, warnings: &warnings, files: &files, included: &included)
        return MeshBuildInlined(build: build, included: included, files: files, warnings: warnings)
    }

    /// The most nested includes followed.
    static let maxIncludeDepth = 8

    private func inlined(loader: MeshBuildIncludeLoader, stack: [String], depth: Int, warnings: inout [String],
                         files: inout [String: String], included: inout [String: String]) -> MeshBuild {
        guard hasIncludes else { return self }
        var out = self
        out.parts = []
        for part in parts {
            out.parts.append(part)
            guard part.shape == .include else { continue }
            let reference = (part.build ?? "").trimmingCharacters(in: .whitespaces)
            let owner = "include part '\(part.name)'"
            guard !reference.isEmpty else {
                warnings.append("\(owner) has no `build` (a .meshbuild path under Assets/ or \"asset:<id>\")")
                continue
            }
            guard depth < Self.maxIncludeDepth else {
                warnings.append("\(owner): includes nest more than \(Self.maxIncludeDepth) deep; '\(reference)' is skipped")
                continue
            }
            guard let (path, loaded) = loader.load(reference) else {
                warnings.append("\(owner): no readable .meshbuild '\(reference)'")
                continue
            }
            let key = Self.normalizedIncludePath(path)
            guard !stack.contains(key) else {
                warnings.append("\(owner): '\(path)' includes itself (\((stack + [key]).joined(separator: " → "))); the loop is skipped")
                continue
            }
            files[part.name] = path
            var sub = loaded
            for warning in sub.applyOverrides(part.overrides ?? [:]) { warnings.append("\(owner): \(warning)") }
            var inner: [String: String] = [:]
            var innerFiles: [String: String] = [:]
            sub = sub.inlined(loader: loader, stack: stack + [key], depth: depth + 1, warnings: &warnings, files: &innerFiles,
                              included: &inner)
            let scale = Vec3(abs(part.size.x), abs(part.size.y), abs(part.size.z))
            let (subParts, subAnimations) = sub.prefixed(part.name, scale: scale)
            for p in subParts { included[p.name] = part.name }
            out.parts += subParts
            for animation in subAnimations {
                if let a = out.animations.firstIndex(where: { $0.name == animation.name }) {
                    out.animations[a].tracks += animation.tracks
                    out.animations[a].motions += animation.motions
                } else {
                    out.animations.append(animation)
                }
            }
        }
        return out
    }

    /// Applies `meshBuild.edit`-style field changes to parts by name; returns warnings.
    mutating func applyOverrides(_ overrides: [String: JSONValue]) -> [String] {
        var warnings: [String] = []
        for (name, changes) in overrides.sorted(by: { $0.key < $1.key }) {
            guard let i = parts.firstIndex(where: { $0.name == name }) else {
                warnings.append("overrides name a part the included build doesn't have: '\(name)'")
                continue
            }
            guard case .object(let fields) = changes,
                  let data = try? JSONEncoder().encode(parts[i]),
                  case .object(var current)? = try? JSONDecoder().decode(JSONValue.self, from: data) else {
                warnings.append("overrides['\(name)'] must be an object of part fields")
                continue
            }
            for (key, value) in fields where key != "name" { current[key] = value }
            guard let encoded = try? JSONEncoder().encode(JSONValue.object(current)),
                  let updated = try? JSONDecoder().decode(MeshBuildPart.self, from: encoded) else {
                warnings.append("overrides['\(name)'] has fields that aren't valid part fields")
                continue
            }
            parts[i] = updated
            parts[i].name = name
        }
        return warnings
    }

    /// The parts renamed "<prefix>/<name>", hanging from `prefix`, scaled by `scale` in the
    /// include part's space; and the animations' tracks renamed to match.
    func prefixed(_ prefix: String, scale: Vec3) -> ([MeshBuildPart], [MeshBuildAnimation]) {
        let names = Set(parts.map(\.name))
        func rename(_ name: String) -> String { "\(prefix)/\(name)" }
        // A reference to a part, or to "Part.Anchor".
        func renameReference(_ value: String) -> String {
            if value.isEmpty { return value }
            if names.contains(value) { return rename(value) }
            if let dot = value.lastIndex(of: "."), names.contains(String(value[..<dot])) { return rename(value) }
            return value
        }
        // Each part's rotation in the included build's space, through its parents.
        var firstIndex: [String: Int] = [:]
        for (i, part) in parts.enumerated() where firstIndex[part.name] == nil { firstIndex[part.name] = i }
        var turns: [Int: Quat] = [:]
        func turn(_ i: Int, _ depth: Int) -> Quat {
            if let t = turns[i] { return t }
            var t = Quat(eulerDegrees: parts[i].rotation)
            if depth < parts.count, let p = firstIndex[parts[i].parent], p != i { t = turn(p, depth + 1) * t }
            turns[i] = t
            return t
        }
        let uniform = scale.x == scale.y && scale.y == scale.z
        let mean = (scale.x + scale.y + scale.z) / 3
        // The include's scale along a frame's own axes (the diagonal of Rᵀ S R; exact for right angles).
        func local(_ q: Quat) -> Vec3 {
            if uniform { return scale }
            let axes = [q * Vec3(1, 0, 0), q * Vec3(0, 1, 0), q * Vec3(0, 0, 1)]
            return Vec3(axes[0].x * axes[0].x * scale.x + axes[0].y * axes[0].y * scale.y + axes[0].z * axes[0].z * scale.z,
                        axes[1].x * axes[1].x * scale.x + axes[1].y * axes[1].y * scale.y + axes[1].z * axes[1].z * scale.z,
                        axes[2].x * axes[2].x * scale.x + axes[2].y * axes[2].y * scale.y + axes[2].z * axes[2].z * scale.z)
        }
        let scaled = scale != Vec3(1, 1, 1)
        var out: [MeshBuildPart] = []
        var positionScale: [String: Vec3] = [:]
        for (i, var part) in parts.enumerated() {
            let hasParent = !part.parent.isEmpty && names.contains(part.parent) && part.parent != part.name
            if scaled {
                let parentScale = hasParent ? local(turn(firstIndex[part.parent]!, 0)) : scale
                let own = local(turn(i, 0))
                positionScale[part.name] = parentScale
                part.position *= parentScale
                part.size *= own
                if let anchors = part.anchors {
                    part.anchors = anchors.mapValues { MeshBuildAnchor(position: $0.position * own, normal: $0.normal) }
                }
                if let bevel = part.bevel { part.bevel = bevel * mean }
                if let smooth = part.smooth { part.smooth = smooth * mean }
                part.thickness *= mean
                if var r = part.repetition {
                    r.offset *= parentScale
                    if let radius = r.radial?.radius { r.radial?.radius = radius * mean }
                    if let path = r.along?.path { r.along?.path = path.map { $0 * parentScale } }
                    if let spacing = r.along?.spacing { r.along?.spacing = spacing * mean }
                    if let spacing = r.on?.spacing { r.on?.spacing = spacing * mean }
                    part.repetition = r
                }
                if let offset = part.attach?.offset { part.attach?.offset = offset * mean }
            }
            part.name = rename(part.name)
            part.parent = hasParent ? rename(part.parent) : prefix
            if let to = part.attach?.to { part.attach?.to = renameReference(to) }
            if let target = part.repetition?.along?.part { part.repetition?.along?.part = renameReference(target) }
            if let target = part.repetition?.on?.part, !target.isEmpty { part.repetition?.on?.part = renameReference(target) }
            if let on = part.on { part.on = on.map(renameReference) }
            out.append(part)
        }
        let animations = animations.map { animation -> MeshBuildAnimation in
            var a = animation
            a.tracks = a.tracks.filter { names.contains($0.part) }.map { track in
                var t = track
                if t.property == .position, let s = positionScale[t.part] {
                    t.keys = t.keys.map { MeshBuildKey($0.time, $0.value * s) }
                }
                t.part = rename(t.part)
                return t
            }
            a.motions = a.motions.filter { names.contains($0.part) }.map { motion in
                var m = motion
                m.part = rename(m.part)
                if scaled, m.kind == .bob || m.kind == .shake, let amount = m.amount { m.amount = amount * mean }
                return m
            }
            return a
        }
        return (out, animations)
    }

    /// A path compared case-insensitively, without "Assets/" or "./".
    static func normalizedIncludePath(_ path: String) -> String {
        var p = path.trimmingCharacters(in: .whitespaces)
        if p.hasPrefix("Assets/") { p = String(p.dropFirst("Assets/".count)) }
        if p.hasPrefix("./") { p = String(p.dropFirst(2)) }
        return p.lowercased()
    }
}

extension MeshBuildIncludeLoader {
    /// A loader reading `.meshbuild` files under `assetsRoot` (the project's `Assets/` folder);
    /// `paths` maps asset ids to paths for "asset:<id>" references. `read` (default: the file's
    /// bytes) lets an importer record what it reads as dependencies.
    public static func files(root: String?, assetsRoot: URL?, paths: @escaping @Sendable (AssetID) -> String?,
                             read: (@Sendable (String) -> Data?)? = nil) -> MeshBuildIncludeLoader {
        MeshBuildIncludeLoader(root: root) { reference in
            var path = reference.trimmingCharacters(in: .whitespaces)
            if path.hasPrefix(AssetReference.scheme) {
                guard let ref = AssetReference(path), let found = paths(ref.asset) else { return nil }
                path = found
            }
            if path.hasPrefix("Assets/") { path = String(path.dropFirst("Assets/".count)) }
            guard path.lowercased().hasSuffix(".meshbuild"), !path.split(separator: "/").contains("..") else { return nil }
            let data = read.map { $0(path) } ?? assetsRoot.flatMap { try? Data(contentsOf: $0.appendingPathComponent(path)) }
            guard let data, let build = try? AssetJSON.decoder().decode(MeshBuild.self, from: data) else { return nil }
            return (path, build)
        }
    }
}

extension ImportContext {
    /// Reads included `.meshbuild` files through this context, recording each as a dependency of
    /// the asset being imported (so editing one reimports it). `root` is the path (under `Assets/`)
    /// of the build being expanded (default: the imported file's), so a build including itself is
    /// caught at once.
    public func meshBuildIncludeLoader(root: String? = nil) -> MeshBuildIncludeLoader {
        let reader = self  // copies share the dependency log
        let up = String(repeating: "../", count: max(assetPath.split(separator: "/").count - 1, 0))
        let byID = Dictionary(assetsByPath.map { ($0.value, $0.key) }, uniquingKeysWith: { a, _ in a })
        return .files(root: root ?? assetPath, assetsRoot: nil, paths: { byID[$0] },
                      read: { path in try? reader.readDependency(relativePath: up + path) })
    }

    /// Runs `body` with `MeshBuild.includeLoader` reading through this context (see
    /// `meshBuildIncludeLoader(root:)`): every expansion inside draws its includes and records
    /// the files as dependencies.
    public func withMeshBuildIncludes<T>(root: String? = nil, _ body: () throws -> T) rethrows -> T {
        try MeshBuild.$includeLoader.withValue(meshBuildIncludeLoader(root: root), operation: body)
    }
}

extension MeshBuild {
    /// `expansion()` with includes read through `context` as dependencies of the imported asset;
    /// `path` is this build's file under `Assets/` (default: the imported file).
    public func expansion(in context: ImportContext, path: String? = nil) -> MeshBuildExpansion {
        context.withMeshBuildIncludes(root: path) { expansion() }
    }
}

extension AssetDatabase {
    /// Reads included `.meshbuild` files from this project's `Assets/` folder ("asset:<id>"
    /// references through its records). `root` is the path of the build being expanded, so a
    /// build including itself is caught at once.
    public func meshBuildIncludeLoader(root: String? = nil) -> MeshBuildIncludeLoader {
        let paths: [AssetID: String]
        if let cache = meshBuildPathsCache, cache.revision == revision {
            paths = cache.paths
        } else {
            var byID: [AssetID: String] = [:]
            for (id, record) in records where record.path.lowercased().hasSuffix(".meshbuild") { byID[id] = record.path }
            meshBuildPathsCache = (revision, byID)
            paths = byID
        }
        return .files(root: root, assetsRoot: project.assetsURL, paths: { paths[$0] })
    }

    /// Runs `body` with `MeshBuild.includeLoader` reading this project's files (unless one is
    /// already set, e.g. by an importer or an enclosing call).
    public func withMeshBuildIncludes<T>(root: String? = nil, _ body: () throws -> T) rethrows -> T {
        if MeshBuild.includeLoader != nil { return try body() }
        return try MeshBuild.$includeLoader.withValue(meshBuildIncludeLoader(root: root), operation: body)
    }
}
