#!/bin/bash
# Item 65: our collatz at its knife edge (6 roles x flow v16 collatz s1-s4, a13 nextpnr), ring before and after.
# BOARD-QUEUE at claude/research 62c5c4a4fc, commands as written.
S=$(cd "$(dirname "$0")" && pwd)
. $S/common.sh
L=build/hw/sess1203b; mkdir -p $W/cells/$L
cp $S/common.sh $S/stage65.sh $W/cells/$L/
A13=$HOME/dev2/proj/afpga-npnr/tc/a13
echo "== item 65 session start $(date -u +%F' '%H:%M:%S) UTC, run tree $(git -C $W rev-parse --short HEAD)"
echo "host $(uptime | sed 's/.*load/load/')"
cnc board claim afpga-board board --for 3h --note "item 65 ring before" | tail -1
ring s0_before retry
cd $W
TC=$A13 cells/verify/toolchain.sh > cells/$L/toolchain65.txt 2>&1; echo "toolchain exit $?"
mkdir -p $HOME/runs
for ROLE in ship ke edge fail fail2 all1; do
  echo "== item 65 role $ROLE $(date -u +%H:%M:%S)"
  cnc board claim afpga-board board --for 3h --note "item 65 role $ROLE" | tail -1
  TC=$A13 BQ_OUT=$HOME/runs/oe65/$ROLE research/tools/ouredge/board_wide.sh research/data/ouredge/specs/$ROLE collatz_s1 collatz_s2 collatz_s3 collatz_s4 2>&1 | tee $HOME/runs/oe65_$ROLE.log; echo "$ROLE exit ${PIPESTATUS[0]}"
done
python3 research/tools/ouredge/item65_read.py $HOME/runs/oe65 | tee $HOME/runs/oe65_read.txt; echo "read exit ${PIPESTATUS[0]}"
cnc board claim afpga-board board --for 1h --note "item 65 ring after" | tail -1
cd cells
ring s4_after
echo "== item 65 session done $(date -u +%H:%M:%S)"
