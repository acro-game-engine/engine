#!/usr/bin/env bash
# Android smoke test (docs/Android.md): cross-compiles a NativeActivity library (by default the
# AndroidSmoke smoke check), packages a minimal APK without Gradle (aapt2 link + zip + zipalign +
# apksigner, debug keystore), installs it on an emulator (started headless if none is running),
# launches it, takes a screenshot, injects a tap and checks logcat for the frames and the touch.
#
#   Scripts/android-emulator-smoke.sh                # build, package, run, check
#   Scripts/android-emulator-smoke.sh --package-only # stop after the APK (prints its path)
#
# Environment (all optional):
#   ANDROID_HOME        Android SDK (default ~/Library/Android/sdk)
#   ANDROID_NDK_HOME    NDK (default: the newest under $ANDROID_HOME/ndk)
#   SWIFT               Swift with the Android SDK installed (default ~/.swiftly/bin/swift, else swift)
#   SWIFT_SDK           Swift SDK target (default aarch64-unknown-linux-android28)
#   CONFIG              debug or release (default debug; debug libraries are stripped of DWARF)
#   PRODUCT             the dynamic library product to package (default AndroidSmoke)
#   PACKAGE             the Swift package that has it (default: this engine checkout)
#   APP_ID              application id (default dev.acro.androidsmoke)
#   APP_LABEL           launcher label (default the product)
#   PACK                a cooked .pack to ship in assets/acro/ (found by GamePlayer.findPack)
#   AVD                 emulator to start (default acro_phone)
#   EMULATOR_GPU        -gpu mode for a started emulator (default swiftshader_indirect)
#   OUT                 work and output folder (default .build-android/apk)
#   KEEP_EMULATOR=1     leave an emulator this script started running
#
# The parts task E (the editor's Android exporter) needs are the staging layout and the manifest:
# lib/arm64-v8a/ (the game library, the Swift runtime libraries it needs, libc++_shared.so) and
# assets/acro/ (manifest.txt, engine/Shaders/*.spv, engine/Fonts/, the game's .pack).
set -euo pipefail

ENGINE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
PACKAGE_DIR="$(cd "${PACKAGE:-$ENGINE_DIR}" && pwd)"
cd "$PACKAGE_DIR"

PACKAGE_ONLY=0
[[ "${1:-}" == "--package-only" ]] && PACKAGE_ONLY=1

ANDROID_HOME="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
if [[ -z "${ANDROID_NDK_HOME:-}" ]]; then
    ANDROID_NDK_HOME="$(ls -d "$ANDROID_HOME"/ndk/* 2>/dev/null | sort -V | tail -1)"
fi
SWIFT="${SWIFT:-$( [[ -x "$HOME/.swiftly/bin/swift" ]] && echo "$HOME/.swiftly/bin/swift" || echo swift )}"
SWIFT_SDK="${SWIFT_SDK:-aarch64-unknown-linux-android28}"
CONFIG="${CONFIG:-debug}"
PRODUCT="${PRODUCT:-AndroidSmoke}"
APP_ID="${APP_ID:-dev.acro.androidsmoke}"
APP_LABEL="${APP_LABEL:-$PRODUCT}"
AVD="${AVD:-acro_phone}"
EMULATOR_GPU="${EMULATOR_GPU:-swiftshader_indirect}"
OUT="${OUT:-$PACKAGE_DIR/.build-android/apk}"
MIN_SDK="${SWIFT_SDK##*android}"
ABI=arm64-v8a
NDK_TRIPLE=aarch64-linux-android

BUILD_TOOLS="$(ls -d "$ANDROID_HOME"/build-tools/* | sort -V | tail -1)"
PLATFORM="$(ls -d "$ANDROID_HOME"/platforms/android-* | sort -V | tail -1)"
TARGET_SDK="${PLATFORM##*android-}"
ADB="$ANDROID_HOME/platform-tools/adb"
NDK_BIN="$(ls -d "$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin | head -1)"
NDK_LIB="$(dirname "$NDK_BIN")/sysroot/usr/lib/$NDK_TRIPLE"
# The Swift SDK's runtime libraries (swift sdk install puts bundles in one of these).
SWIFT_SDK_DIR=""
for root in "$HOME/Library/org.swift.swiftpm/swift-sdks" "$HOME/.swiftpm/swift-sdks" "${XDG_CONFIG_HOME:-$HOME/.config}/swiftpm/swift-sdks"; do
    candidate="$(ls -d "$root"/*android*.artifactbundle/*/swift-resources/usr/lib/swift-aarch64 2>/dev/null | sort -V | tail -1 || true)"
    [[ -n "$candidate" ]] && SWIFT_SDK_DIR="$candidate" && break
done
SWIFT_LIBS="$SWIFT_SDK_DIR/android"
[[ -d "$SWIFT_LIBS" ]] || { echo "error: no Swift Android SDK found (swift sdk install ..., docs/Android.md)"; exit 1; }

step() { printf '\n== %s\n' "$*"; }

# 1. Build
step "Building $PRODUCT ($CONFIG) for $SWIFT_SDK"
ENGINE_ANDROID=1 "$SWIFT" build -j 4 -c "$CONFIG" --swift-sdk "$SWIFT_SDK" --scratch-path .build-android --product "$PRODUCT"
CONFIG_DIR="$( [[ "$CONFIG" == release ]] && echo Release || echo Debug )"
PRODUCTS="$PACKAGE_DIR/.build-android/out/Products/$CONFIG_DIR-android-aarch64"
[[ -d "$PRODUCTS" ]] || PRODUCTS="$PACKAGE_DIR/.build-android/$CONFIG"
LIB="$PRODUCTS/lib$PRODUCT.so"
[[ -f "$LIB" ]] || { echo "error: $LIB wasn't built"; exit 1; }

# 2. Stage lib/ and assets/
STAGE="$OUT/stage"
step "Staging $STAGE"
rm -rf "$STAGE"
mkdir -p "$STAGE/lib/$ABI" "$STAGE/assets/acro/engine"
"$NDK_BIN/llvm-strip" --strip-debug -o "$STAGE/lib/$ABI/lib$PRODUCT.so" "$LIB"
# The Swift runtime libraries the library needs, transitively, and libc++_shared.so. The
# system's own libraries (libc, libm, liblog, libandroid, libvulkan, libz ...) stay out.
queue=("$STAGE/lib/$ABI/lib$PRODUCT.so")
while ((${#queue[@]})); do
    current="${queue[0]}"; queue=("${queue[@]:1}")
    for needed in $("$NDK_BIN/llvm-readelf" -d "$current" | sed -n 's/.*(NEEDED).*\[\(.*\)\]/\1/p'); do
        [[ -f "$STAGE/lib/$ABI/$needed" ]] && continue
        if [[ -f "$SWIFT_LIBS/$needed" ]]; then
            cp "$SWIFT_LIBS/$needed" "$STAGE/lib/$ABI/"
        elif [[ "$needed" == libc++_shared.so ]]; then
            cp "$NDK_LIB/libc++_shared.so" "$STAGE/lib/$ABI/"
        else
            continue
        fi
        queue+=("$STAGE/lib/$ABI/$needed")
    done
done
# Engine resources: the Vulkan shaders (SPIR-V) and fonts, from the EngineCore resource bundle.
RESOURCES="$PRODUCTS/Acro_EngineCore.bundle"
[[ -d "$RESOURCES" ]] || RESOURCES="$PRODUCTS/Acro_EngineCore.resources"
[[ -d "$RESOURCES" ]] || RESOURCES="$ENGINE_DIR/Sources/EngineCore"
(cd "$RESOURCES" && find Shaders -name '*.spv' && find Fonts -type f) | while read -r file; do
    mkdir -p "$STAGE/assets/acro/engine/$(dirname "$file")"
    cp "$RESOURCES/$file" "$STAGE/assets/acro/engine/$file"
done
if [[ -n "${PACK:-}" ]]; then cp "$PACK" "$STAGE/assets/acro/"; fi
# manifest.txt: a version stamp, then every file (AndroidAssets extracts them on first launch).
(cd "$STAGE/assets/acro" && {
    echo "acro-assets $(find . -type f ! -name manifest.txt -exec cksum {} + | cksum | cut -d' ' -f1)"
    find . -type f ! -name manifest.txt | sed 's|^\./||' | sort
} > manifest.txt)
du -sh "$STAGE/lib/$ABI" "$STAGE/assets" | sed 's/^/   /'

# 3. AndroidManifest.xml: NativeActivity, no Java code; Vulkan 1.1 required.
cat > "$OUT/AndroidManifest.xml" <<EOF
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="$APP_ID" android:versionCode="1" android:versionName="1.0">
    <uses-sdk android:minSdkVersion="$MIN_SDK" android:targetSdkVersion="$TARGET_SDK" />
    <uses-feature android:name="android.hardware.vulkan.version" android:version="0x401000" android:required="true" />
    <uses-feature android:name="android.hardware.vulkan.level" android:version="0" android:required="true" />
    <uses-feature android:glEsVersion="0x00030000" android:required="false" />
    <uses-permission android:name="android.permission.INTERNET" />
    <application android:label="$APP_LABEL" android:hasCode="false" android:extractNativeLibs="true"
        android:debuggable="true" android:theme="@android:style/Theme.NoTitleBar.Fullscreen">
        <activity android:name="android.app.NativeActivity" android:exported="true"
            android:configChanges="orientation|screenSize|screenLayout|smallestScreenSize|keyboard|keyboardHidden|navigation|uiMode|density|fontScale|layoutDirection|locale"
            android:screenOrientation="unspecified" android:launchMode="singleTask"
            android:windowSoftInputMode="adjustNothing">
            <meta-data android:name="android.app.lib_name" android:value="$PRODUCT" />
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
EOF

# 4. APK: aapt2 link (manifest + assets), zip in the libraries, align, sign.
APK="$OUT/$PRODUCT.apk"
step "Packaging $APK"
"$BUILD_TOOLS/aapt2" link -o "$OUT/unsigned.apk" --manifest "$OUT/AndroidManifest.xml" -I "$PLATFORM/android.jar" \
    -A "$STAGE/assets"
(cd "$STAGE" && zip -q -r "$OUT/unsigned.apk" lib)
"$BUILD_TOOLS/zipalign" -f -p 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
KEYSTORE="$HOME/.android/debug.keystore"
if [[ ! -f "$KEYSTORE" ]]; then
    mkdir -p "$(dirname "$KEYSTORE")"
    keytool -genkeypair -keystore "$KEYSTORE" -storepass android -keypass android -alias androiddebugkey \
        -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US"
fi
"$BUILD_TOOLS/apksigner" sign --ks "$KEYSTORE" --ks-pass pass:android --key-pass pass:android --out "$APK" "$OUT/aligned.apk"
rm -f "$OUT/unsigned.apk" "$OUT/aligned.apk"
ls -lh "$APK" | awk '{print "   " $5 " " $9}'
if ((PACKAGE_ONLY)); then echo "$APK"; exit 0; fi

# 5. Emulator
STARTED_EMULATOR=0
if ! "$ADB" devices | grep -q 'emulator-.*device$'; then
    step "Starting emulator $AVD (-gpu $EMULATOR_GPU)"
    nohup "$ANDROID_HOME/emulator/emulator" -avd "$AVD" -no-window -no-audio -no-snapshot -no-boot-anim \
        -gpu "$EMULATOR_GPU" > "$OUT/emulator.log" 2>&1 &
    STARTED_EMULATOR=1
fi
cleanup() {
    if ((STARTED_EMULATOR)) && [[ "${KEEP_EMULATOR:-0}" != 1 ]]; then "$ADB" emu kill >/dev/null 2>&1 || true; fi
}
trap cleanup EXIT
"$ADB" wait-for-device
until [[ "$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" == 1 ]]; do sleep 2; done
echo "   Vulkan driver: $("$ADB" shell getprop ro.hardware.vulkan | tr -d '\r'), API $("$ADB" shell getprop ro.build.version.sdk | tr -d '\r')"
"$ADB" shell input keyevent KEYCODE_WAKEUP >/dev/null 2>&1 || true
"$ADB" shell wm dismiss-keyguard >/dev/null 2>&1 || true
# No "Viewing full screen" hint over the first frames (immersive mode's first-run confirmation).
"$ADB" shell settings put secure immersive_mode_confirmations confirmed >/dev/null 2>&1 || true

# 6. Install, launch, screenshot, tap
step "Installing and launching $APP_ID"
"$ADB" install -r "$APK" >/dev/null
"$ADB" shell am force-stop "$APP_ID"
"$ADB" logcat -c
"$ADB" shell am start -W -n "$APP_ID/android.app.NativeActivity" | sed 's/^/   /'
LOG="$OUT/logcat.txt"
for _ in $(seq 1 90); do
    "$ADB" logcat -d -s Acro:V AndroidRuntime:E DEBUG:V > "$LOG" || true
    grep -q "120 frames" "$LOG" && break
    [[ "$PRODUCT" != AndroidSmoke ]] && grep -q "Engine\|Acro" "$LOG" && sleep "${STARTUP_SECONDS:-20}" && break
    grep -qE "F Acro|Fatal signal|FATAL EXCEPTION" "$LOG" && break
    sleep 1
done
"$ADB" exec-out screencap -p > "$OUT/screenshot.png"
echo "   screenshot: $OUT/screenshot.png"
# Frames advance: a second screenshot a few seconds later differs (any game with motion on screen).
sleep 3
"$ADB" exec-out screencap -p > "$OUT/screenshot-later.png"
SIZE="$("$ADB" shell wm size | sed -n 's/.*: \([0-9]*\)x\([0-9]*\).*/\1 \2/p' | tail -1)"
read -r WIDTH HEIGHT <<< "$SIZE"
step "Tapping at $((WIDTH / 2)),$((HEIGHT / 2)) px"
"$ADB" shell input tap $((WIDTH / 2)) $((HEIGHT / 2))
sleep 2
"$ADB" exec-out screencap -p > "$OUT/screenshot-after-tap.png"
"$ADB" logcat -d -s Acro:V AndroidRuntime:E DEBUG:V > "$LOG" || true

# Background and foreground: the window (and the Vulkan surface) is destroyed and recreated.
step "Home, then back to the app"
"$ADB" shell input keyevent KEYCODE_HOME
sleep 2
"$ADB" shell am start -n "$APP_ID/android.app.NativeActivity" >/dev/null
sleep 4
# Landscape: a resized window and swapchain.
step "Rotating to landscape"
"$ADB" shell settings put system accelerometer_rotation 0
"$ADB" shell settings put system user_rotation 1
sleep 5
"$ADB" exec-out screencap -p > "$OUT/screenshot-landscape.png"
echo "   screenshot: $OUT/screenshot-landscape.png"
"$ADB" shell settings put system user_rotation 0
sleep 2
# Back is Key.escape (the game decides what it does; the smoke test only logs it).
"$ADB" shell input keyevent KEYCODE_BACK
sleep 2
"$ADB" logcat -d -s Acro:V AndroidRuntime:E DEBUG:V > "$LOG" || true

# 7. Check
step "logcat (Acro), $LOG"
grep -E "AndroidSmoke|Engine|Vulkan|error|fault|Fatal" "$LOG" | head -40 | sed 's/^/   /'
status=0
if grep -q "120 frames" "$LOG" || ! cmp -s "$OUT/screenshot.png" "$OUT/screenshot-later.png"; then
    echo "OK: frames render"
else
    echo "FAIL: no frames (see $LOG and the screenshots)"; status=1
fi
if [[ "$PRODUCT" == AndroidSmoke ]]; then
    grep -q "touch #.* began" "$LOG" && echo "OK: the tap arrived as a touch" || { echo "FAIL: no touch logged"; status=1; }
fi
grep -q "Process.*died\|Fatal signal" "$LOG" && { echo "FAIL: the app crashed (see $LOG)"; status=1; }
"$ADB" shell pidof "$APP_ID" >/dev/null && echo "OK: still running after background, foreground and rotation" || { echo "FAIL: the app isn't running"; status=1; }
grep -q "made a new Vulkan surface" "$LOG" && echo "OK: the Vulkan surface was recreated for the new window" || echo "note: the window wasn't recreated"
grep -q "Back pressed" "$LOG" && echo "OK: Back arrived as Key.escape" || echo "note: no Back key logged"
grep -q "DispatchQueue.main ran" "$LOG" && echo "OK: the main queue runs" || echo "note: no main-queue line (only AndroidSmoke logs it)"
exit $status
