#!/bin/bash
# perline_q.sh -- after quadrec's (and countloop's) trace: the body line alone at half its edge-rung length, META 0
# (keep/perline.sh), then a quarter if that passes: does M10's per-line slack (varshift: 29 of 43 elements) recur?
WD=$SHARED/helpers/trace38; FR=$WD/farm/results; SP=research/data/tripfuse
ok() { grep "$1 s1 $2 $3=$4 META 0: PASS" $WD/perline.log > /dev/null; }
until grep -q "trace_one quadrec s1 .* done" $WD/trace.log; do sleep 30; done
$WD/keep/perline.sh $SP/board_cutall/quadrec_s1.spec quadrec 1 $FR/tfedge_cut2/37 d1 UADDI8 16 0
ok quadrec d1 UADDI8 16 && $WD/keep/perline.sh $SP/board_cutall/quadrec_s1.spec quadrec 1 $FR/tfedge_cut2/37 d1 UADDI8 8 0
until grep -q "trace_one countloop s1 .* done" $WD/trace.log; do sleep 30; done
$WD/keep/perline.sh $SP/board_comp/countloop_s1.spec countloop 1 $FR/tfedge_comp3/6 d5 UXORI3 5 0
ok countloop d5 UXORI3 5 && $WD/keep/perline.sh $SP/board_comp/countloop_s1.spec countloop 1 $FR/tfedge_comp3/6 d5 UXORI3 3 0
