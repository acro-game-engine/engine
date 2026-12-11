#!/usr/bin/env python3
"""A minimal MCP client for the Acro GM endpoint (docs/LiveOps.md), standard library only.

    gm-client.py --url https://127.0.0.1:9443/mcp --key-file key.txt [--insecure] list
    gm-client.py ... call gm.find '{"name": "Botaab"}'
    gm-client.py ... proof --out gm-proof.json      # the live-ops proof's GM session (Scripts/liveops-proof.sh)

The key is read from --key-file or ACRO_GM_API_KEY, never from the command line.
"""
import argparse, json, os, ssl, sys, time, urllib.request, urllib.error


class GM:
    def __init__(self, url, key, insecure):
        self.url, self.key = url, key
        self.context = ssl._create_unverified_context() if insecure else None
        self.session, self.next_id = None, 1

    def post(self, message, key=None, session=True):
        headers = {"Content-Type": "application/json", "Accept": "application/json"}
        if key is not False:
            headers["Authorization"] = "Bearer " + (key or self.key)
        if session and self.session:
            headers["Mcp-Session-Id"] = self.session
        request = urllib.request.Request(self.url, data=json.dumps(message).encode(), headers=headers, method="POST")
        try:
            with urllib.request.urlopen(request, context=self.context, timeout=30) as response:
                body = response.read()
                if "Mcp-Session-Id" in response.headers:
                    self.session = response.headers["Mcp-Session-Id"]
                return response.status, json.loads(body) if body else None
        except urllib.error.HTTPError as error:
            return error.code, error.read().decode(errors="replace")

    def request(self, method, params=None):
        message = {"jsonrpc": "2.0", "id": self.next_id, "method": method, "params": params or {}}
        self.next_id += 1
        status, body = self.post(message)
        if status != 200:
            raise RuntimeError(f"{method}: HTTP {status} {body}")
        if "error" in body:
            raise RuntimeError(f"{method}: {body['error']}")
        return body["result"]

    def initialize(self):
        result = self.request("initialize", {"protocolVersion": "2025-06-18", "capabilities": {}, "clientInfo": {"name": "gm-client.py", "version": "1"}})
        self.post({"jsonrpc": "2.0", "method": "notifications/initialized"})
        return result

    def call(self, tool, arguments):
        result = self.request("tools/call", {"name": tool, "arguments": arguments})
        return result.get("structuredContent") or {"ok": not result.get("isError"), "message": " ".join(c.get("text", "") for c in result.get("content", []))}


def proof(gm, out):
    log = []

    def step(tool, arguments, note=""):
        started = time.time()
        result = gm.call(tool, arguments)
        entry = {"tool": tool, "arguments": arguments, "ok": result.get("ok"), "message": result.get("message"), "ms": round((time.time() - started) * 1000),
                 "note": note}
        for key in ("before", "after"):
            if key in result:
                entry[key] = result[key]
        log.append(entry)
        print(f"{'ok ' if result.get('ok') else 'NO '} {tool:16} {result.get('message', '')[:140]}", flush=True)
        return result

    # Refusals first: no key, a wrong key.
    status, _ = gm.post({"jsonrpc": "2.0", "id": 0, "method": "initialize", "params": {}}, key=False, session=False)
    log.append({"check": "no key", "status": status})
    print(f"no key -> HTTP {status}")
    status, _ = gm.post({"jsonrpc": "2.0", "id": 0, "method": "initialize", "params": {}}, key="acro_gm_" + "x" * 43, session=False)
    log.append({"check": "wrong key", "status": status})
    print(f"wrong key -> HTTP {status}")

    info = gm.initialize()
    tools = [t["name"] for t in gm.request("tools/list")["tools"]]
    print(f"server {info['serverInfo']['name']} {info['serverInfo'].get('version')}: {len(tools)} tools: {', '.join(tools)}")
    players = step("gm.players", {})["data"]["players"]
    names = sorted(p["name"] for p in players)
    zones = {p["name"]: p.get("zone") for p in players}
    print(f"{len(names)} players online: {', '.join(names[:8])}…")
    if len(names) < 6:
        raise SystemExit("too few players online for the proof")
    a, b, c, d, e = names[1], names[2], names[3], names[4], names[5]
    step("gm.find", {"name": a})
    step("gm.inspect", {"name": a})
    step("gm.teleport", {"name": a, "x": -30, "y": 0.05, "z": 20}, "a position in the west zone")
    step("gm.summon", {"name": b, "to": a}, f"{b} ({zones.get(b)}) to {a}")
    step("gm.giveItem", {"name": a, "item": "ltSword", "count": 1})
    step("gm.giveItem", {"name": a, "item": "ltPelt", "count": 3})
    spawned = step("gm.spawn", {"prefab": "LoadTest Wolf", "near": a, "count": 2})
    for entity in (spawned.get("data", {}).get("entities") or [])[:1]:
        step("gm.despawn", {"entity": entity})
    step("gm.setLevel", {"name": a, "level": 12})
    step("gm.revive", {"name": a})
    step("gm.announce", {"text": "Live-ops proof: a GM is testing the tools."})
    step("gm.mute", {"name": c, "minutes": 5, "reason": "proof"})
    # The item history: a GM takes the sword back (it goes to the history), then restores it.
    step("gm.takeItem", {"name": a, "item": "ltSword"})
    history = step("gm.itemHistory", {"name": a, "limit": 5})
    items = [i for i in (history.get("data", {}).get("items") or []) if not i.get("restoredAt")]
    if items:
        step("gm.restoreItem", {"name": a, "historyID": items[0]["id"]})
        step("gm.restoreItem", {"name": a, "historyID": items[0]["id"]}, "a second restore of the same entry is refused")
    step("gm.kick", {"name": d, "reason": "proof: kicked by a GM"})
    step("gm.ban", {"name": e, "reason": "proof: banned by a GM", "hours": 1})
    step("gm.crashes", {"limit": 5})
    audit = step("gm.audit", {"limit": 40})
    entries = audit.get("data", {}).get("entries") or []
    print(f"audit log: {len(entries)} rows")
    for row in entries[:20]:
        print(f"  {row['action']:16} {row['target']:10} by {row['actorName']} ({row['role']}, {row['via']}) on {row['zone']}: {row['result']} {row['message'][:70]}")
    json.dump({"tools": tools, "players": len(names), "steps": log, "audit": entries}, open(out, "w"), indent=1)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--url", required=True)
    parser.add_argument("--key-file")
    parser.add_argument("--insecure", action="store_true", help="accept a self-signed certificate (local tests)")
    parser.add_argument("--out", default="gm-proof.json")
    parser.add_argument("command", choices=["list", "call", "proof"])
    parser.add_argument("rest", nargs="*")
    args = parser.parse_args()
    key = open(args.key_file).read().strip() if args.key_file else os.environ.get("ACRO_GM_API_KEY", "")
    if not key:
        sys.exit("no key: --key-file or ACRO_GM_API_KEY")
    gm = GM(args.url, key, args.insecure)
    if args.command == "proof":
        proof(gm, args.out)
        return
    gm.initialize()
    if args.command == "list":
        for tool in gm.request("tools/list")["tools"]:
            print(f"{tool['name']:16} {tool.get('title', '')}")
    else:
        print(json.dumps(gm.call(args.rest[0], json.loads(args.rest[1] if len(args.rest) > 1 else "{}")), indent=1))


if __name__ == "__main__":
    main()
