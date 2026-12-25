#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

/// Whether a scene is made in 2D, 2D or 3D isometric, or 3D. It says how the scene is worked on, not what it can
/// hold: a 2D scene lies in the XY plane (x right, y up, -z away), so the editor looks at it
/// straight on without perspective and gives it orthographic cameras. Games render through
/// their `Camera` either way. A 2D isometric scene is a 2D one (flat sprites and tilemaps, seen
/// straight on) laid out in diamond cells; a 3D isometric scene stands on the ground (the XZ plane) like a 3D
/// one, seen without perspective from a fixed angle.
public enum SceneMode: String, Codable, Sendable, CaseIterable {
    case twoD = "2d"
    /// Flat art drawn at an isometric angle, on a grid of diamonds in the XY plane.
    case isometric2D = "isometric2d"
    /// 3D objects seen from the isometric angle.
    case isometric = "isometric"
    case threeD = "3d"

    /// The scene lies in the XY plane and is seen straight on (2D and 2D isometric).
    public var isPlanar: Bool { self == .twoD || self == .isometric2D }

    /// A diamond of a 2D isometric scene's grid, across and down: the size of an isometric
    /// tilemap's cells at its default scale. One is centered on the origin.
    public static let isometricCell = Vec2(1, 0.5)

    /// The center of the diamond (`cell` across and down, one centered on the origin) that `point` is in.
    public static func isometricCellCenter(at point: Vec2, cell: Vec2 = isometricCell) -> Vec2 {
        let a = point.x / cell.x, b = point.y / cell.y
        let u = (a + b).rounded(), v = (a - b).rounded()
        return Vec2((u + v) / 2 * cell.x, (u - v) / 2 * cell.y)
    }

    /// The direction 3D isometric cameras look in: down and across, at the same angle to all three axes.
    public static let isometricForward = normalize(Vec3(-1, -1, -1))

    /// "2D", "2D Isometric", "3D Isometric" or "3D".
    public var title: String {
        switch self {
        case .twoD: "2D"
        case .isometric2D: "2D Isometric"
        case .isometric: "3D Isometric"
        case .threeD: "3D"
        }
    }

    /// The mode saved in the scene file `data`: 3D when it says none, or isn't readable.
    public init(sceneFile data: Data) {
        struct Header: Decodable { var mode: SceneMode? }
        self = (try? JSONDecoder().decode(Header.self, from: data))?.mode ?? .threeD
    }
}

/// Changes `World.sceneMode` as an undo step.
public struct SetSceneModeCommand: UndoCommand {
    public var mode: SceneMode
    private var previous: SceneMode?

    public init(_ mode: SceneMode) { self.mode = mode }

    public var label: String { "Make Scene \(mode.title)" }

    public mutating func perform(in world: World) throws {
        previous = world.sceneMode
        world.sceneMode = mode
    }

    public mutating func revert(in world: World) throws {
        if let previous { world.sceneMode = previous }
    }
}
