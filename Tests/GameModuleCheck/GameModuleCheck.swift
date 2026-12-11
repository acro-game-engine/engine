import Engine

// The smallest game module: one component and one system. CI builds it with the package and
// loads it into GameRunner (`GameRunner GameModuleCheck --check`): on Windows that checks the
// link against GameRunner.lib and the engine module DLLs (Package.swift, "Engine DLLs on
// Windows"); elsewhere, that Engine's symbols resolve against the host. Real games live in
// packages of their own (github.com/acro-game-engine/samples).

public struct CheckRiser: Component, Equatable, Sendable {
    public static let componentName = "CheckRiser"
    public var speed: Float = 1

    public init() {}
}

@_cdecl("acro_module_v1")
public func registerGameModuleCheck(_ module: UnsafeMutableRawPointer) -> Int32 {
    GameModule.register(module) { game in
        game.name = "GameModuleCheck"
        game.component(CheckRiser.self) { CheckRiser() }
        game.system("check.rise") { world, _ in
            world.queryMutating(Transform.self, CheckRiser.self) { _, transform, riser in
                transform.position.y += riser.speed
            }
        }
    }
}
