#!/bin/bash
# repro_route_reuse.sh [DIR] -- minimal reproduction: edge38.sh + edge38_cache.patch with DYN38_RESUME=1 re-uses OUT/sweep rows
# made on ANOTHER route (a rebuild with different STA columns and different GLS verdicts) without any check or message;
# only DYN38_SEED_ROWS is STA-gated. Route A: mb 5517.3, PASS iff p >= 4790. Route B: mb 5517.4 (same ladder grid), PASS iff
# p >= 5000. Start 1 = route A, to the end. Start 2 = route B, same OUT, DYN38_RESUME=1. Reference = route B uninterrupted.
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); D=${1:-/tmp/bot/t267/patch/runs/repro_route}; rm -rf "$D"; mkdir -p "$D"
A="7000.0 6990.0 9000.0 5500.1 5517.3"; B="7000.0 6990.0 9000.0 5500.1 5517.4"
VT=$H/../tables/t10_routeAB.py
env VT=$VT JS=4 GENS=1 STAS="$B" RESUME1=0 "$H/run_case.sh" "$D/refB" > /dev/null 2>&1
# start 1 (route A) runs to the end; start 2 (route B) reuses OUT: KILLS makes run_case.sh go on to a 2nd start after a kill
# at the very last event of start 1 (its final sort: every row is made)
env VT=$VT JS=4 GENS="0 1" STAS="$A;$B" MODE=inplace KPAT_0=sort "$H/run_case.sh" "$D/res" > /dev/null 2>&1
echo "route B uninterrupted : $(tail -1 "$D/refB/out0/edge.txt" | cut -f7-9,15 | tr '\t' ' ')   (cols: sta_meas_gls edge first_fail runs)"
echo "route B resumed on A's: $(tail -1 "$D/res/out/edge.txt" | cut -f7-9,15 | tr '\t' ' ')"
echo "start 2 log (no refusal, no warning):"; sed 's/^/  /' "$D/res/log1"
echo "start 2 cache.txt:"; sed 's/^/  /' "$D/res/out/cache.txt"
"$H/compare.py" "$D/res" "$D/refB"
