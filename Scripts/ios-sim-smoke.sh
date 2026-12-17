#!/usr/bin/env bash
# Builds an iOS app, runs it in the iOS Simulator and takes a screenshot (docs/iOS.md).
#
#   Scripts/ios-sim-smoke.sh [--device <name or UDID>] [--seconds <n>] [--out <dir>] [--no-build]
#                            [--package <dir>] [--product <executable>] [--pack <file.pack>] [--release]
#                            [--device-build] [-- <launch arguments>]
#
# Default: the IOSSmoke smoke check (Checks/IOSSmoke, ENGINE_IOS_SMOKE=1), which needs no pack. With
# --product <name> --pack <file>, any executable whose main calls `GamePlayer.main(module:)` or
# `Engine.runApp` (an exported game's player), with the pack copied into the app; --package
# builds it in another package (default: the engine). A real game, SampleGame from the samples
# checkout beside the engine (its IOSPlayer, ACRO_IOS_PLAYER=1):
#
#   ../editor/.build/debug/Editor --cook ../samples/Projects/SampleGame --platform macos --gpu astc --out /tmp/sg
#   Scripts/ios-sim-smoke.sh --package ../samples --product IOSPlayer --pack /tmp/sg/SampleGame.pack
#
# Paths (--out, default <package>/.build-ios-sim/smoke) are relative to the package.
#
# What it does, step by step (the iOS exporter does the same):
#   1. swift build --triple arm64-apple-ios17.0-simulator --sdk <iphonesimulator SDK>
#      (SwiftPM builds C targets and resource bundles for iOS; the scratch path keeps it apart
#      from the macOS build)
#   2. assembles <out>/<product>.app: the executable, Info.plist (UIScene manifest, launch screen,
#      full screen, no status bar), the resource bundles (Acro_EngineCore.bundle: shaders, fonts)
#      and the pack, then signs it ad hoc (the simulator needs a signature, not an identity)
#   3. boots the simulator device (default: the first available iPhone) unless it's booted
#   4. simctl install, simctl launch with stdout/stderr to <out>/<product>.log
#   5. waits --seconds (default 8), takes <out>/<product>.png, terminates the app, prints the log
#      and shuts the device down again if this script booted it
#
# Exit status 0 when the app was still running at the screenshot and logged no error.
# Device build check (compiles, unsigned): Scripts/ios-sim-smoke.sh --device-build
set -euo pipefail
engine_dir="$(cd "$(dirname "$0")/.." && pwd)"

package="$engine_dir" device="" seconds=8 out=".build-ios-sim/smoke" build=1 product="IOSSmoke" pack="" configuration=debug device_build=0
launch_args=()
while [[ $# -gt 0 ]]; do
    case "$1" in
        --device) device=$2; shift ;;
        --seconds) seconds=$2; shift ;;
        --out) out=$2; shift ;;
        --no-build) build=0 ;;
        --product) product=$2; shift ;;
        --package) package=$(cd "$2" && pwd); shift ;;
        --pack) pack=$(cd "$(dirname "$2")" && pwd)/$(basename "$2"); shift ;;
        --release) configuration=release ;;
        --device-build) device_build=1 ;;
        --) shift; launch_args=("$@"); break ;;
        -h|--help) sed -n '2,5p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "Unknown option $1" >&2; exit 2 ;;
    esac
    shift
done
cd "$package"
# The smoke check and player targets are only in their packages with these set.
[[ $product == IOSSmoke ]] && export ENGINE_IOS_SMOKE=1
[[ $product == IOSPlayer ]] && export ACRO_IOS_PLAYER=1

if [[ $device_build == 1 ]]; then
    # An iOS device build (arm64-apple-ios), unsigned: checks that everything compiles and links.
    sdk=$(xcrun --sdk iphoneos --show-sdk-path)
    swift build -j 4 -c "$configuration" --product "$product" --scratch-path .build-ios-device --triple arm64-apple-ios17.0 --sdk "$sdk"
    echo "Built $(swift build -c "$configuration" --scratch-path .build-ios-device --triple arm64-apple-ios17.0 --sdk "$sdk" --show-bin-path)/$product"
    exit 0
fi

sdk=$(xcrun --sdk iphonesimulator --show-sdk-path)
build_flags=(-c "$configuration" --scratch-path .build-ios-sim --triple arm64-apple-ios17.0-simulator --sdk "$sdk")
if [[ $build == 1 ]]; then
    echo "Building $product for the iOS Simulator ($configuration)..."
    swift build -j 4 "${build_flags[@]}" --product "$product"
fi
bin=$(swift build "${build_flags[@]}" --show-bin-path)
[[ -x $bin/$product ]] || { echo "No $bin/$product (build it first)" >&2; exit 1; }

# The app bundle (flat on iOS: everything at the top level).
mkdir -p "$out"
app="$out/$product.app"
rm -rf "$app"
mkdir -p "$app"
cp "$bin/$product" "$app/$product"
# SwiftPM links with the deployment target as the SDK version (LC_BUILD_VERSION sdk 17.0); iOS
# then runs the app in compatibility mode (letterboxed, scaled to an older phone's screen size).
# Record the real SDK version.
xcrun vtool -set-build-version iossim 17.0 "$(xcrun --sdk iphonesimulator --show-sdk-version)" -replace \
    -output "$app/$product" "$app/$product" >/dev/null 2>&1
for bundle in "$bin"/*.bundle; do [[ -d $bundle ]] && cp -R "$bundle" "$app/"; done
[[ -n $pack ]] && cp "$pack" "$app/"
bundle_id="dev.acro.$(echo "$product" | tr -cd '[:alnum:]-')"
cat > "$app/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key><string>en</string>
    <key>CFBundleExecutable</key><string>$product</string>
    <key>CFBundleIdentifier</key><string>$bundle_id</string>
    <key>CFBundleInfoDictionaryVersion</key><string>6.0</string>
    <key>CFBundleName</key><string>$product</string>
    <key>CFBundleDisplayName</key><string>$product</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>1.0</string>
    <key>CFBundleVersion</key><string>1</string>
    <key>CFBundleSupportedPlatforms</key><array><string>iPhoneSimulator</string></array>
    <key>LSRequiresIPhoneOS</key><true/>
    <key>MinimumOSVersion</key><string>17.0</string>
    <key>UIDeviceFamily</key><array><integer>1</integer><integer>2</integer></array>
    <key>UIRequiredDeviceCapabilities</key><array><string>metal</string></array>
    <key>UILaunchScreen</key><dict/>
    <key>UIRequiresFullScreen</key><true/>
    <key>UIStatusBarHidden</key><true/>
    <key>CADisableMinimumFrameDurationOnPhone</key><true/>
    <key>UISupportedInterfaceOrientations</key>
    <array><string>UIInterfaceOrientationPortrait</string><string>UIInterfaceOrientationLandscapeLeft</string><string>UIInterfaceOrientationLandscapeRight</string></array>
    <key>UISupportedInterfaceOrientations~ipad</key>
    <array><string>UIInterfaceOrientationPortrait</string><string>UIInterfaceOrientationPortraitUpsideDown</string><string>UIInterfaceOrientationLandscapeLeft</string><string>UIInterfaceOrientationLandscapeRight</string></array>
    <key>UIApplicationSceneManifest</key>
    <dict>
        <key>UIApplicationSupportsMultipleScenes</key><false/>
        <key>UISceneConfigurations</key>
        <dict>
            <key>UIWindowSceneSessionRoleApplication</key>
            <array><dict>
                <key>UISceneConfigurationName</key><string>Default</string>
                <key>UISceneDelegateClassName</key><string>AcroSceneDelegate</string>
            </dict></array>
        </dict>
    </dict>
</dict>
</plist>
PLIST
plutil -lint "$app/Info.plist" >/dev/null
codesign --force --sign - --timestamp=none "$app" >/dev/null 2>&1 || codesign --force --sign - "$app"
echo "App: $app ($bundle_id)"

# The simulator device: the one named, else the first available iPhone.
if [[ -z $device ]]; then
    device=$(xcrun simctl list devices available -j | python3 -c '
import json, sys
devices = [d for runtime, ds in json.load(sys.stdin)["devices"].items() if "iOS" in runtime for d in ds]
iphones = [d for d in devices if d["name"].startswith("iPhone")]
print((iphones or devices)[0]["udid"])')
fi
state=$(xcrun simctl list devices -j | python3 -c '
import json, sys
want = sys.argv[1]
for ds in json.load(sys.stdin)["devices"].values():
    for d in ds:
        if want in (d["udid"], d["name"]) and d.get("isAvailable", True): print(d["udid"], d["state"]); sys.exit()
print("? ?")' "$device")
udid=${state% *}; state=${state#* }
[[ $udid != "?" ]] || { echo "No simulator device '$device' (xcrun simctl list devices)" >&2; exit 1; }
booted_here=0
if [[ $state != Booted ]]; then
    echo "Booting $device ($udid)..."
    xcrun simctl boot "$udid"
    booted_here=1
fi
cleanup() { [[ $booted_here == 1 ]] && { echo "Shutting down $udid"; xcrun simctl shutdown "$udid" || true; }; }
trap cleanup EXIT
xcrun simctl bootstatus "$udid" -b >/dev/null

xcrun simctl terminate "$udid" "$bundle_id" >/dev/null 2>&1 || true
xcrun simctl install "$udid" "$app"
log="$out/$product.log"
: > "$log"
echo "Launching..."
launched=$(xcrun simctl launch --terminate-running-process --stdout="$PWD/$log" --stderr="$PWD/$log" "$udid" "$bundle_id" ${launch_args[@]+"${launch_args[@]}"})
echo "$launched"
pid=${launched##*: }
sleep "$seconds"
shot="$out/$product.png"
xcrun simctl io "$udid" screenshot "$shot" >/dev/null
running=0
# Simulator apps are processes on the Mac: check the launched one is still alive.
kill -0 "$pid" 2>/dev/null && running=1
xcrun simctl terminate "$udid" "$bundle_id" >/dev/null 2>&1 || true
echo "--- $log"
cat "$log"
echo "---"
echo "Screenshot: $shot"
if [[ $running != 1 ]]; then echo "FAIL: the app wasn't running at the screenshot" >&2; exit 1; fi
if grep -qiE "error|fatal|couldn't start" "$log"; then echo "FAIL: the log has errors" >&2; exit 1; fi
echo "OK"
