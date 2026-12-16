#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Android)
import Android
#elseif canImport(Musl)
import Musl
#elseif os(Windows)
import WinSDK
#endif

/// One system running in a parallel level of the staged scheduler (World+Systems.swift): its
/// own query depth and its structural changes, deferred to the end of the level. The thread
/// running the system finds it through a thread-local slot (`current`); the world's query and
/// structural API use it instead of the world's own `iterationDepth` and `deferred` while
/// `World.parallelLevel` is set.
final class SystemLane: @unchecked Sendable {
    let name: String
    let access: SystemAccess
    /// Queries running in this system (nesting depth).
    var depth = 0
    /// Structural changes, applied after the level in registration order.
    var deferred: [() -> Void] = []

    init(name: String, access: SystemAccess) {
        self.name = name
        self.access = access
    }

    /// The lane of the system running on this thread, if any.
    static var current: SystemLane? {
        guard let pointer = LaneSlot.get() else { return nil }
        return Unmanaged<SystemLane>.fromOpaque(pointer).takeUnretainedValue()
    }

    /// Runs `body` as this lane's system on this thread, restoring the previous lane after (a
    /// thread waiting in a nested `parallelFor` can run another system of the level meanwhile).
    func run(_ body: () -> Void) {
        let previous = LaneSlot.get()
        LaneSlot.set(Unmanaged.passUnretained(self).toOpaque())
        defer { LaneSlot.set(previous) }
        body()
    }
}

/// A thread-local pointer slot.
private enum LaneSlot {
    #if os(WASI)
    // Single-threaded WebAssembly: one thread, one slot.
    nonisolated(unsafe) static var value: UnsafeMutableRawPointer?
    static func get() -> UnsafeMutableRawPointer? { value }
    static func set(_ pointer: UnsafeMutableRawPointer?) { value = pointer }
    #elseif os(Windows)
    static let key: DWORD = TlsAlloc()
    static func get() -> UnsafeMutableRawPointer? { TlsGetValue(key) }
    static func set(_ pointer: UnsafeMutableRawPointer?) { _ = TlsSetValue(key, pointer) }
    #else
    static let key: pthread_key_t = {
        var key = pthread_key_t()
        precondition(pthread_key_create(&key, nil) == 0, "pthread_key_create failed")
        return key
    }()
    static func get() -> UnsafeMutableRawPointer? { pthread_getspecific(key) }
    static func set(_ pointer: UnsafeMutableRawPointer?) { _ = pthread_setspecific(key, pointer) }
    #endif
}
