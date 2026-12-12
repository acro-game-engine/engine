import Foundation
import Testing
@testable import Engine
@testable import EngineCore
@testable import EngineScene
@testable import EnginePhysics
@testable import EngineAssets
@testable import EngineNet
@testable import EngineGameplay

// Weapons and projectiles (Roadmap 6B): the `.weapon` format, the deterministic runtime (fire
// modes, recoil and spread, ammo and reloads), hits through the damage system, physics
// projectiles with continuous collision, weapons as inventory items, Visual Script nodes and
// server-authoritative firing with prediction and lag compensation.
// EngineGameplay/Weapons, Engine/Gameplay/WeaponSystem.swift, EngineNet/Net/WeaponNet.swift.

@MainActor
@Suite struct Weapons6BTests {
    init() { GameplayComponents.register() }

    /// Steps a runtime `seconds` at 60 fps with the trigger as `held`, collecting its shots.
    private func run(_ runtime: inout WeaponRuntime, _ d: WeaponDefinition, seconds: Float, held: Bool, reserve: inout Int) -> [WeaponRuntimeEvent] {
        runtime.setTrigger(held)
        var events: [WeaponRuntimeEvent] = []
        for _ in 0..<Int((seconds * 60).rounded()) { events += runtime.step(d, dt: 1 / 60, reserve: &reserve) }
        return events
    }

    private func shots(_ events: [WeaponRuntimeEvent]) -> [WeaponShotPlan] {
        events.compactMap { if case .shot(let plan) = $0 { plan } else { nil } }
    }

    // MARK: Format

    @Test func weapon6BFilesDecodeWithEveryKeyOptionalAndReportProblems() throws {
        let empty = try WeaponDefinition.decode(Data("{}".utf8))
        #expect(empty == WeaponDefinition())
        #expect(empty.problems().isEmpty)
        let rifle = try WeaponDefinition.decode(Data(#"{"fireMode": "auto", "fireRate": 600, "ammo": {"magazine": 30}, "recoil": {"pattern": [[1, 0], [1.2, 0.3]]}}"#.utf8))
        #expect(rifle.fireMode == .auto && rifle.shotInterval == 0.1 && rifle.ammo.magazine == 30 && rifle.ammo.reloadTime == 1.6)
        #expect(rifle.recoil.pattern == [Vec2(1, 0), Vec2(1.2, 0.3)])
        // Round trip: only what differs from the defaults is written, and it reads back the same.
        for (key, example) in WeaponExamples.all {
            #expect(try WeaponDefinition.decode(example.fileData()) == example, "\(key) round-trips")
            #expect(example.problems().isEmpty, "\(key): \(example.problems())")
        }
        var bad = WeaponDefinition(fireMode: .burst, fireRate: 0, burst: WeaponBurst(count: 1), pellets: 0)
        bad.spread = WeaponSpread(base: 3, max: 1)
        bad.effects.fire = "VFX/Flash.vfx"
        let problems = bad.problems(exists: { _ in false })
        #expect(problems.contains { $0.hasPrefix("fireRate") })
        #expect(problems.contains { $0.hasPrefix("pellets") })
        #expect(problems.contains { $0.hasPrefix("a burst of 1") })
        #expect(problems.contains { $0.hasPrefix("spread.max") })
        #expect(problems.contains { $0.contains("is a visual effect, not a sound") })
        #expect(problems.contains { $0 == "effects.fire: no asset 'VFX/Flash.vfx'" })
    }

    // MARK: Runtime

    @Test func recoil6BAndSpreadAreDeterministicFromTheSeed() {
        // An exact pattern (no random sideways kick): each shot of a string kicks by its entry,
        // past the end the last `loop` entries repeat, and the spread blooms by perShot to max.
        var d = WeaponDefinition(fireMode: .auto, fireRate: 600, ammo: WeaponAmmo(magazine: 100))
        d.recoil = WeaponRecoil(pattern: [Vec2(1, 0), Vec2(1, 0.5), Vec2(0.5, -0.5), Vec2(0.25, 0.25)], loop: 2, vertical: 0, horizontal: 0,
                                recovery: 10, recoveryDelay: 0.2, resetTime: 0.3)
        d.spread = WeaponSpread(base: 0.5, perShot: 0.4, max: 2, recovery: 0)
        var reserve = -1
        var runtime = WeaponRuntime(definition: d, seed: 42)
        let fired = shots(run(&runtime, d, seconds: 0.6, held: true, reserve: &reserve))
        #expect(fired.count == 6, "600 rpm for 0.6 s at 60 fps (the first on the press): \(fired.count)")
        #expect(fired.map(\.kick) == [Vec2(1, 0), Vec2(1, 0.5), Vec2(0.5, -0.5), Vec2(0.25, 0.25), Vec2(0.5, -0.5), Vec2(0.25, 0.25)])
        #expect(fired.map(\.index) == [0, 1, 2, 3, 4, 5])
        for (cone, expected) in zip(fired.map(\.cone), [0.5, 0.9, 1.3, 1.7, 2, 2] as [Float]) { #expect(abs(cone - expected) < 1e-5, "\(fired.map(\.cone))") }
        // The recoil a shot fires with is the sum of the kicks before it.
        #expect(fired[3].recoil == Vec2(2.5, 0))
        // Released: the aim settles back after the delay, the spread recovers, the string resets.
        d.spread.recovery = 5
        _ = run(&runtime, d, seconds: 1, held: false, reserve: &reserve)
        #expect(runtime.recoil == .zero && runtime.spread == d.spread.base)
        let next = shots(run(&runtime, d, seconds: 1 / 60, held: true, reserve: &reserve))
        #expect(next.first?.index == 0 && next.first?.kick == Vec2(1, 0), "a new string starts the pattern over")

        // Seeded randomness: the sideways kick and the pellets in the cone are the same for the
        // same seed and the same presses, different for another seed, and inside the cone.
        var shotgun = WeaponExamples.shotgun
        shotgun.spread.pattern = []
        shotgun.recoil.horizontal = 1
        func pattern(seed: UInt64) -> [WeaponShotPlan] {
            var r = WeaponRuntime(definition: shotgun, seed: seed)
            var ammo = -1
            var plans: [WeaponShotPlan] = []
            for _ in 0..<3 {
                plans += shots(run(&r, shotgun, seconds: 1, held: true, reserve: &ammo))
                _ = run(&r, shotgun, seconds: 0.1, held: false, reserve: &ammo)
            }
            return plans
        }
        let a = pattern(seed: 7), b = pattern(seed: 7), c = pattern(seed: 8)
        #expect(a.count == 3 && a == b, "the same seed fires the same pattern")
        #expect(a != c, "another seed scatters differently")
        for plan in a {
            #expect(plan.pellets.count == 8)
            for pellet in plan.pellets { #expect((pellet * pellet).sum().squareRoot() <= plan.cone + 1e-4) }
            #expect(abs(plan.kick.y - 0.5) <= shotgun.recoil.horizontal + 1e-5, "the pattern's 0.5 right, ± horizontal")
        }
        // A fixed pattern lands exactly on its offsets (scaled by the cone over the base).
        var r = WeaponRuntime(definition: WeaponExamples.shotgun, seed: 1)
        var ammo = -1
        let plan = shots(run(&r, WeaponExamples.shotgun, seconds: 1 / 60, held: true, reserve: &ammo)).first
        #expect(plan?.pellets == WeaponExamples.shotgun.spread.pattern)
        // Directions: an offset turns the aim up and right by those degrees.
        let up = WeaponRuntime.direction(Vec3(0, 0, -1), offset: Vec2(10, 0))
        #expect(abs(WeaponRuntime.angle(up, Vec3(0, 0, -1)) - 10) < 1e-3 && up.y > 0)
        let right = WeaponRuntime.direction(Vec3(0, 0, -1), offset: Vec2(0, 5))
        #expect(abs(WeaponRuntime.angle(right, Vec3(0, 0, -1)) - 5) < 1e-3 && right.x > 0)
    }

    @Test func fireModes6BSemiBurstAutoAndCharge() {
        var reserve = -1
        // Semi: one shot per press, no faster than the fire rate.
        let semi = WeaponDefinition(fireMode: .semi, fireRate: 120, ammo: WeaponAmmo(magazine: 50))
        var r = WeaponRuntime(definition: semi)
        #expect(shots(run(&r, semi, seconds: 1, held: true, reserve: &reserve)).count == 1, "holding fires once")
        _ = run(&r, semi, seconds: 1 / 60, held: false, reserve: &reserve)
        #expect(shots(run(&r, semi, seconds: 1 / 60, held: true, reserve: &reserve)).count == 1)
        _ = run(&r, semi, seconds: 1 / 60, held: false, reserve: &reserve)
        #expect(shots(run(&r, semi, seconds: 1 / 60, held: true, reserve: &reserve)).isEmpty, "0.5 s between shots at 120 rpm")
        // Burst: three rounds per press, `interval` apart.
        let burst = WeaponExamples.burstRifle
        r = WeaponRuntime(definition: burst)
        let fired = shots(run(&r, burst, seconds: 0.25, held: true, reserve: &reserve))
        #expect(fired.count == 3)
        #expect(r.loaded == burst.ammo.magazine - 3)
        // Auto: the fire rate while held.
        let auto = WeaponDefinition(fireMode: .auto, fireRate: 900, ammo: WeaponAmmo(magazine: 100))
        r = WeaponRuntime(definition: auto)
        #expect(shots(run(&r, auto, seconds: 1, held: true, reserve: &reserve)).count == 15)
        // Charge: fires on release at the charge reached; a release below the minimum fires nothing.
        let bow = WeaponExamples.bow
        r = WeaponRuntime(definition: bow)
        var events = run(&r, bow, seconds: 0.1, held: true, reserve: &reserve)
        #expect(events.contains(.chargeStarted))
        events = run(&r, bow, seconds: 1 / 60, held: false, reserve: &reserve)
        #expect(shots(events).isEmpty, "released under charge.minimum")
        _ = run(&r, bow, seconds: 1, held: false, reserve: &reserve)
        _ = run(&r, bow, seconds: 0.5, held: true, reserve: &reserve)
        let arrow = shots(run(&r, bow, seconds: 1 / 60, held: false, reserve: &reserve)).first
        #expect(arrow != nil && abs((arrow?.charge ?? 0) - 0.5 / 0.9) < 0.05, "\(arrow?.charge ?? 0)")
    }

    @Test func ammo6BEmptiesReloadsFromTheReserveAndShellsLoadOneByOne() {
        let pistol = WeaponDefinition(fireMode: .auto, fireRate: 600, ammo: WeaponAmmo(magazine: 5, reloadTime: 1))
        var reserve = 7
        var r = WeaponRuntime(definition: pistol)
        var events = run(&r, pistol, seconds: 0.6, held: true, reserve: &reserve)
        #expect(shots(events).count == 5 && r.loaded == 0)
        #expect(events.contains(.reloadStarted), "an empty magazine reloads by itself")
        events = run(&r, pistol, seconds: 1.05, held: false, reserve: &reserve)
        #expect(events.contains(.reloaded(rounds: 5, finished: true)) && r.loaded == 5 && reserve == 2)
        _ = run(&r, pistol, seconds: 0.6, held: true, reserve: &reserve)
        _ = run(&r, pistol, seconds: 1.1, held: false, reserve: &reserve)
        #expect(r.loaded == 2 && reserve == 0, "the last two rounds")
        _ = run(&r, pistol, seconds: 0.5, held: true, reserve: &reserve)
        events = run(&r, pistol, seconds: 0.2, held: true, reserve: &reserve)
        #expect(!r.reloading && r.loaded == 0)
        _ = run(&r, pistol, seconds: 1 / 60, held: false, reserve: &reserve)
        events = run(&r, pistol, seconds: 1 / 60, held: true, reserve: &reserve)
        #expect(events == [.empty], "nothing left: one click per press")

        // Shells: one per reloadTime; firing with a shell in stops the reload.
        let shotgun = WeaponExamples.shotgun
        var shells = 10
        r = WeaponRuntime(definition: shotgun, loaded: 0)
        let started = r.startReload(shotgun, reserve: shells)
        #expect(started)
        events = run(&r, shotgun, seconds: 1.2, held: false, reserve: &shells)
        #expect(r.loaded == 2 && shells == 8 && r.reloading)
        events = run(&r, shotgun, seconds: 1 / 60, held: true, reserve: &shells)
        #expect(!r.reloading && shots(events).count == 1 && r.loaded == 1)
    }

    // MARK: World

    /// A target with a body and a head hurtbox `distance` m down -Z, a shooter at the origin.
    private func range(_ world: World, distance: Float = 10, weapon: WeaponDefinition) -> (shooter: Entity, target: Entity) {
        world.weapons.register(weapon, as: "Weapons/Test.weapon")
        let shooter = world.spawn(Transform(), Name("Weapons6B.Shooter"), Health(max: 100, team: "players"), Weapon(weapon: "Weapons/Test.weapon"))
        let target = world.spawn(Transform(position: Vec3(0, 0, -distance)), Name("Weapons6B.Target"), Health(max: 200, team: "targets"),
                                 Hurtbox(shape: .capsule(from: Vec3(0, 0.3, 0), to: Vec3(0, 1.3, 0), radius: 0.3), region: "body"))
        let head = world.spawn(Transform(position: Vec3(0, 1.65, 0)), Name("head"), Hurtbox(shape: .sphere(radius: 0.15), region: "head", multiplier: 2))
        _ = world.setParent(head, to: target)
        return (shooter, target)
    }

    @Test func hitscan6BDamagesThroughTheDamageSystemWithHeadShotsAndFalloff() throws {
        let world = World()
        var pistol = WeaponDefinition(fireMode: .semi, fireRate: 600, damage: WeaponDamage(amount: 20, falloffStart: 5, falloffEnd: 25, falloffMin: 0.5),
                                      ammo: WeaponAmmo(magazine: 10))
        pistol.spread = WeaponSpread(base: 0, perShot: 0, max: 0)
        pistol.recoil = WeaponRecoil(vertical: 0, horizontal: 0)
        let (shooter, target) = range(world, distance: 15, weapon: pistol)
        let eye = Vec3(0, 1.65, 0)
        // Body: 20 × falloff at 15 m (halfway from 5 to 25: 0.75) = 15.
        var result = world.fireWeapon(shooter, origin: eye, direction: Vec3(0, 0.8 - 1.65, -15))
        #expect(result.succeeded && result.hits.first?.kind == .hit && result.hits.first?.region == "body")
        #expect(abs((world.get(Health.self, for: target)?.current ?? 0) - 185) < 0.2, "\(world.get(Health.self, for: target)?.current ?? 0)")
        #expect(world.combat.events.last?.hitbox == pistol.displayName, "logged by World.applyDamage")
        // The head (×2) wins over the body capsule around it.
        world.weapons.runtimes[shooter]?.cooldown = 0
        result = world.fireWeapon(shooter, origin: eye, direction: Vec3(0, 0, -1))
        #expect(result.hits.first?.region == "head")
        #expect(abs((world.get(Health.self, for: target)?.current ?? 0) - 155) < 0.4)
        // Teammates and the shooter itself aren't hit; a miss uses a round all the same.
        world.weapons.runtimes[shooter]?.cooldown = 0
        result = world.fireWeapon(shooter, origin: eye, direction: Vec3(0, 1, 0))
        #expect(result.succeeded && result.hits.isEmpty && world.weaponStatus(of: shooter)?.loaded == 7)
        // The event log has every shot.
        #expect(world.weapons.events.filter { $0.kind == .fired }.count == 3)
        // A cooldown that hasn't run out refuses the shot.
        #expect(world.fireWeapon(shooter).failure == .cooldown)
    }

    @Test func projectile6BAtHighSpeedStopsAtAThinWallWithContinuousCollision() throws {
        let world = World()
        let physics = PhysicsWorld()
        world.addPhysics(physics)
        let gameplay = world.addGameplay(input: nil, physics: { physics })
        // A rail slug at 600 m/s moves 10 m per 60 Hz step: far more than the 5 cm wall it must stop at.
        var slug = WeaponDefinition(fireMode: .semi, fireRate: 60, delivery: .projectile, damage: WeaponDamage(amount: 50),
                                    projectile: WeaponProjectileSettings(speed: 600, gravity: 0, radius: 0.05, mass: 0.02, lifetime: 2),
                                    ammo: WeaponAmmo(magazine: 5))
        slug.spread = WeaponSpread(base: 0, perShot: 0, max: 0)
        let (shooter, target) = range(world, distance: 40, weapon: slug)
        let wall = world.spawn(Transform(position: Vec3(0, 1, -20)), Name("Weapons6B.Wall"), Collider(.box(halfExtents: Vec3(3, 3, 0.025))))
        for _ in 0..<2 { world.update(dt: 1.0 / 60.0) }
        let result = world.fireWeapon(shooter, origin: Vec3(0, 1, 0), direction: Vec3(0, 0, -1))
        #expect(result.succeeded)
        let launched = try #require(world.weapons.events.last { $0.kind == .projectileLaunched })
        let round = try #require(launched.entity)
        #expect(world.get(RigidBody.self, for: round)?.continuous == true, "a physics body swept with continuous collision")
        var impact: WeaponEvent?
        for _ in 0..<30 where impact == nil {
            world.update(dt: 1.0 / 60.0)
            if world.isAlive(round) {
                let z = world.worldMatrix(of: round).c3.z
                #expect(z > -20, "never past the wall: \(z)")
            }
            impact = gameplay.weapons.recent.first { $0.kind == .impact || $0.kind == .hit }
        }
        let hit = try #require(impact, "the round hit something")
        #expect(hit.kind == .impact && hit.entity == wall, "it stopped at the wall")
        #expect(abs(hit.point.z - -19.975) < 0.1, "on the wall's near face: \(hit.point)")
        #expect(world.get(Health.self, for: target)?.current == 200, "the target behind the wall is untouched")
        #expect(!world.isAlive(round) && world.weapons.projectilesInFlight.isEmpty)

        // Without the wall the same round reaches the target 40 m away and damages it.
        world.despawn(wall)
        for _ in 0..<70 { world.update(dt: 1.0 / 60.0) }
        world.weapons.runtimes[shooter]?.cooldown = 0
        #expect(world.fireWeapon(shooter, origin: Vec3(0, 1, 0), direction: Vec3(0, 0, -1)).succeeded)
        for _ in 0..<30 { world.update(dt: 1.0 / 60.0) }
        #expect(world.get(Health.self, for: target)?.current == 150)
        #expect(world.weapons.events.contains { $0.kind == .hit && $0.victim == target })
    }

    @Test func weapons6BAreInventoryItemsWithTheirOwnMagazines() throws {
        let world = World()
        world.items.register([ItemDefinition(id: "rifle", name: "Rifle", slot: .twoHand, weapon: "Weapons/Rifle.weapon"),
                              ItemDefinition(id: "pistol", name: "Pistol", slot: .oneHand, weapon: "Weapons/Pistol.weapon"),
                              ItemDefinition(id: "rifleRounds", name: "Rifle Rounds", stackSize: 200),
                              ItemDefinition(id: "badGun", name: "Bad", slot: .head, weapon: "Weapons/Rifle.weapon")])
        #expect(world.itemDefinition("badGun")?.problems.contains { $0.contains("isn't a hand or ranged slot") } == true)
        var rifle = WeaponExamples.assaultRifle
        rifle.ammo.reloadTime = 0.5
        world.weapons.register(rifle, as: "Weapons/Rifle.weapon")
        world.weapons.register(WeaponExamples.pistol, as: "Weapons/Pistol.weapon")
        let hero = world.spawn(Transform(), Name("Weapons6B.Hero"), Health(max: 100), Weapon(),
                               Inventory(owner: "hero", backpackSize: 8, bagSlotCount: 0, characterClass: "warrior"))
        #expect(world.equippedWeapon(of: hero) == nil, "unarmed")
        world.giveItem("rifle", to: hero)
        world.giveItem("rifleRounds", count: 40, to: hero)
        #expect(world.equipItem(from: .bag(0, 0), in: hero).succeeded)
        let held = try #require(world.equippedWeapon(of: hero))
        #expect(held.key == "Weapons/Rifle.weapon" && held.instance != 0)
        // Ammo is the item in the bags: a reload takes it from there.
        world.setTrigger(true, for: hero)
        for _ in 0..<60 { world.updateWeapons(dt: 1.0 / 60.0) }
        world.setTrigger(false, for: hero)
        #expect(world.weaponStatus(of: hero)?.loaded == 20, "10 shots a second for a second")
        #expect(world.reloadWeapon(hero))
        for _ in 0..<40 { world.updateWeapons(dt: 1.0 / 60.0) }
        #expect(world.weaponStatus(of: hero)?.loaded == 30 && world.get(Inventory.self, for: hero)?.count(of: "rifleRounds") == 30)
        // Swapping to the pistol and back keeps the rifle's magazine.
        world.giveItem("pistol", to: hero)
        let pistolSlot = try #require(world.get(Inventory.self, for: hero)?.bagItems.first { $0.item.item == "pistol" }?.location)
        world.weapons.runtimes[hero]?.loaded = 17
        #expect(world.equipItem(from: pistolSlot, in: hero).succeeded)
        #expect(world.equippedWeapon(of: hero)?.key == "Weapons/Pistol.weapon")
        #expect(world.weaponStatus(of: hero)?.loaded == WeaponExamples.pistol.ammo.magazine)
        let rifleSlot = try #require(world.get(Inventory.self, for: hero)?.bagItems.first { $0.item.item == "rifle" }?.location)
        #expect(world.equipItem(from: rifleSlot, in: hero).succeeded)
        #expect(world.weaponStatus(of: hero)?.loaded == 17)
        #expect(world.weapons.events.contains { $0.kind == .equipped && $0.weapon == "Weapons/Pistol.weapon" })
    }

    // MARK: Network

    @Test func netFiring6BIsServerAuthoritativeWithPredictedMuzzleAndLagCompensatedHits() throws {
        let latency = 0.1
        let network = LoopbackNetwork(conditions: LinkConditions(latency: latency), seed: 5)
        let serverWorld = World(), clientWorld = World()
        var rifle = WeaponDefinition(name: "Net Rifle", fireMode: .semi, fireRate: 300, damage: WeaponDamage(amount: 10), ammo: WeaponAmmo(magazine: 10))
        rifle.spread = WeaponSpread(base: 0, perShot: 0, max: 0)
        rifle.recoil = WeaponRecoil(vertical: 0, horizontal: 0)
        for world in [serverWorld, clientWorld] {
            world.weapons.register(rifle, as: "Weapons/Net.weapon")
            world.addSystem("weapons") { $0.updateWeapons() }
        }
        let serverEnd = network.makeEndpoint(), clientEnd = network.makeEndpoint()
        let server = NetServer(world: serverWorld, transport: serverEnd, security: .insecureDevelopment, secret: 9)
        let client = NetClient(world: clientWorld, transport: clientEnd, server: serverEnd.id, security: .insecureDevelopment, salt: 3)
        let serverMessages = NetServerMessages(server: server, protocolVersion: 1)
        let clientMessages = NetClientMessages(client: client, protocolVersion: 1)
        let weaponServer = NetWeaponServer(messages: serverMessages, world: serverWorld)
        let weaponClient = NetWeaponClient(messages: clientMessages, world: clientWorld)
        let replicated = Replicated(components: [Transform.componentName, Health.componentName, Name.componentName, Weapon.componentName,
                                                 Hurtbox.componentName])
        let player = serverWorld.spawn(Transform(), Name("Weapons6B.NetPlayer"), Health(max: 100, team: "players"),
                                       Weapon(weapon: "Weapons/Net.weapon"), replicated)
        // A target strafing at 8 m/s, 20 m away: in 0.2 s of latency and interpolation it moves well over its width.
        let target = serverWorld.spawn(Transform(position: Vec3(-10, 0, -20)), Name("Weapons6B.NetTarget"), Health(max: 100, team: "targets"),
                                       Hurtbox(shape: .capsule(from: Vec3(0, 0.3, 0), to: Vec3(0, 1.5, 0), radius: 0.3)), replicated)
        let playerID = try #require(serverWorld.ensureID(of: player)), targetID = try #require(serverWorld.ensureID(of: target))

        var time = 0.0
        let dt = 1.0 / 60.0
        func step() {
            network.now = time
            serverWorld.modify(Transform.self, for: target) { $0.position.x = -10 + 8 * Float(time) }
            serverWorld.update(dt: dt)
            server.update(time: time)
            for event in serverMessages.update(time: time) {
                if case .connected(let id) = event { serverMessages.players[id] = player }
            }
            weaponServer.update()
            client.update(dt: dt)
            _ = clientMessages.update()
            clientWorld.update(dt: dt)
            weaponClient.update()
            time += dt
        }
        func run(_ seconds: Double) { for _ in 0..<Int((seconds / dt).rounded()) { step() } }

        run(1.6)
        let clientPlayer = try #require(clientWorld.entity(for: playerID))
        let clientTarget = try #require(clientWorld.entity(for: targetID))
        weaponClient.player = clientPlayer
        var replies: [WeaponFireReply] = []
        weaponClient.onReply = { replies.append($0) }

        // Aim at the target where the client sees it (behind the server by latency and interpolation).
        let eye = Vec3(0, 1.6, 0)
        let seen = clientWorld.worldMatrix(of: clientTarget).c3
        let serverNow = serverWorld.worldMatrix(of: target).c3
        #expect(abs(seen.x - serverNow.x) > 0.8, "the client's view lags the server by more than the target's width: \(seen.x) vs \(serverNow.x)")
        clientWorld.aimWeapon(clientPlayer, origin: eye, direction: Vec3(seen.x, 1, seen.z) - eye)
        clientWorld.setTrigger(true, for: clientPlayer)
        clientWorld.updateWeapons(dt: 0)
        clientWorld.setTrigger(false, for: clientPlayer)
        // Predicted: the shot (muzzle effects, ammo) is on the client before the server hears of it.
        #expect(clientWorld.weapons.events.contains { $0.kind == .fired && $0.predicted })
        #expect(clientWorld.weaponStatus(of: clientPlayer)?.loaded == 9)
        #expect(serverWorld.weaponStatus(of: player)?.loaded ?? 10 == 10)
        #expect(weaponClient.pendingRequests == 1)
        run(0.4)
        #expect(replies.first?.accepted == true, "\(replies)")
        #expect((replies.first?.rewound ?? 0) > 0.1, "the server rewound to what the client saw: \(replies.first?.rewound ?? 0)")
        #expect(serverWorld.get(Health.self, for: target)?.current == 90,
                "the lag-compensated shot hit: aimed at \(seen.x), server events \(serverWorld.weapons.events.map { ($0.kind, $0.point) })")
        #expect(serverWorld.weaponStatus(of: player)?.loaded == 9)
        // The client hears the confirmed hit (not its own shot twice).
        #expect(clientWorld.weapons.events.contains { $0.kind == .hit && $0.victim == clientTarget && !$0.predicted })
        #expect(clientWorld.weapons.events.filter { $0.kind == .fired }.count == 1)

        // Without the rewind the same aim misses the target, which moved on.
        weaponServer.maxRewind = 0
        clientWorld.weapons.runtimes[clientPlayer]?.cooldown = 0
        let seenNow = clientWorld.worldMatrix(of: clientTarget).c3
        clientWorld.aimWeapon(clientPlayer, origin: eye, direction: Vec3(seenNow.x, 1, seenNow.z) - eye)
        clientWorld.setTrigger(true, for: clientPlayer)
        clientWorld.updateWeapons(dt: 0)
        clientWorld.setTrigger(false, for: clientPlayer)
        run(0.4)
        #expect(serverWorld.get(Health.self, for: target)?.current == 90, "no rewind: a miss")

        // A shot from far away from the player is refused and the client follows the server's magazine.
        weaponServer.maxRewind = 0.5
        clientWorld.weapons.runtimes[clientPlayer]?.cooldown = 0
        clientWorld.aimWeapon(clientPlayer, origin: Vec3(0, 1.6, -15), direction: Vec3(0, 0, -1))
        clientWorld.setTrigger(true, for: clientPlayer)
        clientWorld.updateWeapons(dt: 0)
        clientWorld.setTrigger(false, for: clientPlayer)
        run(0.4)
        #expect(replies.last?.accepted == false && replies.last?.failure == "badAim")
        #expect(clientWorld.weaponStatus(of: clientPlayer)?.loaded == serverWorld.weaponStatus(of: player)?.loaded)
        #expect(weaponClient.stats.refused == 1 && weaponServer.refused == 1)
    }

    // MARK: Visual Script

    @Test func visualScript6BNodesExist() {
        VisualScriptNodes.registerEngineNodes()
        for name in ["event.weaponFired", "event.weaponHit", "event.weaponReloaded", "weapon.trigger", "weapon.fire", "weapon.aim", "weapon.reload",
                     "weapon.give", "weapon.status"] {
            #expect(VisualScriptNodes.definition(name) != nil, "\(name)")
        }
    }
}
