#!/bin/bash
# The instances done-when (ACRO_NEEDS 17, docs/Server.md "Instances"), with real processes on
# this machine: PostgreSQL in Docker, the world service (the hub and the instance director; it
# starts a zone server with the load-test world and the proof's portals, a shared instance host for
# dungeons and arenas, and a dedicated host process per raid), and 38 headless bots
# (`AcroBots instance-proof`):
#
#   1. four groups of five walk into one dungeon portal at once: four copies, each group alone in its own;
#   2. a raid group kills the raid boss: saved; a saved player is kept out of another group's copy,
#      and the saved group's copy, closed when empty, is made again with the boss still dead;
#   3. a dungeon-finder pop: five solo players as tank, healer and three dps, a ready check, one copy;
#   4. a 2v2 arena match: a pop, a winner, ratings moved and saved.
#
# Environment: WORK (output folder; a temp folder by default), PG_PORT (55434), KEEP_DB=1, NO_BUILD=1.
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$(mktemp -d "${TMPDIR:-/tmp}/acro-instance-proof.XXXXXX")}
PG_PORT=${PG_PORT:-55434}
CONTAINER=${CONTAINER:-acro-instance-proof-db}
mkdir -p "$WORK/logs"
echo "work: $WORK"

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
if [ "${NO_BUILD:-0}" != 1 ]; then
    ENGINE_HEADLESS=1 swift build --product GameRunner 2>&1 | tail -1
    ENGINE_HEADLESS=1 swift build --product AcroBots 2>&1 | tail -1
fi
BIN="$ROOT/.build/debug/GameRunner"
BOTS="$ROOT/.build/debug/AcroBots"

cat > "$WORK/world.json" <<EOF
{
  "realm": "InstanceProof",
  "overlap": 100,
  "handoffMargin": 2,
  "zones": [
    {"id": "overworld", "rects": [[-2000, -2000, 2000, 2000]], "host": "127.0.0.1", "port": 7821, "healthPort": 8821}
  ],
  "worldService": {
    "host": "127.0.0.1", "port": 9191, "restartDelay": 1,
    "serverCommand": ["$BIN", "none", "--server", "--avatars", "--load-world", "--load-camps", "0", "--log", "json", "--character-save", "5", "--no-ws",
                      "--max-clients", "128"]
  },
  "instances": {
    "maps": [
      {"map": "proofDungeon", "name": "The Proving Halls", "kind": "dungeon", "scene": "code:dungeon", "minLevel": 1, "maxLevel": 60,
       "roles": {"tank": 1, "healer": 1, "dps": 3}, "emptyTimeout": 120},
      {"map": "proofRaid", "name": "The Proving Sanctum", "kind": "raid", "scene": "code:raid", "maxPlayers": 10, "emptyTimeout": 15},
      {"map": "proofArena", "name": "Ring of Trials", "kind": "arena", "scene": "code:arena", "teamSize": 2,
       "rewards": {"winHonor": 15, "lossHonor": 5, "ratingK": 32}, "endDelay": 3},
      {"map": "proofBattleground", "name": "Mill Clash", "kind": "battleground", "scene": "code:battleground", "teamSize": 2, "scoreLimit": 100,
       "timeLimit": 300, "rewards": {"winHonor": 30, "lossHonor": 10}, "endDelay": 3}
    ],
    "hosts": [{"id": "shared1", "host": "127.0.0.1", "ports": [7900, 7949], "healthPort": 8900, "capacity": 40}],
    "dedicated": {"host": "127.0.0.1", "ports": [7950, 7969]},
    "readyCheckTimeout": 20
  }
}
EOF

"$BIN" db migrate >/dev/null
"$BIN" world run --world "$WORK/world.json" --dev-tokens --log-dir "$WORK/logs" > "$WORK/logs/world.log" 2>&1 &
WORLD=$!
cleanup() {
    kill "$WORLD" 2>/dev/null || true
    wait "$WORLD" 2>/dev/null || true
    if [ "${KEEP_DB:-0}" != 1 ]; then docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; fi
}
trap cleanup EXIT
for _ in $(seq 1 120); do
    if curl -s localhost:9191/v1/instances | python3 -c 'import json,sys; s=json.load(sys.stdin); sys.exit(0 if len(s["hosts"])>=1 else 1)' 2>/dev/null \
       && curl -s localhost:9191/healthz | python3 -c 'import json,sys; z=json.load(sys.stdin)["zones"]; sys.exit(0 if all(s["status"]=="up" for s in z) else 1)' 2>/dev/null; then
        break
    fi
    sleep 0.5
done
curl -s localhost:9191/v1/instances; echo

set +e
"$BOTS" instance-proof --world-service http://127.0.0.1:9191 --raid-close-wait 25 --report "$WORK/report.json" > "$WORK/logs/bots.log" 2>&1
STATUS=$?
set -e
grep -E "^ *[0-9.]+ s  " "$WORK/logs/bots.log" || true
tail -1 "$WORK/logs/bots.log"
curl -s localhost:9191/v1/instances > "$WORK/instances.json"

python3 - "$WORK" "$CONTAINER" <<'PY'
import json, sys, glob, subprocess
work, container = sys.argv[1], sys.argv[2]
import collections
r = collections.defaultdict(lambda: None, json.load(open(f"{work}/report.json")))
status = json.load(open(f"{work}/instances.json"))
def sql(q):
    return subprocess.run(["docker", "exec", container, "psql", "-U", "acro", "-At", "-c", q], capture_output=True, text=True).stdout.strip()
events = []
for path in glob.glob(f"{work}/logs/*.log"):
    for line in open(path, errors="replace"):
        if line.startswith("{") and '"event":"' in line:
            try: events.append((path.split("/")[-1], json.loads(line)))
            except Exception: pass
created = [(f, e) for f, e in events if e.get("event") == "instance.created" and "port" in e]
print("\n== dungeons: 4 groups of 5 through one portal at once")
for g in r["dungeonGroups"]:
    print(f"  {g['label']}: {g['instance']} after {g['enterSeconds']} s, isolated {g['isolated']} (others seen: {g['seenOthers']}), boss health {g['bossHealth']}")
print(f"  distinct instances {r['dungeonInstances']}; a kill in group 1's copy left the others' bosses at full health: {r['dungeonKillOnlyInOne']}")
print("  instances made (host log, port):", [(e["instance"], e["port"], f) for f, e in created])
print("\n== raid lockout")
print(f"  raid copy {r['raidInstance']}: boss killed in {r['raidKillSeconds']} s, saved: {r['raidSaved']}")
print(f"  a fresh group got {r['raidSecondGroupInstance']}; the saved player kept out: {r['raidLockedRefused']} ({r['raidLockedMessage']})")
print(f"  the saved group re-entered {r['raidReentryInstance']} after it closed; raid bosses alive there: {r['raidBossOnReentry']}")
print("  dedicated host processes started:", sum(1 for f, e in events if e.get("event") == "world.hostStarted" and e.get("dedicated")))
print("  lockout rows:", sql("select count(*) from acro_records where kind = 'instance.lockouts'"),
      "| a save:", sql("select data from acro_records where kind = 'instance.lockouts' limit 1"))
print("  saved state:", sql("select key || ' ' || data::text from acro_records where kind = 'instance.state'"))
print("\n== dungeon finder")
print(f"  pop after {r['finderPopSeconds']} s, in {r['finderInstance']} after {r['finderEnterSeconds']} s, roles {r['finderRoles']}")
print("\n== 2v2 arena")
print(f"  {r['arenaInstance']}: winner team {r['arenaWinner']}, ratings {r['arenaRatings']} (changes {r['arenaChanges']})")
print("  rating rows:", sql("select key || ' ' || data::text from acro_records where kind = 'pvp.rating' order by key"))
print("\n== director", json.dumps(status["stats"]))
print("stages (s):", r["stages"])
print("PASS" if r["passed"] else "FAIL: " + "; ".join(r["failures"]))
sys.exit(0 if r["passed"] else 1)
PY
