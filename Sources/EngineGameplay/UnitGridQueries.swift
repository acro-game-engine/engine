// Queries of the unit grid (EngineScene's UnitGrid.swift), which this module fills with the
// entities that have `Health`.
import EngineCore
import EngineScene

extension World {
    /// The units (entities with `Health`, dead ones too) within about `radius` meters of `point`
    /// on the XZ plane, sorted by entity index, from the unit grid (`unitGrid`): a superset
    /// (positions as of the grid's build, `slack` further), so test exact distances on live
    /// positions. `playersOnly`: only units `isPlayerUnit` counted as players when it was built.
    public func unitsNear(_ point: Vec3, radius: Float, playersOnly: Bool = false) -> [Entity] {
        unitGrid.rebuildIfNeeded(self) {
            var units: [(entity: Entity, position: Vec3, isPlayer: Bool)] = []
            // Another zone server's units, mirrored read-only (ACRO_NEEDS 16), aren't units here: mobs
            // don't aggro on them, area effects and tab targeting skip them.
            let mirrors = count(of: ZoneMirror.self) > 0
            query(Health.self) { entity, _ in
                if mirrors, has(ZoneMirror.self, for: entity) { return }
                units.append((entity, abilityPosition(entity), isPlayerUnit(entity)))
            }
            return units
        }
        return unitGrid.units(near: point, radius: radius, playersOnly: playersOnly)
    }
}
