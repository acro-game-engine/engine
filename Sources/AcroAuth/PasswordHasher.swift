import Foundation
import CArgon2

// Password hashing for the account service (docs/Accounts.md "Passwords"): Argon2id, the
// winner of the Password Hashing Competition and RFC 9106's recommendation, through its reference
// implementation (P-H-C/phc-winner-argon2, vendored as CArgon2: portable C, the same code on
// macOS, Linux and Windows, no library to install). swift-crypto has no Argon2, and libsodium
// would be one more shared library to find at run time.
//
// Each password gets its own random 16-byte salt; the result is the standard PHC string
// ("$argon2id$v=19$m=19456,t=2,p=1$<salt>$<hash>"), which records the parameters, so they can be
// raised later: `needsRehash` tells the service to rehash at the next successful login.
// Verification is `argon2id_verify` (constant-time comparison of the hashes).

public struct PasswordHasher: Sendable {
    public struct Parameters: Sendable, Equatable {
        /// Memory per hash, KiB. The default is OWASP's (2023) minimum for Argon2id: 19 MiB with 2 passes.
        public var memoryKiB: UInt32
        public var iterations: UInt32
        public var parallelism: UInt32
        public var saltBytes: Int
        public var hashBytes: Int

        public init(memoryKiB: UInt32 = 19456, iterations: UInt32 = 2, parallelism: UInt32 = 1, saltBytes: Int = 16, hashBytes: Int = 32) {
            self.memoryKiB = memoryKiB
            self.iterations = iterations
            self.parallelism = parallelism
            self.saltBytes = saltBytes
            self.hashBytes = hashBytes
        }

        /// The defaults (`ACRO_AUTH_ARGON2=m=65536,t=3,p=1` raises them; see docs/Accounts.md).
        public static let standard = Parameters()
        /// Cheap parameters for tests only (never for real passwords).
        public static let testing = Parameters(memoryKiB: 256, iterations: 1, parallelism: 1)

        /// "m=19456,t=2,p=1".
        public init?(text: String) {
            self.init()
            for part in text.split(separator: ",") {
                let pair = part.split(separator: "=", maxSplits: 1)
                guard pair.count == 2, let value = UInt32(pair[1]) else { return nil }
                switch pair[0] {
                case "m": memoryKiB = value
                case "t": iterations = value
                case "p": parallelism = value
                default: return nil
                }
            }
            guard memoryKiB >= 8 * parallelism, iterations >= 1, parallelism >= 1 else { return nil }
        }

        public var text: String { "m=\(memoryKiB),t=\(iterations),p=\(parallelism)" }
    }

    public enum Failure: Error, Equatable, CustomStringConvertible {
        case argon2(String)
        public var description: String {
            switch self { case .argon2(let message): "Argon2: \(message)" }
        }
    }

    /// The longest password accepted (bytes of UTF-8): longer ones are refused, not truncated.
    public static let maxPasswordBytes = 256

    public var parameters: Parameters

    public init(parameters: Parameters = .standard) { self.parameters = parameters }

    /// The PHC string for `password` with a new random salt.
    public func hash(_ password: String) throws -> String {
        var generator = SystemRandomNumberGenerator()
        let salt = (0..<parameters.saltBytes).map { _ in UInt8.random(in: 0...255, using: &generator) }
        return try hash(password, salt: salt)
    }

    /// The PHC string for `password` with `salt` (tests compare against known vectors).
    public func hash(_ password: String, salt: [UInt8]) throws -> String {
        let p = parameters
        let length = argon2_encodedlen(p.iterations, p.memoryKiB, p.parallelism, UInt32(salt.count), UInt32(p.hashBytes), Argon2_id)
        var encoded = [CChar](repeating: 0, count: length + 1)
        let bytes = Array(password.utf8)
        let result = bytes.withUnsafeBytes { pwd in
            salt.withUnsafeBytes { s in
                argon2id_hash_encoded(p.iterations, p.memoryKiB, p.parallelism, pwd.baseAddress, pwd.count, s.baseAddress, s.count,
                                      p.hashBytes, &encoded, encoded.count)
            }
        }
        guard result == ARGON2_OK.rawValue else { throw Failure.argon2(String(cString: argon2_error_message(result))) }
        return String(decoding: encoded.prefix { $0 != 0 }.map { UInt8(bitPattern: $0) }, as: UTF8.self)
    }

    /// Whether `password` matches `encoded` (a PHC string made by `hash`). False for malformed strings.
    public func verify(_ password: String, encoded: String) -> Bool {
        guard encoded.hasPrefix("$argon2id$") else { return false }
        let bytes = Array(password.utf8)
        return bytes.withUnsafeBytes { pwd in
            argon2id_verify(encoded, pwd.baseAddress, pwd.count) == ARGON2_OK.rawValue
        }
    }

    /// Whether `encoded` was made with other parameters than the current ones (rehash it at the next login).
    public func needsRehash(_ encoded: String) -> Bool {
        let parts = encoded.split(separator: "$")
        guard parts.count == 5, parts[0] == "argon2id", parts[1] == "v=19", let stored = Parameters(text: String(parts[2])) else { return true }
        return stored.memoryKiB != parameters.memoryKiB || stored.iterations != parameters.iterations || stored.parallelism != parameters.parallelism
    }

    /// A PHC string for no password, verified against when an account doesn't exist so that a
    /// login for an unknown email takes as long as one for a known email.
    public func decoy() -> String {
        (try? hash(UUID().uuidString)) ?? "$argon2id$v=19$m=\(parameters.memoryKiB),t=\(parameters.iterations),p=\(parameters.parallelism)$AAAAAAAAAAAAAAAAAAAAAA$AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
    }
}
