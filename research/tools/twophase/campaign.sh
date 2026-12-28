#!/usr/bin/env bash
# campaign.sh JOBFILE [PAR] -- run gls.sh jobs ("NAME VEC CORNER" per line) PAR at a time (default 6: a vvp is ~2.4 GB,
# an iverilog compile up to 4.6 GB, and bench_gate.sh's own compile slots (/tmp/eventgraph_compile.slots) serialize the
# compiles); one result line per job into $RUNS/campaign_<jobfile>.out as each finishes.
set -uo pipefail
J=$(readlink -f "$1"); PAR=${2:-6}; RUNS=/tmp/bot/runs/twophase; G=$(cd "$(dirname "$0")" && pwd)/gls.sh
O=$RUNS/campaign_$(basename "$J" .txt).out; : > "$O"
grep -v '^#' "$J" | grep . | xargs -P "$PAR" -L 1 bash -c 'GLS_CORNER=$2 '"$G"' $0 $1 >> '"$O"' 2>&1'
echo "campaign $(basename "$J"): $(grep -c . "$O") results in $O"
