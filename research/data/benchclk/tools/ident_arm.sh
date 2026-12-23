#!/bin/bash
# ident_arm.sh WT NAME HW K VEC EXP OUTROOT: margin_gate.sh smax with kw_task.sh's gate() settings -> OUTROOT/NAME
set -uo pipefail
WT=$1; n=$2; HW=$3; K=$4; VEC=$5; EXP=$6; X=$7
rm -rf "$X/$n"; mkdir -p "$X/$n"
cd "$WT" && GENSIM_CACHE=$X/bin GATE_STOP_FIRST=1 GATE_TBATCH=1200000 research/tools/margin/margin_gate.sh "$HW" "$K" "$VEC" "$EXP" "$X/$n" smax \
  < /dev/null > "$X/$n/verdict.txt" 2>&1
echo "$n: $(head -1 "$X/$n/verdict.txt" | cut -c1-250) | run.log md5 $(md5sum < "$X/$n/env/run.log" | cut -c1-12) | $(grep -o 'kwin=[^ ]*\|lat_call_sum_ns=[^ ]*\|lat_runs_differ=[^ ]*' "$X/$n/env/kwin.txt" | tr '\n' ' ')"
