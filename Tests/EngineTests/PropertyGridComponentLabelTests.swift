import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EngineAssets
@testable import EngineUI

// Vector fields whose components aren't axes (`FieldHints.componentLabels`): a random range's
// Min / Max, a strand's Root / Tip. The property grid names them instead of X / Y.

private struct PropertyGridComponentLabelTestsRanges: Component, Equatable {
    static let componentName = "PropertyGridComponentLabelTests.Ranges"
    static var fieldHints: [String: FieldHints] { ["lifetime": .minMax(step: 0.05), "offset": FieldHints()] }
    var lifetime = Vec2(1, 2)
    var offset = Vec2(0, 0)
}

@MainActor @Suite struct PropertyGridComponentLabelTests {
    @Test func rangesShowMinAndMax() throws {
        let world = World()
        let e = world.spawn(PropertyGridComponentLabelTestsRanges())
        let grid = PropertyGrid(world: world)
        grid.entity = e
        func vector(_ field: String) throws -> VectorField {
            try #require(grid.descendant(named: "\(PropertyGridComponentLabelTestsRanges.componentName).\(field)") as? VectorField)
        }
        let lifetime = try vector("lifetime"), offset = try vector("offset")
        #expect(lifetime.fields.map(\.prefix) == ["Min", "Max"])
        #expect(lifetime.fields.allSatisfy { $0.prefixAxis == nil }, "labels aren't axis-colored")
        #expect(lifetime.step == 0.05)
        #expect(offset.fields.map(\.prefix) == ["X", "Y"] && offset.fields.map(\.prefixAxis) == [0, 1])
    }

    @Test func particleRangesAreLabelled() {
        for key in ["lifetime", "speed", "size"] {
            #expect(ParticleEmitter.fieldHints[key]?.componentLabels == ["Min", "Max"], "ParticleEmitter.\(key)")
            #expect(VFXEmitter.fieldHints[key]?.componentLabels == ["Min", "Max"], "VFXEmitter.\(key)")
        }
        #expect(GroomBuild.fieldHints["thickness"]?.componentLabels == ["Root", "Tip"])
    }
}
