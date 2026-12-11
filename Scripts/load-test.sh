#!/bin/bash
# The load test of ACRO_NEEDS 34 (docs/Server.md "Load testing") on this machine: PostgreSQL in
# Docker, a two-zone world (the world service starting two zone servers with the load-test world:
# camps of wolves, quest hubs) and AcroBots ramping bots against it, with the report written to
# $WORK/report.{json,md,html}.
#
#   Scripts/load-test.sh                         300 bots, 60 s ramp, 120 s hold, two zones
#   BOTS=100 HOLD=60 Scripts/load-test.sh
#   MODE=single Scripts/load-test.sh             one dedicated server (with the database) instead of a world
#
# Environment: WORK (output folder; a temp folder by default), BOTS (300), RAMP (60), HOLD (120),
# PROFILE (mixed), PROCESSES (0: one per 40 bots), CAMPS (24), PER_CAMP (10), MAP (800),
# PG_PORT (55434), KEEP_DB=1 (leave the container running), NO_BUILD=1, CONFIG (release).
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$(mktemp -d "${TMPDIR:-/tmp}/acro-load-test.XXXXXX")}
BOTS=${BOTS:-300}
RAMP=${RAMP:-60}
HOLD=${HOLD:-120}
PROFILE=${PROFILE:-mixed}
PROCESSES=${PROCESSES:-0}
CAMPS=${CAMPS:-24}
PER_CAMP=${PER_CAMP:-10}
MAP=${MAP:-800}
MODE=${MODE:-world}
CONFIG=${CONFIG:-release}
PG_PORT=${PG_PORT:-55434}
CONTAINER=${CONTAINER:-acro-load-test-db}
mkdir -p "$WORK/logs"
echo "work: $WORK"

# PostgreSQL 16 in Docker.
if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER"; then
    docker rm -f "$CONTAINER" >/dev/null 2>&1 || true
    docker run -d --name "$CONTAINER" -e POSTGRES_USER=acro -e POSTGRES_PASSWORD=acro -e POSTGRES_DB=acro -p "$PG_PORT:5432" postgres:16 >/dev/null
fi
for _ in $(seq 1 60); do docker exec "$CONTAINER" pg_isready -U acro >/dev/null 2>&1 && break; sleep 0.5; done
sleep 1
export ACRO_DATABASE_URL="postgres://acro:acro@127.0.0.1:$PG_PORT/acro"
export ACRO_TOKEN_KEY=${ACRO_TOKEN_KEY:-$(openssl rand -hex 32)}
docker exec "$CONTAINER" psql -U acro -q -c "DROP SCHEMA public CASCADE; CREATE SCHEMA public;" >/dev/null

cd "$ROOT"
if [ "${NO_BUILD:-0}" != 1 ]; then swift build -c "$CONFIG" --product GameRunner 2>&1 | tail -1; swift build -c "$CONFIG" --product AcroBots 2>&1 | tail -1; fi
BIN="$ROOT/.build/$CONFIG"
"$BIN/GameRunner" db migrate >/dev/null
MAX_CLIENTS=$((BOTS + 50))
LOAD=(--load-world --load-camps "$CAMPS" --load-per-camp "$PER_CAMP" --load-map "$MAP")

PIDS=()
cleanup() {
    for pid in "${PIDS[@]}"; do kill "$pid" 2>/dev/null || true; done
    for pid in "${PIDS[@]}"; do wait "$pid" 2>/dev/null || true; done
    if [ "${KEEP_DB:-0}" != 1 ]; then docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; fi
}
trap cleanup EXIT

if [ "$MODE" = world ]; then
    HALF=$((MAP / 2 + 100))
    cat > "$WORK/world.json" <<EOF
{
  "realm": "Load",
  "overlap": 100,
  "handoffMargin": 2,
  "zones": [
    {"id": "west", "rects": [[-$HALF, -$HALF, 0, $HALF]], "host": "127.0.0.1", "port": 7821, "healthPort": 8821},
    {"id": "east", "rects": [[0, -$HALF, $HALF, $HALF]], "host": "127.0.0.1", "port": 7822, "healthPort": 8822}
  ],
  "worldService": {
    "host": "127.0.0.1", "port": 9290, "restartDelay": 1,
    "serverCommand": ["$BIN/GameRunner", "none", "--server", "--avatars", "--log", "json", "--no-ws", "--max-clients", "$MAX_CLIENTS",
                      "--bandwidth", "6000", "--character-save", "60", "--stats-interval", "10", $(printf '"%s", ' "${LOAD[@]}" | sed 's/, $//')]
  }
}
EOF
    "$BIN/GameRunner" world run --world "$WORK/world.json" --dev-tokens --log-dir "$WORK/logs" > "$WORK/logs/world.log" 2>&1 &
    PIDS+=($!)
    for _ in $(seq 1 240); do
        if curl -s localhost:9290/healthz | python3 -c 'import json,sys; z=json.load(sys.stdin)["zones"]; sys.exit(0 if all(s["status"]=="up" for s in z) else 1)' 2>/dev/null; then break; fi
        sleep 0.5
    done
    curl -s localhost:9290/healthz; echo
    TARGET=(--world-service http://127.0.0.1:9290)
else
    "$BIN/GameRunner" none --server --avatars --log json --no-ws --port 7821 --health-port 8821 --max-clients "$MAX_CLIENTS" \
        --bandwidth 6000 --relevance 100 --stats-interval 10 "${LOAD[@]}" > "$WORK/logs/server.log" 2>&1 &
    PIDS+=($!)
    for _ in $(seq 1 120); do curl -s localhost:8821/healthz >/dev/null 2>&1 && break; sleep 0.5; done
    TARGET=(--server 127.0.0.1:7821 --health http://127.0.0.1:8821)
fi

"$BIN/AcroBots" load --bots "$BOTS" --processes "$PROCESSES" --ramp "$RAMP" --hold "$HOLD" --profile "$PROFILE" \
    --label "$BOTS bots, $MODE, $(hostname -s)" --out "$WORK" "${TARGET[@]}"
echo "report: $WORK/report.html"
