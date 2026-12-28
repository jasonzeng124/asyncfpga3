#!/bin/bash
# perline_vs2.sh -- varshift s1, UXORI15 alone below d3 (43): 43 PASS (= d3's fasm), 36 PASS, 24 PASS at META 0
# (perline_vs.sh). Bisect further down at META 0 until a FAIL (the negative control: the judge must be seen to fail on
# this line), then confirm the lowest passing value at META 1 and 2, as edge_task.sh confirms an edge.
WD=$SHARED/helpers/trace38; SP=research/data/tripfuse/board_comp/varshift_s1.spec; T=$WD/farm/results/tfedge_comp2/10
pl() { $WD/keep/perline.sh $SP varshift 1 $T d3 UXORI15 $1 $2; }
ok() { grep "UXORI15=$1 META $2: PASS" $WD/perline.log > /dev/null; }
hi=24; lo=0   # hi passes; lo fails (0 = none seen yet)
for t in 16 8 4; do pl $t 0; if ok $t 0; then hi=$t; else lo=$t; break; fi; done
while [ "$lo" -gt 0 ] && [ $((hi - lo)) -gt 2 ]; do m=$(((hi + lo) / 2)); pl $m 0; if ok $m 0; then hi=$m; else lo=$m; fi; done
pl $hi 1; pl $hi 2
echo "$(date -u +%FT%TZ) varshift per-line: lowest passing UXORI15 at META 0 = $hi (first fail below: ${lo:-none}); META 1/2 above" >> $WD/perline.log
