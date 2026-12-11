# Load test: 50 bots, live-ops proof

2026-12-02T18:16:07Z · 50 bots (mixed) · ramp 20 s, hold 240 s · Mac17,3, 10 cores, 24 GB

Target: `--login http://127.0.0.1:8443 --telemetry http://127.0.0.1:8443`

## What limited it

- server1: tick p95 reached 336.6 ms (budget 50 ms at 20 Hz): the server is CPU-bound
- server1: 343 overruns (ticks more than five behind)
- server2: tick p95 reached 255.0 ms (budget 50 ms at 20 Hz): the server is CPU-bound
- server2: 234 overruns (ticks more than five behind)
- the bot processes fell behind (loop p95 1503.5 ms, 2442 frames over 50 ms): the load machine is a limit
- 2 disconnects: kicked 2
- 174 errors: reconnect 174

## Servers (steady part, after the ramp)

| Server | Peak players / connections | Tick mean | p95 (mean / worst) | max | Tick rate | CPU mean / max | Memory | Out | In | Handoffs out / in |
|---|---|---|---|---|---|---|---|---|---|---|
| server1 | 45 / 51 | 94.81 ms | 195.08 / 336.59 ms | 1119.6 ms | 10.7 | 99.8% / 233.3% | 67.1 MB | 2524 kbit/s | 425 kbit/s | 33 / 20 |
| server2 | 19 / 41 | 62.42 ms | 144.26 / 255.03 ms | 1016.0 ms | 13.7 | 65.5% / 173.4% | 62.1 MB | 1403 kbit/s | 159 kbit/s | 20 / 33 |

server1 phases (mean / p95 ms): simulation 32.98 / 101.04, receive 27.19 / 97.07, capture 21.85 / 95.03, relevance 11.97 / 53.20, encode 30.34 / 83.42, send 8.73 / 44.22, other 25.16 / 108.15; slowest systems: behaviorTrees 11.41 / 64.36, character 6.90 / 39.37, mobs 6.47 / 34.46, quests 1.34 / 2.28, attributes 0.95 / 1.47

server2 phases (mean / p95 ms): simulation 23.00 / 93.30, receive 7.40 / 32.57, capture 29.35 / 114.08, relevance 9.64 / 42.66, encode 16.86 / 55.72, send 4.94 / 24.84, other 15.30 / 61.12; slowest systems: behaviorTrees 7.80 / 38.48, mobs 4.44 / 18.62, character 4.15 / 21.74, targeting 1.17 / 1.14, loot 0.80 / 0.43

## Clients

| | |
|---|---|
| Bots playing at peak | 50 of 50, in 2 processes |
| Bandwidth per bot | 37.3 kbit/s down, 6.1 kbit/s up |
| Snapshots per bot | 12.6 /s |
| RTT | mean 162.7 ms, p95 288.3 ms, max 452.5 ms |
| Bot CPU | 50.6% of one core in all, 1.01% per bot |
| Bot memory | 86.1 MB peak (5.1 MB before any bot), 1.62 MB per bot |
| Bot loop | p95 1503.5 ms worst, 2442 frames over 50 ms |
| Connects / reconnects / zone switches / redirects | 51 / 1 / 53 / 0 |
| Disconnects | 2 (kicked 2) |
| Errors | 174 (reconnect 174) |
| Gameplay | 365 kills, 359 loot windows, 74 items looted, 6 equipped, 42 quests accepted, 12 turned in, 34 groups joined, 1 guild joins, 2 deaths |

### Request latency (send to reply)

| Request | Sent | Replies | mean | p50 | p95 | p99 | max | Refused |
|---|---|---|---|---|---|---|---|---|
| cast | 999 | 998 | 245.6 | 218.0 | 504.2 | 766.8 | 1085.4 | 374 |
| chat | 388 | 387 | 442.6 | 381.2 | 1166.2 | 2039.6 | 2489.2 | 5 |
| connect | 52 | 51 | 721.5 | 438.4 | 2697.4 | 2833.6 | 2833.6 | 0 |
| inventory | 81 | 81 | 264.7 | 218.0 | 666.8 | 1369.1 | 1369.1 | 1 |
| loot | 562 | 560 | 239.6 | 189.5 | 579.8 | 766.8 | 2749.2 | 207 |
| quest | 54 | 54 | 285.4 | 143.3 | 881.8 | 1885.6 | 1885.6 | 0 |
| social | 63 | 62 | 497.7 | 438.4 | 1166.2 | 2101.1 | 2101.1 | 9 |
| target | 465 | 465 | 241.7 | 189.5 | 666.8 | 881.8 | 1755.1 | 0 |

### Chat delivery (sender to receiver)

| Channel | Sent | Received | mean | p95 | max |
|---|---|---|---|---|---|
| guild | 4 | 4 | 515.5 | 655.6 | 655.6 |
| party | 54 | 108 | 443.5 | 1166.2 | 2230.1 |
| say | 202 | 1626 | 536.4 | 1542.2 | 2619.2 |
| whisper | 128 | 124 | 430.9 | 1014.0 | 1964.5 |

Refusals: cast.onGlobalCooldown 263, loot.cannotLoot 206, cast.targetDead 44, cast.invalidTarget 31, cast.otherZone 28, social.alreadyInGroup 9, cast.onCooldown 7, chat.muted 4, loot.noItem 1, cast.outOfRange 1, inventory.noItem 1, chat.notAllowed 1

Activities started: crossZone 38, fight 133, idle 21, patrol 22, quest 79, wander 25
