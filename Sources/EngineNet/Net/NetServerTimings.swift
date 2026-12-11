// ACRO_NEEDS item 6: what a server's network tick costs, by phase. `NetServer.update` fills one
// every call (`NetServer.lastTimings`); the dedicated server's profiler (`ServerProfiler`,
// MCP `server.profile`, `/healthz`) keeps their means and percentiles next to the systems'.

/// What one `NetServer.update` spent, by phase (wall-clock milliseconds; `NetServer.lastTimings`).
public struct NetServerTimings: Codable, Equatable, Sendable {
    /// Reading packets (handshakes, acks, inputs, messages) and timing out silent clients.
    public var receiveMs: Double = 0
    /// Capturing the replicated state once for everyone (encoding changed components).
    public var captureMs: Double = 0
    /// Interest management: each client's view (grid and radius on the job system, the game's
    /// hooks after it on the main thread).
    public var relevanceMs: Double = 0
    /// Each client's delta, bandwidth budget and encoding (on the job system).
    public var encodeMs: Double = 0
    /// Fragmenting and handing snapshots to the transport, relevance observers (keep-alives after it count in `totalMs` only).
    public var sendMs: Double = 0
    /// The whole `update`.
    public var totalMs: Double = 0
    /// Clients a snapshot went to (0 when none was due).
    public var clients = 0
    /// Whether this update sent a snapshot.
    public var snapshot = false

    public init(receiveMs: Double = 0) { self.receiveMs = receiveMs }
}
