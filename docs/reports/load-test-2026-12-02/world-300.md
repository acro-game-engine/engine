# Load test: 300 bots, world, local-mac

2026-12-02T16:44:53Z · 300 bots (mixed) · ramp 60 s, hold 120 s · Mac17,3, 10 cores, 24 GB

Target: `--world-service http://127.0.0.1:9290`

## What limited it

- zone east: tick p95 reached 52.5 ms (budget 50 ms at 20 Hz): the server is CPU-bound
- zone east: 4 overruns (ticks more than five behind)
- zone west: tick p95 reached 68.9 ms (budget 50 ms at 20 Hz): the server is CPU-bound
- zone west: 6 overruns (ticks more than five behind)
- 1 disconnects: kicked 1

## Servers (steady part, after the ramp)

| Server | Peak players / connections | Tick mean | p95 (mean / worst) | max | Tick rate | CPU mean / max | Memory | Out | In | Handoffs out / in |
|---|---|---|---|---|---|---|---|---|---|---|
| zone east | 172 / 238 | 23.48 ms | 34.49 / 52.45 ms | 112.6 ms | 19.3 | 94.7% / 118.7% | 264.8 MB | 14225 kbit/s | 1820 kbit/s | 264 / 428 |
| zone west | 179 / 246 | 28.35 ms | 43.95 / 68.92 ms | 113.3 ms | 19.6 | 117.4% / 141.9% | 293.7 MB | 13103 kbit/s | 2236 kbit/s | 428 / 264 |

World service: peak 301 players over its zones, 93 of 93 health polls answered.

zone east phases (mean / p95 ms): simulation 2.54 / 3.65, receive 1.97 / 2.97, capture 2.52 / 3.67, relevance 1.47 / 2.05, encode 4.89 / 7.05, send 3.76 / 5.29, other 7.23 / 17.64; slowest systems: behaviorTrees 0.80 / 1.07, mobs 0.59 / 0.67, character 0.33 / 0.44, quests 0.23 / 0.30, abilities 0.11 / 0.16

zone west phases (mean / p95 ms): simulation 2.38 / 4.24, receive 2.31 / 3.82, capture 3.10 / 4.46, relevance 1.81 / 2.50, encode 5.00 / 7.12, send 3.94 / 5.93, other 4.31 / 8.94; slowest systems: behaviorTrees 0.75 / 0.96, mobs 0.57 / 1.20, character 0.30 / 0.41, quests 0.21 / 0.25, abilities 0.11 / 0.16

## Clients

| | |
|---|---|
| Bots playing at peak | 300 of 300, in 8 processes |
| Bandwidth per bot | 77.5 kbit/s down, 11.5 kbit/s up |
| Snapshots per bot | 22.3 /s |
| RTT | mean 64.8 ms, p95 81.9 ms, max 147.3 ms |
| Bot CPU | 130.8% of one core in all, 0.44% per bot |
| Bot memory | 590.8 MB peak (18.3 MB before any bot), 1.91 MB per bot |
| Bot loop | p95 40.7 ms worst, 1 frames over 50 ms |
| Connects / reconnects / zone switches / redirects | 301 / 1 / 687 / 2 |
| Disconnects | 1 (kicked 1) |
| Errors | 0 |
| Gameplay | 1908 kills, 780 loot windows, 182 items looted, 29 equipped, 193 quests accepted, 18 turned in, 146 groups joined, 5 guild joins, 58 deaths |

### Request latency (send to reply)

| Request | Sent | Replies | mean | p50 | p95 | p99 | max | Refused |
|---|---|---|---|---|---|---|---|---|
| cast | 3724 | 3716 | 119.4 | 124.6 | 189.5 | 189.5 | 590.0 | 1203 |
| chat | 1325 | 1322 | 166.1 | 189.5 | 218.0 | 288.3 | 598.1 | 35 |
| connect | 302 | 301 | 295.0 | 288.3 | 381.2 | 438.4 | 704.3 | 0 |
| inventory | 213 | 213 | 124.7 | 124.6 | 189.5 | 189.5 | 586.1 | 2 |
| loot | 2140 | 2133 | 122.3 | 124.6 | 189.5 | 250.7 | 593.9 | 1397 |
| quest | 218 | 218 | 120.4 | 124.6 | 189.5 | 189.5 | 258.6 | 7 |
| social | 242 | 242 | 164.8 | 189.5 | 189.5 | 288.3 | 481.7 | 44 |
| target | 2542 | 2536 | 119.2 | 124.6 | 189.5 | 189.5 | 593.8 | 6 |

### Chat delivery (sender to receiver)

| Channel | Sent | Received | mean | p95 | max |
|---|---|---|---|---|---|
| guild | 4 | 4 | 153.9 | 173.8 | 173.8 |
| party | 188 | 373 | 167.6 | 240.3 | 240.3 |
| say | 733 | 15176 | 171.7 | 250.7 | 604.0 |
| whisper | 400 | 364 | 160.5 | 218.0 | 538.9 |

Refusals: loot.cannotLoot 1390, cast.targetDead 807, cast.invalidTarget 201, cast.outOfRange 85, cast.otherZone 66, social.alreadyInGroup 44, cast.onGlobalCooldown 41, chat.notAllowed 32, quest.notNearNPC 7, loot.tooFar 5, target.tooFar 3, chat.offline 3

Activities started: crossZone 148, fight 647, idle 75, patrol 74, quest 286, wander 150
