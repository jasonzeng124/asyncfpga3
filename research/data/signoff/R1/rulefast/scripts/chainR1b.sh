#!/bin/bash
# chainR1b: exactness R1 (OT) vs R1F (NT) on bs / mul / ms (SJK, CA_DEBUG_FOREIGN per arm), then NEG-b on bs (S)
RF=/tmp/bot/tmp/rf; cd $RF; C=/tmp/bot/tmp/wt_rulefast/research/data/tripfuse/board_cutall
export OT=/tmp/bot/tmp/wt_rulefast NT=$RF/new
run() { echo "$1 start $(date -u +%T)" >> chainR1b.log; bin/cmp_rule3.sh "$2" "$3" "$4" $RF/cmp/$1 ${5:-SJK}; echo "$1 done $(date -u +%T)" >> chainR1b.log; }
run bs $C/binary_search_s1.spec runs/bs/o/hw/bq_binary_search_1 runs/bs/o/r/bq_binary_search_1
run mul $C/mul_example_s1.spec runs/mul/o/hw/bq_mul_example_1 runs/mul/o/r/bq_mul_example_1
run ms $C/memsum_s1.spec runs/ms/o/hw/bq_memsum_1 runs/ms/o/r/bq_memsum_1
NT=$RF/negb run negb_bs $C/binary_search_s1.spec runs/bs/o/hw/bq_binary_search_1 runs/bs/o/r/bq_binary_search_1 S
echo "chainR1b done $(date -u +%T)" >> chainR1b.log
