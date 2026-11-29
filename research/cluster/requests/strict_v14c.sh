#!/bin/bash
#CLUSTER array=1-10 cores=2 mem=20G time=120
# strict_v14c (2026-11-29): the strict gate for flow v14's collatz s1 route -- the local preview of v13 + DRAW_MODEL=m36 +
# CA_CELL_BAND=m36 (research/data/suite/board/v14p/collatz.spec: sdf 2a5c5247, trimmed fasm 90341a4b, P 13808 ps), a
# board candidate beside item 42 (the same kernel and seed under flow v10). The gate item 42 passed (35 / 35), with
# today's judge: GATE_RUNTS=fail (any pulse under 1 ns on a kernel handshake net fails; x in a run or any RAMB18 event
# fails), the gate's own 17 vectors (col18) against the C: worst, max (SLOW_MAX), min (FAST_MIN) and 32 draws of the m36
# model (research/tools/corner/bench_gate_m36.sh, K 49101-49132); and, for information, 4 draws of the OLD model with
# CARRY4 / F7F8 / FF at 0.8-1.0 (DRAW_CARRY=0.8,1.0, K 49201-49204): the band the m36 sizing no longer assumes.
# Each task rebuilds the route byte for byte (board_rebuild.sh checks the sdf and the trimmed fasm) and runs 4 of the 39.
# Text back in OUT: strict.txt (one line per run: column :: bench_gate's verdict), rebuild.txt.
set -uo pipefail
L=(worst max min); for k in $(seq 49101 49132); do L+=("m36:$k"); done; for k in 49201 49202 49203 49204; do L+=("slowcarry:$k"); done
BQ_RUNS=$RUNS/bq research/tools/suite/board_rebuild.sh research/data/suite/board/v14p/collatz.spec > "$OUT/rebuild.txt" 2>&1 \
  || { echo "rebuild FAILED" >> "$OUT/strict.txt"; exit 0; }
HW=$RUNS/bq/hw/bq_collatz_1
G=research/data/eventgraph/gate; D=collatz_bench_gen
for i in 0 1 2 3; do
  j=$(( 4 * (TASK - 1) + i )); [ "$j" -lt "${#L[@]}" ] || continue; c=${L[$j]}
  ( W=$RUNS/g/${c/:/_}; mkdir -p "$W"
    case $c in
      m36:*) v=$(GATE_RUNTS=fail research/tools/corner/bench_gate_m36.sh "$HW" $D "$W" $G/col18.hex $G/col18.exp ${c#m36:} 2>&1 | tail -1)
             c="$c $(grep -o 'chains.*' "$W/draw_${c#m36:}.txt" 2>/dev/null)";;
      slowcarry:*) v=$(DRAW_CARRY=0.8,1.0 GATE_RUNTS=fail research/tools/eventgraph/bench_gate.sh "$HW" $D "$W" $G/col18.hex $G/col18.exp draw:${c#slowcarry:} 2>&1 | tail -1)
             c="$c $(grep -o 'chains.*' "$W/draw_${c#slowcarry:}.txt" 2>/dev/null)";;
      *) v=$(GATE_RUNTS=fail research/tools/eventgraph/bench_gate.sh "$HW" $D "$W" $G/col18.hex $G/col18.exp "$c" 2>&1 | tail -1);;
    esac
    echo "$c :: $v" >> "$OUT/strict.txt" ) &
done
wait
exit 0
