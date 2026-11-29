#!/bin/bash
# Item 52: the in-place store token, test_stdint under flow v14 without (ctl) and with (ip) BDC_STORE_LOOPTOKEN=2
# BDC_MEM_TOKLINK=1, the August ring route before and after. BOARD-QUEUE at claude/research b8e3a1ab4e, as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1129e; mkdir -p $L
cp $S/common.sh $S/stage52.sh $L/
echo "== item 52 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"

ring start retry

echo "== item 52 $(date -u +%H:%M:%S)"
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain52.txt 2>&1; echo "toolchain exit $?"
keep() {   # keep one arm's rebuild logs: both arms build as bq_test_stdint_1, the second overwrites the first
  local arm=$1 D=cells/$L/item52_$1 H=$HOME/runs/bq/hw/bq_test_stdint_1; mkdir -p $D
  cp $HOME/runs/bq/bq_test_stdint_1.build.txt $D/build.txt 2>/dev/null
  cp $H/build.log $H/trim.log $H/ffmux_trimmed.txt $D/ 2>/dev/null
  md5sum cells/build/hw/test_stdint_bench_gen/test_stdint_bench_gen.{bit,sdf,fasm} > $D/md5.txt 2>&1
  cp -r $HOME/runs/bq_ip_$arm/test_stdint $D/test_stdint
}
echo "-- ctl $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_ip_ctl research/tools/suite/board_suite.sh research/data/suite/board/inplace/ctl test_stdint; echo "exit $?"
keep ctl; tail -1 cells/$L/item52_ctl/test_stdint/rebuild.txt; cat cells/$L/item52_ctl/md5.txt
echo "-- ip $(date -u +%H:%M:%S)"
BQ_OUT=$HOME/runs/bq_ip_ip research/tools/suite/board_suite.sh research/data/suite/board/inplace/ip test_stdint; echo "exit $?"
keep ip; tail -1 cells/$L/item52_ip/test_stdint/rebuild.txt; cat cells/$L/item52_ip/md5.txt
echo "-- lat_ratio $(date -u +%H:%M:%S)"
python3 research/tools/suite/lat_ratio.py $HOME/runs/bq_ip_ctl/test_stdint/board.log $HOME/runs/bq_ip_ip/test_stdint/board.log 2>&1 | tee cells/$L/item52_lat_ratio.txt; echo "lat_ratio exit ${PIPESTATUS[0]}"
cd cells

ring end
echo "== item 52 session done $(date -u +%H:%M:%S)"
