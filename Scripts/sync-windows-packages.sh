#!/bin/sh
# Copies Sources/EngineCore/Package.swift over the other engine modules' Package.swift (all of
# Sources/Engine*/ but Engine): on Windows each engine module is a package of its own, and the
# manifests are the same file (see Package.swift, "Engine DLLs on Windows").
#   Scripts/sync-windows-packages.sh          copy
#   Scripts/sync-windows-packages.sh --check  only report the ones that differ (exit 1 if any)
set -e
cd "$(dirname "$0")/.."
master=Sources/EngineCore/Package.swift
status=0
for module in EngineScene EngineGameplay EngineGraphics EngineBackends EngineText EnginePhysics EngineAudio EngineAssets EngineMeshBuild \
              EngineNet EngineUI EngineRendering EngineViewport EngineKit EngineGameUI EngineSteam; do
    manifest=Sources/$module/Package.swift
    if cmp -s "$master" "$manifest"; then continue; fi
    if [ "$1" = "--check" ]; then
        echo "$manifest differs from $master"
        status=1
    else
        cp "$master" "$manifest"
        echo "Updated $manifest"
    fi
done
exit $status
