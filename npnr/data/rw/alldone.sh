#!/usr/bin/env bash
# alldone.sh -- exit 0 when every rw run has finished (check 2's chk2.sh, the lanes, the lfsr replay, the band check)
O=$HOME/dev2/proj/afpga-npnr/runs/rw
grep -q "#### chk2 done" $O/chk2.log 2>/dev/null && grep -q "#### lanes done" $O/lanes.log 2>/dev/null && \
grep -q "#### lfsr done" $O/lfsr.log 2>/dev/null && [ "$(grep -c '^W lines' $O/band.log 2>/dev/null)" -ge 2 ]
