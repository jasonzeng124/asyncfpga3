#!/bin/bash
# Item 56: a second RAM port on silicon. test_stdint s1: the in-place arm (ip, item 52's route) against the two-port
# route (tp). mul_example s1: flow v14's route (item 53's) against its two-port route. The August ring route before and
# after. BOARD-QUEUE at claude/research fbda46d44c, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130c; mkdir -p $L
cp $S/common.sh $S/stage56.sh $L/
echo "== item 56 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
$A/tools/wait_load.sh 7.0 300; echo "host $(uptime | sed 's/.*load/load/')"

ring start retry

echo "== item 56 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain56.txt 2>&1; echo "toolchain exit $?"
keep() {   # keep TAG K OUT: one arm's rebuild logs (both arms of a kernel build as bq_<K>_1; the second overwrites the first)
  local tag=$1 K=$2 O=$3 D=cells/$L/item56_$1 H=$HOME/runs/bq/hw/bq_$2_1; mkdir -p $D
  cp $HOME/runs/bq/bq_${K}_1.build.txt $D/build.txt 2>/dev/null
  cp $H/build.log $H/trim.log $H/ffmux_trimmed.txt $D/ 2>/dev/null
  md5sum cells/build/hw/${K}_bench_gen/${K}_bench_gen.{bit,sdf,fasm} $H/${K}_bench_gen.{bit,sdf,fasm} > $D/md5.txt 2>&1
  cp -r $O/$K $D/$K
  tail -1 $D/$K/rebuild.txt; cat $D/md5.txt
}
echo "-- test_stdint ip $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_tp_ip research/tools/suite/board_suite.sh research/data/suite/board/inplace/ip test_stdint; echo "exit $?"
keep ip test_stdint $HOME/runs/bq_tp_ip
echo "-- test_stdint tp $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_tp_tp research/tools/suite/board_suite.sh research/data/suite/board/twoport test_stdint; echo "exit $?"
keep tp test_stdint $HOME/runs/bq_tp_tp
echo "-- lat_ratio test_stdint $(date -u +%H:%M:%S)"
python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_tp_ip/test_stdint/board.log $HOME/runs/bq_tp_tp/test_stdint/board.log 2>&1 | tee cells/$L/item56_lat_ratio_test_stdint.txt; echo "lat_ratio exit ${PIPESTATUS[0]}"
echo "-- mul_example v14 $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_tp_mev14 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b mul_example; echo "exit $?"
keep mev14 mul_example $HOME/runs/bq_tp_mev14
echo "-- mul_example tp $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_tp_metp research/tools/suite/board_suite.sh research/data/suite/board/twoport mul_example; echo "exit $?"
keep metp mul_example $HOME/runs/bq_tp_metp
echo "-- lat_ratio mul_example $(date -u +%H:%M:%S)"
python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_tp_mev14/mul_example/board.log $HOME/runs/bq_tp_metp/mul_example/board.log 2>&1 | tee cells/$L/item56_lat_ratio_mul_example.txt; echo "lat_ratio exit ${PIPESTATUS[0]}"
echo "== item 56 board runs done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== item 56 session done $(date -u +%H:%M:%S)"
