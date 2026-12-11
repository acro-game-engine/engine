// QUIC over ngtcp2 + its crypto helper, loaded at run time (see include/acro_quic.h): the OpenSSL
// helper (ngtcp2_crypto_ossl, OpenSSL 3.5+; Homebrew's) or, where only that is packaged (Debian,
// Ubuntu 25.04+), the GnuTLS one (ngtcp2_crypto_gnutls, GnuTLS 3.7+).
// ngtcp2 (MIT) headers are vendored in vendor/ngtcp2 for the structure layouts only; every call
// goes through a pointer looked up with dlsym / GetProcAddress, and the versioned structures
// are passed as their first version (NGTCP2_*_V1), which every ngtcp2 1.x reads.
#if !defined(__wasi__)

#if defined(_WIN32) && !defined(WIN32)
#define WIN32
#endif
#define NGTCP2_STATICLIB // declarations only: no dllimport on Windows

#include "ngtcp2/ngtcp2.h"
#include "ngtcp2/ngtcp2_crypto.h"
#include "acro_quic.h"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#ifdef WIN32
#include <windows.h>
#else
#include <dlfcn.h>
#endif

// MARK: OpenSSL, as far as it is used (opaque types, OpenSSL 3.5+ ABI).

typedef struct ssl_st SSL;
typedef struct ssl_ctx_st SSL_CTX;
typedef struct ssl_method_st SSL_METHOD;
typedef struct x509_store_ctx_st X509_STORE_CTX;
typedef int (*acro_alpn_select_cb)(SSL *, const unsigned char **, unsigned char *, const unsigned char *, unsigned int, void *);

#define ACRO_SSL_FILETYPE_PEM 1
#define ACRO_SSL_VERIFY_NONE 0
#define ACRO_SSL_VERIFY_PEER 1
#define ACRO_SSL_TLSEXT_ERR_OK 0
#define ACRO_SSL_TLSEXT_ERR_ALERT_FATAL 2
#define ACRO_SSL_CTRL_SET_TLSEXT_HOSTNAME 55
#define ACRO_TLSEXT_NAMETYPE_host_name 0

// MARK: GnuTLS, as far as it is used.

typedef struct gnutls_session_int *gnutls_session_t;
typedef struct gnutls_certificate_credentials_st *gnutls_certificate_credentials_t;
typedef struct {
    unsigned char *data;
    unsigned int size;
} acro_gnutls_datum;

#define ACRO_GNUTLS_SERVER 1
#define ACRO_GNUTLS_CLIENT (1 << 1)
#define ACRO_GNUTLS_NO_END_OF_EARLY_DATA (1 << 22)
#define ACRO_GNUTLS_CRD_CERTIFICATE 1
#define ACRO_GNUTLS_X509_FMT_PEM 1
#define ACRO_GNUTLS_NAME_DNS 1
#define ACRO_GNUTLS_ALPN_MANDATORY 1
#define ACRO_GNUTLS_ALPN_SERVER_PRECEDENCE (1 << 1)
#define ACRO_GNUTLS_RND_RANDOM 1
static const char gnutls_priority[] =
    "NORMAL:-VERS-ALL:+VERS-TLS1.3:-CIPHER-ALL:+AES-128-GCM:+AES-256-GCM:+CHACHA20-POLY1305:+AES-128-CCM:"
    "-GROUP-ALL:+GROUP-X25519:+GROUP-SECP256R1:+GROUP-SECP384R1:+GROUP-SECP521R1:%DISABLE_TLS13_COMPAT_MODE";

enum { BACKEND_OPENSSL = 1, BACKEND_GNUTLS = 2 };

static struct {
    int loaded;
    int backend;
    char path[512];
    char version[32];
    // ngtcp2
    __typeof__(&ngtcp2_version) version_fn;
    __typeof__(&ngtcp2_accept) accept;
    __typeof__(&ngtcp2_conn_server_new_versioned) server_new;
    __typeof__(&ngtcp2_conn_client_new_versioned) client_new;
    __typeof__(&ngtcp2_conn_del) conn_del;
    __typeof__(&ngtcp2_conn_read_pkt_versioned) read_pkt;
    __typeof__(&ngtcp2_conn_writev_stream_versioned) writev_stream;
    __typeof__(&ngtcp2_conn_writev_datagram_versioned) writev_datagram;
    __typeof__(&ngtcp2_conn_write_connection_close_versioned) write_connection_close;
    __typeof__(&ngtcp2_conn_get_expiry) get_expiry;
    __typeof__(&ngtcp2_conn_handle_expiry) handle_expiry;
    __typeof__(&ngtcp2_conn_open_bidi_stream) open_bidi;
    __typeof__(&ngtcp2_conn_open_uni_stream) open_uni;
    __typeof__(&ngtcp2_conn_extend_max_stream_offset) extend_max_stream_offset;
    __typeof__(&ngtcp2_conn_extend_max_offset) extend_max_offset;
    __typeof__(&ngtcp2_conn_set_tls_native_handle) set_tls_native_handle;
    __typeof__(&ngtcp2_conn_get_ccerr) get_ccerr;
    __typeof__(&ngtcp2_conn_get_tls_alert) get_tls_alert;
    __typeof__(&ngtcp2_conn_get_handshake_completed) get_handshake_completed;
    __typeof__(&ngtcp2_conn_get_remote_transport_params) get_remote_params;
    __typeof__(&ngtcp2_conn_get_path_max_tx_udp_payload_size) get_path_max_udp;
    __typeof__(&ngtcp2_conn_in_closing_period) in_closing;
    __typeof__(&ngtcp2_conn_in_draining_period) in_draining;
    __typeof__(&ngtcp2_ccerr_default) ccerr_default;
    __typeof__(&ngtcp2_ccerr_set_application_error) ccerr_set_application;
    __typeof__(&ngtcp2_ccerr_set_liberr) ccerr_set_liberr;
    __typeof__(&ngtcp2_ccerr_set_tls_alert) ccerr_set_tls_alert;
    __typeof__(&ngtcp2_settings_default_versioned) settings_default;
    __typeof__(&ngtcp2_transport_params_default_versioned) params_default;
    __typeof__(&ngtcp2_strerror) strerror_fn;
    // ngtcp2_crypto (callbacks passed by address)
    ngtcp2_client_initial client_initial_cb;
    ngtcp2_recv_client_initial recv_client_initial_cb;
    ngtcp2_recv_crypto_data recv_crypto_data_cb;
    ngtcp2_encrypt encrypt_cb;
    ngtcp2_decrypt decrypt_cb;
    ngtcp2_hp_mask hp_mask_cb;
    ngtcp2_recv_retry recv_retry_cb;
    ngtcp2_update_key update_key_cb;
    ngtcp2_delete_crypto_aead_ctx delete_aead_cb;
    ngtcp2_delete_crypto_cipher_ctx delete_cipher_cb;
    ngtcp2_get_path_challenge_data path_challenge_cb;
    ngtcp2_version_negotiation version_negotiation_cb;
    int (*ossl_init)(void);
    int (*ossl_ctx_new)(void **pctx, SSL *ssl);
    void (*ossl_ctx_del)(void *ctx);
    int (*ossl_configure_server)(SSL *ssl);
    int (*ossl_configure_client)(SSL *ssl);
    // OpenSSL (the libssl / libcrypto the crypto helper links)
    const SSL_METHOD *(*tls_server_method)(void);
    const SSL_METHOD *(*tls_client_method)(void);
    SSL_CTX *(*ctx_new)(const SSL_METHOD *);
    void (*ctx_free)(SSL_CTX *);
    int (*use_chain)(SSL_CTX *, const char *);
    int (*use_key)(SSL_CTX *, const char *, int);
    int (*check_key)(const SSL_CTX *);
    void (*set_alpn_select)(SSL_CTX *, acro_alpn_select_cb, void *);
    void (*set_verify)(SSL_CTX *, int, int (*)(int, X509_STORE_CTX *));
    int (*default_verify_paths)(SSL_CTX *);
    SSL *(*ssl_new)(SSL_CTX *);
    void (*ssl_free)(SSL *);
    int (*set_ex_data)(SSL *, int, void *);
    void *(*get_ex_data)(const SSL *, int);
    void (*set_accept_state)(SSL *);
    void (*set_connect_state)(SSL *);
    int (*set_alpn_protos)(SSL *, const unsigned char *, unsigned int);
    long (*ssl_ctrl)(SSL *, int, long, void *);
    int (*set1_host)(SSL *, const char *);
    int (*rand_bytes)(unsigned char *, int);
    unsigned long (*err_get)(void);
    void (*err_string)(unsigned long, char *, size_t);
    // GnuTLS (the one the GnuTLS helper links)
    int (*gnutls_configure_server)(gnutls_session_t);
    int (*gnutls_configure_client)(gnutls_session_t);
    int (*gt_alloc_cred)(gnutls_certificate_credentials_t *);
    void (*gt_free_cred)(gnutls_certificate_credentials_t);
    int (*gt_system_trust)(gnutls_certificate_credentials_t);
    int (*gt_key_file)(gnutls_certificate_credentials_t, const char *, const char *, int);
    int (*gt_init)(gnutls_session_t *, unsigned int);
    void (*gt_deinit)(gnutls_session_t);
    int (*gt_priority)(gnutls_session_t, const char *, const char **);
    void (*gt_set_ptr)(gnutls_session_t, void *);
    int (*gt_credentials)(gnutls_session_t, int, void *);
    int (*gt_alpn)(gnutls_session_t, const acro_gnutls_datum *, unsigned, unsigned);
    int (*gt_server_name)(gnutls_session_t, int, const void *, size_t);
    void (*gt_verify_cert)(gnutls_session_t, const char *, unsigned);
    int (*gt_rnd)(int, void *, size_t);
    const char *(*gt_strerror)(int);
} lib;

static void set_error(char *error, size_t size, const char *format, const char *detail) {
    if (error && size) snprintf(error, size, format, detail ? detail : "");
}

#ifdef WIN32
typedef HMODULE acro_handle;
static acro_handle open_library(const char *path) { return LoadLibraryA(path); }
static void *symbol(acro_handle handle, const char *name) { return (void *)GetProcAddress(handle, name); }
#else
typedef void *acro_handle;
static acro_handle open_library(const char *path) { return dlopen(path, RTLD_NOW | RTLD_LOCAL); }
static void *symbol(acro_handle handle, const char *name) { return dlsym(handle, name); }
#endif

static const char *const gnutls_candidates[] = {
#if defined(__APPLE__)
    "/opt/homebrew/lib/libngtcp2_crypto_gnutls.dylib",
    "/usr/local/lib/libngtcp2_crypto_gnutls.dylib",
#elif defined(WIN32)
    "ngtcp2_crypto_gnutls.dll",
#else
    "libngtcp2_crypto_gnutls.so.8",
    "libngtcp2_crypto_gnutls.so",
    "/usr/local/lib/libngtcp2_crypto_gnutls.so.8",
    "/usr/local/lib/libngtcp2_crypto_gnutls.so",
#endif
    NULL,
};

static const char *const candidates[] = {
#if defined(__APPLE__)
    "/opt/homebrew/opt/libngtcp2/lib/libngtcp2_crypto_ossl.dylib",
    "/usr/local/opt/libngtcp2/lib/libngtcp2_crypto_ossl.dylib",
    "/opt/local/lib/libngtcp2_crypto_ossl.dylib",
    "libngtcp2_crypto_ossl.dylib",
#elif defined(WIN32)
    "ngtcp2_crypto_ossl.dll",
    "libngtcp2_crypto_ossl.dll",
#else
    "libngtcp2_crypto_ossl.so.0",
    "libngtcp2_crypto_ossl.so",
    "/usr/local/lib/libngtcp2_crypto_ossl.so.0",
    "/usr/local/lib/libngtcp2_crypto_ossl.so",
#endif
    NULL,
};

// On Windows the helper's dependencies (ngtcp2.dll, libssl, libcrypto) are separate modules
// that GetProcAddress doesn't search through: look them up by name as well.
static void *find(acro_handle crypto, const char *name) {
    void *found = symbol(crypto, name);
#ifdef WIN32
    static const char *const modules[] = {"ngtcp2.dll", "libngtcp2.dll", "libssl-3-x64.dll", "libcrypto-3-x64.dll",
                                          "libssl-4-x64.dll", "libcrypto-4-x64.dll", NULL};
    for (int i = 0; !found && modules[i]; i++) {
        HMODULE module = GetModuleHandleA(modules[i]);
        if (module) found = (void *)GetProcAddress(module, name);
    }
#endif
    return found;
}

int acro_quic_load(char *error, size_t error_size) {
    if (lib.loaded) return 1;
    acro_handle handle = NULL;
    const char *custom = getenv("ACRO_NGTCP2_CRYPTO");
    if (custom && *custom) {
        handle = open_library(custom);
        if (!handle) {
            set_error(error, error_size, "ACRO_NGTCP2_CRYPTO (%s) couldn't be loaded", custom);
            return 0;
        }
        snprintf(lib.path, sizeof lib.path, "%s", custom);
    }
    for (int i = 0; !handle && candidates[i]; i++) {
        handle = open_library(candidates[i]);
        if (handle) snprintf(lib.path, sizeof lib.path, "%s", candidates[i]);
    }
    for (int i = 0; !handle && gnutls_candidates[i]; i++) {
        handle = open_library(gnutls_candidates[i]);
        if (handle) snprintf(lib.path, sizeof lib.path, "%s", gnutls_candidates[i]);
    }
    if (handle) lib.backend = symbol(handle, "ngtcp2_crypto_ossl_init") ? BACKEND_OPENSSL : BACKEND_GNUTLS;
    if (!handle) {
        set_error(error, error_size,
                  "no ngtcp2 crypto helper (libngtcp2_crypto_ossl with OpenSSL 3.5+, or libngtcp2_crypto_gnutls) was found%s: "
                  "install it (macOS: brew install libngtcp2; Debian 13 / Ubuntu 25.04+: apt install libngtcp2-crypto-gnutls8; "
                  "or build ngtcp2 1.x) or point ACRO_NGTCP2_CRYPTO at it",
                  "");
        return 0;
    }
#define LOAD(field, name)                                                                     \
    do {                                                                                      \
        *(void **)&lib.field = find(handle, name);                                            \
        if (!lib.field) {                                                                     \
            set_error(error, error_size, "%s is missing from ngtcp2 / its crypto helper / libssl", name); \
            return 0;                                                                         \
        }                                                                                     \
    } while (0)
    LOAD(version_fn, "ngtcp2_version");
    LOAD(accept, "ngtcp2_accept");
    LOAD(server_new, "ngtcp2_conn_server_new_versioned");
    LOAD(client_new, "ngtcp2_conn_client_new_versioned");
    LOAD(conn_del, "ngtcp2_conn_del");
    LOAD(read_pkt, "ngtcp2_conn_read_pkt_versioned");
    LOAD(writev_stream, "ngtcp2_conn_writev_stream_versioned");
    LOAD(writev_datagram, "ngtcp2_conn_writev_datagram_versioned");
    LOAD(write_connection_close, "ngtcp2_conn_write_connection_close_versioned");
    LOAD(get_expiry, "ngtcp2_conn_get_expiry");
    LOAD(handle_expiry, "ngtcp2_conn_handle_expiry");
    LOAD(open_bidi, "ngtcp2_conn_open_bidi_stream");
    LOAD(open_uni, "ngtcp2_conn_open_uni_stream");
    LOAD(extend_max_stream_offset, "ngtcp2_conn_extend_max_stream_offset");
    LOAD(extend_max_offset, "ngtcp2_conn_extend_max_offset");
    LOAD(set_tls_native_handle, "ngtcp2_conn_set_tls_native_handle");
    LOAD(get_ccerr, "ngtcp2_conn_get_ccerr");
    LOAD(get_tls_alert, "ngtcp2_conn_get_tls_alert");
    LOAD(get_handshake_completed, "ngtcp2_conn_get_handshake_completed");
    LOAD(get_remote_params, "ngtcp2_conn_get_remote_transport_params");
    LOAD(get_path_max_udp, "ngtcp2_conn_get_path_max_tx_udp_payload_size");
    LOAD(in_closing, "ngtcp2_conn_in_closing_period");
    LOAD(in_draining, "ngtcp2_conn_in_draining_period");
    LOAD(ccerr_default, "ngtcp2_ccerr_default");
    LOAD(ccerr_set_application, "ngtcp2_ccerr_set_application_error");
    LOAD(ccerr_set_liberr, "ngtcp2_ccerr_set_liberr");
    LOAD(ccerr_set_tls_alert, "ngtcp2_ccerr_set_tls_alert");
    LOAD(settings_default, "ngtcp2_settings_default_versioned");
    LOAD(params_default, "ngtcp2_transport_params_default_versioned");
    LOAD(strerror_fn, "ngtcp2_strerror");
    LOAD(client_initial_cb, "ngtcp2_crypto_client_initial_cb");
    LOAD(recv_client_initial_cb, "ngtcp2_crypto_recv_client_initial_cb");
    LOAD(recv_crypto_data_cb, "ngtcp2_crypto_recv_crypto_data_cb");
    LOAD(encrypt_cb, "ngtcp2_crypto_encrypt_cb");
    LOAD(decrypt_cb, "ngtcp2_crypto_decrypt_cb");
    LOAD(hp_mask_cb, "ngtcp2_crypto_hp_mask_cb");
    LOAD(recv_retry_cb, "ngtcp2_crypto_recv_retry_cb");
    LOAD(update_key_cb, "ngtcp2_crypto_update_key_cb");
    LOAD(delete_aead_cb, "ngtcp2_crypto_delete_crypto_aead_ctx_cb");
    LOAD(delete_cipher_cb, "ngtcp2_crypto_delete_crypto_cipher_ctx_cb");
    LOAD(path_challenge_cb, "ngtcp2_crypto_get_path_challenge_data_cb");
    LOAD(version_negotiation_cb, "ngtcp2_crypto_version_negotiation_cb");
    if (lib.backend == BACKEND_GNUTLS) {
        LOAD(gnutls_configure_server, "ngtcp2_crypto_gnutls_configure_server_session");
        LOAD(gnutls_configure_client, "ngtcp2_crypto_gnutls_configure_client_session");
        LOAD(gt_alloc_cred, "gnutls_certificate_allocate_credentials");
        LOAD(gt_free_cred, "gnutls_certificate_free_credentials");
        LOAD(gt_system_trust, "gnutls_certificate_set_x509_system_trust");
        LOAD(gt_key_file, "gnutls_certificate_set_x509_key_file");
        LOAD(gt_init, "gnutls_init");
        LOAD(gt_deinit, "gnutls_deinit");
        LOAD(gt_priority, "gnutls_priority_set_direct");
        LOAD(gt_set_ptr, "gnutls_session_set_ptr");
        LOAD(gt_credentials, "gnutls_credentials_set");
        LOAD(gt_alpn, "gnutls_alpn_set_protocols");
        LOAD(gt_server_name, "gnutls_server_name_set");
        LOAD(gt_verify_cert, "gnutls_session_set_verify_cert");
        LOAD(gt_rnd, "gnutls_rnd");
        LOAD(gt_strerror, "gnutls_strerror");
        goto loaded;
    }
    LOAD(ossl_init, "ngtcp2_crypto_ossl_init");
    LOAD(ossl_ctx_new, "ngtcp2_crypto_ossl_ctx_new");
    LOAD(ossl_ctx_del, "ngtcp2_crypto_ossl_ctx_del");
    LOAD(ossl_configure_server, "ngtcp2_crypto_ossl_configure_server_session");
    LOAD(ossl_configure_client, "ngtcp2_crypto_ossl_configure_client_session");
    LOAD(tls_server_method, "TLS_server_method");
    LOAD(tls_client_method, "TLS_client_method");
    LOAD(ctx_new, "SSL_CTX_new");
    LOAD(ctx_free, "SSL_CTX_free");
    LOAD(use_chain, "SSL_CTX_use_certificate_chain_file");
    LOAD(use_key, "SSL_CTX_use_PrivateKey_file");
    LOAD(check_key, "SSL_CTX_check_private_key");
    LOAD(set_alpn_select, "SSL_CTX_set_alpn_select_cb");
    LOAD(set_verify, "SSL_CTX_set_verify");
    LOAD(default_verify_paths, "SSL_CTX_set_default_verify_paths");
    LOAD(ssl_new, "SSL_new");
    LOAD(ssl_free, "SSL_free");
    LOAD(set_ex_data, "SSL_set_ex_data");
    LOAD(get_ex_data, "SSL_get_ex_data");
    LOAD(set_accept_state, "SSL_set_accept_state");
    LOAD(set_connect_state, "SSL_set_connect_state");
    LOAD(set_alpn_protos, "SSL_set_alpn_protos");
    LOAD(ssl_ctrl, "SSL_ctrl");
    LOAD(set1_host, "SSL_set1_host");
    LOAD(rand_bytes, "RAND_bytes");
    *(void **)&lib.err_get = find(handle, "ERR_get_error");
    *(void **)&lib.err_string = find(handle, "ERR_error_string_n");
    if (lib.ossl_init() != 0) {
        set_error(error, error_size, "ngtcp2_crypto_ossl_init failed (the OpenSSL it links needs the QUIC TLS API of 3.5+)%s", "");
        return 0;
    }
loaded:;
#undef LOAD
    const ngtcp2_info *info = lib.version_fn(0);
    snprintf(lib.version, sizeof lib.version, "%s%s", info && info->version_str ? info->version_str : "?",
             lib.backend == BACKEND_GNUTLS ? ", GnuTLS" : ", OpenSSL");
    lib.loaded = 1;
    return 1;
}

const char *acro_quic_library_path(void) { return lib.loaded ? lib.path : ""; }
const char *acro_quic_library_version(void) { return lib.loaded ? lib.version : ""; }

static void ssl_error(char *error, size_t size, const char *what) {
    char detail[256] = "";
    if (lib.err_get && lib.err_string) {
        unsigned long code = lib.err_get();
        if (code) lib.err_string(code, detail, sizeof detail);
    }
    if (error && size) snprintf(error, size, "%s%s%s", what, *detail ? ": " : "", detail);
}

static uint64_t now_ns(void) {
#ifdef WIN32
    static LARGE_INTEGER frequency;
    LARGE_INTEGER counter;
    if (!frequency.QuadPart) QueryPerformanceFrequency(&frequency);
    QueryPerformanceCounter(&counter);
    return (uint64_t)((double)counter.QuadPart * 1e9 / (double)frequency.QuadPart);
#else
    struct timespec time;
    clock_gettime(CLOCK_MONOTONIC, &time);
    return (uint64_t)time.tv_sec * 1000000000ULL + (uint64_t)time.tv_nsec;
#endif
}

static void random_bytes(uint8_t *out, size_t length) {
    if (lib.backend == BACKEND_GNUTLS) {
        if (lib.gt_rnd(ACRO_GNUTLS_RND_RANDOM, out, length) != 0) abort();
        return;
    }
    if (lib.rand_bytes(out, (int)length) != 1) abort();
}

// MARK: TLS contexts

struct acro_quic_tls {
    SSL_CTX *ctx;
    gnutls_certificate_credentials_t credentials;
    int server, verify;
};

static int select_h3(SSL *ssl, const unsigned char **out, unsigned char *out_length, const unsigned char *in,
                     unsigned int in_length, void *arg) {
    (void)ssl;
    (void)arg;
    for (unsigned int i = 0; i < in_length;) {
        unsigned int length = in[i];
        if (i + 1 + length > in_length) break;
        if (length == 2 && in[i + 1] == 'h' && in[i + 2] == '3') {
            *out = in + i + 1;
            *out_length = 2;
            return ACRO_SSL_TLSEXT_ERR_OK;
        }
        i += 1 + length;
    }
    return ACRO_SSL_TLSEXT_ERR_ALERT_FATAL;
}

acro_quic_tls *acro_quic_tls_server(const char *chain_path, const char *key_path, char *error, size_t error_size) {
    if (!acro_quic_load(error, error_size)) return NULL;
    if (lib.backend == BACKEND_GNUTLS) {
        gnutls_certificate_credentials_t credentials = NULL;
        int rv = lib.gt_alloc_cred(&credentials);
        if (rv == 0) rv = lib.gt_key_file(credentials, chain_path, key_path, ACRO_GNUTLS_X509_FMT_PEM);
        if (rv != 0) {
            set_error(error, error_size, "can't read the certificate chain or private key: %s", lib.gt_strerror(rv));
            if (credentials) lib.gt_free_cred(credentials);
            return NULL;
        }
        acro_quic_tls *tls = calloc(1, sizeof *tls);
        tls->credentials = credentials;
        tls->server = 1;
        return tls;
    }
    SSL_CTX *ctx = lib.ctx_new(lib.tls_server_method());
    if (!ctx) {
        ssl_error(error, error_size, "SSL_CTX_new failed");
        return NULL;
    }
    if (lib.use_chain(ctx, chain_path) != 1) {
        ssl_error(error, error_size, "can't read the certificate chain");
        lib.ctx_free(ctx);
        return NULL;
    }
    if (lib.use_key(ctx, key_path, ACRO_SSL_FILETYPE_PEM) != 1 || lib.check_key(ctx) != 1) {
        ssl_error(error, error_size, "can't read the private key, or it doesn't match the certificate");
        lib.ctx_free(ctx);
        return NULL;
    }
    lib.set_alpn_select(ctx, select_h3, NULL);
    acro_quic_tls *tls = calloc(1, sizeof *tls);
    tls->ctx = ctx;
    tls->server = 1;
    return tls;
}

acro_quic_tls *acro_quic_tls_client(int verify, char *error, size_t error_size) {
    if (!acro_quic_load(error, error_size)) return NULL;
    if (lib.backend == BACKEND_GNUTLS) {
        gnutls_certificate_credentials_t credentials = NULL;
        int rv = lib.gt_alloc_cred(&credentials);
        if (rv == 0 && verify) rv = lib.gt_system_trust(credentials) < 0 ? -1 : 0;
        if (rv != 0) {
            set_error(error, error_size, "GnuTLS credentials failed%s", "");
            if (credentials) lib.gt_free_cred(credentials);
            return NULL;
        }
        acro_quic_tls *tls = calloc(1, sizeof *tls);
        tls->credentials = credentials;
        tls->verify = verify;
        return tls;
    }
    SSL_CTX *ctx = lib.ctx_new(lib.tls_client_method());
    if (!ctx) {
        ssl_error(error, error_size, "SSL_CTX_new failed");
        return NULL;
    }
    if (verify) {
        lib.default_verify_paths(ctx);
        lib.set_verify(ctx, ACRO_SSL_VERIFY_PEER, NULL);
    } else {
        lib.set_verify(ctx, ACRO_SSL_VERIFY_NONE, NULL);
    }
    acro_quic_tls *tls = calloc(1, sizeof *tls);
    tls->ctx = ctx;
    return tls;
}

void acro_quic_tls_free(acro_quic_tls *tls) {
    if (!tls) return;
    if (tls->credentials) lib.gt_free_cred(tls->credentials);
    if (tls->ctx) lib.ctx_free(tls->ctx);
    free(tls);
}

// MARK: Connections

typedef struct send_stream {
    int64_t id;
    uint8_t *data;
    size_t length, capacity, sent;
    int fin, fin_sent, blocked;
    struct send_stream *next;
} send_stream;

typedef struct queued {
    uint8_t *data;
    size_t length;
    struct queued *next;
} queued;

typedef struct queued_event {
    acro_quic_event event;
    uint8_t *owned;
    struct queued_event *next;
} queued_event;

struct acro_quic_conn {
    ngtcp2_crypto_conn_ref conn_ref; // first: OpenSSL's app data points here
    ngtcp2_conn *conn;
    SSL *ssl;
    void *ossl_ctx;
    gnutls_session_t gnutls;
    int server;
    uint64_t local_storage[16], remote_storage[16]; // sockaddr bytes, aligned
    ngtcp2_path path;
    send_stream *streams;
    queued *datagrams, *datagrams_tail;
    size_t datagram_count;
    uint64_t dropped_datagrams;
    queued_event *events, *events_tail;
    size_t event_count;
    uint8_t *last_event_data;
    ngtcp2_ccerr close_error;
    int close_requested, close_sent, over;
    char error[256];
};

static ngtcp2_conn *get_conn(ngtcp2_crypto_conn_ref *ref) { return ((acro_quic_conn *)ref->user_data)->conn; }

static void push_event(acro_quic_conn *c, int kind, int64_t stream_id, const uint8_t *data, size_t length, int fin, uint64_t code) {
    // Datagrams are dropped (not queued) when the reader falls far behind; stream events never are.
    if (kind == ACRO_QUIC_EVENT_DATAGRAM && c->event_count >= 4096) return;
    queued_event *e = calloc(1, sizeof *e);
    if (length) {
        e->owned = malloc(length);
        memcpy(e->owned, data, length);
    }
    e->event.kind = kind;
    e->event.stream_id = stream_id;
    e->event.data = e->owned;
    e->event.length = length;
    e->event.fin = fin;
    e->event.code = code;
    if (c->events_tail) c->events_tail->next = e; else c->events = e;
    c->events_tail = e;
    c->event_count++;
}

static void rand_cb(uint8_t *dest, size_t length, const ngtcp2_rand_ctx *ctx) {
    (void)ctx;
    random_bytes(dest, length);
}

static int new_cid_cb(ngtcp2_conn *conn, ngtcp2_cid *cid, uint8_t *token, size_t cid_length, void *user_data) {
    (void)conn;
    (void)user_data;
    random_bytes(cid->data, cid_length);
    cid->datalen = cid_length;
    random_bytes(token, NGTCP2_STATELESS_RESET_TOKENLEN);
    return 0;
}

static int handshake_completed_cb(ngtcp2_conn *conn, void *user_data) {
    (void)conn;
    push_event(user_data, ACRO_QUIC_EVENT_HANDSHAKE, -1, NULL, 0, 0, 0);
    return 0;
}

static int recv_stream_data_cb(ngtcp2_conn *conn, uint32_t flags, int64_t stream_id, uint64_t offset, const uint8_t *data,
                               size_t length, void *user_data, void *stream_user_data) {
    (void)offset;
    (void)stream_user_data;
    push_event(user_data, ACRO_QUIC_EVENT_STREAM, stream_id, data, length, (flags & NGTCP2_STREAM_DATA_FLAG_FIN) != 0, 0);
    lib.extend_max_stream_offset(conn, stream_id, length);
    lib.extend_max_offset(conn, length);
    return 0;
}

static int recv_datagram_cb(ngtcp2_conn *conn, uint32_t flags, const uint8_t *data, size_t length, void *user_data) {
    (void)conn;
    (void)flags;
    push_event(user_data, ACRO_QUIC_EVENT_DATAGRAM, -1, data, length, 0, 0);
    return 0;
}

static int stream_reset_cb(ngtcp2_conn *conn, int64_t stream_id, uint64_t final_size, uint64_t code, void *user_data,
                           void *stream_user_data) {
    (void)conn;
    (void)final_size;
    (void)stream_user_data;
    push_event(user_data, ACRO_QUIC_EVENT_STREAM_RESET, stream_id, NULL, 0, 0, code);
    return 0;
}

static int stop_sending_cb(ngtcp2_conn *conn, int64_t stream_id, uint64_t code, void *user_data, void *stream_user_data) {
    (void)conn;
    (void)stream_user_data;
    push_event(user_data, ACRO_QUIC_EVENT_STREAM_RESET, stream_id, NULL, 0, 0, code);
    return 0;
}

static void fill_callbacks(ngtcp2_callbacks *cb, int server) {
    memset(cb, 0, sizeof *cb);
    if (server) {
        cb->recv_client_initial = lib.recv_client_initial_cb;
    } else {
        cb->client_initial = lib.client_initial_cb;
        cb->recv_retry = lib.recv_retry_cb;
    }
    cb->recv_crypto_data = lib.recv_crypto_data_cb;
    cb->handshake_completed = handshake_completed_cb;
    cb->encrypt = lib.encrypt_cb;
    cb->decrypt = lib.decrypt_cb;
    cb->hp_mask = lib.hp_mask_cb;
    cb->recv_stream_data = recv_stream_data_cb;
    cb->stream_reset = stream_reset_cb;
    cb->stream_stop_sending = stop_sending_cb;
    cb->rand = rand_cb;
    cb->get_new_connection_id = new_cid_cb;
    cb->update_key = lib.update_key_cb;
    cb->delete_crypto_aead_ctx = lib.delete_aead_cb;
    cb->delete_crypto_cipher_ctx = lib.delete_cipher_cb;
    cb->recv_datagram = recv_datagram_cb;
    cb->get_path_challenge_data = lib.path_challenge_cb;
    cb->version_negotiation = lib.version_negotiation_cb;
}

static void fill_settings(ngtcp2_settings *settings, ngtcp2_transport_params *params) {
    lib.settings_default(NGTCP2_SETTINGS_V1, settings);
    settings->initial_ts = now_ns();
    // Full-size packets from the start (no ramp-up while path MTU discovery runs), so a
    // 1200-byte game datagram fits a DATAGRAM frame right after the handshake. Paths with an MTU
    // below 1500 (some tunnels) drop the larger packets: docs/Networking.md "WebTransport".
    settings->max_tx_udp_payload_size = 1452;
    settings->no_tx_udp_payload_size_shaping = 1;
    lib.params_default(NGTCP2_TRANSPORT_PARAMS_V1, params);
    params->initial_max_data = 4 * 1024 * 1024;
    params->initial_max_stream_data_bidi_local = 256 * 1024;
    params->initial_max_stream_data_bidi_remote = 256 * 1024;
    params->initial_max_stream_data_uni = 256 * 1024;
    params->initial_max_streams_bidi = 16;
    params->initial_max_streams_uni = 16;
    params->max_idle_timeout = 30 * NGTCP2_SECONDS;
    params->max_datagram_frame_size = 65535;
    params->disable_active_migration = 1;
}

static acro_quic_conn *new_conn(const void *local, size_t local_length, const void *remote, size_t remote_length) {
    if (local_length > sizeof(((acro_quic_conn *)0)->local_storage) || remote_length > sizeof(((acro_quic_conn *)0)->remote_storage))
        return NULL;
    acro_quic_conn *c = calloc(1, sizeof *c);
    c->conn_ref.get_conn = get_conn;
    c->conn_ref.user_data = c;
    memcpy(c->local_storage, local, local_length);
    memcpy(c->remote_storage, remote, remote_length);
    c->path.local.addr = (ngtcp2_sockaddr *)c->local_storage;
    c->path.local.addrlen = (ngtcp2_socklen)local_length;
    c->path.remote.addr = (ngtcp2_sockaddr *)c->remote_storage;
    c->path.remote.addrlen = (ngtcp2_socklen)remote_length;
    lib.ccerr_default(&c->close_error);
    return c;
}

static int attach_gnutls(acro_quic_conn *c, acro_quic_tls *tls, const char *server_name, char *error, size_t error_size) {
    int rv = lib.gt_init(&c->gnutls, (tls->server ? ACRO_GNUTLS_SERVER : ACRO_GNUTLS_CLIENT) | ACRO_GNUTLS_NO_END_OF_EARLY_DATA);
    if (rv != 0) {
        set_error(error, error_size, "gnutls_init: %s", lib.gt_strerror(rv));
        c->gnutls = NULL;
        return 0;
    }
    if ((tls->server ? lib.gnutls_configure_server(c->gnutls) : lib.gnutls_configure_client(c->gnutls)) != 0) {
        set_error(error, error_size, "configuring the QUIC TLS session failed%s", "");
        return 0;
    }
    if ((rv = lib.gt_priority(c->gnutls, gnutls_priority, NULL)) != 0) {
        set_error(error, error_size, "gnutls_priority_set_direct: %s", lib.gt_strerror(rv));
        return 0;
    }
    lib.gt_set_ptr(c->gnutls, &c->conn_ref);
    if ((rv = lib.gt_credentials(c->gnutls, ACRO_GNUTLS_CRD_CERTIFICATE, tls->credentials)) != 0) {
        set_error(error, error_size, "gnutls_credentials_set: %s", lib.gt_strerror(rv));
        return 0;
    }
    acro_gnutls_datum alpn = {(unsigned char *)"h3", 2};
    lib.gt_alpn(c->gnutls, &alpn, 1, ACRO_GNUTLS_ALPN_MANDATORY | (tls->server ? ACRO_GNUTLS_ALPN_SERVER_PRECEDENCE : 0));
    if (!tls->server && server_name && *server_name) {
        int numeric = strchr(server_name, ':') != NULL;
        if (!numeric) {
            numeric = 1;
            for (const char *p = server_name; *p; p++) if ((*p < '0' || *p > '9') && *p != '.') numeric = 0;
        }
        const char *name = numeric ? "localhost" : server_name;
        lib.gt_server_name(c->gnutls, ACRO_GNUTLS_NAME_DNS, name, strlen(name));
        if (tls->verify) lib.gt_verify_cert(c->gnutls, server_name, 0);
    }
    lib.set_tls_native_handle(c->conn, c->gnutls);
    return 1;
}

static int attach_tls(acro_quic_conn *c, acro_quic_tls *tls, const char *server_name, char *error, size_t error_size) {
    if (lib.backend == BACKEND_GNUTLS) return attach_gnutls(c, tls, server_name, error, error_size);
    c->ssl = lib.ssl_new(tls->ctx);
    if (!c->ssl) {
        ssl_error(error, error_size, "SSL_new failed");
        return 0;
    }
    if (lib.ossl_ctx_new(&c->ossl_ctx, c->ssl) != 0) {
        set_error(error, error_size, "ngtcp2_crypto_ossl_ctx_new failed%s", "");
        return 0;
    }
    if ((tls->server ? lib.ossl_configure_server(c->ssl) : lib.ossl_configure_client(c->ssl)) != 0) {
        set_error(error, error_size, "configuring the QUIC TLS session failed%s", "");
        return 0;
    }
    lib.set_ex_data(c->ssl, 0, &c->conn_ref); // SSL_set_app_data
    if (tls->server) {
        lib.set_accept_state(c->ssl);
    } else {
        lib.set_connect_state(c->ssl);
        lib.set_alpn_protos(c->ssl, (const unsigned char *)"\x02h3", 3);
        if (server_name && *server_name) {
            int numeric = strchr(server_name, ':') != NULL;
            if (!numeric) {
                numeric = 1;
                for (const char *p = server_name; *p; p++) if ((*p < '0' || *p > '9') && *p != '.') numeric = 0;
            }
            if (!numeric) lib.ssl_ctrl(c->ssl, ACRO_SSL_CTRL_SET_TLSEXT_HOSTNAME, ACRO_TLSEXT_NAMETYPE_host_name, (void *)server_name);
            lib.set1_host(c->ssl, server_name);
        }
    }
    lib.set_tls_native_handle(c->conn, c->ossl_ctx);
    return 1;
}

int acro_quic_is_initial(const uint8_t *packet, size_t length) {
    if (!lib.loaded || length < 1200 || !(packet[0] & 0x80)) return 0;
    ngtcp2_pkt_hd header;
    return lib.accept(&header, packet, length) == 0;
}

acro_quic_conn *acro_quic_accept(acro_quic_tls *tls, const uint8_t *packet, size_t length, const void *local, size_t local_length,
                                 const void *remote, size_t remote_length, char *error, size_t error_size) {
    if (!lib.loaded || !tls || !tls->server) {
        set_error(error, error_size, "QUIC isn't loaded%s", "");
        return NULL;
    }
    ngtcp2_pkt_hd header;
    if (lib.accept(&header, packet, length) != 0) {
        set_error(error, error_size, "not a client's first packet%s", "");
        return NULL;
    }
    acro_quic_conn *c = new_conn(local, local_length, remote, remote_length);
    if (!c) {
        set_error(error, error_size, "address too long%s", "");
        return NULL;
    }
    c->server = 1;
    ngtcp2_callbacks callbacks;
    fill_callbacks(&callbacks, 1);
    ngtcp2_settings settings;
    ngtcp2_transport_params params;
    fill_settings(&settings, &params);
    params.original_dcid = header.dcid;
    params.original_dcid_present = 1;
    ngtcp2_cid scid;
    scid.datalen = 18;
    random_bytes(scid.data, scid.datalen);
    int rv = lib.server_new(&c->conn, &header.scid, &scid, &c->path, header.version, NGTCP2_CALLBACKS_V1, &callbacks,
                            NGTCP2_SETTINGS_V1, &settings, NGTCP2_TRANSPORT_PARAMS_V1, &params, NULL, c);
    if (rv != 0) {
        set_error(error, error_size, "ngtcp2_conn_server_new: %s", lib.strerror_fn(rv));
        free(c);
        return NULL;
    }
    if (!attach_tls(c, tls, NULL, error, error_size)) {
        acro_quic_free(c);
        return NULL;
    }
    if (acro_quic_read(c, packet, length) != 0 && !c->close_requested) {
        set_error(error, error_size, "the first packet failed: %s", c->error);
        acro_quic_free(c);
        return NULL;
    }
    return c;
}

acro_quic_conn *acro_quic_connect(acro_quic_tls *tls, const char *server_name, const void *local, size_t local_length,
                                  const void *remote, size_t remote_length, char *error, size_t error_size) {
    if (!lib.loaded || !tls || tls->server) {
        set_error(error, error_size, "QUIC isn't loaded%s", "");
        return NULL;
    }
    acro_quic_conn *c = new_conn(local, local_length, remote, remote_length);
    if (!c) {
        set_error(error, error_size, "address too long%s", "");
        return NULL;
    }
    ngtcp2_callbacks callbacks;
    fill_callbacks(&callbacks, 0);
    ngtcp2_settings settings;
    ngtcp2_transport_params params;
    fill_settings(&settings, &params);
    ngtcp2_cid dcid, scid;
    dcid.datalen = 18;
    random_bytes(dcid.data, dcid.datalen);
    scid.datalen = 18;
    random_bytes(scid.data, scid.datalen);
    int rv = lib.client_new(&c->conn, &dcid, &scid, &c->path, NGTCP2_PROTO_VER_V1, NGTCP2_CALLBACKS_V1, &callbacks,
                            NGTCP2_SETTINGS_V1, &settings, NGTCP2_TRANSPORT_PARAMS_V1, &params, NULL, c);
    if (rv != 0) {
        set_error(error, error_size, "ngtcp2_conn_client_new: %s", lib.strerror_fn(rv));
        free(c);
        return NULL;
    }
    if (!attach_tls(c, tls, server_name, error, error_size)) {
        acro_quic_free(c);
        return NULL;
    }
    return c;
}

static void fail(acro_quic_conn *c, int rv) {
    if (c->close_requested) return;
    snprintf(c->error, sizeof c->error, "%s", lib.strerror_fn(rv));
    if (rv == NGTCP2_ERR_CRYPTO) {
        lib.ccerr_set_tls_alert(&c->close_error, lib.get_tls_alert(c->conn), NULL, 0);
    } else {
        lib.ccerr_set_liberr(&c->close_error, rv, NULL, 0);
    }
    c->close_requested = 1;
}

static void peer_closed(acro_quic_conn *c) {
    if (c->over) return;
    const ngtcp2_ccerr *peer = lib.get_ccerr(c->conn);
    push_event(c, ACRO_QUIC_EVENT_CLOSED, -1, peer ? peer->reason : NULL, peer ? peer->reasonlen : 0, 0, peer ? peer->error_code : 0);
    c->over = 1;
}

int acro_quic_read(acro_quic_conn *c, const uint8_t *packet, size_t length) {
    if (c->over) return -1;
    ngtcp2_pkt_info info = {0};
    int rv = lib.read_pkt(c->conn, &c->path, NGTCP2_PKT_INFO_V1, &info, packet, length, now_ns());
    if (rv == 0) return 0;
    switch (rv) {
    case NGTCP2_ERR_DRAINING: // the peer closed
        peer_closed(c);
        return -1;
    case NGTCP2_ERR_DROP_CONN:
    case NGTCP2_ERR_CLOSING:
        snprintf(c->error, sizeof c->error, "%s", lib.strerror_fn(rv));
        push_event(c, ACRO_QUIC_EVENT_CLOSED, -1, NULL, 0, 0, 0);
        c->over = 1;
        return -1;
    default:
        fail(c, rv);
        return -1;
    }
}

static send_stream *stream_for(acro_quic_conn *c, int64_t id) {
    for (send_stream *s = c->streams; s; s = s->next) if (s->id == id) return s;
    send_stream *s = calloc(1, sizeof *s);
    s->id = id;
    s->next = c->streams;
    c->streams = s;
    return s;
}

static send_stream *next_stream(acro_quic_conn *c) {
    for (send_stream *s = c->streams; s; s = s->next) {
        if (!s->blocked && (s->sent < s->length || (s->fin && !s->fin_sent))) return s;
    }
    return NULL;
}

static void pop_datagram(acro_quic_conn *c) {
    queued *d = c->datagrams;
    if (!d) return;
    c->datagrams = d->next;
    if (!c->datagrams) c->datagrams_tail = NULL;
    c->datagram_count--;
    free(d->data);
    free(d);
}

long acro_quic_write(acro_quic_conn *c, uint8_t *out, size_t capacity) {
    if (c->over) return -1;
    ngtcp2_pkt_info info = {0};
    uint64_t ts = now_ns();
    if (c->close_requested) {
        if (c->close_sent || lib.in_closing(c->conn) || lib.in_draining(c->conn)) {
            c->over = 1;
            return -1;
        }
        c->close_sent = 1;
        ngtcp2_ssize n = lib.write_connection_close(c->conn, NULL, NGTCP2_PKT_INFO_V1, &info, out, capacity, &c->close_error, ts);
        return n > 0 ? (long)n : -1;
    }
    for (send_stream *s = c->streams; s; s = s->next) s->blocked = 0;
    for (;;) {
        send_stream *s = next_stream(c);
        ngtcp2_ssize n;
        if (s) {
            ngtcp2_vec vec = {s->data + s->sent, s->length - s->sent};
            ngtcp2_ssize written = -1;
            uint32_t flags = NGTCP2_WRITE_STREAM_FLAG_MORE | (s->fin ? NGTCP2_WRITE_STREAM_FLAG_FIN : 0);
            n = lib.writev_stream(c->conn, NULL, NGTCP2_PKT_INFO_V1, &info, out, capacity, &written, flags, s->id, &vec,
                                  vec.len ? 1 : 0, ts);
            if (written >= 0) {
                s->sent += (size_t)written;
                if (s->fin && s->sent == s->length) s->fin_sent = 1;
            }
            if (n == NGTCP2_ERR_WRITE_MORE) continue;
            if (n == NGTCP2_ERR_STREAM_DATA_BLOCKED || n == NGTCP2_ERR_STREAM_SHUT_WR || n == NGTCP2_ERR_STREAM_NOT_FOUND) {
                s->blocked = 1;
                if (n != NGTCP2_ERR_STREAM_DATA_BLOCKED) s->sent = s->length, s->fin_sent = 1; // gone: forget it
                continue;
            }
        } else if (c->datagrams) {
            ngtcp2_vec vec = {c->datagrams->data, c->datagrams->length};
            int accepted = 0;
            n = lib.writev_datagram(c->conn, NULL, NGTCP2_PKT_INFO_V1, &info, out, capacity, &accepted,
                                    NGTCP2_WRITE_DATAGRAM_FLAG_MORE, 0, &vec, 1, ts);
            if (n == NGTCP2_ERR_WRITE_MORE) {
                pop_datagram(c);
                continue;
            }
            if (n == NGTCP2_ERR_INVALID_ARGUMENT || n == NGTCP2_ERR_INVALID_STATE) {
                c->dropped_datagrams++;
                pop_datagram(c);
                continue;
            }
            if (n >= 0 && accepted) pop_datagram(c);
        } else {
            n = lib.writev_stream(c->conn, NULL, NGTCP2_PKT_INFO_V1, &info, out, capacity, NULL, 0, -1, NULL, 0, ts);
        }
        if (n < 0) {
            fail(c, (int)n);
            return acro_quic_write(c, out, capacity);
        }
        return (long)n;
    }
}

int acro_quic_tick(acro_quic_conn *c) {
    if (c->over) return -1;
    if (c->close_requested) return 0;
    uint64_t now = now_ns();
    if (lib.get_expiry(c->conn) > now) return 0;
    int rv = lib.handle_expiry(c->conn, now);
    if (rv == 0) return 0;
    if (rv == NGTCP2_ERR_IDLE_CLOSE) {
        snprintf(c->error, sizeof c->error, "idle timeout");
        push_event(c, ACRO_QUIC_EVENT_CLOSED, -1, NULL, 0, 0, 0);
        c->over = 1;
        return -1;
    }
    fail(c, rv);
    return 0;
}

int64_t acro_quic_open_stream(acro_quic_conn *c, int bidirectional) {
    int64_t id = -1;
    int rv = bidirectional ? lib.open_bidi(c->conn, &id, NULL) : lib.open_uni(c->conn, &id, NULL);
    return rv == 0 ? id : -1;
}

int acro_quic_stream_write(acro_quic_conn *c, int64_t stream_id, const uint8_t *data, size_t length, int fin) {
    send_stream *s = stream_for(c, stream_id);
    if (s->fin) return -1;
    if (s->length + length > s->capacity) {
        size_t capacity = s->capacity ? s->capacity : 256;
        while (capacity < s->length + length) capacity *= 2;
        uint8_t *grown = realloc(s->data, capacity);
        if (!grown) return -1;
        s->data = grown;
        s->capacity = capacity;
    }
    if (length) memcpy(s->data + s->length, data, length);
    s->length += length;
    if (fin) s->fin = 1;
    return 0;
}

size_t acro_quic_max_datagram(acro_quic_conn *c) {
    if (!lib.get_handshake_completed(c->conn)) return 0;
    const ngtcp2_transport_params *remote = lib.get_remote_params(c->conn);
    if (!remote || remote->max_datagram_frame_size == 0) return 0;
    // A short header (1 + connection id + packet number 4), the AEAD tag, the frame's type and length.
    size_t path = lib.get_path_max_udp(c->conn);
    size_t room = path > 64 ? path - 1 - 20 - 4 - 16 - 3 : 0;
    size_t frame = remote->max_datagram_frame_size > 3 ? (size_t)remote->max_datagram_frame_size - 3 : 0;
    return room < frame ? room : frame;
}

uint64_t acro_quic_dropped_datagrams(acro_quic_conn *c) { return c->dropped_datagrams; }

int acro_quic_send_datagram(acro_quic_conn *c, const uint8_t *data, size_t length) {
    if (c->over || c->close_requested || length == 0 || length > acro_quic_max_datagram(c)) {
        c->dropped_datagrams++;
        return -1;
    }
    // Stale game state is worthless: keep the newest 256 while congestion control holds them back.
    while (c->datagram_count >= 256) {
        pop_datagram(c);
        c->dropped_datagrams++;
    }
    queued *d = calloc(1, sizeof *d);
    d->data = malloc(length);
    memcpy(d->data, data, length);
    d->length = length;
    if (c->datagrams_tail) c->datagrams_tail->next = d; else c->datagrams = d;
    c->datagrams_tail = d;
    c->datagram_count++;
    return 0;
}

int acro_quic_poll(acro_quic_conn *c, acro_quic_event *event) {
    free(c->last_event_data);
    c->last_event_data = NULL;
    queued_event *e = c->events;
    if (!e) return 0;
    c->events = e->next;
    if (!c->events) c->events_tail = NULL;
    c->event_count--;
    *event = e->event;
    c->last_event_data = e->owned;
    free(e);
    return 1;
}

void acro_quic_close(acro_quic_conn *c, uint64_t code, const char *reason) {
    if (c->close_requested || c->over) return;
    size_t length = reason ? strlen(reason) : 0;
    lib.ccerr_set_application(&c->close_error, code, (const uint8_t *)reason, length);
    c->close_requested = 1;
}

int acro_quic_is_established(acro_quic_conn *c) { return lib.get_handshake_completed(c->conn) != 0; }
int acro_quic_is_over(acro_quic_conn *c) { return c->over; }
const char *acro_quic_error(acro_quic_conn *c) { return c->error; }

void acro_quic_free(acro_quic_conn *c) {
    if (!c) return;
    if (c->conn) lib.conn_del(c->conn);
    if (c->ssl) {
        lib.set_ex_data(c->ssl, 0, NULL);
        lib.ssl_free(c->ssl);
    }
    if (c->ossl_ctx) lib.ossl_ctx_del(c->ossl_ctx);
    if (c->gnutls) {
        lib.gt_set_ptr(c->gnutls, NULL);
        lib.gt_deinit(c->gnutls);
    }
    while (c->streams) {
        send_stream *s = c->streams;
        c->streams = s->next;
        free(s->data);
        free(s);
    }
    while (c->datagrams) pop_datagram(c);
    acro_quic_event ignored;
    while (acro_quic_poll(c, &ignored)) {}
    free(c->last_event_data);
    free(c);
}

#endif
