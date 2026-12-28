// shim.cpp
// Trivial shim: adds DT_NEEDED for android.hardware.security.keymint-V1-ndk
// so old binaries linked against "ndk_platform" resolve its symbols.
extern "C" void __keymint_ndk_platform_shim_keepalive() {}
