#!/usr/bin/env bash
# benchclk.sh -- benchclk's test on the land34 stack: twoloops s1 x8 hw from board_rebuild.sh (rcache hit, BQ_FASM_REPORT=1,
# npnr_a18), then research/data/benchclk/test_benchclk.sh PATCHED=wt_l34f (all parts) BASE=wt_l34h (HEAD).
set -uo pipefail
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/l34t COLUMNS=1000 BQ_RUNS=/tmp/bot/tmp/l34/bc/bq BQ_LANE=l34b BQ_FASM_REPORT=1
P=/tmp/bot/tmp/wt_l34f; B=/tmp/bot/tmp/wt_l34h; O=/tmp/bot/tmp/l34/bc; mkdir -p $O
( cd $P && taskset -c 19-21 research/tools/suite/board_rebuild.sh research/data/suite/board/u8s1/twoloops_s1.spec ) > $O/bq.log 2>&1; echo "board_rebuild rc $?: $(grep '^board_rebuild:' $O/bq.log | tail -2 | tr '\n' ' ')"
HW=$BQ_RUNS/hw/bq_twoloops_1
echo "hw $HW sdf $(md5sum < $HW/twoloops_bench_gen.sdf | cut -c1-8)"
/usr/bin/time -o $O/test.time -f "%e s wall %U+%S cpu %M KB" taskset -c 19-21 bash $P/research/data/benchclk/test_benchclk.sh $P $B $HW $O/t > $O/test.txt 2>&1; echo "test rc $?"
cat $O/test.txt; cat $O/test.time
