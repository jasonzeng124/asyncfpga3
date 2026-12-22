#!/bin/bash
# Item 76: pulse widths through the fabric, two routes; ring before and after. Then item 73b resumes.
H=$(cd "$(dirname "$0")" && pwd)
. $H/common_76.sh
cp $H/common_76.sh $H/stage76.sh $L/
echo "== item 76 session start $(date -u +%F' '%H:%M:%S) UTC, tree $(git -C $W rev-parse --short HEAD)"
cnc board claim afpga-board board --for 2h --note "item 76, then 73b" | tail -1
ring s0_before retry
for s in s1 s2; do
  hw/board.sh python3 hw/pulse_width/pulse_measure.py ../research/board/pulsewidth/$s/pulse_top.bit ../research/board/pulsewidth/$s/predicted.tsv build/hw/pulse_top_$s 2>&1 | tee $L/pulse_$s.log | grep -E 'BOARD:|RIG'; echo "measure $s exit ${PIPESTATUS[0]}"
done
ring p76_after
echo "== item 76 session done $(date -u +%H:%M:%S)"
setsid nohup bash $H/stage73b_resume.sh > $HOME/runs/stage73b_resume.out 2>&1 &
