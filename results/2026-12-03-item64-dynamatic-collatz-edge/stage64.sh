#!/bin/bash
# Item 64: Dynamatic's collatz at its edge (FCLK1 sweep, seeds 1-4, negative control), ring before and after.
# BOARD-QUEUE at claude/research cc5c27dc36, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1203a; mkdir -p $W/cells/$L
cp $S/common.sh $S/stage64.sh $W/cells/$L/
echo "== item 64 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
ring s0_before retry
cd $W
cells/verify/toolchain.sh > cells/$L/toolchain64.txt 2>&1; echo "toolchain exit $?"
research/tools/dynsil/board/test_dynedge.sh | tail -1 | tee cells/$L/test_dynedge.txt
for SEED in 1 2 3 4; do research/tools/dynsil/board/rebuild.sh $SEED $HOME/runs/dynb_rb$SEED | tail -2 | tee cells/$L/rebuild_s$SEED.txt; done
for SEED in 1 2 3 4; do
  echo "== item 64 seed $SEED $(date -u +%H:%M:%S)"
  cnc board claim afpga-board board --for 3h --note "item 64 seed $SEED" | tail -1
  cells/hw/board.sh $XSDB research/tools/dynsil/board/xsdb_dynedge.tcl research/data/dynsil/board/s$SEED/dynb_top.bit $SEED research/data/dynsil/board/dynedge_vec.tcl > $HOME/runs/dynb_s$SEED.log 2>&1; echo "s$SEED exit $?"; grep '^DYNEDGE' $HOME/runs/dynb_s$SEED.log
  echo "== item 64 seed $SEED done $(date -u +%H:%M:%S)"
done
echo "== item 64 negative control $(date -u +%H:%M:%S)"
cells/hw/board.sh $XSDB research/tools/dynsil/board/xsdb_dynedge.tcl research/data/dynsil/board/s1/dynb_top.bit 1 research/data/dynsil/board/dynedge_vec.tcl 1 85 85 70 5 > $HOME/runs/dynb_neg.log 2>&1; echo "neg exit $?"; grep -E '^DYN(EDGE|BAD)' $HOME/runs/dynb_neg.log
cd cells
ring s4_after
echo "== item 64 session done $(date -u +%H:%M:%S)"
