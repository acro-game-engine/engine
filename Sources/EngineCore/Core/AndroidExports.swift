#if os(Android)
// Foundation on Android doesn't re-export the C library the way it re-exports Glibc on Linux, so
// modules that import Engine get Bionic (sinf, signal, ...) from here, as Linux code gets Glibc.
@_exported import Android
#endif
