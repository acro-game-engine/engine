// The engine's NativeActivity glue (docs/Android.md). Android's NativeActivity loads the game's
// shared library (the manifest's android.app.lib_name) and calls ANativeActivity_onCreate on the
// app's main thread; that hands over to the game's `acro_android_main` (a `@_cdecl` Swift
// function, which calls `Engine.runApp`). Everything after that, the activity's callbacks, input,
// sensors and frames, runs on the main thread's ALooper (AndroidApp.swift). Unlike the NDK's
// android_native_app_glue there is no second thread: the engine is @MainActor, and Swift's main
// actor is this thread.
#ifdef __ANDROID__
#include "CAndroid.h"

#include <jni.h>
#include <pthread.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

static ANativeActivity *current_activity;

ANativeActivity *acro_android_activity(void) { return current_activity; }

/// The game's entry point: `@_cdecl("acro_android_main") public func androidMain() { Engine.runApp { ... } }`.
/// Weak, so a library without one links and reports the mistake instead.
extern void acro_android_main(void) __attribute__((weak));

__attribute__((visibility("default")))
void ANativeActivity_onCreate(ANativeActivity *activity, void *saved_state, size_t saved_state_size) {
    (void)saved_state;
    (void)saved_state_size;
    current_activity = activity;
    acro_android_redirect_stdio("Acro");
    if (acro_android_main) {
        acro_android_main();
    } else {
        __android_log_print(ANDROID_LOG_FATAL, "Acro",
                            "The library defines no acro_android_main (@_cdecl(\"acro_android_main\") calling Engine.runApp)");
        ANativeActivity_finish(activity);
    }
}

// MARK: - stdio to logcat

static int stdio_redirected;
static const char *stdio_tag = "Acro";

static void *stdio_reader(void *arg) {
    int fd = (int)(intptr_t)arg;
    char buffer[4096];
    size_t used = 0;
    for (;;) {
        ssize_t count = read(fd, buffer + used, sizeof(buffer) - 1 - used);
        if (count <= 0) break;
        used += (size_t)count;
        buffer[used] = 0;
        char *start = buffer;
        char *newline;
        while ((newline = strchr(start, '\n')) != NULL) {
            *newline = 0;
            __android_log_write(ANDROID_LOG_INFO, stdio_tag, start);
            start = newline + 1;
        }
        used = (size_t)(buffer + used - start);
        if (used == sizeof(buffer) - 1) {  // a line longer than the buffer: write it as it is
            __android_log_write(ANDROID_LOG_INFO, stdio_tag, buffer);
            used = 0;
        } else {
            memmove(buffer, start, used);
        }
    }
    return NULL;
}

void acro_android_redirect_stdio(const char *tag) {
    if (stdio_redirected) return;
    stdio_redirected = 1;
    stdio_tag = tag;
    int fds[2];
    if (pipe(fds) != 0) return;
    setvbuf(stdout, NULL, _IOLBF, 0);
    setvbuf(stderr, NULL, _IONBF, 0);
    dup2(fds[1], STDOUT_FILENO);
    dup2(fds[1], STDERR_FILENO);
    close(fds[1]);
    pthread_t thread;
    if (pthread_create(&thread, NULL, stdio_reader, (void *)(intptr_t)fds[0]) == 0) pthread_detach(thread);
}

// MARK: - JNI helpers

static JNIEnv *main_env(ANativeActivity *activity) { return activity ? activity->env : NULL; }

static void clear_exception(JNIEnv *env) {
    if ((*env)->ExceptionCheck(env)) (*env)->ExceptionClear(env);
}

int32_t acro_android_unicode_char(ANativeActivity *activity, int32_t key_code, int32_t meta_state) {
    JNIEnv *env = main_env(activity);
    if (!env) return 0;
    jclass cls = (*env)->FindClass(env, "android/view/KeyEvent");
    if (!cls) { clear_exception(env); return 0; }
    jmethodID init = (*env)->GetMethodID(env, cls, "<init>", "(II)V");
    jmethodID get = (*env)->GetMethodID(env, cls, "getUnicodeChar", "(I)I");
    int32_t result = 0;
    if (init && get) {
        jobject event = (*env)->NewObject(env, cls, init, (jint)AKEY_EVENT_ACTION_DOWN, (jint)key_code);
        if (event) {
            result = (*env)->CallIntMethod(env, event, get, (jint)meta_state);
            (*env)->DeleteLocalRef(env, event);
        }
    }
    clear_exception(env);
    (*env)->DeleteLocalRef(env, cls);
    return result;
}

void acro_android_set_soft_keyboard(ANativeActivity *activity, int visible) {
    JNIEnv *env = main_env(activity);
    if (!env) return;
    jobject act = activity->clazz;
    jclass context = (*env)->FindClass(env, "android/content/Context");
    jfieldID field = context ? (*env)->GetStaticFieldID(env, context, "INPUT_METHOD_SERVICE", "Ljava/lang/String;") : NULL;
    jobject service = field ? (*env)->GetStaticObjectField(env, context, field) : NULL;
    jclass activity_class = (*env)->GetObjectClass(env, act);
    jmethodID get_service = (*env)->GetMethodID(env, activity_class, "getSystemService", "(Ljava/lang/String;)Ljava/lang/Object;");
    jobject imm = (service && get_service) ? (*env)->CallObjectMethod(env, act, get_service, service) : NULL;
    jmethodID get_window = (*env)->GetMethodID(env, activity_class, "getWindow", "()Landroid/view/Window;");
    jobject window = get_window ? (*env)->CallObjectMethod(env, act, get_window) : NULL;
    jclass window_class = window ? (*env)->GetObjectClass(env, window) : NULL;
    jmethodID get_decor = window_class ? (*env)->GetMethodID(env, window_class, "getDecorView", "()Landroid/view/View;") : NULL;
    jobject decor = get_decor ? (*env)->CallObjectMethod(env, window, get_decor) : NULL;
    if (imm && decor) {
        jclass imm_class = (*env)->GetObjectClass(env, imm);
        if (visible) {
            jmethodID show = (*env)->GetMethodID(env, imm_class, "showSoftInput", "(Landroid/view/View;I)Z");
            if (show) (*env)->CallBooleanMethod(env, imm, show, decor, (jint)0);
        } else {
            jclass view_class = (*env)->GetObjectClass(env, decor);
            jmethodID token = (*env)->GetMethodID(env, view_class, "getWindowToken", "()Landroid/os/IBinder;");
            jobject binder = token ? (*env)->CallObjectMethod(env, decor, token) : NULL;
            jmethodID hide = (*env)->GetMethodID(env, imm_class, "hideSoftInputFromWindow", "(Landroid/os/IBinder;I)Z");
            if (hide && binder) (*env)->CallBooleanMethod(env, imm, hide, binder, (jint)0);
        }
    }
    clear_exception(env);
    // NativeActivity's own call as well: on some devices only one of the two works.
    if (visible) ANativeActivity_showSoftInput(activity, ANATIVEACTIVITY_SHOW_SOFT_INPUT_IMPLICIT);
    else ANativeActivity_hideSoftInput(activity, 0);
}

static jobject decor_view(JNIEnv *env, jobject activity, jobject *window_out) {
    jclass activity_class = (*env)->GetObjectClass(env, activity);
    jmethodID get_window = (*env)->GetMethodID(env, activity_class, "getWindow", "()Landroid/view/Window;");
    jobject window = get_window ? (*env)->CallObjectMethod(env, activity, get_window) : NULL;
    if (window_out) *window_out = window;
    if (!window) return NULL;
    jclass window_class = (*env)->GetObjectClass(env, window);
    jmethodID get_decor = (*env)->GetMethodID(env, window_class, "getDecorView", "()Landroid/view/View;");
    return get_decor ? (*env)->CallObjectMethod(env, window, get_decor) : NULL;
}

void acro_android_set_immersive(ANativeActivity *activity) {
    ANativeActivity_setWindowFlags(activity, AWINDOW_FLAG_FULLSCREEN | AWINDOW_FLAG_KEEP_SCREEN_ON, 0);
    JNIEnv *env = main_env(activity);
    if (!env) return;
    jobject window = NULL;
    jobject decor = decor_view(env, activity->clazz, &window);
    if (decor) {
        // SYSTEM_UI_FLAG_IMMERSIVE_STICKY | FULLSCREEN | HIDE_NAVIGATION | LAYOUT_FULLSCREEN |
        // LAYOUT_HIDE_NAVIGATION | LAYOUT_STABLE
        jclass view_class = (*env)->GetObjectClass(env, decor);
        jmethodID set = (*env)->GetMethodID(env, view_class, "setSystemUiVisibility", "(I)V");
        if (set) (*env)->CallVoidMethod(env, decor, set, (jint)0x1706);
    }
    clear_exception(env);
    if (window) {
        // layoutInDisplayCutoutMode = LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES (API 28).
        jclass window_class = (*env)->GetObjectClass(env, window);
        jmethodID get_attributes = (*env)->GetMethodID(env, window_class, "getAttributes", "()Landroid/view/WindowManager$LayoutParams;");
        jmethodID set_attributes = (*env)->GetMethodID(env, window_class, "setAttributes", "(Landroid/view/WindowManager$LayoutParams;)V");
        jobject attributes = get_attributes ? (*env)->CallObjectMethod(env, window, get_attributes) : NULL;
        if (attributes && set_attributes) {
            jclass params_class = (*env)->GetObjectClass(env, attributes);
            jfieldID mode = (*env)->GetFieldID(env, params_class, "layoutInDisplayCutoutMode", "I");
            if (mode) {
                (*env)->SetIntField(env, attributes, mode, 1);
                (*env)->CallVoidMethod(env, window, set_attributes, attributes);
            }
        }
    }
    clear_exception(env);
}

/* Asks for the display's highest refresh rate at its current resolution: the window's
   `preferredDisplayModeId` (API 23), which Android honors over its default 60 Hz for apps that
   don't ask. Returns that refresh rate (Hz), or 0 when it couldn't be read. */
float acro_android_request_max_refresh_rate(ANativeActivity *activity) {
    JNIEnv *env = main_env(activity);
    if (!env) return 0;
    float best_rate = 0;
    jobject act = activity->clazz;
    jclass activity_class = (*env)->GetObjectClass(env, act);
    jmethodID get_wm = (*env)->GetMethodID(env, activity_class, "getWindowManager", "()Landroid/view/WindowManager;");
    jobject wm = get_wm ? (*env)->CallObjectMethod(env, act, get_wm) : NULL;
    clear_exception(env);
    jobject display = NULL;
    if (wm) {
        jclass wm_class = (*env)->GetObjectClass(env, wm);
        jmethodID get_display = (*env)->GetMethodID(env, wm_class, "getDefaultDisplay", "()Landroid/view/Display;");
        display = get_display ? (*env)->CallObjectMethod(env, wm, get_display) : NULL;
        clear_exception(env);
    }
    if (!display) return 0;
    jclass display_class = (*env)->GetObjectClass(env, display);
    jmethodID get_mode = (*env)->GetMethodID(env, display_class, "getMode", "()Landroid/view/Display$Mode;");
    jmethodID get_modes = (*env)->GetMethodID(env, display_class, "getSupportedModes", "()[Landroid/view/Display$Mode;");
    jobject current = get_mode ? (*env)->CallObjectMethod(env, display, get_mode) : NULL;
    jobjectArray modes = get_modes ? (jobjectArray)(*env)->CallObjectMethod(env, display, get_modes) : NULL;
    clear_exception(env);
    if (!current || !modes) return 0;
    jclass mode_class = (*env)->GetObjectClass(env, current);
    jmethodID mode_id = (*env)->GetMethodID(env, mode_class, "getModeId", "()I");
    jmethodID mode_rate = (*env)->GetMethodID(env, mode_class, "getRefreshRate", "()F");
    jmethodID mode_width = (*env)->GetMethodID(env, mode_class, "getPhysicalWidth", "()I");
    jmethodID mode_height = (*env)->GetMethodID(env, mode_class, "getPhysicalHeight", "()I");
    if (!mode_id || !mode_rate || !mode_width || !mode_height) { clear_exception(env); return 0; }
    jint width = (*env)->CallIntMethod(env, current, mode_width), height = (*env)->CallIntMethod(env, current, mode_height);
    jint best_id = (*env)->CallIntMethod(env, current, mode_id);
    best_rate = (*env)->CallFloatMethod(env, current, mode_rate);
    jsize count = (*env)->GetArrayLength(env, modes);
    for (jsize i = 0; i < count; i++) {
        jobject mode = (*env)->GetObjectArrayElement(env, modes, i);
        if (!mode) continue;
        if ((*env)->CallIntMethod(env, mode, mode_width) == width && (*env)->CallIntMethod(env, mode, mode_height) == height) {
            float rate = (*env)->CallFloatMethod(env, mode, mode_rate);
            if (rate > best_rate + 0.5f) { best_rate = rate; best_id = (*env)->CallIntMethod(env, mode, mode_id); }
        }
        (*env)->DeleteLocalRef(env, mode);
    }
    clear_exception(env);
    jobject window = NULL;
    decor_view(env, act, &window);
    clear_exception(env);
    if (window) {
        jclass window_class = (*env)->GetObjectClass(env, window);
        jmethodID get_attributes = (*env)->GetMethodID(env, window_class, "getAttributes", "()Landroid/view/WindowManager$LayoutParams;");
        jmethodID set_attributes = (*env)->GetMethodID(env, window_class, "setAttributes", "(Landroid/view/WindowManager$LayoutParams;)V");
        jobject attributes = get_attributes ? (*env)->CallObjectMethod(env, window, get_attributes) : NULL;
        if (attributes && set_attributes) {
            jclass params_class = (*env)->GetObjectClass(env, attributes);
            jfieldID preferred = (*env)->GetFieldID(env, params_class, "preferredDisplayModeId", "I");
            if (preferred) {
                (*env)->SetIntField(env, attributes, preferred, best_id);
                (*env)->CallVoidMethod(env, window, set_attributes, attributes);
            }
        }
    }
    clear_exception(env);
    return best_rate;
}

static jint call_int(JNIEnv *env, jobject object, const char *name) {
    if (!object) return 0;
    jclass cls = (*env)->GetObjectClass(env, object);
    jmethodID method = (*env)->GetMethodID(env, cls, name, "()I");
    if (!method) { clear_exception(env); return 0; }
    jint value = (*env)->CallIntMethod(env, object, method);
    clear_exception(env);
    return value;
}

int acro_android_safe_insets(ANativeActivity *activity, int32_t insets[4]) {
    insets[0] = insets[1] = insets[2] = insets[3] = 0;
    JNIEnv *env = main_env(activity);
    if (!env) return 0;
    jobject decor = decor_view(env, activity->clazz, NULL);
    if (!decor) { clear_exception(env); return 0; }
    jclass view_class = (*env)->GetObjectClass(env, decor);
    jmethodID get_insets = (*env)->GetMethodID(env, view_class, "getRootWindowInsets", "()Landroid/view/WindowInsets;");
    jobject window_insets = get_insets ? (*env)->CallObjectMethod(env, decor, get_insets) : NULL;
    clear_exception(env);
    if (!window_insets) return 0;
    // System bars still showing (deprecated in API 30, still answered).
    insets[0] = call_int(env, window_insets, "getSystemWindowInsetTop");
    insets[1] = call_int(env, window_insets, "getSystemWindowInsetLeft");
    insets[2] = call_int(env, window_insets, "getSystemWindowInsetBottom");
    insets[3] = call_int(env, window_insets, "getSystemWindowInsetRight");
    // The display cutout (API 28).
    jclass insets_class = (*env)->GetObjectClass(env, window_insets);
    jmethodID get_cutout = (*env)->GetMethodID(env, insets_class, "getDisplayCutout", "()Landroid/view/DisplayCutout;");
    jobject cutout = get_cutout ? (*env)->CallObjectMethod(env, window_insets, get_cutout) : NULL;
    clear_exception(env);
    if (cutout) {
        const char *names[4] = {"getSafeInsetTop", "getSafeInsetLeft", "getSafeInsetBottom", "getSafeInsetRight"};
        for (int i = 0; i < 4; i++) {
            jint value = call_int(env, cutout, names[i]);
            if (value > insets[i]) insets[i] = value;
        }
    }
    return 1;
}

// MARK: - Frames

void acro_android_post_frame_callback(void (*callback)(int64_t frame_nanos, void *data), void *data) {
    AChoreographer *choreographer = AChoreographer_getInstance();
    if (!choreographer) return;
#if __ANDROID_API__ >= 29
    AChoreographer_postFrameCallback64(choreographer, callback, data);
#else
    // Before API 29 only the `long` callback exists. 64-bit ABIs only (arm64-v8a, x86_64), where
    // `long` is 64 bits, so it has the same signature.
    _Static_assert(sizeof(long) == sizeof(int64_t), "32-bit Android ABIs are not supported");
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
    AChoreographer_postFrameCallback(choreographer, (AChoreographer_frameCallback)callback, data);
#pragma clang diagnostic pop
#endif
}

// MARK: - The main dispatch queue

extern int _dispatch_get_main_queue_handle_4CF(void);
extern void _dispatch_main_queue_callback_4CF(void *message);

int acro_android_main_queue_fd(void) { return _dispatch_get_main_queue_handle_4CF(); }

void acro_android_drain_main_queue(void) {
    uint64_t value;
    // The eventfd is non-blocking: this only clears its counter.
    (void)read(_dispatch_get_main_queue_handle_4CF(), &value, sizeof(value));
    _dispatch_main_queue_callback_4CF(NULL);
}
#endif
