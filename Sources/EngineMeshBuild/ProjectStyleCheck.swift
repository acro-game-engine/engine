#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineGameplay
import EnginePhysics
import EngineScene
import EngineAssets

// The project style check (Roadmap 9C; the style is in EngineAssets' ProjectStyle.swift): reads
// every builder file the style covers and reports the values it changes, with severity and the
// fix, and makes the fixed files (`styleFixes`), which `style.apply` writes as one undo step. A
// fix is written into the file's JSON at the issue's path, so the rest of the file stays as it is.
// It lives here, beside the Mesh Builder, because procedural textures are one of the file types.

extension ProceduralTexture: ProjectStyled {
    /// The generator's colors.
    public mutating func visitStyle(_ visitor: inout StyleVisitor) {
        visitor.color(&colorA, at: ["colorA"])
        visitor.color(&colorB, at: ["colorB"])
        visitor.color(&colorC, at: ["colorC"])
    }
}

/// The builder file types the project style covers, by importer name.
public enum ProjectStyleKinds {
    /// Importer name → the file's type.
    public static let types: [String: any ProjectStyled.Type] = [
        BuiltInImporterName.meshBuild: MeshBuild.self, "material": MaterialAsset.self, BuiltInImporterName.character: CharacterBuild.self,
        BuiltInImporterName.groom: GroomBuild.self, "cloth": ClothProfile.self, "sprite": PixelSprite.self, "tilemap": Tilemap.self,
        BuiltInImporterName.terrain: Terrain.self, "water": WaterProfile.self, "weather": WeatherProfile.self,
        BuiltInImporterName.pathBuild: PathBuild.self, "proctex": ProceduralTexture.self,
    ]

    /// The issues `style` finds in `data`, a file of the importer `importer` at `asset` (nil:
    /// not a styled type, or unreadable).
    public static func issues(in data: Data, importer: String, asset: String, style: ProjectStyle,
                              textureSize: ((String) -> SIMD2<Int>?)? = nil) -> [StyleIssue]? {
        guard let type = types[importer] else { return nil }
        return issues(type, data, asset: asset, style: style, textureSize: textureSize)
    }

    private static func issues<T: ProjectStyled>(_ type: T.Type, _ data: Data, asset: String, style: ProjectStyle,
                                                 textureSize: ((String) -> SIMD2<Int>?)?) -> [StyleIssue]? {
        (try? T.decodeForStyle(data))?.styleIssues(style, asset: asset, textureSize: textureSize)
    }

    /// `data` (a JSON file) with every issue's fix written at its path; nil when nothing changes.
    public static func fixed(_ data: Data, issues: [StyleIssue]) -> Data? {
        guard !issues.isEmpty, var json = try? AssetJSON.decoder().decode(JSONValue.self, from: data) else { return nil }
        for issue in issues { json = issue.path.setting(issue.fix, in: json) }
        guard let result = try? AssetJSON.encode(json), result != data else { return nil }
        return result
    }
}

/// What the style check found.
public struct StyleReport: Codable, Equatable, Sendable {
    /// Styled files checked.
    public var checked: Int
    /// Files the style's `exclude` skipped.
    public var excluded: [String]
    public var issues: [StyleIssue]
    /// Issues by severity name.
    public var counts: [String: Int]
    /// "3 assets don't match the project style: 2 warnings, 4 infos" or "every asset matches".
    public var summary: String

    public init(checked: Int, excluded: [String], issues: [StyleIssue]) {
        self.checked = checked
        self.excluded = excluded
        self.issues = issues
        var counts: [String: Int] = [:]
        for issue in issues { counts[issue.severity.rawValue, default: 0] += 1 }
        self.counts = counts
        let assets = Set(issues.map(\.asset)).count
        if issues.isEmpty {
            summary = checked == 0 ? "no styled assets" : "all \(checked) styled assets match the project style"
        } else {
            let parts = StyleIssue.Severity.allCases.reversed().compactMap { severity in
                counts[severity.rawValue].map { "\($0) \(severity.rawValue)\($0 == 1 ? "" : "s")" }
            }
            summary = "\(assets) of \(checked) styled asset\(checked == 1 ? "" : "s") \(assets == 1 ? "doesn't" : "don't") match the project style: "
                + parts.joined(separator: ", ")
        }
    }
}

/// One file's fix (`AssetDatabase.styleFixes`).
public struct StyleFix: Sendable {
    public var id: AssetID
    public var path: String
    public var old: Data
    public var new: Data
    public var issues: [StyleIssue]
}

extension AssetDatabase {
    /// The styled files: `paths` (under `Assets/`), or every file of a styled type.
    private func styledRecords(_ paths: [String]?) -> [AssetRecord] {
        let records = paths.map {
            $0.compactMap { path in id(forPath: path.hasPrefix("Assets/") ? String(path.dropFirst("Assets/".count)) : path).flatMap(record) }
        } ?? allRecords
        return records.filter { $0.importer.map { ProjectStyleKinds.types[$0] != nil } ?? false }
    }

    /// Checks `paths` (under `Assets/`; nil: every styled file) against `style` (nil: the
    /// project's). With no style, the report is empty.
    public func styleCheck(paths: [String]? = nil, style: ProjectStyle? = nil) -> StyleReport {
        guard let style = style ?? projectStyle() else { return StyleReport(checked: 0, excluded: [], issues: []) }
        var issues: [StyleIssue] = []
        var excluded: [String] = []
        var checked = 0
        for record in styledRecords(paths) {
            if style.excludes(record.path) {
                excluded.append(record.path)
                continue
            }
            guard let importer = record.importer, let data = try? fileData(of: record.id),
                  let found = ProjectStyleKinds.issues(in: data, importer: importer, asset: record.path, style: style,
                                                       textureSize: { [unowned self] in styleTextureSize($0, from: record.path) }) else { continue }
            checked += 1
            issues += found
        }
        issues.sort { $0.severity != $1.severity ? $0.severity > $1.severity : $0.asset != $1.asset ? $0.asset < $1.asset : $0.field < $1.field }
        return StyleReport(checked: checked, excluded: excluded, issues: issues)
    }

    /// The fixed contents of every file in `paths` (nil: all) that doesn't match `style` (nil: the
    /// project's), with the issues fixed. `rules`: only these rules (nil: all). Nothing is written.
    public func styleFixes(paths: [String]? = nil, style: ProjectStyle? = nil, rules: Set<StyleIssue.Rule>? = nil) -> [StyleFix] {
        let report = styleCheck(paths: paths, style: style)
        let byAsset = Dictionary(grouping: report.issues.filter { rules?.contains($0.rule) ?? true }, by: \.asset)
        return byAsset.keys.sorted().compactMap { path in
            guard let id = id(forPath: path), let old = try? fileData(of: id),
                  let new = ProjectStyleKinds.fixed(old, issues: byAsset[path]!) else { return nil }
            return StyleFix(id: id, path: path, old: old, new: new, issues: byAsset[path]!)
        }
    }

    /// The pixel size of a texture a styled file names (an image or `.proctex`, by path under
    /// `Assets/`, relative to `owner`'s folder, or "asset:<id>").
    func styleTextureSize(_ value: String, from owner: String) -> SIMD2<Int>? {
        let value = value.trimmingCharacters(in: .whitespaces)
        var id: AssetID?
        if value.hasPrefix(AssetReference.scheme) {
            id = AssetReference(value)?.asset
        } else {
            let path = value.hasPrefix("Assets/") ? String(value.dropFirst("Assets/".count)) : value
            let folder = owner.split(separator: "/").dropLast().joined(separator: "/")
            id = self.id(forPath: path) ?? (folder.isEmpty ? nil : self.id(forPath: folder + "/" + path))
        }
        guard let id, let record = record(id), let data = try? fileData(of: id) else { return nil }
        if record.importer == "proctex" {
            return (try? AssetJSON.decoder().decode(ProceduralTexture.self, from: data)).map { SIMD2($0.width, $0.height) }
        }
        return (try? ImageDecoder.size(of: data)).map { SIMD2($0.width, $0.height) }
    }
}
