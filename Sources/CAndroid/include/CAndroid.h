// Android platform glue for the engine (ENGINE_ANDROID=1 builds only; see docs/Android.md):
// the NativeActivity entry point, the NDK headers AndroidWindow / AndroidApp use, and a few
// helpers that are easier in C (stdio to logcat, JNI for typed characters).
#ifndef CANDROID_H
#define CANDROID_H

#ifdef __ANDROID__
#include <android/asset_manager.h>
#include <android/choreographer.h>
#include <android/configuration.h>
#include <android/input.h>
#include <android/keycodes.h>
#include <android/log.h>
#include <android/looper.h>
#include <android/native_activity.h>
#include <android/native_window.h>
#include <android/sensor.h>
#include <android/window.h>
#include <stddef.h>
#include <stdint.h>
#include <sys/system_properties.h>

#ifdef __cplusplus
extern "C" {
#endif

/// The activity `ANativeActivity_onCreate` was last called with (NULL before).
ANativeActivity *acro_android_activity(void);

/// Sends everything written to standard output and standard error to logcat under `tag`, a line
/// at a time (a thread reads a pipe). Android discards both otherwise. Idempotent.
void acro_android_redirect_stdio(const char *tag);

/// The character a key event types (KeyEvent.getUnicodeChar through JNI), 0 for none. Call on
/// the activity's main thread.
int32_t acro_android_unicode_char(ANativeActivity *activity, int32_t key_code, int32_t meta_state);

/// Shows or hides the soft keyboard (InputMethodManager through JNI; ANativeActivity_showSoftInput
/// does nothing on many devices). Call on the activity's main thread.
void acro_android_set_soft_keyboard(ANativeActivity *activity, int visible);

/// Full screen: hides the status and navigation bars (immersive sticky: a swipe from the edge
/// shows them for a moment), draws under the display cutout, keeps the screen on.
void acro_android_set_immersive(ANativeActivity *activity);

/// Asks for the display's highest refresh rate at its current resolution (the window's
/// `preferredDisplayModeId`); returns it in Hz, or 0 when it couldn't be read.
float acro_android_request_max_refresh_rate(ANativeActivity *activity);

/// The insets, in pixels, of the area clear of the display cutout and any system bars still on
/// screen (WindowInsets through JNI): top, left, bottom, right. Returns 0 (and zeros) when the
/// window isn't attached yet.
int acro_android_safe_insets(ANativeActivity *activity, int32_t insets[4]);

/// AChoreographer_postFrameCallback64 when the device has it (API 29), else the 32-bit
/// AChoreographer_postFrameCallback. `callback` receives the frame time in nanoseconds.
void acro_android_post_frame_callback(void (*callback)(int64_t frame_nanos, void *data), void *data);

// libdispatch's hooks for running the main queue from a foreign event loop (what CoreFoundation's
// run loop uses on Linux): an eventfd that becomes readable when work is queued, and the drain.
// AndroidApp watches the fd on the main thread's ALooper, so `DispatchQueue.main` and `@MainActor`
// tasks run there.
int acro_android_main_queue_fd(void);
void acro_android_drain_main_queue(void);

#ifdef __cplusplus
}
#endif
#endif  // __ANDROID__
#endif  // CANDROID_H
