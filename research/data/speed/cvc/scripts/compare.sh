#!/usr/bin/env bash
# compare.sh EXPFILE FIDDIR LOG_A LOG_B -- bench_gate.sh's verdict line (its own python, copied verbatim into verdict.py)
# for each run.log, and a diff of every BENCH* / RUNT* / MEMPORT* / RAMB18 line (the owner's bar). Prints IDENTICAL or DIFFERENT.
set -uo pipefail
S=$(cd "$(dirname "$0")" && pwd); EXP=$1; FV="$(grep -o 'VERDICT: [A-Z_ ]*' "$2/equiv.txt" | head -1)"; A=$3; B=$4
va=$(python3 -I "$S/verdict.py" "$EXP" "$A" "$FV" "" ""); vb=$(python3 -I "$S/verdict.py" "$EXP" "$B" "$FV" "" "")
echo "A: $va"; echo "B: $vb"
la=$(grep -E '^(BENCH|RUNT|MEMPORT|RAMB18 )' "$A"); lb=$(grep -E '^(BENCH|RUNT|MEMPORT|RAMB18 )' "$B")
echo "lines A $(printf '%s\n' "$la" | grep -c .) B $(printf '%s\n' "$lb" | grep -c .)"
if [ "$va" = "$vb" ] && [ "$la" = "$lb" ]; then echo IDENTICAL; else echo DIFFERENT; diff <(printf '%s\n' "$la") <(printf '%s\n' "$lb") | head -20; fi
