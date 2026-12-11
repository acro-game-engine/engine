// QUIC for the WebTransport transport (docs/Networking.md, "WebTransport"): a small C layer over
// ngtcp2 and its crypto helper (libngtcp2_crypto_ossl with OpenSSL 3.5+'s QUIC TLS API, or libngtcp2_crypto_gnutls), both
// loaded at run time (dlopen / LoadLibrary), so nothing links them and builds without them work:
// `acro_quic_load` fails and the WebTransport transports throw. The caller owns the UDP socket and
// feeds received packets in (`acro_quic_read`) and sends what `acro_quic_write` produces; streams
// and datagrams are buffered here. HTTP/3 and WebTransport (SETTINGS, the extended CONNECT,
// datagram framing) are in Swift (WebTransportProtocol.swift).
#ifndef ACRO_QUIC_H
#define ACRO_QUIC_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct acro_quic_tls acro_quic_tls;
typedef struct acro_quic_conn acro_quic_conn;

enum {
    ACRO_QUIC_EVENT_NONE = 0,
    /// The TLS handshake finished.
    ACRO_QUIC_EVENT_HANDSHAKE = 1,
    /// Stream data in order (`data`, `length`; `fin`: the stream's last bytes).
    ACRO_QUIC_EVENT_STREAM = 2,
    /// One DATAGRAM frame's payload.
    ACRO_QUIC_EVENT_DATAGRAM = 3,
    /// The peer reset a stream or asked this side to stop sending on it (`code`).
    ACRO_QUIC_EVENT_STREAM_RESET = 4,
    /// The connection is over (`code`: the peer's error code, `data`: its reason).
    ACRO_QUIC_EVENT_CLOSED = 5,
};

typedef struct acro_quic_event {
    int kind;
    int64_t stream_id;
    const uint8_t *data;
    size_t length;
    int fin;
    uint64_t code;
} acro_quic_event;

/// Loads ngtcp2 and its crypto helper (OpenSSL's, else GnuTLS') once per process. 1 on success; 0 with `error`
/// set otherwise. Search order: ACRO_NGTCP2_CRYPTO (a path to libngtcp2_crypto_ossl), then the
/// platform's usual names and Homebrew / MacPorts folders on macOS.
int acro_quic_load(char *error, size_t error_size);
/// Where the crypto helper was loaded from, and ngtcp2's version string ("" before loading).
const char *acro_quic_library_path(void);
const char *acro_quic_library_version(void);

/// A TLS 1.3 context with ALPN "h3": a server's certificate chain and key (PEM files), or a
/// client's (`verify`: check the server's certificate against the system's roots and `host`).
acro_quic_tls *acro_quic_tls_server(const char *chain_path, const char *key_path, char *error, size_t error_size);
acro_quic_tls *acro_quic_tls_client(int verify, char *error, size_t error_size);
void acro_quic_tls_free(acro_quic_tls *tls);

/// Whether `packet` is a client's first packet (a QUIC v1 Initial a server can accept).
int acro_quic_is_initial(const uint8_t *packet, size_t length);

/// A server connection for a client's Initial packet (which it reads). `local` / `remote` are
/// sockaddr bytes; later packets go to `acro_quic_read`. NULL with `error` set if refused.
acro_quic_conn *acro_quic_accept(acro_quic_tls *tls, const uint8_t *packet, size_t length,
                                 const void *local, size_t local_length, const void *remote, size_t remote_length,
                                 char *error, size_t error_size);
/// A client connection to `remote` (`server_name`: SNI and the name the certificate must have).
acro_quic_conn *acro_quic_connect(acro_quic_tls *tls, const char *server_name,
                                  const void *local, size_t local_length, const void *remote, size_t remote_length,
                                  char *error, size_t error_size);

/// Reads one received packet. 0, or -1 when the connection failed (write once more for its
/// CONNECTION_CLOSE, then free it).
int acro_quic_read(acro_quic_conn *conn, const uint8_t *packet, size_t length);
/// The next packet to send into `out` (at least 1500 bytes): its length, 0 when there is
/// nothing to send now, -1 when the connection is over.
long acro_quic_write(acro_quic_conn *conn, uint8_t *out, size_t capacity);
/// Runs the connection's timers (loss detection, acks, idle timeout) when due. -1 when over.
int acro_quic_tick(acro_quic_conn *conn);

/// Opens a stream (bidirectional or unidirectional); -1 when the peer allows no more now.
int64_t acro_quic_open_stream(acro_quic_conn *conn, int bidirectional);
/// Queues bytes on a stream (copied; sent and resent until acknowledged). `fin` ends it.
int acro_quic_stream_write(acro_quic_conn *conn, int64_t stream_id, const uint8_t *data, size_t length, int fin);
/// Queues one unreliable datagram (copied). 0, or -1 when it can't be sent (too big for the
/// path or the peer, the peer has no datagram support, the queue is full).
int acro_quic_send_datagram(acro_quic_conn *conn, const uint8_t *data, size_t length);
/// The largest datagram payload that fits a packet on this connection now (0 before the handshake).
size_t acro_quic_max_datagram(acro_quic_conn *conn);
/// Datagrams dropped because they didn't fit or the queue overflowed.
uint64_t acro_quic_dropped_datagrams(acro_quic_conn *conn);

/// Takes the next event: 1 (filled in; `data` stays valid until the next call), 0 when none.
int acro_quic_poll(acro_quic_conn *conn, acro_quic_event *event);

/// Closes with an application error code (HTTP/3's: 0x100 H3_NO_ERROR) and reason: the next
/// `acro_quic_write` returns the CONNECTION_CLOSE packet, later ones -1.
void acro_quic_close(acro_quic_conn *conn, uint64_t code, const char *reason);
int acro_quic_is_established(acro_quic_conn *conn);
int acro_quic_is_over(acro_quic_conn *conn);
/// Why the connection failed, or "".
const char *acro_quic_error(acro_quic_conn *conn);
void acro_quic_free(acro_quic_conn *conn);

#ifdef __cplusplus
}
#endif

#endif
