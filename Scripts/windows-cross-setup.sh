#!/bin/bash
# Sets up cross-compiling Windows (x86_64) exports on macOS: docs/WindowsCross.md.
#
# Builds ~/.acro-wintools (override with ACRO_WINTOOLS):
#   Windows.platform/Developer/SDKs/Windows.sdk/
#                  the Swift SDK for Windows (swiftmodules, import libraries), from the official
#                  Windows installer of the same Swift release as the swiftly toolchain
#   runtime/       the Swift runtime DLLs and the MSVC runtime DLLs (copied next to the .exe)
#   msvc/          Microsoft's MSVC CRT and Windows SDK (headers + libraries), from xwin
#   bundle/        a Swift SDK artifact bundle (swift sdk install) tying them together
#   deps/          Windows builds of the engine's C libraries: deps/vulkan (Vulkan-Headers and an
#                  import library for the loader, vulkan-1.dll, which ships with GPU drivers),
#                  deps/glfw (GLFW's official static library) and deps/zlib (built here, static);
#                  VULKAN_SDK, GLFW_DIR and ZLIB_DIR point at them
#   bin/           llvm-dlltool and llvm-lib (the toolchain's llvm-ar under those names)
#
# Needs: Homebrew (xwin, msitools, p7zip) and swiftly with the toolchain to match (6.4.2).
# Running it means accepting Microsoft's license for the MSVC CRT and Windows SDK (xwin --accept-license).
set -euo pipefail

SWIFT_VERSION="${SWIFT_VERSION:-6.4.2}"
W="${ACRO_WINTOOLS:-$HOME/.acro-wintools}"
DL="$W/dl"
TRIPLE=x86_64-unknown-windows-msvc
mkdir -p "$DL"

for tool in xwin msiextract 7z; do
    command -v "$tool" >/dev/null || { echo "Installing $tool…"; brew install xwin msitools p7zip; break; }
done

# 1. The Swift SDK and runtime for Windows, out of the official installer (a WiX bundle).
P="$W/Windows.platform"
S="$P/Developer/SDKs/Windows.sdk"
if [ ! -d "$S/usr/lib/swift/windows/Swift.swiftmodule" ] || [ ! -f "$W/runtime/swiftCore.dll" ]; then
    installer="$DL/swift-$SWIFT_VERSION-RELEASE-windows10.exe"
    if [ ! -f "$installer" ]; then
        echo "Downloading the Swift $SWIFT_VERSION installer for Windows (2 GB)…"
        curl -fL --retry 3 -o "$installer.part" \
            "https://download.swift.org/swift-$SWIFT_VERSION-release/windows10/swift-$SWIFT_VERSION-RELEASE/swift-$SWIFT_VERSION-RELEASE-windows10.exe"
        mv "$installer.part" "$installer"
    fi
    echo "Unpacking the Windows SDK and runtime…"
    rm -rf "$DL/shared" "$DL/sdk" "$DL/rtl"; mkdir -p "$DL/shared"
    # The bundle's manifest names the MSIs and cabs of its "SharedContainer" (a cab appended to
    # the .exe); carve that container out and rename its entries.
    python3 -I - "$installer" "$DL/shared" <<'PY'
import mmap, re, struct, subprocess, sys, os, tempfile
exe, out = sys.argv[1], sys.argv[2]
with open(exe, 'rb') as f:
    m = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
    # The UX container (first cab) holds the manifest as entry "0".
    first = m.find(b'MSCF\0\0\0\0')
    ux = m[first:first + struct.unpack_from('<I', m, first + 8)[0]]
    with tempfile.TemporaryDirectory() as t:
        open(os.path.join(t, 'ux.cab'), 'wb').write(ux)
        subprocess.run(['7z', 'x', '-y', '-o' + t, os.path.join(t, 'ux.cab'), '0'], check=True, capture_output=True)
        manifest = open(os.path.join(t, '0'), encoding='utf-8', errors='replace').read()
    size = int(re.search(r'<Container Id="SharedContainer" FileSize="(\d+)"', manifest).group(1))
    # Find the cab of that size.
    i = m.find(b'MSCF\0\0\0\0')
    while i != -1 and struct.unpack_from('<I', m, i + 8)[0] != size:
        i = m.find(b'MSCF\0\0\0\0', i + 8)
    if i == -1: sys.exit('SharedContainer not found in the installer')
    cab = os.path.join(out, 'shared.cab')
    with open(cab, 'wb') as o:
        o.write(m[i:i + size])
subprocess.run(['7z', 'x', '-y', '-o' + out, cab], check=True, capture_output=True)
os.remove(cab)
for pid, path in re.findall(r'<Payload Id="[^"]*" FilePath="([^"]+)"[^>]*SourcePath="([^"]+)"[^>]*Container="SharedContainer"', manifest):
    src = os.path.join(out, path)
    if os.path.exists(src): os.rename(src, os.path.join(out, pid))
PY
    msiextract -C "$DL/sdk" "$DL/shared/windows.msi" >/dev/null
    msiextract -C "$DL/rtl" "$DL/shared/rtl.amd64.msi" >/dev/null
    # SwiftPM finds the platform (Testing, XCTest) through the installer's layout.
    platform=$(find "$DL/sdk" -type d -name Windows.platform | head -1)
    [ -n "$platform" ] && [ -d "$platform/Developer/SDKs/Windows.sdk" ] || { echo "error: Windows.platform not found in windows.msi"; exit 1; }
    rm -rf "$P" "$W/Windows.sdk" "$W/runtime"
    mv "$platform" "$P"
    mkdir -p "$W/runtime"
    find "$DL/rtl" -iname '*.dll' -exec cp {} "$W/runtime/" \;
    rm -rf "$DL/shared" "$DL/sdk" "$DL/rtl"
fi

# 2. Microsoft's CRT and Windows SDK.
if [ ! -f "$W/msvc/sdk/lib/um/x86_64/kernel32.lib" ] && [ ! -f "$W/msvc/sdk/lib/um/x86_64/Kernel32.lib" ]; then
    echo "Downloading the MSVC CRT and Windows SDK with xwin (accepting Microsoft's license)…"
    rm -rf "$W/msvc"
    xwin --accept-license --arch x86_64 --http-retry 5 --cache-dir "$DL/xwin-cache" splat --output "$W/msvc"
fi
M="$W/msvc"

# 3. The Swift SDK's module maps for the C runtime and Windows headers (an installer puts them into
#    Visual Studio's folders). Newer UCRTs (10.0.26624, xwin's pick) declare the math functions in
#    math.h itself, where older ones had corecrt_math.h: Swift's prebuilt CRT module expects them
#    in the `corecrt.math` module (corecrt_math.h), so the old layout is put back. They also
#    dropped stdalign.h and stdnoreturn.h (clang has its own), which the module map still lists.
python3 -I - "$S/usr/share" "$M" <<'PY'
import os, re, shutil, sys
share, m = sys.argv[1], sys.argv[2]
ucrt = os.path.join(m, 'sdk/include/ucrt')
math_h, corecrt_math = os.path.join(ucrt, 'math.h'), os.path.join(ucrt, 'corecrt_math.h')
if not os.path.exists(corecrt_math) and 'logf' in open(math_h).read():
    os.rename(math_h, corecrt_math)
    open(math_h, 'w').write('// The math functions are in corecrt_math.h, as in older UCRTs (windows-cross-setup.sh).\n'
                            '#pragma once\n#include <corecrt_math.h>\n')
for src, folder in [('ucrt.modulemap', 'sdk/include/ucrt'), ('winsdk_um.modulemap', 'sdk/include/um'),
                    ('winsdk_shared.modulemap', 'sdk/include/shared'), ('vcruntime.modulemap', 'crt/include')]:
    d = os.path.join(m, folder)
    text = open(os.path.join(share, src)).read()
    text = re.sub(r'(textual )?header "([^"]+)"',
                  lambda x: x.group(0) if os.path.exists(os.path.join(d, x.group(2))) else '', text)
    open(os.path.join(d, 'module.modulemap'), 'w').write(text)
shutil.copy(os.path.join(share, 'vcruntime.apinotes'), os.path.join(m, 'crt/include/vcruntime.apinotes'))
PY

# 4. A Swift SDK artifact bundle, so `swift build --swift-sdk x86_64-unknown-windows-msvc` works.
#    Its library paths include deps/ (step 5): the module maps autolink vulkan-1, glfw3 and zlib
#    into every image that imports them, a game's executable too.
B="$W/bundle/acro-windows-x86_64.artifactbundle"
rm -rf "$W/bundle"; mkdir -p "$B/sdk"
ln -s "$P" "$B/sdk/Windows.platform"
cat > "$B/info.json" <<JSON
{
  "schemaVersion": "1.0",
  "artifacts": {
    "acro-windows-x86_64": {
      "type": "swiftSDK",
      "version": "$SWIFT_VERSION",
      "variants": [{ "path": "sdk" }]
    }
  }
}
JSON
cat > "$B/sdk/swift-sdk.json" <<JSON
{
  "schemaVersion": "4.0",
  "targetTriples": {
    "$TRIPLE": {
      "sdkRootPath": "Windows.platform/Developer/SDKs/Windows.sdk",
      "swiftResourcesPath": "Windows.platform/Developer/SDKs/Windows.sdk/usr/lib/swift",
      "swiftStaticResourcesPath": "Windows.platform/Developer/SDKs/Windows.sdk/usr/lib/swift_static",
      "librarySearchPaths": ["$M/crt/lib/x86_64", "$M/sdk/lib/um/x86_64", "$M/sdk/lib/ucrt/x86_64",
                             "Windows.platform/Developer/SDKs/Windows.sdk/usr/lib/swift/windows/x86_64",
                             "$W/deps/vulkan/Lib", "$W/deps/glfw/lib", "$W/deps/zlib/lib"],
      "toolsetPaths": ["toolset.json"]
    }
  }
}
JSON
# xwin takes the newest UCRT, whose headers no longer define two macros MSVC's threads.h uses;
# the -Wno flags quiet the Windows headers' noise under clang.
# The CRT and Windows SDK headers go after clang's own (-idirafter, as clang does on Windows):
# before them, MSVC's intrinsics headers (emmintrin.h ...) replace clang's and break vector code.
# -fms-runtime-lib=dll: the DLL CRT (/MD), as Swift's runtime uses; clang's default is the static one.
cflags='"-fms-compatibility-version=19.44", "-fms-runtime-lib=dll", "-D_UCRT_DISABLE_CLANG_WARNINGS=", "-D_UCRT_RESTORE_CLANG_WARNINGS=", "-Wno-nonportable-include-path", "-Wno-ignored-pragma-intrinsic", "-Wno-pragma-pack", "-Wno-microsoft-anon-tag"'
for dir in crt/include sdk/include/ucrt sdk/include/um sdk/include/shared sdk/include/winrt; do
    cflags="$cflags, \"-idirafter\", \"$M/$dir\""
done
xcc=$(echo "$cflags" | sed 's/"\([^"]*\)"/"-Xcc", "\1"/g')
cat > "$B/sdk/toolset.json" <<JSON
{
  "schemaVersion": "1.0",
  "swiftCompiler": { "extraCLIOptions": ["-use-ld=lld", $xcc] },
  "cCompiler": { "extraCLIOptions": [$cflags] },
  "cxxCompiler": { "extraCLIOptions": [$cflags] }
}
JSON
swift="${SWIFT:-$HOME/.swiftly/bin/swift}"
"$swift" sdk remove acro-windows-x86_64 >/dev/null 2>&1 || true
"$swift" sdk install "$W/bundle/acro-windows-x86_64.artifactbundle"
# 5. The engine's C libraries for Windows. Downloads go to folders of their own and are only read.
TC="${SWIFT_TOOLCHAIN:-$HOME/Library/Developer/Toolchains/swift-$SWIFT_VERSION-RELEASE.xctoolchain}/usr/bin"
[ -x "$TC/clang" ] || { echo "error: no toolchain at $TC (swiftly install $SWIFT_VERSION, or set SWIFT_TOOLCHAIN)"; exit 1; }
mkdir -p "$W/bin" "$W/deps"
ln -sf "$TC/llvm-ar" "$W/bin/llvm-dlltool"; ln -sf "$TC/llvm-ar" "$W/bin/llvm-lib"
VULKAN_HEADERS_VERSION="${VULKAN_HEADERS_VERSION:-1.4.363.0}"
GLFW_VERSION="${GLFW_VERSION:-3.4}"
ZLIB_VERSION="${ZLIB_VERSION:-1.3.1}"
wincc=("$TC/clang" -target x86_64-pc-windows-msvc -fms-compatibility-version=19.44 -fms-runtime-lib=dll -O2 -w -D_CRT_SECURE_NO_WARNINGS
       -isystem "$M/crt/include" -isystem "$M/sdk/include/ucrt" -isystem "$M/sdk/include/um" -isystem "$M/sdk/include/shared")

if [ ! -f "$W/deps/vulkan/Lib/vulkan-1.lib" ] || [ ! -f "$W/deps/vulkan/.version-$VULKAN_HEADERS_VERSION" ]; then
    echo "Vulkan headers ${VULKAN_HEADERS_VERSION}…"
    rm -rf "$DL/vulkan" "$W/deps/vulkan"; mkdir -p "$DL/vulkan" "$W/deps/vulkan/Lib"
    curl -fsSL "https://github.com/KhronosGroup/Vulkan-Headers/archive/refs/tags/vulkan-sdk-$VULKAN_HEADERS_VERSION.tar.gz" \
        | tar -xz -C "$DL/vulkan" --strip-components 1
    cp -R "$DL/vulkan/include" "$W/deps/vulkan/Include"
    # The loader's exports: every vk* function the headers declare for Windows (only the ones a
    # program calls end up imported).
    python3 -I - "$W/deps/vulkan/Include/vulkan" > "$DL/vulkan/vulkan-1.def" <<'PY'
import os, re, sys
names = set()
for header in ('vulkan_core.h', 'vulkan_win32.h'):
    names.update(re.findall(r'VKAPI_ATTR \w+ VKAPI_CALL (vk\w+)\(', open(os.path.join(sys.argv[1], header)).read()))
print('LIBRARY vulkan-1.dll\nEXPORTS')
print('\n'.join(sorted(names)))
PY
    "$W/bin/llvm-dlltool" -m i386:x86-64 -d "$DL/vulkan/vulkan-1.def" -l "$W/deps/vulkan/Lib/vulkan-1.lib"
    touch "$W/deps/vulkan/.version-$VULKAN_HEADERS_VERSION"; rm -rf "$DL/vulkan"
fi

if [ ! -f "$W/deps/glfw/lib/glfw3.lib" ] || [ ! -f "$W/deps/glfw/.version-$GLFW_VERSION" ]; then
    echo "GLFW ${GLFW_VERSION}…"
    rm -rf "$DL/glfw" "$W/deps/glfw"; mkdir -p "$DL/glfw" "$W/deps/glfw/lib"
    curl -fsSL -o "$DL/glfw/glfw.zip" "https://github.com/glfw/glfw/releases/download/$GLFW_VERSION/glfw-$GLFW_VERSION.bin.WIN64.zip"
    (cd "$DL/glfw" && unzip -q glfw.zip)
    root=$(find "$DL/glfw" -maxdepth 1 -type d -name "glfw-*" | head -1)
    cp -R "$root/include" "$W/deps/glfw/include"
    # The static library for MSVC (the newest Visual Studio folder), linked into EngineBackends.dll.
    vc=$(ls -d "$root"/lib-vc20* | sort | tail -1)
    cp "$vc/glfw3.lib" "$W/deps/glfw/lib/glfw3.lib"
    cp "$root/LICENSE.md" "$W/deps/glfw/LICENSE.md"
    touch "$W/deps/glfw/.version-$GLFW_VERSION"; rm -rf "$DL/glfw"
fi

if [ ! -f "$W/deps/zlib/lib/zlib.lib" ] || [ ! -f "$W/deps/zlib/.version-$ZLIB_VERSION" ]; then
    echo "zlib ${ZLIB_VERSION}…"
    rm -rf "$DL/zlib" "$W/deps/zlib"; mkdir -p "$DL/zlib/obj" "$W/deps/zlib/include" "$W/deps/zlib/lib"
    curl -fsSL "https://github.com/madler/zlib/releases/download/v$ZLIB_VERSION/zlib-$ZLIB_VERSION.tar.gz" | tar -xz -C "$DL/zlib" --strip-components 1
    # Static, so no zlib DLL ships: each engine DLL that uses zlib gets its own copy.
    for c in adler32 compress crc32 deflate gzclose gzlib gzread gzwrite infback inffast inflate inftrees trees uncompr zutil; do
        "${wincc[@]}" -c "$DL/zlib/$c.c" -o "$DL/zlib/obj/$c.obj"
    done
    "$W/bin/llvm-lib" /out:"$W/deps/zlib/lib/zlib.lib" "$DL/zlib"/obj/*.obj
    cp "$DL/zlib/zlib.h" "$DL/zlib/zconf.h" "$W/deps/zlib/include/"
    cp "$DL/zlib/LICENSE" "$W/deps/zlib/LICENSE" 2>/dev/null || true
    touch "$W/deps/zlib/.version-$ZLIB_VERSION"; rm -rf "$DL/zlib"
fi

echo "$SWIFT_VERSION" > "$W/swift-version"
echo "Done: swift build --swift-sdk $TRIPLE (with $swift)"
