#!/bin/bash
# Stage A: August ring route, item 50 (third build), item 51, ring. BOARD-QUEUE at claude/research 58cacb8250, as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
cp $S/common.sh $S/stageA.sh $L/
echo "== stage A start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

ring start retry

echo "== item 50 $(date -u +%H:%M:%S)"
for s in s1 s2; do
  # the folders on disk hold the withdrawn second pair's readbacks: set them aside so nothing of them is reused
  [ -d build/hw/toggle_ro_top_$s ] && mv build/hw/toggle_ro_top_$s build/hw/toggle_ro_top_$s.pair2
  md5sum ../research/board/toggle/$s/toggle_ro_top.bit ../research/board/toggle/$s/predicted.tsv
  hw/board.sh python3 hw/toggle_ring/toggle_measure.py ../research/board/toggle/$s/toggle_ro_top.bit \
    ../research/board/toggle/$s/predicted.tsv build/hw/toggle_ro_top_$s > $L/toggle_$s.log 2>&1; echo "measure $s exit $?"
  tail -8 $L/toggle_$s.log
done

echo "== item 51 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain51.txt 2>&1; echo "toolchain exit $?"
keep() {   # keep one arm's rebuild logs: both arms build as bq_fill_1, the second overwrites the first
  local arm=$1 D=cells/$L/item51_$1; mkdir -p $D
  cp $HOME/runs/bq/bq_fill_1.build.txt $D/build.txt 2>/dev/null
  cp $HOME/runs/bq/hw/bq_fill_1/build.log $HOME/runs/bq/hw/bq_fill_1/trim.log $HOME/runs/bq/hw/bq_fill_1/ffmux_trimmed.txt $D/ 2>/dev/null
  md5sum cells/build/hw/fill_bench_gen/fill_bench_gen.{bit,sdf,fasm} > $D/md5.txt 2>&1
  cp -r $HOME/runs/bq_st_$arm/fill $D/fill
}
echo "-- ctl $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_st_ctl research/tools/suite/board_suite.sh research/data/suite/board/storetoken/ctl fill; echo "exit $?"
keep ctl; cat cells/$L/item51_ctl/fill/rebuild.txt | tail -2; cat cells/$L/item51_ctl/md5.txt
echo "-- slt $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_st_slt research/tools/suite/board_suite.sh research/data/suite/board/storetoken/slt fill; echo "exit $?"
keep slt; cat cells/$L/item51_slt/fill/rebuild.txt | tail -2; cat cells/$L/item51_slt/md5.txt
echo "-- vec_slope $(date -u +%H:%M:%S)"
python3 research/tools/suite/vec_slope.py $HOME/runs/bq_st_ctl/fill/board.log $HOME/runs/bq_st_slt/fill/board.log \
  --trips research/data/suite/board/storetoken/fill_trips.txt --min-trips 1 2>&1 | tee cells/$L/item51_vec_slope.txt; echo "vec_slope exit ${PIPESTATUS[0]}"
cd cells

ring mid
echo "== stage A done $(date -u +%H:%M:%S)"
