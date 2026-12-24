#!/usr/bin/env bash
# after the sweep: divmods s1 with research's Python step (tc/v341b refuses the uhold$LUT5 round and falls back)
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
until grep -q "sweep done" runs/dack/sweep.txt 2>/dev/null; do sleep 20; done
scratch/dack/lane_dack.sh runs/dack/res/research/data/suite/board/v20/divmods_s1.spec dm_py tc/v341b runs/dack/res NEXTPNR_SIZER_INPROC=1 > runs/dack/dm_py.out 2>&1
echo "dm_after done $(date -u +%H:%M)" >> runs/dack/dm_py.out
