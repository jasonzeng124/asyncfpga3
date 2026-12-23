#!/bin/bash
# chain_neg2.sh -- the split-route controls on lfsr_s1 (ours) and the LUT-arc control on crcu8 s1 (Dynamatic)
S=/tmp/bot/tmp/gen_annot/scripts
B=/tmp/bot/tmp/gen_annot/ours/lfsr_s1/w/draw_10101
for k in s_missing_instance s_missing_port s_value s_ic_rewire; do taskset -c 14 $S/neg_ours.sh $k $B; done > /tmp/bot/tmp/gen_annot/negs/lfsr_s1_summary.txt 2>&1
taskset -c 14 $S/neg.sh iopath_dropped /tmp/bot/tmp/gen_annot/dynb/A_crcu8_s1_x2 > /tmp/bot/tmp/gen_annot/neg/A_summary_iopath_dropped.txt 2>&1
echo NEG2-DONE $(date -u +%FT%TZ)
