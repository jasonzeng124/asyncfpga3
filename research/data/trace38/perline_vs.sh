#!/bin/bash
# perline_vs.sh -- varshift s1's per-line runs: UXORI15 (the x4 body line) alone below the edge rung d3 (43 elements),
# every other line at d3: 43 (control: must be d3's fasm d048442b and PASS with 3144 ns), 36, 24 (expected to fail).
WD=$SHARED/helpers/trace38; SP=research/data/tripfuse/board_comp/varshift_s1.spec; T=$WD/farm/results/tfedge_comp2/10
for L in 43 36 24; do $WD/keep/perline.sh $SP varshift 1 $T d3 UXORI15 $L 0; done
