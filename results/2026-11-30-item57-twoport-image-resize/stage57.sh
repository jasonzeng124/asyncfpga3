#!/bin/bash
# Item 57: the second RAM port on a third kernel. image_resize s1: flow v14's route (item 53b's) against its two-port
# route. The August ring route before and after. BOARD-QUEUE at claude/research 5dc4b45c95, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1130e; mkdir -p $L
cp $S/common.sh $S/stage57.sh $L/
echo "== item 57 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"

ring start retry

echo "== item 57 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain57.txt 2>&1; echo "toolchain exit $?"
keep() {   # keep TAG K OUT: one arm's rebuild logs (both arms build as bq_<K>_1; the second overwrites the first)
  local tag=$1 K=$2 O=$3 D=cells/$L/item57_$1 H=$HOME/runs/bq/hw/bq_$2_1; mkdir -p $D
  cp $HOME/runs/bq/bq_${K}_1.build.txt $D/build.txt 2>/dev/null
  cp $H/build.log $H/trim.log $H/ffmux_trimmed.txt $D/ 2>/dev/null
  md5sum cells/build/hw/${K}_bench_gen/${K}_bench_gen.{bit,sdf,fasm} $H/${K}_bench_gen.{bit,sdf,fasm} > $D/md5.txt 2>&1
  cp -r $O/$K $D/$K
  tail -1 $D/$K/rebuild.txt; cat $D/md5.txt
}
echo "-- image_resize v14 $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_tp_irv14 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b_r1 image_resize; echo "exit $?"
keep irv14 image_resize $HOME/runs/bq_tp_irv14
echo "-- image_resize tp $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_tp_irtp research/tools/suite/board_suite.sh research/data/suite/board/twoport image_resize; echo "exit $?"
keep irtp image_resize $HOME/runs/bq_tp_irtp
echo "-- lat_ratio image_resize $(date -u +%H:%M:%S)"
python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_tp_irv14/image_resize/board.log $HOME/runs/bq_tp_irtp/image_resize/board.log 2>&1 | tee cells/$L/item57_lat_ratio.txt; echo "lat_ratio exit ${PIPESTATUS[0]}"
echo "== item 57 board runs done $(date -u +%H:%M:%S)"; echo "host $(uptime | sed 's/.*load/load/')"
cd cells

ring end
echo "== item 57 session done $(date -u +%H:%M:%S)"
