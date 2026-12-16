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
import ucrt
#endif

// Networking (ACRO_NEEDS item 4): TLS for wss:// through the system's OpenSSL (1.1 or newer),
// loaded at run time, so the engine has no build-time dependency on it and a server without a
// certificate needs no OpenSSL at all. Looked for as libssl.so.3 / .so.1.1 on Linux (every
// distribution's base image has one), Homebrew's or MacPorts' libssl on macOS (never the
// system's /usr/lib/libssl.dylib, which stops any process that loads it), libssl-3-x64.dll on
// Windows; `ACRO_OPENSSL` (a path to libssl) overrides the search. Sockets stay non-blocking:
// the handshake, reads and writes return "want more" and are retried on the next poll.

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || os(Windows)

public enum NetTLSError: Error, CustomStringConvertible, Equatable {
    case unavailable(String)
    case certificate(String)
    case handshake(String)

    public var description: String {
        switch self {
        case .unavailable(let why): "TLS is unavailable: \(why)"
        case .certificate(let why): "TLS certificate: \(why)"
        case .handshake(let why): "TLS handshake failed: \(why)"
        }
    }
}

/// A certificate for a wss:// server: PEM files of the certificate chain and its private key.
public struct NetTLSCertificate: Sendable, Equatable {
    public var certificateChainPath: String
    public var privateKeyPath: String
    public init(certificateChainPath: String, privateKeyPath: String) {
        self.certificateChainPath = certificateChainPath
        self.privateKeyPath = privateKeyPath
    }
}

/// The OpenSSL functions used, looked up once.
final class OpenSSL: @unchecked Sendable {
    typealias MethodFn = @convention(c) () -> OpaquePointer?
    typealias CtxNewFn = @convention(c) (OpaquePointer?) -> OpaquePointer?
    typealias CtxFreeFn = @convention(c) (OpaquePointer?) -> Void
    typealias CtxFileFn = @convention(c) (OpaquePointer?, UnsafePointer<CChar>?) -> Int32
    typealias CtxKeyFileFn = @convention(c) (OpaquePointer?, UnsafePointer<CChar>?, Int32) -> Int32
    typealias CtxIntFn = @convention(c) (OpaquePointer?) -> Int32
    typealias CtxVerifyFn = @convention(c) (OpaquePointer?, Int32, OpaquePointer?) -> Void
    typealias CtxCtrlFn = @convention(c) (OpaquePointer?, Int32, CLong, UnsafeMutableRawPointer?) -> CLong
    typealias SSLNewFn = @convention(c) (OpaquePointer?) -> OpaquePointer?
    typealias SSLFreeFn = @convention(c) (OpaquePointer?) -> Void
    typealias SSLSetFdFn = @convention(c) (OpaquePointer?, Int32) -> Int32
    typealias SSLIntFn = @convention(c) (OpaquePointer?) -> Int32
    typealias SSLReadFn = @convention(c) (OpaquePointer?, UnsafeMutableRawPointer?, Int32) -> Int32
    typealias SSLWriteFn = @convention(c) (OpaquePointer?, UnsafeRawPointer?, Int32) -> Int32
    typealias SSLGetErrorFn = @convention(c) (OpaquePointer?, Int32) -> Int32
    typealias SSLCtrlFn = @convention(c) (OpaquePointer?, Int32, CLong, UnsafeMutableRawPointer?) -> CLong
    typealias SSLSetHostFn = @convention(c) (OpaquePointer?, UnsafePointer<CChar>?) -> Int32
    typealias ErrGetFn = @convention(c) () -> UInt
    typealias ErrStringFn = @convention(c) (UInt, UnsafeMutablePointer<CChar>?, Int) -> Void

    let serverMethod: MethodFn
    let clientMethod: MethodFn
    let ctxNew: CtxNewFn
    let ctxFree: CtxFreeFn
    let useCertificateChainFile: CtxFileFn
    let usePrivateKeyFile: CtxKeyFileFn
    let checkPrivateKey: CtxIntFn
    let setVerify: CtxVerifyFn
    let setDefaultVerifyPaths: CtxIntFn
    let ctxCtrl: CtxCtrlFn
    let sslNew: SSLNewFn
    let sslFree: SSLFreeFn
    let setFd: SSLSetFdFn
    let accept: SSLIntFn
    let connect: SSLIntFn
    let read: SSLReadFn
    let write: SSLWriteFn
    let getError: SSLGetErrorFn
    let sslCtrl: SSLCtrlFn
    let setHost: SSLSetHostFn?
    let shutdown: SSLIntFn
    let errGet: ErrGetFn?
    let errString: ErrStringFn?
    /// Where libssl was loaded from.
    let path: String

    private init?(path: String, symbol: (String) -> UnsafeMutableRawPointer?) {
        func load<T>(_ name: String, _: T.Type) -> T? {
            symbol(name).map { unsafeBitCast($0, to: T.self) }
        }
        guard let serverMethod = load("TLS_server_method", MethodFn.self), let clientMethod = load("TLS_client_method", MethodFn.self),
              let ctxNew = load("SSL_CTX_new", CtxNewFn.self), let ctxFree = load("SSL_CTX_free", CtxFreeFn.self),
              let useChain = load("SSL_CTX_use_certificate_chain_file", CtxFileFn.self),
              let useKey = load("SSL_CTX_use_PrivateKey_file", CtxKeyFileFn.self),
              let checkKey = load("SSL_CTX_check_private_key", CtxIntFn.self),
              let setVerify = load("SSL_CTX_set_verify", CtxVerifyFn.self),
              let verifyPaths = load("SSL_CTX_set_default_verify_paths", CtxIntFn.self),
              let ctxCtrl = load("SSL_CTX_ctrl", CtxCtrlFn.self),
              let sslNew = load("SSL_new", SSLNewFn.self), let sslFree = load("SSL_free", SSLFreeFn.self),
              let setFd = load("SSL_set_fd", SSLSetFdFn.self), let accept = load("SSL_accept", SSLIntFn.self),
              let connect = load("SSL_connect", SSLIntFn.self), let read = load("SSL_read", SSLReadFn.self),
              let write = load("SSL_write", SSLWriteFn.self), let getError = load("SSL_get_error", SSLGetErrorFn.self),
              let sslCtrl = load("SSL_ctrl", SSLCtrlFn.self), let shutdown = load("SSL_shutdown", SSLIntFn.self) else { return nil }
        self.serverMethod = serverMethod
        self.clientMethod = clientMethod
        self.ctxNew = ctxNew
        self.ctxFree = ctxFree
        useCertificateChainFile = useChain
        usePrivateKeyFile = useKey
        checkPrivateKey = checkKey
        self.setVerify = setVerify
        setDefaultVerifyPaths = verifyPaths
        self.ctxCtrl = ctxCtrl
        self.sslNew = sslNew
        self.sslFree = sslFree
        self.setFd = setFd
        self.accept = accept
        self.connect = connect
        self.read = read
        self.write = write
        self.getError = getError
        self.sslCtrl = sslCtrl
        setHost = load("SSL_set1_host", SSLSetHostFn.self)
        self.shutdown = shutdown
        errGet = load("ERR_get_error", ErrGetFn.self)
        errString = load("ERR_error_string_n", ErrStringFn.self)
        self.path = path
    }

    /// The candidate libssl paths, in order.
    static var candidates: [String] {
        var paths: [String] = []
        if let custom = getenv("ACRO_OPENSSL") { paths.append(String(cString: custom)) }
        #if canImport(Darwin)
        for prefix in ["/opt/homebrew/opt", "/usr/local/opt"] {
            for formula in ["openssl", "openssl@3", "openssl@4", "openssl@1.1"] {
                paths += ["\(prefix)/\(formula)/lib/libssl.dylib"]
            }
        }
        paths.append("/opt/local/lib/libssl.dylib")
        #elseif os(Windows)
        paths += ["libssl-3-x64.dll", "libssl-3.dll", "libssl-1_1-x64.dll"]
        #else
        paths += ["libssl.so.3", "libssl.so.1.1", "libssl.so"]
        #endif
        return paths
    }

    /// The loaded library, or why there is none.
    static let shared: Result<OpenSSL, NetTLSError> = {
        #if canImport(Glibc) || canImport(Musl)
        // OpenSSL writes to sockets with write(), which raises SIGPIPE on a closed connection.
        signal(SIGPIPE, SIG_IGN)
        #endif
        for path in candidates {
            #if os(Windows)
            guard let module = path.withCString({ LoadLibraryA($0) }) else { continue }
            let symbol: (String) -> UnsafeMutableRawPointer? = { name in
                GetProcAddress(module, name).map { unsafeBitCast($0, to: UnsafeMutableRawPointer.self) }
            }
            #else
            #if canImport(Darwin)
            guard path.hasPrefix("/"), access(path, R_OK) == 0 else { continue }
            #endif
            guard let handle = dlopen(path, RTLD_NOW | RTLD_LOCAL) else { continue }
            let symbol: (String) -> UnsafeMutableRawPointer? = { name in dlsym(handle, name) }
            #endif
            if let library = OpenSSL(path: path, symbol: symbol) { return .success(library) }
        }
        return .failure(.unavailable("no OpenSSL 1.1+ libssl found (tried \(candidates.joined(separator: ", "))); install OpenSSL or set ACRO_OPENSSL"))
    }()

    /// The newest queued OpenSSL error as text.
    func lastError() -> String {
        guard let errGet, let errString else { return "unknown error" }
        let code = errGet()
        guard code != 0 else { return "no details" }
        var buffer = [CChar](repeating: 0, count: 256)
        errString(code, &buffer, buffer.count)
        return String(cString: buffer)
    }
}

/// An OpenSSL context: a server's certificate, or a client's verification settings.
final class NetTLSContext: @unchecked Sendable {
    let ssl: OpenSSL
    let context: OpaquePointer
    let isServer: Bool

    private init(ssl: OpenSSL, context: OpaquePointer, isServer: Bool) {
        self.ssl = ssl
        self.context = context
        self.isServer = isServer
        // SSL_MODE_ENABLE_PARTIAL_WRITE | SSL_MODE_ACCEPT_MOVING_WRITE_BUFFER: non-blocking
        // writes may finish part of a buffer, and a retry may pass a moved one.
        _ = ssl.ctxCtrl(context, 33 /* SSL_CTRL_MODE */, 3, nil)
    }

    deinit { ssl.ctxFree(context) }

    static func server(_ certificate: NetTLSCertificate) throws -> NetTLSContext {
        let ssl = try OpenSSL.shared.get()
        guard let context = ssl.ctxNew(ssl.serverMethod()) else { throw NetTLSError.unavailable("SSL_CTX_new: \(ssl.lastError())") }
        let result = NetTLSContext(ssl: ssl, context: context, isServer: true)
        guard ssl.useCertificateChainFile(context, certificate.certificateChainPath) == 1 else {
            throw NetTLSError.certificate("can't read \(certificate.certificateChainPath): \(ssl.lastError())")
        }
        guard ssl.usePrivateKeyFile(context, certificate.privateKeyPath, 1 /* SSL_FILETYPE_PEM */) == 1 else {
            throw NetTLSError.certificate("can't read \(certificate.privateKeyPath): \(ssl.lastError())")
        }
        guard ssl.checkPrivateKey(context) == 1 else { throw NetTLSError.certificate("the private key doesn't match the certificate") }
        return result
    }

    /// `verify`: check the server's certificate against the system's trusted roots and its name.
    static func client(verify: Bool) throws -> NetTLSContext {
        let ssl = try OpenSSL.shared.get()
        guard let context = ssl.ctxNew(ssl.clientMethod()) else { throw NetTLSError.unavailable("SSL_CTX_new: \(ssl.lastError())") }
        let result = NetTLSContext(ssl: ssl, context: context, isServer: false)
        if verify {
            _ = ssl.setDefaultVerifyPaths(context)
            ssl.setVerify(context, 1 /* SSL_VERIFY_PEER */, nil)
        }
        return result
    }
}

/// TLS over one non-blocking TCP socket.
final class NetTLSSession {
    let context: NetTLSContext
    private let ssl: OpaquePointer
    private(set) var handshakeDone = false

    init(context: NetTLSContext, socket: NetSocket, serverName: String?) throws {
        self.context = context
        guard let ssl = context.ssl.sslNew(context.context) else { throw NetTLSError.unavailable("SSL_new: \(context.ssl.lastError())") }
        self.ssl = ssl
        _ = context.ssl.setFd(ssl, socket.descriptor)
        if let serverName, NetAddress(host: serverName, port: 0) == nil {
            _ = serverName.withCString { name in
                context.ssl.sslCtrl(ssl, 55 /* SSL_CTRL_SET_TLSEXT_HOSTNAME */, 0, UnsafeMutableRawPointer(mutating: name))
            }
            if let setHost = context.ssl.setHost { _ = setHost(ssl, serverName) }
        }
    }

    deinit { context.ssl.sslFree(ssl) }

    enum Step: Equatable { case done, pending, failed(String) }

    /// Advances the handshake.
    func handshake() -> Step {
        if handshakeDone { return .done }
        let result = context.isServer ? context.ssl.accept(ssl) : context.ssl.connect(ssl)
        if result == 1 {
            handshakeDone = true
            return .done
        }
        let error = context.ssl.getError(ssl, result)
        if error == 2 || error == 3 { return .pending } // SSL_ERROR_WANT_READ / WANT_WRITE
        return .failed("SSL error \(error): \(context.ssl.lastError())")
    }

    func read(into buffer: UnsafeMutableRawBufferPointer) -> NetSocket.StreamResult {
        let count = context.ssl.read(ssl, buffer.baseAddress, Int32(min(buffer.count, Int(Int32.max))))
        if count > 0 { return .bytes(Int(count)) }
        let error = context.ssl.getError(ssl, count)
        return error == 2 || error == 3 ? .wouldBlock : .closed
    }

    func write(_ bytes: UnsafeRawBufferPointer) -> NetSocket.StreamResult {
        guard !bytes.isEmpty else { return .bytes(0) }
        let count = context.ssl.write(ssl, bytes.baseAddress, Int32(min(bytes.count, Int(Int32.max))))
        if count > 0 { return .bytes(Int(count)) }
        let error = context.ssl.getError(ssl, count)
        return error == 2 || error == 3 ? .wouldBlock : .closed
    }

    func close() { _ = context.ssl.shutdown(ssl) }
}

#endif
