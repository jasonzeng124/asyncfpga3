#!/usr/bin/env bash
# queue_m5b.sh [LANE...] (queue_m5.sh as first launched, + cl_fk, KEEP on the flow lanes, WAIT_PID) -- M5's in-place lanes, one after the other (each under the desktop's lock, lane_m5.sh), with
# research 08a7630309 (runs/m5/res, its size_step.sh unpatched) and the toolchains tc/m5 (the flow build: full precision,
# canonical orders) and tc/m5c (the harness build, -DRULEC_PY_COMPAT).  After each lane: cmp_round.py against its
# Python-step baseline.  Log runs/m5/queue.log.  Lanes:
#   cl_c   countloop s1, tc/m5c, in-process            (a) vs runs/rcsz/cl_a (Python step)
#   cl_f   countloop s1, tc/m5,  in-process            (b) vs cl_a
#   cl_fb  countloop s1, tc/m5c, round 2 forced to fail at the rule (the fallback) vs cl_a
#   cl_neg countloop s1, tc/m5c, NEGATIVE CONTROL: +1 element on ULINK_N127_FOLINK at band 0.20 in round 1 vs cl_a
#   hn_c / hn_f  horner s2 x8 (a) / (b) vs runs/rcsz/hn_a
#   tm_p   test_memory_10 s2, tc/m5, NOT in-process (the Python step: the baseline, and unset = today)
#   tm_c / tm_f  test_memory_10 s2 (a) / (b) vs tm_p
#   cl_fk  cl_f again with NEXTPNR_SIZER_XRAY_KEEP=1 (each round's xray SDF kept as xray.inproc.sdf: the flow lane's
#          rounds re-run offline in the compat build, the Python's decision on the flow's own routes); must equal cl_f
# hn_f, tm_p and tm_f keep their xray SDFs too (NEXTPNR_SIZER_XRAY_KEEP=1: files only).
# WAIT_PID=P: first wait for process P (a lane already running) and compare it (WAIT_LANE, WAIT_BASE).
D=$HOME/dev2/proj/afpga-npnr; cd "$D" || exit 1
if [ -n "${WAIT_PID:-}" ]; then
  while kill -0 "$WAIT_PID" 2>/dev/null; do sleep 20; done
  echo "== $(date -u +%FT%TZ) $WAIT_LANE (started by the first queue) done: $(grep '^final' runs/m5/$WAIT_LANE/info.txt)" >> runs/m5/queue.log
  S=$(ls -d runs/m5/$WAIT_LANE/lane/sizer/bq_* 2>/dev/null | head -1)
  python3 scratch/m5/cmp_round.py "$WAIT_BASE" "$S" > runs/m5/$WAIT_LANE.cmp 2>&1
  echo "   cmp vs $WAIT_BASE: $(tail -1 runs/m5/$WAIT_LANE.cmp)" >> runs/m5/queue.log
fi
RES=runs/m5/res; Q=runs/m5/queue.log
CL=repo/npnr/data/cyc/specs/countloop_s1.spec; HN=runs/rcsz/specs/horner_s2.spec
TM=$RES/research/data/suite/board/tree/test_memory_10_s2.spec
IP=NEXTPNR_SIZER_INPROC=1 XK=NEXTPNR_SIZER_XRAY_KEEP=1
LANES=("$@"); [ ${#LANES[@]} -eq 0 ] && LANES=(cl_c cl_f cl_fb cl_neg hn_c hn_f tm_p tm_c tm_f)
for L in "${LANES[@]}"; do
  case $L in
    cl_c) a=($CL cl_c tc/m5c $RES $IP); base=runs/rcsz/cl_a/lane/sizer/bq_countloop_1;;
    cl_f) a=($CL cl_f tc/m5 $RES $IP); base=runs/rcsz/cl_a/lane/sizer/bq_countloop_1;;
    cl_fb) a=($CL cl_fb tc/m5c $RES $IP NEXTPNR_SIZER_INPROC_FAIL=2:rule); base=runs/rcsz/cl_a/lane/sizer/bq_countloop_1;;
    cl_neg) a=($CL cl_neg tc/m5c $RES $IP NEXTPNR_SIZER_INPROC_NEGCTL=1:0.20:BD_SZ_BRIDGE_I_UDUT_ULINK_N127_FOLINK:1)
            base=runs/rcsz/cl_a/lane/sizer/bq_countloop_1;;
    hn_c) a=($HN hn_c tc/m5c $RES $IP); base=runs/rcsz/hn_a/lane/sizer/bq_horner_2;;
    cl_fk) a=($CL cl_fk tc/m5 $RES $IP $XK); base=runs/m5/cl_f/lane/sizer/bq_countloop_1;;
    hn_f) a=($HN hn_f tc/m5 $RES $IP $XK); base=runs/rcsz/hn_a/lane/sizer/bq_horner_2;;
    tm_p) a=($TM tm_p tc/m5 $RES $XK); base=;;
    tm_c) a=($TM tm_c tc/m5c $RES $IP); base=runs/m5/tm_p/lane/sizer/bq_test_memory_10_2;;
    tm_f) a=($TM tm_f tc/m5 $RES $IP $XK); base=runs/m5/tm_p/lane/sizer/bq_test_memory_10_2;;
    *) echo "== $(date -u +%FT%TZ) unknown lane $L" >> $Q; continue;;
  esac
  echo "== $(date -u +%FT%TZ) $L start: ${a[*]}" >> $Q
  scratch/m5/lane_m5.sh "${a[@]}" > runs/m5/$L.out 2>&1
  echo "== $(date -u +%FT%TZ) $L rc $?: $(grep '^final' runs/m5/$L/info.txt)" >> $Q
  S=$(ls -d runs/m5/$L/lane/sizer/bq_* 2>/dev/null | head -1)
  if [ -n "$base" ] && [ -n "$S" ]; then
    python3 scratch/m5/cmp_round.py "$base" "$S" > runs/m5/$L.cmp 2>&1
    echo "   cmp vs $base: $(tail -1 runs/m5/$L.cmp)" >> $Q
  fi
done
echo "== $(date -u +%FT%TZ) queue done" >> $Q
