#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore
import EngineAssets

// Cages as sculpt children: the field of their smooth mesh (MeshBuildMeshSDF.swift), so they
// must be closed.

extension MeshBuildPart {
    /// The cage fields that shape it, for the sculpt cache key.
    var cageSculptKey: String {
        "|\(String(describing: points))|\(String(describing: faces))|\(String(describing: creases))|\(cageLevels)|"
            + "\(String(describing: cornerPoints))|\(String(describing: from))|\(cageWeldAxes)|\(position)|\(rotation)"
    }

    /// Why a cage can't be a sculpt child (it is open: a distance field needs an inside), nil when it can.
    var openCageSculptWarning: String? {
        guard shape == .cage else { return nil }
        var ignored: [String] = []
        guard let mesh = cageMesh(warnings: &ignored) else { return nil }
        var uses: [UInt64: Int] = [:]
        for face in mesh.cage.faces {
            for k in face.indices {
                let a = face[k], b = face[(k + 1) % face.count]
                uses[UInt64(UInt32(min(a, b))) << 32 | UInt64(UInt32(max(a, b))), default: 0] += 1
            }
        }
        let open = uses.values.filter { $0 == 1 }.count
        guard open > 0 else { return nil }
        return "an open cage (\(open) edges with one face) has no inside, so it can't be part of a sculpt; it is left out "
            + "(close it with faces, or keep it outside the sculpt)"
    }
}
