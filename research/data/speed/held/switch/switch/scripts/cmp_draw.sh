#!/bin/bash
# cmp_draw.sh ROUTE KEY -- vvp arm against gen arm: the verdict line (stdout's last line), run.log, runts.txt, draw_K.txt
# (the files bench_gate.sh's readers read: suite_one.sh draw(), edge_task.sh judge(), trim_shrink.sh). Byte compare (cmp),
# no normalization. Prints one line.
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_switch; R=$WD/routes/$1; K=$2
A=$R/vvp/d$K; B=$R/gen/d$K; s="$1 draw:$K"
cmp -s $A.verdict $B.verdict && s="$s verdict=same" || s="$s verdict=DIFF"
for f in draw_$K/run.log draw_$K/runts.txt draw_$K.txt; do
  if [ -f $A/$f ] || [ -f $B/$f ]; then cmp -s $A/$f $B/$f && s="$s $(basename $f)=same($(wc -l < $A/$f)l,md5 $(md5sum < $A/$f | cut -c1-8))" || s="$s $(basename $f)=DIFF"; else s="$s $(basename $f)=absent-both"; fi
done
echo "$s | $(cut -c1-100 $A.verdict)"
