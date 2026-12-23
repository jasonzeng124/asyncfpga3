#!/usr/bin/env bash
# queue_m7.sh LANE... -- M7's in-place lanes, one after the other (each under the desktop's lock, lane_m7.sh), research
# 08a7630309 (runs/m5/res, its size_step.sh unpatched), the harness build tc/m7c (-DRULEC_PY_COMPAT) unless named.
# After each lane: cmp_round.py --final against its reference.  Log runs/m7/queue.log.  Lanes:
#   cl_m7c   countloop s1, tc/m7c, in-process     vs runs/m6/cl_m6c (M6's compat lane: sdf 254909f6)
#   hn_m7c   horner s2 x8, tc/m7c, in-process     vs runs/m5/hn_c   (M5's compat lane: sdf 5378bc4f)
# THREADS=N: NEXTPNR_SIZER_INPROC_THREADS (default 1: the round uses 2 cores, both bands at once)
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
RES=runs/m5/res; Q=runs/m7/queue.log
CL=repo/npnr/data/cyc/specs/countloop_s1.spec; HN=runs/rcsz/specs/horner_s2.spec
IP="NEXTPNR_SIZER_INPROC=1 NEXTPNR_SIZER_INPROC_THREADS=${THREADS:-1}"
for L in "$@"; do
  case $L in
    cl_m7c*) a=($CL $L tc/m7c $RES $IP); base=runs/m6/cl_m6c; K=countloop_1;;
    hn_m7c*) a=($HN $L tc/m7c $RES $IP); base=runs/m5/hn_c; K=horner_2;;
    *) echo "== $(date -u +%FT%TZ) unknown lane $L" >> $Q; continue;;
  esac
  echo "== $(date -u +%FT%TZ) $L queued (waits for the lock): ${a[*]}" >> $Q
  scratch/m7/lane_m7.sh "${a[@]}" > runs/m7/$L.out 2>&1
  echo "== $(date -u +%FT%TZ) $L rc $?: $(grep '^final' runs/m7/$L/info.txt)" >> $Q
  python3 scratch/m5/cmp_round.py $base/lane/sizer/bq_$K runs/m7/$L/lane/sizer/bq_$K --final $base/lane/hw/bq_$K runs/m7/$L/lane/hw/bq_$K > runs/m7/$L.cmp 2>&1
  echo "   cmp vs $base: $(tail -1 runs/m7/$L.cmp)" >> $Q
  echo "   final: $(repo/npnr/data/m5/final_md5.sh runs/m7/$L/lane/hw/bq_$K ${K%_*})" >> $Q
done
echo "== $(date -u +%FT%TZ) queue done" >> $Q
