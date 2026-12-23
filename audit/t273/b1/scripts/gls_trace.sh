#!/usr/bin/env bash
# gls_trace.sh WORK COL FROM_PS END_PS -- auditor helper b1 (T273 B1-3): research's bench_gate.sh (read-only, run from my
# worktree rs) on my rebuilt sqrtsub s2 p8 route (rc/sq2/hw, bit BITCFG = farm), with the compiled simulator's own
# -trace passed through GATE_PLUSARGS into a FIFO, filtered to the n13 -> n139_folink chain's nets (pats file, from the
# run's nets.map). COL as bench_gate (max|min|worst|draw:K|env with GLS_SDF_* exported). Output WORK/sel.trace.
set -uo pipefail
B=/tmp/bot/t273/b1; W=$1 COL=$2 A=$3 E=$4
mkdir -p "$W"; rm -f "$W/tr.fifo" "$W/sel.trace"; mkfifo "$W/tr.fifo"
grep -F -f "$B/gls/pats.txt" < "$W/tr.fifo" > "$W/sel.trace" &
GP=$!
export TC=$SHARED/research_tc/npnr_a18
GATE_PLUSARGS="-trace $W/tr.fifo -trace-from $A -trace-end $E" \
  "$B/rs/research/tools/eventgraph/bench_gate.sh" "$B/rc/sq2/hw" sqrtsub_bench_gen "$W" "$B/rs/kernels/sqrtsub/vec.hex" \
  "$B/gls/exp.txt" "$COL" > "$W/bg.log" 2>&1
echo "bench_gate rc $?" >> "$W/bg.log"
# the binary closes the FIFO at END_PS; if it never opened it, unblock grep
( exec 3>"$W/tr.fifo" ) 2>/dev/null &
wait $GP
