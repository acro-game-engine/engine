#!/usr/bin/env bash
# The database stores' chaos test (ACRO_NEEDS 14, docs/Server.md "Database"): killing a server
# process mid-trade must never lose or duplicate an item.
#
# Starts PostgreSQL 16 in Docker (unless ACRO_CHAOS_DATABASE_URL points at one), seeds a closed
# economy, then KILLS times: runs WORKERS DBChaos workers at once against the same players (trades,
# item moves, quest accepts and turn-ins, character saves, as fast as they go; the workers compete,
# so revision conflicts happen too), kills each with SIGKILL after a random 0.05-1.5 s, and runs
# `DBChaos verify`, which checks from the database alone: items conserved per item (pelts, tokens,
# swords, money) given the turn-ins in the quest records, unique instance ids, the instance index
# agrees with the inventories, and every character's xp matches its turn-ins.
#
#   Scripts/db-chaos.sh                 # 200 kills, 2 workers
#   KILLS=50 WORKERS=3 Scripts/db-chaos.sh
#   ACRO_CHAOS_DATABASE_URL=postgres://user:pw@host:5432/db Scripts/db-chaos.sh   # an existing (throwaway!) database
#   SEPARATE=1 KILLS=50 Scripts/db-chaos.sh   # each store commits on its own (no shared transaction): expect failures
#
# Exit 0 when every verify passed. The database's tables are dropped first: never point it at real data.
set -euo pipefail
cd "$(dirname "$0")/.."

KILLS=${KILLS:-200}
WORKERS=${WORKERS:-2}
PLAYERS=${PLAYERS:-8}
CONTAINER=${CONTAINER:-acro-db-chaos}
PORT=${PORT:-55433}

started_container=0
if [[ -z "${ACRO_CHAOS_DATABASE_URL:-}" ]]; then
    if ! docker inspect "$CONTAINER" >/dev/null 2>&1; then
        docker run -d --name "$CONTAINER" -e POSTGRES_USER=acro -e POSTGRES_PASSWORD=acro -e POSTGRES_DB=acro \
            -p "127.0.0.1:$PORT:5432" postgres:16 >/dev/null
        started_container=1
    fi
    URL="postgres://acro:acro@127.0.0.1:$PORT/acro"
    for _ in $(seq 1 60); do
        docker exec "$CONTAINER" pg_isready -U acro -d acro >/dev/null 2>&1 && break
        sleep 0.5
    done
else
    URL="$ACRO_CHAOS_DATABASE_URL"
fi

swift build --product DBChaos >/dev/null
LOGS=$(mktemp -d)
# A copy, so a build running meanwhile doesn't swap the binary under the workers.
cp "$(swift build --show-bin-path)/DBChaos" "$LOGS/DBChaos"
BIN="$LOGS/DBChaos"
trap 'rm -rf "$LOGS"; [[ $started_container == 1 && -z "${KEEP_DB:-}" ]] && docker rm -f "$CONTAINER" >/dev/null 2>&1 || true' EXIT

"$BIN" reset --database "$URL" >/dev/null
"$BIN" seed --database "$URL" --players "$PLAYERS" >/dev/null
since=$(date -u +%Y-%m-%dT%H:%M:%SZ)

passed=0
failed=0
start=$(date +%s)
for kill in $(seq 1 "$KILLS"); do
    # (stderr off for the round: bash reports each SIGKILLed job on it.)
    exec 3>&2 2>/dev/null
    pids=()
    for w in $(seq 1 "$WORKERS"); do
        "$BIN" work --database "$URL" --players "$PLAYERS" --seed "$((kill * 31 + w))" --separate "${SEPARATE:-0}" >"$LOGS/w$w.log" 2>&1 &
        pids+=($!)
    done
    for pid in "${pids[@]}"; do
        # 0.05 to 1.5 s, each worker on its own clock.
        sleep "$(awk -v r=$RANDOM 'BEGIN { printf "%.3f", 0.05 + (r % 1450) / 1000 }')"
        kill -9 "$pid" 2>/dev/null || true
    done
    for pid in "${pids[@]}"; do wait "$pid" || true; done
    exec 2>&3 3>&-
    for w in $(seq 1 "$WORKERS"); do grep '"progress"' "$LOGS/w$w.log" | tail -1 >>"$LOGS/progress" || true; done
    if out=$("$BIN" verify --database "$URL" 2>"$LOGS/verify.err"); then
        passed=$((passed + 1))
    else
        failed=$((failed + 1))
        echo "kill $kill: verify FAILED: $out" >&2
        cat "$LOGS/verify.err" >&2
    fi
    if (( kill % 20 == 0 || kill == KILLS )); then echo "kill $kill/$KILLS: $out"; fi
done
seconds=$(( $(date +%s) - start ))

commits=$(docker exec "$CONTAINER" psql -U acro -d acro -tAc "SELECT count(DISTINCT at) FROM acro_audit" 2>/dev/null || echo "?")
trades=$(docker exec "$CONTAINER" psql -U acro -d acro -tAc "SELECT count(*) / 2 FROM acro_audit WHERE reason = 'trade'" 2>/dev/null || echo "?")
turnins=$(docker exec "$CONTAINER" psql -U acro -d acro -tAc "SELECT count(*) FROM acro_audit WHERE kind = 'quests' AND reason LIKE 'turnIn%'" 2>/dev/null || echo "?")
# Requests the workers had made by their last progress line (every 250), and how often a worker
# found a revision moved on (the other worker changed a player) and reloaded.
sum() { grep -o "\"$1\":[0-9]*" "$LOGS/progress" 2>/dev/null | awk -F: '{ s += $2 } END { print s + 0 }'; }
ops=$(sum ops)
resyncs=$(sum resyncs)
interrupted=$(docker logs --since "$since" "$CONTAINER" 2>&1 | grep -c "open transaction" || true)
echo "{\"kills\":$KILLS,\"workers\":$WORKERS,\"players\":$PLAYERS,\"seconds\":$seconds,\"verifyPassed\":$passed,\"verifyFailed\":$failed,\"transactions\":$commits,\"trades\":$trades,\"turnIns\":$turnins,\"workerOpsAtLeast\":$ops,\"conflictReloads\":$resyncs,\"killsInsideOpenTransactions\":$interrupted}"
[[ $failed == 0 ]]
