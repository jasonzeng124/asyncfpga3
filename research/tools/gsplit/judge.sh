#!/bin/bash
# judge.sh DIR EXP REFRUNLOG REFVERDICT [MEMEXP] -- bench_gate.sh's own verdict line for DIR/run.log (as GATE_RUNTS=1;
# the Python is cut out of research/tools/eventgraph/bench_gate.sh at run time, so it is the flow's), written to
# DIR/verdict.txt, and glsval.sh's comparison against a reference run: the verdict line and every BENCH* / RUNT* /
# MEMPORT* / RAMB18 line.  Prints IDENTICAL (n lines) or DIFFERENT and the first differing lines.
R=$(cd "$(dirname "$0")/../../.." && pwd)
D=$1; EXP=$(readlink -f "$2"); RL=$(readlink -f "$3"); RV=$(readlink -f "$4"); ME=${5:+$(readlink -f "$5")}
cd "$D" || exit 2
awk '/^python3 - "\$EXP" run.log/{f=1; next} f && /^PY$/{exit} f' "$R/research/tools/eventgraph/bench_gate.sh" | sed 1d > .verdict.py
python3 .verdict.py "$EXP" run.log "$(grep -o 'VERDICT: [A-Z_ ]*' fid/equiv.txt | head -1)" "$ME" "" 1 "" > verdict.txt
lines() { grep -E '^(BENCH|RUNT|MEMPORT|RAMB18)' "$1"; }
if cmp -s <(lines run.log) <(lines "$RL") && cmp -s verdict.txt "$RV"; then echo "IDENTICAL ($(lines run.log | wc -l) lines)"; else
  echo "DIFFERENT"; diff <(lines "$RL") <(lines run.log) | head -"${NDIFF:-20}"; diff "$RV" verdict.txt; fi
