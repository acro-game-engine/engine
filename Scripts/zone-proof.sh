#!/bin/bash
# The multi-zone world's done-when (ACRO_NEEDS 16, docs/Server.md "Multi-zone worlds"), with real
# processes on this machine: PostgreSQL in Docker, the world service (which starts two zone
# servers and runs the social hub), and two headless bot clients.
#
#   Scripts/zone-proof.sh            the walk: Alice walks from the west zone into the east zone
#                                    while channeling, Bob (her group member) stands across the border
#   CHAOS=1 KILLS=6 Scripts/zone-proof.sh
#                                    the chaos run: both bots patrol across the border while zone
#                                    servers are killed (SIGKILL) right after a handoff starts; then
#                                    the database is checked (kits, instance ids, presence)
#
# Environment: WORK (output folder; a temp folder by default), PG_PORT (55433), KEEP_DB=1 (leave
# the container running), NO_BUILD=1.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$(mktemp -d "${TMPDIR:-/tmp}/acro-zone-proof.XXXXXX")}
PG_PORT=${PG_PORT:-55433}
CONTAINER=${CONTAINER:-acro-zone-proof-db}
CHAOS=${CHAOS:-0}
KILLS=${KILLS:-6}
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
if [ "${NO_BUILD:-0}" != 1 ]; then ENGINE_HEADLESS=1 swift build --product GameRunner 2>&1 | tail -1; fi
BIN="$ROOT/.build/debug/GameRunner"
rm -rf "$WORK/ZoneProof"
cp -R "$ROOT/Scripts/zone-proof/ZoneProof" "$WORK/ZoneProof"
SCENE="$WORK/ZoneProof/Assets/Scenes/World.scene"

cat > "$WORK/world.json" <<EOF
{
  "realm": "Proof",
  "overlap": 100,
  "handoffMargin": 2,
  "zones": [
    {"id": "west", "rects": [[-1000, -1000, 0, 1000]], "host": "127.0.0.1", "port": 7811, "healthPort": 8811},
    {"id": "east", "rects": [[0, -1000, 1000, 1000]], "host": "127.0.0.1", "port": 7812, "healthPort": 8812}
  ],
  "worldService": {
    "host": "127.0.0.1", "port": 9190, "restartDelay": 1,
    "serverCommand": ["$BIN", "none", "$SCENE", "--server", "--avatars", "--log", "json", "--character-save", "5", "--no-ws"]
  }
}
EOF

"$BIN" db migrate >/dev/null
"$BIN" world seed --world "$WORK/world.json" --owner character-1 --name Alice --at -24,0
"$BIN" world seed --world "$WORK/world.json" --owner character-2 --name Bob --at 14,0

"$BIN" world run --world "$WORK/world.json" --dev-tokens --log-dir "$WORK/logs" > "$WORK/logs/world.log" 2>&1 &
WORLD=$!
cleanup() {
    kill "$WORLD" 2>/dev/null || true
    wait "$WORLD" 2>/dev/null || true
    if [ "${KEEP_DB:-0}" != 1 ]; then docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; fi
}
trap cleanup EXIT
for _ in $(seq 1 120); do
    if curl -s localhost:9190/healthz | python3 -c 'import json,sys; z=json.load(sys.stdin)["zones"]; sys.exit(0 if all(s["status"]=="up" for s in z) else 1)' 2>/dev/null; then break; fi
    sleep 0.5
done
curl -s localhost:9190/healthz; echo

BOT=("$BIN" none "$SCENE" --zone-bot --world-service http://127.0.0.1:9190)
if [ "$CHAOS" != 1 ]; then
    "${BOT[@]}" --owner character-2 --name Bob --account 2 --duration 34 --circle 1.5 --speed 1.5 --accept-invites \
        --whisper Alice --watch Alice --report "$WORK/bob.json" > "$WORK/logs/bob.log" 2>&1 &
    BOB=$!
    sleep 1
    "${BOT[@]}" --owner character-1 --name Alice --account 1 --duration 30 --invite Bob@2 --cast Spells/Inspire.ability@3 \
        --walk 30,0 --walk-at 5 --speed 3 --cast Spells/Meditate.ability@8 --whisper Bob --watch Bob --report "$WORK/alice.json" \
        > "$WORK/logs/alice.log" 2>&1
    wait "$BOB"
    python3 - "$WORK" <<'PY'
import json, sys, glob, re
work = sys.argv[1]
alice = json.load(open(f"{work}/alice.json")); bob = json.load(open(f"{work}/bob.json"))
events = []
for path in glob.glob(f"{work}/logs/*.log"):
    for line in open(path, errors="replace"):
        if '"event":"zone.handoff' in line:
            try: events.append(json.loads(line))
            except Exception: pass
print("handoff events:", [(e["event"], e.get("owner"), e.get("ms", "")) for e in sorted(events, key=lambda e: e["time"])])
med = [c for c in alice["casts"] if c["ability"].endswith("Meditate.ability")][0]
print(f"Alice zones {alice['zones']} switches {alice['switches']} redirects {alice['redirects']} reconnects {alice['reconnects']}")
print(f"Alice saw Bob: first {alice['watchFirstSeen']} s, frames missing after {alice['watchFramesMissing']}, max gap between his updates {alice['watchMaxGapMs']} ms (near the switch {alice['watchMaxGapNearSwitchMs']} ms), {alice['watchUpdates']} updates")
switch = alice["switchWallTimes"][0] if alice["switchWallTimes"] else 0
near = lambda gaps: max([g[1] for g in gaps if abs(g[0] - switch) < 3] or [0])
print(f"Bob saw Alice: frames missing {bob['watchFramesMissing']} {[[round(a - switch, 2), round(b - switch, 2)] for a, b in bob['watchMissing']]} (s from her switch), max gap while she moved {bob['watchMaxGapMs']} ms, within 3 s of her switch {near(bob['watchGaps'])} ms")
print(f"Meditate: requested in {med['requestedZone']} at {med['requestedAt']:.2f} s, ticks {med['ticks']} {med['ticksByZone']}, succeeded {med['succeeded']} in {med.get('succeededZone')} at {med.get('succeededAt')}, ended {med.get('ended')}")
print(f"group size at switches {alice['groupSizeAtSwitches']}, at the end {alice['groupSize']}")
for who, r in (("Alice <- Bob", alice), ("Bob <- Alice", bob)):
    print(f"whispers {who}: {r['whispersReceived']} of {bob['whispersSent'] if who.startswith('Alice') else alice['whispersSent']}, mean {r['whisperMeanMs']} ms, p95 {r['whisperP95Ms']} ms, max {r['whisperMaxMs']} ms")
ok = (alice["switches"] and med["succeeded"] and med["ticks"] == 10 and alice["watchFramesMissing"] == 0 and bob["watchFramesMissing"] == 0
      and alice["groupSize"] == 2 and max(alice["whisperP95Ms"], bob["whisperP95Ms"]) < 200)
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
PY
    exit $?
fi

# Chaos: both patrol across the border; a zone server is killed (SIGKILL) right after a handoff
# is prepared, alternately the source (it just committed "transferring") and the target. A sampler
# reads both zones' /healthz (the characters each simulates) every 100 ms: a character on both
# at once would be a duplicate presence.
python3 - "$WORK/presence.jsonl" <<'PY' &
import json, sys, time, urllib.request
out = open(sys.argv[1], "w")
while True:
    sample = {"t": time.time()}
    for zone, port in (("west", 8811), ("east", 8812)):
        try:
            health = json.load(urllib.request.urlopen(f"http://127.0.0.1:{port}/healthz", timeout=0.3))
            sample[zone] = health.get("zone", {}).get("owners", [])
        except Exception:
            sample[zone] = None
    out.write(json.dumps(sample) + "\n"); out.flush()
    time.sleep(0.1)
PY
SAMPLER=$!
disown $SAMPLER
BOTS=()
for who in 1 2; do
    name=$([ $who = 1 ] && echo Alice || echo Bob)
    "${BOT[@]}" --owner character-$who --name $name --account $who --duration $((KILLS * 14 + 20)) --patrol -12,12 --walk-at 1 --speed 4 \
        --report "$WORK/chaos-$name.json" > "$WORK/logs/chaos-$name.log" 2>&1 &
    BOTS+=($!)
done
kills=0
seen_prepared=0
deadline=$((SECONDS + KILLS * 14 + 10))
: > "$WORK/kills.txt"
while [ $kills -lt "$KILLS" ] && [ $SECONDS -lt $deadline ]; do
    sleep 0.02
    n=$(cat "$WORK"/logs/west.log "$WORK"/logs/east.log 2>/dev/null | grep -c '"event":"zone.handoff.prepared"' || true)
    if [ "$n" -gt "$seen_prepared" ]; then
        seen_prepared=$n
        line=$(cat "$WORK"/logs/west.log "$WORK"/logs/east.log | grep '"event":"zone.handoff.prepared"' | sort | tail -1)
        target=$(echo "$line" | sed -E 's/.*"to":"([a-z]+)".*/\1/')
        if [ $((kills % 2)) = 0 ]; then victim=$([ "$target" = east ] && echo west || echo east); role=source; else victim=$target; role=target; fi
        pid=$(curl -s localhost:9190/healthz | python3 -c "import json,sys; print([z.get('pid') or '' for z in json.load(sys.stdin)['zones'] if z['id']=='$victim'][0])")
        if [ -n "$pid" ]; then
            kill -9 "$pid" && kills=$((kills + 1))
            echo "kill $kills: $victim (the $role, pid $pid) right after a handoff to $target was prepared" | tee -a "$WORK/kills.txt"
            python3 -c "import time; print(time.time())" >> "$WORK/kills.txt"
            sleep 8   # it restarts; the players come back and cross again
        fi
    fi
done
wait "${BOTS[@]}" || true
sleep 1
kill $SAMPLER 2>/dev/null || true
"$BIN" world verify --world "$WORK/world.json" --owner character-1 --owner character-2 --items 5 --money 100 | tee "$WORK/verify.jsonl"
python3 - "$WORK" <<'PY'
import json, sys, glob
work = sys.argv[1]
samples = [json.loads(l) for l in open(f"{work}/presence.jsonl") if l.strip()]
dupes = [s for s in samples if s.get("west") and s.get("east") and set(s["west"]) & set(s["east"])]
kills = [float(l) for l in open(f"{work}/kills.txt") if l.strip() and l[0].isdigit()]
# Recovery: after each kill, how long until both characters are simulated again (on either zone).
def both(s): return len(set((s.get("west") or []) + (s.get("east") or []))) == 2
recover = []
for k in kills:
    after = [s["t"] for s in samples if s["t"] > k + 0.2 and both(s)]
    recover.append(round(after[0] - k, 1) if after else None)
events = {}
for path in glob.glob(f"{work}/logs/*.log"):
    for line in open(path, errors="replace"):
        if '"event":"zone.' in line:
            try: e = json.loads(line)["event"]
            except Exception: continue
            events[e] = events.get(e, 0) + 1
bots = {n: json.load(open(f"{work}/chaos-{n}.json")) for n in ("Alice", "Bob")}
print(f"presence samples {len(samples)}, a character simulated by both zones at once in {len(dupes)} of them")
print(f"kills {len(kills)}, seconds until both characters were back: {recover}")
print("zone events:", {k: v for k, v in sorted(events.items()) if "handoff" in k or k in ("zone.released", "zone.redirect", "zone.login")})
for n, r in bots.items():
    print(f"{n}: switches {len(r['switches'])}, redirects {r['redirects']}, reconnects {r['reconnects']}, disconnects {len(r['disconnects'])}, walked {r['walkedMeters']:.0f} m")
verify = [json.loads(l) for l in open(f"{work}/verify.jsonl") if l.startswith("{") and '"ok"' in l]
print("database:", [(v["owner"], v["items"], v["uniqueIDs"], v["money"], v["presence"], v["problems"]) for v in verify])
ok = not dupes and len(verify) == 2 and all(v["ok"] for v in verify) and len(kills) > 0
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
PY
