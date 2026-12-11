# Load test: 300 bots, single, local-mac

2026-12-02T17:08:50Z · 300 bots (mixed) · ramp 60 s, hold 90 s · Mac17,3, 10 cores, 24 GB

Target: `--server 127.0.0.1:7821`

## What limited it

- server1: tick p95 reached 80.6 ms (budget 50 ms at 20 Hz): the server is CPU-bound
- server1: 3 overruns (ticks more than five behind)
- server1: didn't answer 1 health polls

## Servers (steady part, after the ramp)

| Server | Peak players / connections | Tick mean | p95 (mean / worst) | max | Tick rate | CPU mean / max | Memory | Out | In | Handoffs out / in |
|---|---|---|---|---|---|---|---|---|---|---|
| server1 | - / 300 | 26.10 ms | 38.25 / 80.62 ms | 159.5 ms | 19.4 | 132.2% / 169.3% | 391.6 MB | 19240 kbit/s | 3189 kbit/s | 0 / 0 |

server1 phases (mean / p95 ms): simulation 6.56 / 15.35, receive 4.43 / 8.61, capture 7.38 / 17.35, relevance 2.05 / 8.17, encode 9.37 / 14.27, send 7.01 / 14.64, other 7.25 / 18.27; slowest systems: behaviorTrees 2.32 / 7.55, mobs 1.46 / 4.59, character 0.75 / 1.07, quests 0.48 / 0.57, abilities 0.32 / 0.34

## Clients

| | |
|---|---|
| Bots playing at peak | 300 of 300, in 8 processes |
| Bandwidth per bot | 63.7 kbit/s down, 10.5 kbit/s up |
| Snapshots per bot | 19.7 /s |
| RTT | mean 64.3 ms, p95 81.9 ms, max 111.0 ms |
| Bot CPU | 89.9% of one core in all, 0.30% per bot |
| Bot memory | 470.6 MB peak (19.0 MB before any bot), 1.51 MB per bot |
| Bot loop | p95 26.8 ms worst, 1 frames over 50 ms |
| Connects / reconnects / zone switches / redirects | 300 / 0 / 0 / 0 |
| Disconnects | 0 |
| Errors | 0 |
| Gameplay | 1333 kills, 749 loot windows, 181 items looted, 20 equipped, 172 quests accepted, 9 turned in, 134 groups joined, 5 guild joins, 1 deaths |

### Request latency (send to reply)

| Request | Sent | Replies | mean | p50 | p95 | p99 | max | Refused |
|---|---|---|---|---|---|---|---|---|
| cast | 2100 | 2100 | 119.8 | 124.6 | 189.5 | 250.7 | 538.7 | 570 |
| chat | 1037 | 1036 | 121.9 | 124.6 | 189.5 | 218.0 | 537.5 | 0 |
| connect | 300 | 300 | 281.1 | 288.3 | 331.5 | 381.2 | 497.6 | 0 |
| inventory | 201 | 201 | 122.4 | 124.6 | 189.5 | 189.5 | 238.9 | 0 |
| loot | 1601 | 1600 | 121.4 | 124.6 | 189.5 | 218.0 | 491.1 | 905 |
| quest | 196 | 196 | 119.9 | 124.6 | 189.5 | 233.0 | 233.0 | 15 |
| social | 209 | 207 | 120.0 | 124.6 | 189.5 | 250.7 | 538.2 | 26 |
| target | 1774 | 1773 | 120.9 | 124.6 | 189.5 | 250.7 | 497.1 | 0 |

### Chat delivery (sender to receiver)

| Channel | Sent | Received | mean | p95 | max |
|---|---|---|---|---|---|
| guild | 6 | 6 | 134.2 | 172.6 | 172.6 |
| party | 134 | 268 | 122.9 | 189.5 | 442.2 |
| say | 602 | 11446 | 119.5 | 189.5 | 417.5 |
| whisper | 295 | 295 | 123.0 | 189.5 | 540.2 |

Refusals: loot.cannotLoot 899, cast.targetDead 516, cast.onGlobalCooldown 32, social.alreadyInGroup 26, cast.outOfRange 22, quest.notNearNPC 15, loot.tooFar 6

Activities started: crossZone 121, fight 510, idle 67, patrol 75, quest 242, wander 123
