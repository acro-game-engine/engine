// Visual scripts as rollback state (Roadmap 10C): `addVisualScripts` registers the runtime with
// `World.addRollbackState`, so a rollback snapshot saves each running graph's variables, its
// nodes' outputs and states (Do Once, Flip Flop, counters), and its timers, and a restore puts
// them back. Latent nodes in flight (Delay, Wait Until, Move To) hold closures and aren't saved:
// rollback graphs keep to `On Fixed Update` logic without them (World+Deterministic.swift lists
// "vscript.fixedUpdate" as safe with that caveat).
import EngineCore
import EngineScene

extension VisualScriptRuntime: RollbackStateful {
    struct RollbackInstance {
        var variables: [String: VisualScriptValue]
        var halted: Bool
        var started: Bool
        var timers: [String: Double]
        var outputs: [[VisualScriptValue]]
        var epochs: [Int]
        var states: [[String: VisualScriptValue]]
        var results: [VisualScriptValue]?
    }

    public func saveRollbackState() -> Any {
        var saved: [Entity: RollbackInstance] = [:]
        for (entity, instance) in instances {
            saved[entity] = RollbackInstance(variables: instance.variables, halted: instance.halted, started: instance.started,
                                             timers: instance.timers, outputs: instance.main.outputs, epochs: instance.main.epochs,
                                             states: instance.main.states, results: instance.main.results)
        }
        return saved
    }

    public func restoreRollbackState(_ state: Any) {
        guard let saved = state as? [Entity: RollbackInstance] else { return }
        for (entity, instance) in instances {
            guard let value = saved[entity], value.outputs.count == instance.main.outputs.count else { continue }
            instance.variables = value.variables
            instance.halted = value.halted
            instance.started = value.started
            instance.timers = value.timers
            instance.main.outputs = value.outputs
            instance.main.epochs = value.epochs
            instance.main.states = value.states
            instance.main.results = value.results
        }
    }
}
