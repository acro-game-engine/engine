#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineScene
import EngineAssets

// The mesh build importer's game-ready sculpts (MeshBuildSculptReduce.swift): baked sculpts get
// their texture (MeshBuildBake.swift) once their low meshes are finished (looks, occlusion, edge
// wear, tangents), and sculpts get detail levels from their own decimations.

extension MeshBuildImporter {
    /// Bakes each baked sculpt's texture from its full mesh onto the finished low meshes of its
    /// parts, adds it to the import and returns it by part index. The low meshes' vertex occlusion
    /// is cleared (the texture holds the full mesh's, including the model's other parts when `ao` is on).
    static func finishBakes(_ pieces: MeshBuildSculptPieces, file: MeshBuild, build: MeshBuild, plant: MeshBuildPlant,
                            _ geometries: inout [MeshGeometry?], _ asset: inout ImportedAsset, _ namer: inout SubAssetNamer,
                            _ context: inout ImportContext) -> [Int: AssetReference] {
        var result: [Int: AssetReference] = [:]
        let baked = Set(pieces.bakes.values.flatMap(\.parts))
        for (sculpt, bake) in pieces.bakes.sorted(by: { $0.key < $1.key }) {
            // The parts' meshes as they will be drawn: tangents made now, so the bake uses the frames the renderer will.
            var lows: [Int] = []
            for i in bake.parts {
                guard var g = geometries[i], !g.indices.isEmpty else { continue }
                if !g.hasTangents { g.generateTangents() }
                geometries[i] = g
                lows.append(i)
            }
            guard !lows.isEmpty else { continue }
            // The full mesh's occlusion: alone, or among the model's other parts at rest when the file's `ao` is on.
            let place = plant.placements[sculpt]
            var placed = [MeshBuildAO.Placed(geometry: bake.high, rotation: place.rotation, translation: place.translation,
                                             wear: build.parts[sculpt].wear ?? 0)]
            var extent: Float
            if file.ao ?? false {
                for (i, g) in geometries.enumerated() where !baked.contains(i) && !pieces.layers.contains(i) && i != sculpt {
                    guard let g, !g.indices.isEmpty else { continue }
                    placed.append(MeshBuildAO.Placed(geometry: g, rotation: plant.placements[i].rotation,
                                                     translation: plant.placements[i].translation, wear: build.parts[i].wear ?? 0))
                }
                let e = plant.hi - plant.lo
                extent = max(e.x, e.y, e.z, 0.01)
            } else {
                let e = bake.high.bounds.halfExtent * 2
                extent = max(e.x, e.y, e.z, 0.01)
            }
            let occlusion = MeshBuildAO.bake(placed, scale: MeshBuildAO.Scale(extent: extent))[0]
            let image = MeshBuildSurfaceBaker.bake(low: lows.map { geometries[$0]! }, high: bake.high, occlusion: occlusion,
                                                   size: bake.textureSize, rayDistance: bake.rayDistance)
            let name = "\(build.parts[sculpt].name) baked"
            let id = namer.id(kind: "texture", name: name, index: sculpt)
            asset.add(id, name: name, .texture(TextureAsset(image: image, isSRGB: false)))
            let reference = context.reference(id)
            for i in lows {
                // The texture's occlusion replaces the vertices' (|tangent.w| back to 1, the sign kept).
                for v in geometries[i]!.vertices.indices {
                    let w = geometries[i]!.vertices[v].tangent.w
                    geometries[i]!.vertices[v].tangent.w = w < 0 ? -1 : 1
                }
                result[i] = reference
            }
        }
        return result
    }

    /// Part `i`'s sculpt mesh at a detail level (`level`, from `MeshBuildSculptPieces.levelMeshes`),
    /// finished like its full-detail mesh `full`: look UVs (not on baked meshes, whose UVs are the
    /// atlas's), occlusion and blend paint copied from `full`'s vertices, edge wear. nil: draws nothing.
    static func finishedSculptLevel(_ level: MeshGeometry, full: MeshGeometry, part: MeshBuildPart, lookPart: MeshBuildPart,
                                    baked: Bool, layer: Bool, edgesFrom: MeshGeometry? = nil) -> MeshGeometry? {
        guard !level.indices.isEmpty else { return nil }
        var g = level
        if !baked, lookPart.resolvedLook != nil, lookPart.material.trimmingCharacters(in: .whitespaces).isEmpty {
            g = lookPart.applyingLookUVs(to: g)
        }
        // Paint: the level's vertices are full-detail ones, so the finished paint is found by position.
        if g.paint != nil {
            if let paint = full.paint {
                var byPosition: [SIMD3<UInt32>: VertexPaint] = [:]
                for (v, p) in zip(full.vertices, paint) {
                    byPosition[SIMD3(v.position.x.bitPattern, v.position.y.bitPattern, v.position.z.bitPattern)] = p
                }
                g.paint = g.vertices.map { v in
                    byPosition[SIMD3(v.position.x.bitPattern, v.position.y.bitPattern, v.position.z.bitPattern)] ?? .none
                }
            } else {
                g.paint = nil
            }
        }
        MeshBuildLOD.transferOcclusion(from: full, to: &g)
        if !layer, wearsEdges(part), let look = part.resolvedLook { MeshBuildEdgeWear.apply(to: &g, wear: part.wear ?? 0, look: look, edgesFrom: edgesFrom ?? full) }
        if baked, !g.hasTangents { g.generateTangents() }
        return g
    }
}
