#!/bin/bash
# cmp_draw.sh ROUTE KEY -- the files bench_gate.sh's readers read, vvp arm against gen arm: the verdict line (stdout's last
# line), run.log, runts.txt, draw_K.txt. No normalization: byte compare (cmp). Prints one line.
WD=$SHARED/helpers/gen_flow; R=$WD/routes/$1; K=$2
A=$R/vvp/d$K; B=$R/gen/d$K; s="$1 draw:$K"
for f in verdict; do cmp -s $A.$f $B.$f && s="$s verdict=same" || s="$s verdict=DIFF"; done
for f in draw_$K/run.log draw_$K/runts.txt draw_$K.txt; do
  if [ -f $A/$f ] || [ -f $B/$f ]; then cmp -s $A/$f $B/$f && s="$s $(basename $f)=same($(wc -l < $A/$f)l)" || s="$s $(basename $f)=DIFF"; else s="$s $(basename $f)=absent-both"; fi
done
echo "$s | $(cut -c1-90 $A.verdict)"
