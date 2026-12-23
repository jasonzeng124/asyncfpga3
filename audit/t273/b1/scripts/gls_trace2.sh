#!/usr/bin/env bash
# gls_trace2.sh HW DESIGN VEC EXP PATS WORK COL FROM_PS END_PS -- gls_trace.sh for any route (auditor helper b1, T273 B1-3).
set -uo pipefail
B=/tmp/bot/t273/b1; HW=$1 D=$2 VEC=$3 EXP=$4 PATS=$5 W=$6 COL=$7 A=$8 E=$9
mkdir -p "$W"; rm -f "$W/tr.fifo" "$W/sel.trace"; mkfifo "$W/tr.fifo"
grep -F -f "$PATS" < "$W/tr.fifo" > "$W/sel.trace" &
GP=$!
export TC=$SHARED/research_tc/npnr_a18
GATE_PLUSARGS="-trace $W/tr.fifo -trace-from $A -trace-end $E" \
  "$B/rs/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$W" "$VEC" "$EXP" "$COL" > "$W/bg.log" 2>&1
echo "bench_gate rc $?" >> "$W/bg.log"
( exec 3>"$W/tr.fifo" ) 2>/dev/null &
wait $GP
