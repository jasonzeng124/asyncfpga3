#!/bin/bash
# Board session 2026-11-29 evening: August ring route, items 48, 49, 50, ring again. Run as written in BOARD-QUEUE.
set -u
S=$SCRATCH
. ~/.venvs/afpga/bin/activate
W=~/dev2/proj/asyncfpga3/.claude/worktrees/board
cd $W/cells
L=build/hw/sess1129b; mkdir -p $L
XSDB=$VIVADO_LAB/bin/xsdb
ring() {
  local tag=$1 O=build/hw/ro_many_top A=../research/board/ro_many_aug
  mkdir -p $O; cp $A/ro_many_top.bit $A/ro_many_top.sdf $A/toolchain.txt $A/ro_many_top_routed.json $A/ro_many_top.fasm $O/
  echo "== ring $tag $(date -u +%H:%M:%S) bit $(md5sum < $O/ro_many_top.bit | cut -c1-8)"
  RO_MEAS_TSV=$PWD/$O/measured_$tag.tsv hw/board.sh python3 hw/ro_many_measure.py > $L/ring_$tag.log 2>&1; echo "ring $tag exit $?"
  rm -rf $L/ring_raw_$tag; cp -r $O/raw $L/ring_raw_$tag; cp $O/measured_$tag.tsv $L/
  python3 $S/ring_ratio.py $A/measured.tsv $O/measured_$tag.tsv $L/ring_$tag.ratio
}
ring start
RING=$(cat $L/ring_start.ratio)

echo "== item 48 $(date -u +%H:%M:%S)"
mkdir -p build/hw/collatz_bench_gen && cd build/hw/collatz_bench_gen && \
  { [ ! -f collatz_bench_gen.bit ] || mv collatz_bench_gen.bit collatz_bench_gen.bit.before48; } && cd ../../..
xz -dc ../research/board/aug/builds/collatz_bench_gen/collatz_bench_gen.bit.xz > build/hw/collatz_bench_gen/collatz_bench_gen.bit
md5sum build/hw/collatz_bench_gen/collatz_bench_gen.bit        # must be 6f62bf4a50fa8c5aeb28d6b35d0108e1
if [ "$(md5sum < build/hw/collatz_bench_gen/collatz_bench_gen.bit | cut -c1-32)" = 6f62bf4a50fa8c5aeb28d6b35d0108e1 ]; then
  K=collatz CLK=0x00100A00 hw/collatz_branch.sh 2>&1 | tee build/hw/cbranch48.log
  python3 ../research/tools/aug_rerun_judge.py ../research/board/aug/logs/collatz_branch_collatz.tsv \
    build/hw/collatz_branch_collatz.tsv $RING 2>&1 | tee $L/judge48.txt; echo "item 48 judge exit ${PIPESTATUS[0]}"
else echo "item 48: md5 mismatch, NOT RUN"; fi

echo "== item 49 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain49.txt 2>&1; echo "toolchain exit $?"
research/tools/suite/board_rebuild.sh research/data/suite/board/collatz_v10_s1.spec > cells/$L/rebuild_i42.log 2>&1; echo "rebuild item 42 exit $?"; tail -4 cells/$L/rebuild_i42.log
cd cells
hw/board.sh $XSDB hw/xsdb_bench_vec.tcl build/hw/collatz_bench_gen/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex > build/hw/vec_col_i42.log 2>&1; echo "vec i42 exit $?"
python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/col18.exp build/hw/vec_col_i42.log; echo "judge i42 exit $?"
cd ..
research/tools/suite/board_rebuild.sh research/data/suite/board/v14p/collatz.spec > cells/$L/rebuild_v14.log 2>&1; echo "rebuild item 49 exit $?"; tail -4 cells/$L/rebuild_v14.log
cd cells
hw/board.sh $XSDB hw/xsdb_bench_vec.tcl build/hw/collatz_bench_gen/collatz_bench_gen.bit ../research/data/eventgraph/gate/col18.hex > build/hw/vec_col_v14.log 2>&1; echo "vec v14 exit $?"
python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/col18.exp build/hw/vec_col_v14.log; echo "judge v14 exit $?"
python3 ../research/tools/suite/vec_slope.py build/hw/vec_col_i42.log build/hw/vec_col_v14.log; echo "vec_slope exit $?"

echo "== item 50 $(date -u +%H:%M:%S)"
for s in s1 s2; do
  hw/board.sh python3 hw/toggle_ring/toggle_measure.py ../research/board/toggle/$s/toggle_ro_top.bit \
    ../research/board/toggle/$s/predicted.tsv build/hw/toggle_ro_top_$s > $L/toggle_$s.log 2>&1; echo "measure $s exit $?"
  grep -E 'RAM_BAND|FF_BAND|LUT_BAND|=== ' $L/toggle_$s.log
done

ring end
echo "== done $(date -u +%H:%M:%S)"
