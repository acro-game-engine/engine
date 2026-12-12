# Entities, components, and systems

Store game state as components on entities, and update it with systems.

## Overview

A ``World`` holds entities and their components. An ``Entity`` is an identifier; a ``Component`` is a plain Swift value attached to it, such as a ``Transform`` or a ``MeshRenderer``. Systems are functions that run every frame and update the components they query.

## Define a component

A component is a `Codable` value type. Give it a stable ``Component/componentName`` so scene files keep loading after you rename the type:

```swift
import Engine

struct Spinner: Component, Equatable, Sendable {
    static let componentName = "Spinner"

    var speed: Float = 1  // radians per second
}
```

## Spawn entities

``World/spawn(_:)`` creates an entity with any number of components:

```swift
let world = World()
let entity = world.spawn(Transform(), Spinner(speed: 2))
```

Use ``World/add(_:to:)``, ``World/remove(_:from:)``, and ``World/get(_:for:)`` to change or read an entity's components later, and ``World/despawn(_:)`` to remove it.

## Query components

``World/query(_:_:)`` visits every entity that has the given components. ``World/queryMutating(_:_:)`` passes them `inout` and writes changes back:

```swift
world.queryMutating(Transform.self, Spinner.self) { _, transform, spinner in
    // Update transform using spinner.speed and world.time.delta.
}
```

Structural changes made during a query, such as spawning or despawning entities, are deferred until the query finishes.

## Add systems

Register a system with ``World/addSystem(_:stage:access:before:after:_:)``. Each system runs in a ``SystemStage``:

- ``SystemStage/fixedUpdate`` runs zero or more times per frame at a fixed timestep, for physics and frame-rate-independent gameplay.
- ``SystemStage/update`` runs once per frame. It's the default.
- ``SystemStage/lateUpdate`` runs after `update`, for work such as cameras following targets. Transform propagation runs right after it.
- ``SystemStage/renderPrep`` runs after transform propagation, to gather what the renderer needs.

`before` and `after` order a system relative to others in the same stage, by name. ``World/time`` gives the stage's ``WorldTime``, including the time step in ``WorldTime/delta``.

```swift
world.addSystem("game.spin") { world in
    let dt = world.time.delta
    world.queryMutating(Transform.self, Spinner.self) { _, transform, spinner in
        // Rotate by spinner.speed * dt.
    }
}
```

### Run systems in parallel

A system can declare what it reads and writes with a ``SystemAccess``. Within a stage, declared systems that don't conflict (neither writes what the other reads or writes) run at the same time on ``World/jobs``; systems that conflict keep their registration order, and a system without a declaration runs alone, where it was registered:

```swift
world.addSystem("game.spin", access: .components(reads: [Spinner.self], writes: [Transform.self])) { world in
    // As above.
}
```

A declared system must only touch what it lists. While it runs beside others, its structural changes (`despawn`, `remove`, adding a new component) wait for the end of its level, and `spawn`, `setParent` and giving an entity a new id stop the program, so leave systems that do those undeclared. ``World/systemLevels(in:)`` lists the levels a stage runs in. The results don't depend on the number of threads.

In a game module, register systems with ``GameModule``'s `system` method instead; the editor then runs them in play mode.

## Write a script

For behavior that belongs to one kind of entity, a ``Script`` is simpler than a component plus a system: one struct holds the inspector's fields and an `update` that runs every frame for each entity that has it.

```swift
public struct Spinner: Script, Equatable, Sendable {
    public static let componentName = "Spinner"
    public var speed: Float = 0.5  // turns per second

    public init() {}

    public mutating func update(_ context: ScriptContext) {
        let turn = Quat(angle: speed * 2 * .pi * context.dt, axis: Vec3(0, 1, 0))
        context.transform.rotation = turn * context.transform.rotation
    }
}
```

Register it in the game module's entry point with `game.script(Spinner.self)`. The editor's New Script (`script.new`) writes this template and adds the registration for you. ``ScriptContext`` gives the entity, its transform, its other components (`get` / `modify`), `dt`, `time`, `input` and `log`. Use a system instead when the code works across several component types or needs a specific order.
