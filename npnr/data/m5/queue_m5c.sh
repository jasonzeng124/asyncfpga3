#!/usr/bin/env bash
# queue_m5c.sh -- after queue_m5b.sh (WAIT_PID): cl_p = countloop s1 with tc/m5 and NEXTPNR_SIZER_INPROC UNSET (the
# Python step as today, item 4) vs cl_a, under the lock; log runs/m5/queue.log.
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
while kill -0 "${WAIT_PID:?}" 2>/dev/null; do sleep 20; done
echo "== $(date -u +%FT%TZ) cl_p start (tc/m5, INPROC unset)" >> runs/m5/queue.log
scratch/m5/lane_m5.sh repo/npnr/data/cyc/specs/countloop_s1.spec cl_p tc/m5 runs/m5/res > runs/m5/cl_p.out 2>&1
echo "== $(date -u +%FT%TZ) cl_p rc $?: $(grep '^final' runs/m5/cl_p/info.txt)" >> runs/m5/queue.log
python3 scratch/m5/cmp_round.py runs/rcsz/cl_a/lane/sizer/bq_countloop_1 runs/m5/cl_p/lane/sizer/bq_countloop_1 > runs/m5/cl_p.cmp 2>&1
echo "   cmp vs cl_a: $(tail -1 runs/m5/cl_p.cmp)" >> runs/m5/queue.log
echo "== $(date -u +%FT%TZ) queue c done" >> runs/m5/queue.log
