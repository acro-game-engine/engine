#!/usr/bin/env bash
# Runs the Linux checks locally in Docker (arm64 on Apple silicon, amd64 elsewhere): debug build, release build and swift test, with lavapipe (software Vulkan)
# under a virtual display for the GPU tests.
#
#   Scripts/linux-docker-ci.sh [step...]        steps: build release test shell
#                                               (default: build release test)
#
# Rendering the demo scenes, exporting a game and packaging the editor moved out with the Demo,
# the sample projects and the editor (github.com/acro-game-engine/samples and .../editor).
#
# SWIFT_IMAGE (default: swift:6.4-noble) picks the toolchain; PLATFORM=linux/amd64 runs
# x86_64 under emulation (slow). The checkout is copied (without .build / .git) into a Docker
# volume, so builds are incremental between runs and never touch the macOS .build folder. Each
# checkout (e.g. each git worktree) gets its own volume, so runs from several checkouts at once
# don't overwrite each other's sources.
# TEST_FILTER=NetworkingTests limits swift test. Logs land in .build/linux-ci/.
set -euo pipefail
cd "$(dirname "$0")/.."

image=${SWIFT_IMAGE:-swift:6.4-noble}
platform=${PLATFORM:-}
steps=("$@")
[[ ${#steps[@]} -eq 0 ]] && steps=(build release test)
tag="sge-linux-ci:$(echo "$image${platform:+-$platform}" | tr ':/' '--')"
checkout=$(printf '%s' "$PWD" | cksum | cut -d' ' -f1)
volume="sge-linux-ci-$(echo "$image${platform:+-$platform}" | tr ':/.' '---')-$checkout"
out=.build/linux-ci
mkdir -p "$out"

# Build and GPU-test dependencies, plus rsync for copying the checkout in.
packages="libvulkan-dev libglfw3-dev zlib1g-dev pkg-config glslc mesa-vulkan-drivers xvfb xauth libasound2-dev ca-certificates zstd"
docker build ${platform:+--platform "$platform"} -t "$tag" - >"$out/docker-build.log" 2>&1 <<EOF || { tail -30 "$out/docker-build.log"; exit 1; }
FROM $image
RUN apt-get update && apt-get install -y --no-install-recommends $packages rsync && rm -rf /var/lib/apt/lists/*
EOF

docker run --rm ${platform:+--platform "$platform"} \
    -v "$PWD":/src:ro -v "$volume":/work -v "$PWD/$out":/out \
    -e VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/lvp_icd.json \
    -e LIBGL_ALWAYS_SOFTWARE=1 -e ENGINE_CRASH_DIR=/out/crashes \
    -e TEST_FILTER="${TEST_FILTER:-}" -e STEPS="${steps[*]}" \
    ${DOCKER_TTY:+-it} "$tag" bash -c '
set -uo pipefail
rsync -a --delete --exclude /.build --exclude /.git --exclude /.claude /src/ /work/src/
cd /work/src
status=0
run() { # name, command...
    local name=$1; shift
    echo "== $name"
    local start=$SECONDS
    if "$@" >"/out/$name.log" 2>&1; then echo "   ok ($((SECONDS - start)) s)"; else echo "   FAILED ($((SECONDS - start)) s), see .build/linux-ci/$name.log"; tail -25 "/out/$name.log"; status=1; fi
}
swift --version 2>&1 | head -1
for step in $STEPS; do
    case $step in
        build)   run build swift build ;;
        release) run release swift build -c release ;;
        test)    run test xvfb-run -a -s "-screen 0 1280x720x24" swift test ${TEST_FILTER:+--filter "$TEST_FILTER"}
                 grep -E "Test run with|Executed [0-9]+ tests" /out/test.log | tail -3 ;;
        shell)   bash ;;
        *)       echo "unknown step $step"; status=1 ;;
    esac
done
exit $status
'
