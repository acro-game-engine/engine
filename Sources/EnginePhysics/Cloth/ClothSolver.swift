#if os(WASI)
import WASIFoundation
#else
import Foundation
#endif
import EngineCore

// The cloth solver (Roadmap 6A): extended position-based dynamics (XPBD, Macklin, Müller and
// Chentanez 2016) with small steps (Macklin et al. 2019: many substeps of one constraint pass each,
// the multipliers reset every substep), on particles at a mesh's welded vertices:
//
// - distance constraints along every edge (`stretch`) and across every pair of triangles sharing
//   an edge, between their opposite corners (`bend`), solved Gauss-Seidel in a fixed order;
// - long-range attachments (Kim, Chentanez and Müller 2012): each free particle stays within
//   `tether` x its shortest path along the cloth from the nearest pinned particle, so long capes
//   and banners don't stretch however few substeps run;
// - pins: particles with no mass moved to their targets, swept across the substeps from last
//   step's targets so they carry velocity; `maxDistance` keeps skinned cloth near its skinned pose;
// - gravity, air drag and lift per triangle against the wind (the relative air speed pushes on the
//   surface, so flags ripple and capes trail), linear damping;
// - spheres, capsules and planes pushed out of with friction, and optionally self-collision
//   (particles kept apart through a hashed grid).
//
// Everything runs in a fixed order on one thread per cloth, so a cloth's motion depends only on
// its inputs: the same steps give the same bits, whatever thread runs it (`ClothSystem` steps
// several cloths at once on the job system).

/// Solver settings, derived from a `ClothProfile`.
public struct ClothParameters: Equatable, Sendable {
    /// XPBD compliance (m/N) of the edge and bending constraints; 0 is rigid.
    public var stretchCompliance: Float
    public var bendCompliance: Float
    /// Long-range attachment limit (x the rest path length); 0 off.
    public var tether: Float
    /// Meters a particle may leave its target (0: no limit).
    public var maxDistance: Float
    /// 1/s.
    public var damping: Float
    public var drag: Float
    public var lift: Float
    public var gravity: Vec3
    public var thickness: Float
    public var friction: Float
    public var substeps: Int
    public var selfCollision: Bool
    /// kg per square meter.
    public var areaDensity: Float

    public init(stretchCompliance: Float = 0, bendCompliance: Float = 1e-3, tether: Float = 1.05, maxDistance: Float = 0, damping: Float = 1,
                drag: Float = 1, lift: Float = 0.3, gravity: Vec3 = Vec3(0, -9.81, 0), thickness: Float = 0.01, friction: Float = 0.3,
                substeps: Int = 8, selfCollision: Bool = false, areaDensity: Float = 0.25) {
        self.stretchCompliance = stretchCompliance
        self.bendCompliance = bendCompliance
        self.tether = tether
        self.maxDistance = maxDistance
        self.damping = damping
        self.drag = drag
        self.lift = lift
        self.gravity = gravity
        self.thickness = thickness
        self.friction = friction
        self.substeps = substeps
        self.selfCollision = selfCollision
        self.areaDensity = areaDensity
    }

    /// The solver settings `profile` asks for (clamped to the ranges its warnings name).
    public init(_ profile: ClothProfile) {
        func c(_ x: Float, _ lo: Float, _ hi: Float, _ d: Float) -> Float { x.isFinite ? min(max(x, lo), hi) : d }
        let stretch = c(profile.stretch, 0, 1, 0.95), bend = c(profile.bend, 0, 1, 0.2)
        // Log scales: stretch 0 is 1e-2 m/N (rubbery), 0.8 about 1e-6 (stiff), 1 rigid; bend 0 is
        // 1 m/N (no resistance), 1 is 1e-5 (card).
        let stretchCompliance: Float = stretch >= 1 ? 0 : powf(10, -2 - 5 * stretch)
        let bendCompliance = powf(10, -5 * bend)
        let tether = profile.tether == 0 ? 0 : c(profile.tether, 1, 2, 1.05)
        self.init(stretchCompliance: stretchCompliance, bendCompliance: bendCompliance, tether: tether,
                  maxDistance: c(profile.maxDistance, 0, 10, 0), damping: c(profile.damping, 0, 1, 0.05) * 20,
                  drag: c(profile.drag, 0, 4, 1), lift: c(profile.lift, 0, 2, 0.3), gravity: Vec3(0, -9.81 * c(profile.gravity, -4, 4, 1), 0),
                  thickness: c(profile.thickness, 0.001, 0.1, 0.01), friction: c(profile.friction, 0, 1, 0.3),
                  substeps: min(max(profile.substeps, 1), 32), selfCollision: profile.selfCollision, areaDensity: c(profile.mass, 0.01, 5, 0.25))
    }
}

/// A shape cloth is kept out of, in world space.
public enum ClothCollider: Equatable, Sendable {
    case sphere(center: Vec3, radius: Float)
    /// From `a` to `b` with hemispherical caps.
    case capsule(a: Vec3, b: Vec3, radius: Float)
    /// The half space below `normal` through `point` (a floor).
    case plane(point: Vec3, normal: Vec3)

    /// The same shape swept a fraction `t` of the way from `previous` to `self` (same kind), else self.
    func interpolated(from previous: ClothCollider?, _ t: Float) -> ClothCollider {
        guard let previous, t < 1 else { return self }
        switch (previous, self) {
        case let (.sphere(c0, _), .sphere(c1, r)): return .sphere(center: c0 + (c1 - c0) * t, radius: r)
        case let (.capsule(a0, b0, _), .capsule(a1, b1, r)): return .capsule(a: a0 + (a1 - a0) * t, b: b0 + (b1 - b0) * t, radius: r)
        default: return self
        }
    }

    /// Pushes `p` out of the shape grown by `margin`; returns the surface normal there when it moved.
    @inline(__always) func pushOut(_ p: inout Vec3, margin: Float) -> Vec3? {
        switch self {
        case let .sphere(center, radius):
            return Self.pushOutOfSphere(&p, center, radius + margin)
        case let .capsule(a, b, radius):
            let ab = b - a
            let l2 = dot(ab, ab)
            let t = l2 > 1e-12 ? min(max(dot(p - a, ab) / l2, 0), 1) : 0
            return Self.pushOutOfSphere(&p, a + ab * t, radius + margin)
        case let .plane(point, normal):
            let d = dot(p - point, normal) - margin
            guard d < 0 else { return nil }
            p -= normal * d
            return normal
        }
    }

    @inline(__always) private static func pushOutOfSphere(_ p: inout Vec3, _ center: Vec3, _ r: Float) -> Vec3? {
        let d = p - center
        let l2 = dot(d, d)
        guard l2 < r * r else { return nil }
        let l = l2.squareRoot()
        let n = l > 1e-6 ? d / l : Vec3(0, 1, 0)
        p = center + n * r
        return n
    }

    /// The point of the shape nearest the origin and a radius around it that bounds where the shape
    /// matters (for culling against a cloth's bounds).
    public var reach: (center: Vec3, radius: Float)? {
        switch self {
        case let .sphere(c, r): return (c, r)
        case let .capsule(a, b, r): return ((a + b) / 2, length(b - a) / 2 + r)
        case .plane: return nil
        }
    }
}

/// The wind a cloth feels: the air's velocity (m/s) and how gusty it is (0...1).
public struct ClothWind: Equatable, Sendable {
    public var velocity: Vec3
    public var gustiness: Float

    public init(velocity: Vec3 = .zero, gustiness: Float = 0) {
        self.velocity = velocity
        self.gustiness = gustiness
    }

    public static let calm = ClothWind()

    /// Meters per second of air per unit of the scene's wind strength (as the weather's particles drift).
    public static let speedPerStrength: Float = 8
}

/// One cloth's particles, constraints and state. See the notes at the top of ClothSolver.swift.
public struct ClothSimulation: Sendable {
    public let particleCount: Int
    /// Triangles as particle indices (three per triangle).
    public let triangles: [UInt32]
    public let pinned: [Bool]
    /// Each particle's position when built (the rest shape).
    public let rest: [Vec3]
    public private(set) var positions: [Vec3]
    public private(set) var velocities: [Vec3]
    public var parameters: ClothParameters
    /// Steps and substeps taken.
    public private(set) var steps = 0
    public private(set) var substepsTaken = 0
    /// Times a step blew up (a non-finite position) and the cloth went back to its targets.
    public private(set) var recoveries = 0

    private let inverseMass: [Float]
    /// Edges (stretch) and opposite corners of triangle pairs (bend): endpoints and rest lengths.
    private let stretchA: [Int32], stretchB: [Int32], stretchRest: [Float]
    private let bendA: [Int32], bendB: [Int32], bendRest: [Float]
    /// Each free particle's nearest pinned particle along the cloth (-1 none) and that path's length.
    private let tetherAnchor: [Int32], tetherRest: [Float]
    /// Average edge length (self-collision spacing).
    public let meanEdge: Float
    private var previous: [Vec3]
    private var forces: [Vec3]

    /// Builds a cloth from rest positions, triangles (three particle indices each, counter-clockwise
    /// fronts) and which particles are pinned.
    public init(rest: [Vec3], triangles: [UInt32], pinned: [Bool], parameters: ClothParameters) {
        let n = rest.count
        precondition(pinned.count == n, "one pin flag per particle")
        particleCount = n
        let triangles = stride(from: 0, to: triangles.count - triangles.count % 3, by: 3).flatMap { t -> [UInt32] in
            let a = triangles[t], b = triangles[t + 1], c = triangles[t + 2]
            guard Int(a) < n, Int(b) < n, Int(c) < n, a != b, b != c, a != c else { return [] }
            return [a, b, c]
        }
        self.triangles = triangles
        self.pinned = pinned
        self.rest = rest
        self.parameters = parameters
        positions = rest
        previous = rest
        velocities = Array(repeating: .zero, count: n)
        forces = Array(repeating: .zero, count: n)

        // Mass: a third of each triangle's area to each corner.
        var mass = [Float](repeating: 0, count: n)
        for t in stride(from: 0, to: triangles.count, by: 3) {
            let a = Int(triangles[t]), b = Int(triangles[t + 1]), c = Int(triangles[t + 2])
            let area = length(cross(rest[b] - rest[a], rest[c] - rest[a])) / 2
            let share = area * parameters.areaDensity / 3
            mass[a] += share; mass[b] += share; mass[c] += share
        }
        let positive = mass.filter { $0 > 0 }
        let fallback = positive.isEmpty ? 0.001 : positive.reduce(0, +) / Float(positive.count)
        inverseMass = (0..<n).map { i in pinned[i] ? 0 : 1 / max(mass[i] > 0 ? mass[i] : fallback, 1e-6) }

        // Edges, each once (sorted, so the order doesn't depend on hashing), with the triangles' third corners.
        var edgeOpposite: [UInt64: [Int32]] = [:]
        for t in stride(from: 0, to: triangles.count, by: 3) {
            for k in 0..<3 {
                let a = triangles[t + k], b = triangles[t + (k + 1) % 3], c = triangles[t + (k + 2) % 3]
                let key = UInt64(min(a, b)) << 32 | UInt64(max(a, b))
                edgeOpposite[key, default: []].append(Int32(c))
            }
        }
        var sa: [Int32] = [], sb: [Int32] = [], sr: [Float] = []
        var ba: [Int32] = [], bb: [Int32] = [], br: [Float] = []
        var neighbors = [[(Int32, Float)]](repeating: [], count: n)
        var bendSeen = Set<UInt64>()
        for key in edgeOpposite.keys.sorted() {
            let a = Int32(key >> 32), b = Int32(key & 0xffff_ffff)
            let l = length(rest[Int(a)] - rest[Int(b)])
            sa.append(a); sb.append(b); sr.append(l)
            neighbors[Int(a)].append((b, l))
            neighbors[Int(b)].append((a, l))
            let opposite = edgeOpposite[key]!
            if opposite.count >= 2 {
                let c = opposite[0], d = opposite[1]
                let pair = UInt64(UInt32(min(c, d))) << 32 | UInt64(UInt32(max(c, d)))
                if c != d && bendSeen.insert(pair).inserted {
                    ba.append(c); bb.append(d); br.append(length(rest[Int(c)] - rest[Int(d)]))
                }
            }
        }
        stretchA = sa; stretchB = sb; stretchRest = sr
        bendA = ba; bendB = bb; bendRest = br
        meanEdge = sr.isEmpty ? 0.05 : sr.reduce(0, +) / Float(sr.count)

        // Long-range attachments: Dijkstra over the edges from every pinned particle at once.
        var anchor = [Int32](repeating: -1, count: n)
        var distance = [Float](repeating: .infinity, count: n)
        var heap = ClothHeap()
        for i in 0..<n where pinned[i] {
            anchor[i] = Int32(i)
            distance[i] = 0
            heap.push(0, Int32(i))
        }
        while let (d, i) = heap.pop() {
            guard d <= distance[Int(i)] else { continue }
            for (j, l) in neighbors[Int(i)] where d + l < distance[Int(j)] {
                distance[Int(j)] = d + l
                anchor[Int(j)] = anchor[Int(i)]
                heap.push(d + l, j)
            }
        }
        for i in 0..<n where pinned[i] || !distance[i].isFinite { anchor[i] = -1 }
        tetherAnchor = anchor
        tetherRest = distance.map { $0.isFinite ? $0 : 0 }
    }

    /// The edge (stretch) constraints' count and the bending ones' (for tests and tools).
    public var constraintCounts: (stretch: Int, bend: Int, tethers: Int) {
        (stretchA.count, bendA.count, tetherAnchor.filter { $0 >= 0 }.count)
    }

    /// The longest edge now, as a multiple of its rest length.
    public var maxStretch: Float {
        var worst: Float = 0
        for e in stretchA.indices where stretchRest[e] > 1e-6 {
            worst = max(worst, length(positions[Int(stretchA[e])] - positions[Int(stretchB[e])]) / stretchRest[e])
        }
        return worst
    }

    /// Kinetic energy (J): for tests (a cloth at rest settles toward 0).
    public var kineticEnergy: Float {
        var e: Float = 0
        for i in 0..<particleCount where inverseMass[i] > 0 { e += dot(velocities[i], velocities[i]) / inverseMass[i] / 2 }
        return e
    }

    /// Puts every particle at `positions` (one per particle), at rest.
    public mutating func reset(_ positions: [Vec3]) {
        precondition(positions.count == particleCount)
        self.positions = positions
        previous = positions
        velocities = Array(repeating: .zero, count: particleCount)
    }

    /// Moves every particle by `matrix` (a teleport or an entity's rigid motion), velocities turned with it.
    public mutating func transform(by matrix: Mat4) {
        for i in 0..<particleCount {
            let p = matrix * Vec4(positions[i], 1)
            positions[i] = Vec3(p.x, p.y, p.z)
            let v = matrix * Vec4(velocities[i], 0)
            velocities[i] = Vec3(v.x, v.y, v.z)
        }
        previous = positions
    }

    /// Advances `dt` seconds in `parameters.substeps` substeps.
    ///
    /// - `targets`: where each particle is held this step (world space, one per particle, or empty:
    ///   pinned particles stay where they are). Pinned particles sweep from `previousTargets` (or
    ///   where they are) to these over the substeps; with `maxDistance` every free particle stays
    ///   within it of its target.
    /// - `colliders`: shapes this step ends with; `previousColliders` (same count and kinds) where
    ///   they were at the step's start, so moving bodies sweep through the substeps.
    /// - `time`: seconds (gusts and turbulence are functions of it and the position).
    public mutating func step(dt: Float, targets: [Vec3] = [], previousTargets: [Vec3]? = nil, colliders: [ClothCollider] = [],
                              previousColliders: [ClothCollider]? = nil, wind: ClothWind = .calm, time: Double = 0) {
        guard dt > 0, dt.isFinite, particleCount > 0 else { return }
        let n = particleCount
        let hasTargets = targets.count == n
        let from = hasTargets ? (previousTargets?.count == n ? previousTargets! : positions) : positions
        let oldColliders = previousColliders?.count == colliders.count ? previousColliders : nil
        let substeps = max(parameters.substeps, 1)
        let h = dt / Float(substeps)
        let damping = expf(-max(parameters.damping, 0) * h)
        let stretchAlpha = parameters.stretchCompliance / (h * h)
        let bendAlpha = parameters.bendCompliance / (h * h)
        let margin = parameters.thickness
        let friction = min(max(parameters.friction, 0), 1)
        let clock = Float(time.truncatingRemainder(dividingBy: 3600))
        var grid = parameters.selfCollision ? ClothSelfGrid(positions, spacing: selfSpacing) : nil

        for s in 0..<substeps {
            let t = Float(s + 1) / Float(substeps)
            aerodynamics(wind: wind, time: clock - dt + h * Float(s + 1))
            // Integrate.
            for i in 0..<n {
                previous[i] = positions[i]
                if inverseMass[i] == 0 {
                    if hasTargets { positions[i] = from[i] + (targets[i] - from[i]) * t }
                    continue
                }
                var acceleration = parameters.gravity + forces[i] * inverseMass[i]
                let a2 = dot(acceleration, acceleration)
                if a2 > 200 * 200 { acceleration *= 200 / a2.squareRoot() }
                var v = (velocities[i] + acceleration * h) * damping
                let v2 = dot(v, v)
                if v2 > 60 * 60 { v *= 60 / v2.squareRoot() }
                velocities[i] = v
                positions[i] += v * h
            }
            // Constraints, one pass each (small steps).
            // Stretch twice, forward then back, so corrections travel both ways along the sheet in one substep.
            solveDistances(stretchA, stretchB, stretchRest, alpha: stretchAlpha, reversed: false)
            solveDistances(bendA, bendB, bendRest, alpha: bendAlpha, reversed: false)
            solveDistances(stretchA, stretchB, stretchRest, alpha: stretchAlpha, reversed: true)
            if parameters.tether > 0 {
                let limit = parameters.tether
                for i in 0..<n {
                    let a = Int(tetherAnchor[i])
                    guard a >= 0 else { continue }
                    let d = positions[i] - positions[a]
                    let l2 = dot(d, d), max = tetherRest[i] * limit
                    if l2 > max * max { positions[i] = positions[a] + d * (max / l2.squareRoot()) }
                }
            }
            if hasTargets && parameters.maxDistance > 0 {
                let limit = parameters.maxDistance
                for i in 0..<n where inverseMass[i] > 0 {
                    let goal = from[i] + (targets[i] - from[i]) * t
                    let d = positions[i] - goal
                    let l2 = dot(d, d)
                    if l2 > limit * limit { positions[i] = goal + d * (limit / l2.squareRoot()) }
                }
            }
            if grid != nil { solveSelfCollision(&grid!) }
            // Collisions, with friction against the motion along the surface.
            if !colliders.isEmpty {
                for c in colliders.indices {
                    let collider = colliders[c].interpolated(from: oldColliders?[c], t)
                    for i in 0..<n where inverseMass[i] > 0 {
                        var p = positions[i]
                        guard let normal = collider.pushOut(&p, margin: margin) else { continue }
                        if friction > 0 {
                            let moved = p - previous[i]
                            let tangent = moved - normal * dot(moved, normal)
                            p -= tangent * friction
                        }
                        positions[i] = p
                    }
                }
            }
            // Velocities from the positions.
            let inverseH = 1 / h
            for i in 0..<n { velocities[i] = (positions[i] - previous[i]) * inverseH }
            substepsTaken += 1
        }
        steps += 1
        // A blow-up (bad input) goes back to the targets (or the rest shape), at rest.
        var finite = true
        for i in 0..<n where !(positions[i].x.isFinite && positions[i].y.isFinite && positions[i].z.isFinite) { finite = false; break }
        if !finite {
            recoveries += 1
            reset(hasTargets && targets.allSatisfy { $0.x.isFinite && $0.y.isFinite && $0.z.isFinite } ? targets : rest)
        }
    }

    @inline(__always) private mutating func solveDistances(_ a: [Int32], _ b: [Int32], _ restLength: [Float], alpha: Float, reversed: Bool) {
        positions.withUnsafeMutableBufferPointer { x in
            inverseMass.withUnsafeBufferPointer { w in
                let count = a.count
                for k in 0..<count {
                    let e = reversed ? count - 1 - k : k
                    let i = Int(a[e]), j = Int(b[e])
                    let wSum = w[i] + w[j]
                    guard wSum > 0 else { continue }
                    let d = x[j] - x[i]
                    let l = length(d)
                    guard l > 1e-9 else { continue }
                    let lambda = -(l - restLength[e]) / (wSum + alpha)
                    let correction = d * (lambda / l)
                    x[i] -= correction * w[i]
                    x[j] += correction * w[j]
                }
            }
        }
    }

    /// Air on every triangle: the relative wind's pressure along the normal (drag) and the part of
    /// it across the flow (lift), a third to each corner. Gusts roll across the scene along the wind
    /// (the formula fur and foliage use) and a little turbulence varies it across the cloth.
    private mutating func aerodynamics(wind: ClothWind, time: Float) {
        for i in forces.indices { forces[i] = .zero }
        let drag = parameters.drag, lift = parameters.lift
        guard drag > 0 || lift > 0 else { return }
        let air = wind.velocity
        let airSpeed = length(air)
        let direction = airSpeed > 1e-5 ? air / airSpeed : Vec3(1, 0, 0)
        let gustiness = min(max(wind.gustiness, 0), 1)
        let density: Float = 1.2
        for t in stride(from: 0, to: triangles.count, by: 3) {
            let a = Int(triangles[t]), b = Int(triangles[t + 1]), c = Int(triangles[t + 2])
            let pa = positions[a], pb = positions[b], pc = positions[c]
            let normal = cross(pb - pa, pc - pa)
            let twiceArea = length(normal)
            guard twiceArea > 1e-10 else { continue }
            let nn = normal / twiceArea
            let center = (pa + pb + pc) / 3
            var windHere = Vec3.zero
            if airSpeed > 1e-5 {
                let phase = (center.x * direction.x + center.z * direction.z) * 0.35 + (center.x * 0.83 - center.z * 0.57) * 1.7
                let g = 0.5 + 0.5 * sinf(time * 0.61 + phase) * sinf(time * 0.23 + phase * 0.7)
                let gust = 1 + gustiness * (g * 1.6 - 0.6)
                let k = dot(center, Vec3(3.1, 2.3, 2.7))
                let turbulence = Vec3(sinf(time * 5.3 + k), sinf(time * 4.1 + k * 1.3) * 0.6, cosf(time * 6.7 + k * 0.7)) * 0.18
                windHere = air * gust + turbulence * airSpeed
            }
            let relative = (velocities[a] + velocities[b] + velocities[c]) / 3 - windHere
            let speed2 = dot(relative, relative)
            guard speed2 > 1e-8 else { continue }
            let speed = speed2.squareRoot()
            let u = relative / speed
            let cosine = dot(u, nn)
            let pressure = 0.5 * density * speed2 * (twiceArea / 2) * cosine
            var force = nn * (-drag * pressure)
            if lift > 0 { force += (nn - u * cosine) * (-lift * pressure) }
            let share = force / 3
            forces[a] += share; forces[b] += share; forces[c] += share
        }
    }

    /// Particles closer than this (that aren't that close at rest) push apart.
    private var selfSpacing: Float { max(parameters.thickness * 2, meanEdge * 0.6) }

    private mutating func solveSelfCollision(_ grid: inout ClothSelfGrid) {
        let spacing = selfSpacing
        let s2 = spacing * spacing
        let n = particleCount
        for i in 0..<n {
            let p = positions[i]
            grid.forEachNear(p) { j in
                guard j > i else { return }
                let wSum = inverseMass[i] + inverseMass[j]
                guard wSum > 0 else { return }
                let d = positions[j] - positions[i]
                let l2 = dot(d, d)
                guard l2 < s2, l2 > 1e-12 else { return }
                let r = rest[j] - rest[i]
                guard dot(r, r) > s2 else { return }  // neighbors along the cloth
                let l = l2.squareRoot()
                let correction = d * ((spacing - l) / (l * wSum))
                positions[i] -= correction * inverseMass[i]
                positions[j] += correction * inverseMass[j]
            }
        }
    }
}

/// A binary min-heap of (distance, particle) for the attachments' Dijkstra (ties broken by index,
/// so the anchors don't depend on insertion order).
struct ClothHeap {
    private var items: [(Float, Int32)] = []

    private static func less(_ a: (Float, Int32), _ b: (Float, Int32)) -> Bool { a.0 < b.0 || (a.0 == b.0 && a.1 < b.1) }

    mutating func push(_ d: Float, _ i: Int32) {
        items.append((d, i))
        var k = items.count - 1
        while k > 0 {
            let parent = (k - 1) / 2
            guard Self.less(items[k], items[parent]) else { break }
            items.swapAt(k, parent)
            k = parent
        }
    }

    mutating func pop() -> (Float, Int32)? {
        guard let top = items.first else { return nil }
        let last = items.removeLast()
        if !items.isEmpty {
            items[0] = last
            var k = 0
            while true {
                let l = 2 * k + 1, r = l + 1
                var m = k
                if l < items.count && Self.less(items[l], items[m]) { m = l }
                if r < items.count && Self.less(items[r], items[m]) { m = r }
                guard m != k else { break }
                items.swapAt(k, m)
                k = m
            }
        }
        return top
    }
}

/// Particles bucketed in a hashed grid of cells `spacing` wide (built once per step; particles
/// listed in index order per cell, so queries visit them in a fixed order).
struct ClothSelfGrid {
    let spacing: Float
    let tableSize: Int
    var start: [Int32]
    var entries: [Int32]

    init(_ positions: [Vec3], spacing: Float) {
        self.spacing = spacing
        let size = max(2 * positions.count, 1)
        tableSize = size
        var counts = [Int32](repeating: 0, count: size + 1)
        let cells = positions.map { Self.hash(Self.cell($0, spacing), size) }
        for c in cells { counts[c] += 1 }
        var running: Int32 = 0
        for k in 0..<size {
            running += counts[k]
            counts[k] = running
        }
        counts[size] = running
        entries = [Int32](repeating: 0, count: positions.count)
        for i in stride(from: positions.count - 1, through: 0, by: -1) {
            counts[cells[i]] -= 1
            entries[Int(counts[cells[i]])] = Int32(i)
        }
        start = counts
    }

    @inline(__always) static func cell(_ p: Vec3, _ spacing: Float) -> SIMD3<Int32> {
        let q = p / spacing
        func f(_ x: Float) -> Int32 { x.isFinite ? Int32(clamping: Int(floorf(min(max(x, -1e8), 1e8)))) : 0 }
        return SIMD3(f(q.x), f(q.y), f(q.z))
    }

    @inline(__always) static func hash(_ c: SIMD3<Int32>, _ size: Int) -> Int {
        let h = (Int(c.x) &* 92837111) ^ (Int(c.y) &* 689287499) ^ (Int(c.z) &* 283923481)
        return abs(h % size)
    }

    func forEachNear(_ p: Vec3, _ body: (Int) -> Void) {
        let c = Self.cell(p, spacing)
        // The 27 cells' buckets, each once (two cells can hash to one bucket).
        withUnsafeTemporaryAllocation(of: Int.self, capacity: 27) { seen in
            var count = 0
            for dz in -1...1 {
                for dy in -1...1 {
                    for dx in -1...1 {
                        let h = Self.hash(c &+ SIMD3(Int32(dx), Int32(dy), Int32(dz)), tableSize)
                        var repeated = false
                        for k in 0..<count where seen[k] == h { repeated = true; break }
                        if repeated { continue }
                        seen[count] = h
                        count += 1
                        for k in Int(start[h])..<Int(start[h + 1]) { body(Int(entries[k])) }
                    }
                }
            }
        }
    }
}
