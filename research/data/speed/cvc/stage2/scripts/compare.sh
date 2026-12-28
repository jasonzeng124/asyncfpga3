#!/usr/bin/env bash
# compare.sh EXPFILE FIDDIR LOG_A LOG_B -- bench_gate.sh's verdict line (its own python, copied verbatim into verdict.py)
# for each run.log, and a diff of every BENCH* / RUNT* / MEMPORT* / RAMB18 line (the owner's bar). Prints IDENTICAL or
# DIFFERENT. GATE_MEMEXP / GATE_RUNTS / GATE_RUNTS_CLASSES as for the runs (the verdict's args 4, 6, 7); the verdict
# python runs in a scratch dir (it writes runts.txt to its cwd).
set -uo pipefail
S=$(cd "$(dirname "$0")" && pwd); EXP=$(readlink -f "$1"); FV="$(grep -o 'VERDICT: [A-Z_ ]*' "$2/equiv.txt" | head -1)"
A=$(readlink -f "$3"); B=$(readlink -f "$4"); ME=${GATE_MEMEXP:+$(readlink -f "$GATE_MEMEXP")}
T=$(mktemp -d "${TMPDIR:-/tmp}/cmp.XXXXXX")
v() { (cd "$T" && python3 -I "$S/verdict.py" "$EXP" "$1" "$FV" "$ME" "" ${GATE_RUNTS:+"$GATE_RUNTS" "${GATE_RUNTS_CLASSES:-}"}); }
va=$(v "$A"); vb=$(v "$B"); rm -rf "$T"
echo "A: $va"; echo "B: $vb"
# an all-x value under %08h: vvp 'xxxxxxxx', CVC 'x' (the only print difference found; norm_log.py) -> 'x*' on both sides
la=$(grep -E '^(BENCH|RUNT|MEMPORT|RAMB18 )' "$A" | sed -E 's/=x+( |$)/=x*\1/g'); lb=$(grep -E '^(BENCH|RUNT|MEMPORT|RAMB18 )' "$B" | sed -E 's/=x+( |$)/=x*\1/g')
echo "lines A $(printf '%s\n' "$la" | grep -c .) B $(printf '%s\n' "$lb" | grep -c .)"
if [ "$va" = "$vb" ] && [ "$la" = "$lb" ]; then echo IDENTICAL; else echo DIFFERENT; diff <(printf '%s\n' "$la") <(printf '%s\n' "$lb") | head -${DIFFN:-20}; fi
