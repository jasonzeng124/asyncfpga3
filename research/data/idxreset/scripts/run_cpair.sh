#!/bin/bash
# run_cpair.sh -- the small same-harness pair: collatz p8 s1's shipped route (C0, sdf a7e75fa9 checked) and the same with
# BDC_SEL_RST=1 (C1), one after the other; draw 10101 (GATE_ANNOTATE=1) and its start-up VCD each.
WD=$SHARED/helpers/idxreset; SP=$WD/wt/research/data/idxreset/specs
for t in C0 C1; do
  ANN_DRAW=10101 XDRAW=10101 "$WD/scripts/build_draw_k.sh" $t "$SP/${t}_collatz_s1_p8.spec" "10101"
done
