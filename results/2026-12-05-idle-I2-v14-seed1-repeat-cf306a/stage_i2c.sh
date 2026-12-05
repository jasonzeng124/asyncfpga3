#!/bin/bash
# Idle-time list I2, repeat 1 (tree cf306a4941): flow v14's seed-1 suite again (items 53, 53b, 53c, 53d, commands as written there), ring before/between/after.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common_c.sh
L=build/hw/sess1205c; mkdir -p $W/cells/$L
cp $S/common_c.sh $S/stage_i2.sh $W/cells/$L/
echo "== I2 repeat 1 (tree cf306a4941) session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
cnc board claim afpga-board board --for 3h --note "idle I2 repeat 1 (tree cf306a4941) ring" | tail -1
ring s0_before retry
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain.txt 2>&1; echo "toolchain exit $?"
for P in v14_1b v14_1b_r1 v14_1a v14_1a_r1; do
  echo "== I2 part $P $(date -u +%H:%M:%S)"
  cnc board claim afpga-board board --for 3h --note "idle I2 $P" | tail -1
  BQ_OUT=$HOME/runs/i2c_$P research/tools/suite/board_suite.sh research/data/suite/board/$P 2>&1 | tee $HOME/board_suite_i2c_$P.log | grep -E '^board_suite:|NOT RUN|FAIL'; echo "$P exit ${PIPESTATUS[0]}"
  cp $HOME/board_suite_i2c_$P.log $W/cells/$L/
done
cnc board claim afpga-board board --for 1h --note "idle I2 ring after" | tail -1
cd cells
ring s4_after
echo "== I2 repeat 1 (tree cf306a4941) session done $(date -u +%H:%M:%S)"
