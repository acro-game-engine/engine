#!/usr/bin/env bash
# Fuzzes everything that decodes network packets (ACRO_NEEDS item 3: "a fuzzer runs a day
# against the decoder without a crash"). Builds NetZone in release and runs `NetZone fuzz`:
# random and mutated packets at secure (connect tokens, encrypted) and insecure servers and
# clients, mutated connect tokens at the token decoder. See docs/Networking.md, "Fuzzing".
#
#   Scripts/net-fuzz.sh            24 hours
#   Scripts/net-fuzz.sh 1800       30 minutes
#   Scripts/net-fuzz.sh 3600 42    one hour with seed 42 (the default seed is the start time,
#                                  printed first, so a failing run can be repeated)
#
# Prints counts every 10 s and a final line; the log goes to Build/net-fuzz-<date>.log. Exits
# non-zero on a crash (the process dies with a signal) or when a check fails (a secure
# connection was dropped, a mutated token validated, or a server sent strangers more bytes than
# they sent it).
set -euo pipefail
cd "$(dirname "$0")/.."

seconds="${1:-86400}"
seed="${2:-$(date +%s)}"
mkdir -p Build
log="Build/net-fuzz-$(date +%Y%m%d-%H%M%S).log"

swift build -c release --product NetZone
echo "NetZone fuzz for ${seconds} s, seed ${seed}; log: ${log}"
set +e
.build/release/NetZone fuzz --seconds "$seconds" --seed "$seed" 2>&1 | tee "$log"
status=${PIPESTATUS[0]}
set -e
if [ "$status" -ne 0 ]; then
    echo "net-fuzz: FAILED (exit status ${status}; seed ${seed})" | tee -a "$log"
    exit 1
fi
echo "net-fuzz: passed (seed ${seed})" | tee -a "$log"
