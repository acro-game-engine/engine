#!/bin/bash
# The live-operations proof of ACRO_NEEDS 35 (docs/LiveOps.md "Checked"), on this machine:
#
#  1. PostgreSQL, Prometheus and Grafana in Docker (Scripts/liveops/docker-compose.yml);
#  2. the login service (AcroLoginServer) with a realm whose world service is local, a GM account
#     (role gm) and a GM API key;
#  3. the world service with two zone servers (the load-test world) and its GM endpoint on
#     https://127.0.0.1:9443/mcp (TLS with a throwaway certificate, keys checked by the login service);
#  4. $BOTS bots (AcroBots) logging in through the login service, playing, and sending opt-in telemetry;
#  5. a GM session over MCP (Scripts/liveops/gm-client.py proof): find, inspect, teleport, summon, give
#     items, spawn / despawn, set level, revive, announce, mute, restore a deleted item, kick, ban, crash
#     reports, the audit log;
#  6. a client crash (GameRunner --crash-test) and its upload on the next start;
#  7. screenshots of the Grafana dashboard with the run's data.
#
#   Scripts/liveops-proof.sh                    BOTS=50 RAMP=20 HOLD=240
#   KEEP=1 Scripts/liveops-proof.sh             leave the stack and the realm running afterwards
#
# Environment: WORK (output folder), BOTS, RAMP, HOLD, CONFIG (debug), NO_BUILD=1, KEEP=1.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$(mktemp -d "${TMPDIR:-/tmp}/acro-liveops.XXXXXX")}
BOTS=${BOTS:-50}
RAMP=${RAMP:-20}
HOLD=${HOLD:-240}
CONFIG=${CONFIG:-debug}
COMPOSE=(docker compose -f "$ROOT/Scripts/liveops/docker-compose.yml")
mkdir -p "$WORK/logs"
echo "work: $WORK"

for port in 7801 7802 8101 8102 9090 8443 9443; do
    if lsof -nP -iTCP:$port -sTCP:LISTEN >/dev/null 2>&1; then echo "port $port is in use"; exit 1; fi
done

# 1. The stack.
"${COMPOSE[@]}" up -d --quiet-pull --wait db >/dev/null 2>&1
docker exec acro-liveops-db-1 psql -U acro -q -c "DROP SCHEMA public CASCADE; CREATE SCHEMA public;" >/dev/null
"${COMPOSE[@]}" up -d --quiet-pull prometheus grafana >/dev/null 2>&1
export ACRO_DATABASE_URL="postgres://acro:acro@127.0.0.1:55432/acro"
export ACRO_TOKEN_KEY=${ACRO_TOKEN_KEY:-$(openssl rand -hex 32)}

cd "$ROOT"
if [ "${NO_BUILD:-0}" != 1 ]; then
    for product in GameRunner AcroBots AcroLoginServer; do swift build -c "$CONFIG" --product $product 2>&1 | tail -1; done
fi
BIN="$ROOT/.build/$CONFIG"
"$BIN/GameRunner" db migrate >/dev/null

PIDS=()
cleanup() {
    if [ "${KEEP:-0}" = 1 ]; then echo "left running: ${PIDS[*]} (and the Docker stack)"; return; fi
    for pid in "${PIDS[@]}"; do kill "$pid" 2>/dev/null || true; done
    for pid in "${PIDS[@]}"; do wait "$pid" 2>/dev/null || true; done
}
trap cleanup EXIT

# 2. The login service (plain HTTP on this machine; Prometheus in Docker scrapes its /metrics from a private address).
"$BIN/AcroLoginServer" serve --host 0.0.0.0 --port 8443 --realm-check 5 --login-limit 100000 --register-limit 100000 \
    > "$WORK/logs/login.log" 2>&1 &
PIDS+=($!)
for _ in $(seq 1 60); do curl -sf localhost:8443/healthz >/dev/null && break; sleep 0.5; done
"$BIN/AcroLoginServer" realm add Proof --address 127.0.0.1:7801 --world-service http://127.0.0.1:9090 >/dev/null
GM_EMAIL=gm@proof.invalid
curl -sf -X POST localhost:8443/v1/register -H 'Content-Type: application/json' \
    -d "{\"email\":\"$GM_EMAIL\",\"password\":\"gm-password-123\"}" >/dev/null
"$BIN/AcroLoginServer" role set "$GM_EMAIL" gm >/dev/null
"$BIN/AcroLoginServer" gm key create "$GM_EMAIL" --name proof --days 1 | python3 -c 'import json,sys; print(json.load(sys.stdin)["key"])' > "$WORK/gm-key.txt"
chmod 600 "$WORK/gm-key.txt"

# 3. The world: two zones of the load-test world, the GM endpoint over TLS.
openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:prime256v1 -nodes -keyout "$WORK/gm-key.pem" -out "$WORK/gm-cert.pem" -days 2 \
    -subj /CN=localhost -addext subjectAltName=DNS:localhost,IP:127.0.0.1 2>/dev/null
cat > "$WORK/world.json" <<EOF
{
  "realm": "Proof",
  "overlap": 100,
  "handoffMargin": 2,
  "zones": [
    {"id": "west", "rects": [[-500, -500, 0, 500]], "host": "127.0.0.1", "port": 7801, "healthPort": 8101},
    {"id": "east", "rects": [[0, -500, 500, 500]], "host": "127.0.0.1", "port": 7802, "healthPort": 8102}
  ],
  "worldService": {
    "host": "0.0.0.0", "port": 9090, "restartDelay": 1, "loginURL": "http://127.0.0.1:8443",
    "serverCommand": ["$BIN/GameRunner", "none", "--server", "--avatars", "--log", "json", "--no-ws", "--max-clients", "200",
                      "--bandwidth", "6000", "--character-save", "30", "--stats-interval", "10",
                      "--load-world", "--load-camps", "12", "--load-per-camp", "8", "--load-map", "600"]
  }
}
EOF
"$BIN/GameRunner" world run --world "$WORK/world.json" --log-dir "$WORK/logs" \
    --gm-port 9443 --gm-host 127.0.0.1 --gm-cert "$WORK/gm-cert.pem" --gm-key "$WORK/gm-key.pem" --gm-login http://127.0.0.1:8443 \
    > "$WORK/logs/world.log" 2>&1 &
PIDS+=($!)
for _ in $(seq 1 240); do
    if curl -s localhost:9090/healthz | python3 -c 'import json,sys; z=json.load(sys.stdin)["zones"]; sys.exit(0 if all(s["status"]=="up" for s in z) else 1)' 2>/dev/null; then break; fi
    sleep 0.5
done
curl -s localhost:9090/healthz; echo

# 4. The bots, through the login service, with telemetry.
"$BIN/AcroBots" load --bots "$BOTS" --ramp "$RAMP" --hold "$HOLD" --login http://127.0.0.1:8443 --telemetry http://127.0.0.1:8443 \
    --health http://127.0.0.1:8101 --health http://127.0.0.1:8102 --label "$BOTS bots, live-ops proof" --out "$WORK/load" \
    > "$WORK/logs/bots.log" 2>&1 &
BOTS_PID=$!
PIDS+=($BOTS_PID)
sleep $((RAMP + 45))

# 6. A client crash (before the GM session, so gm.crashes lists it): crash on purpose, then start again to upload.
"$BIN/GameRunner" none --connect 127.0.0.1:7801 --headless --duration 20 --crash-test 0 --report-url http://127.0.0.1:8443 \
    > "$WORK/logs/crash-1.log" 2>&1 || echo "crashed as asked (status $?)"
"$BIN/GameRunner" none --connect 127.0.0.1:7801 --headless --duration 4 --report-url http://127.0.0.1:8443 > "$WORK/logs/crash-2.log" 2>&1 || true
curl -s "localhost:8443/metrics" | grep acro_auth_crash_reports_total || true

# 5. The GM session over the remote MCP endpoint.
python3 "$ROOT/Scripts/liveops/gm-client.py" --url https://127.0.0.1:9443/mcp --key-file "$WORK/gm-key.txt" --insecure proof \
    --out "$WORK/gm-proof.json" | tee "$WORK/gm-proof.txt"
"$BIN/AcroLoginServer" crash list --limit 3 > "$WORK/crashes.json"
docker exec acro-liveops-db-1 psql -U acro -c \
    "SELECT id, at, actor_name, role, via, action, target, zone, result, left(message, 60) AS message FROM acro_gm_audit ORDER BY id" \
    > "$WORK/audit.txt"
docker exec acro-liveops-db-1 psql -U acro -c "UPDATE acro_gm_audit SET message = 'edited' WHERE id = 1" > "$WORK/audit-update.txt" 2>&1 || true
curl -s localhost:8101/metrics > "$WORK/metrics-west.txt"
curl -s localhost:9090/metrics > "$WORK/metrics-world.txt"
curl -s localhost:8443/metrics > "$WORK/metrics-login.txt"

# 7. Grafana with the run's data.
sleep 60
node "$ROOT/Scripts/liveops/screenshot.mjs" "http://127.0.0.1:3001/d/acro-realm/acro-realm?orgId=1&from=now-15m&to=now&kiosk" "$WORK/grafana.png" || true

wait $BOTS_PID || true
echo "report: $WORK/load/report.md; GM session: $WORK/gm-proof.txt; audit: $WORK/audit.txt; screenshots: $WORK/grafana.png, $WORK/grafana-top.png"
