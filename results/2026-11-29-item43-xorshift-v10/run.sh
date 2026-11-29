#!/bin/bash
# Board item 43 (flow v10 xorshift) judged against item 41, as BOARD-QUEUE says; loop_cost.sh run with bash (mode 100644).
set -u
W=$HOME/dev2/proj/asyncfpga3/.claude/worktrees/board; cd "$W" || exit 70
. ~/.venvs/afpga/bin/activate; . ~/dev2/lib/fpgatoolchain/openxc7/export.sh
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 JOBS=6
X=$HOME/dev2/lib/vivado/2026.1/Vivado_Lab/bin/xsdb; H=cells/build/hw
cells/verify/toolchain.sh | tail -1
nice -n 10 research/tools/suite/board_rebuild.sh research/data/suite/board/xorshift_v10_s1.spec > $H/board_rebuild_item43.log 2>&1
rc=$?; tail -2 $H/board_rebuild_item43.log; echo "board_rebuild exit $rc"; [ $rc = 0 ] || exit 1
cd cells
hw/board.sh $X hw/xsdb_bench_vec.tcl build/hw/xorshift_bench_gen/xorshift_bench_gen.bit ../research/data/eventgraph/gate/xor19.hex > build/hw/vec_xor_v10.log 2>&1; echo "vec xsdb exit $?"
python3 ../research/tools/suite/board_vec_judge.py ../research/data/eventgraph/gate/xor19.exp build/hw/vec_xor_v10.log; echo "vec judge exit $?"
CLK=0x00100C00 bash hw/loop_cost.sh xorshift > build/hw/loop_cost_xor_v10.log 2>&1; echo "loop_cost v10 exit $?"
cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_v10.tsv || exit 1
rm -rf build/hw/xorshift_bench_gen.item43; cp -a build/hw/xorshift_bench_gen build/hw/xorshift_bench_gen.item43
BDC_AUTO=1 BDC_AUTO_REWRITES=1 BDC_RING_FUSE=0 NEXTPNR_SEED=8 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=../research/data/suite/board/xorshift_v3_s8_sizes.vh nice -n 10 bash ./hw/build_bench.sh xorshift > build/hw/build_item41.log 2>&1; echo "item 41 build exit $?"
s=$(md5sum build/hw/xorshift_bench_gen/xorshift_bench_gen.sdf | cut -c1-8); echo "item 41 sdf $s (wants 3497ca67)"; [ "$s" = 3497ca67 ] || exit 1
python3 ../research/tools/ffmux_scan.py build/hw/xorshift_bench_gen/xorshift_bench_gen.fasm > /dev/null; echo "ffmux exit $?"
CLK=0x00100C00 bash hw/loop_cost.sh xorshift > build/hw/loop_cost_xor_auto.log 2>&1; echo "loop_cost item41 exit $?"
cp build/hw/loop_cost_xorshift.tsv build/hw/lc_xor_auto.tsv || exit 1
python3 ../research/tools/loop_cost_judge.py xorshift build/hw/lc_xor_v10.tsv build/hw/lc_xor_auto.tsv > build/hw/judge_item43.log 2>&1; echo "judge exit $?"
tail -4 build/hw/judge_item43.log
