#!/usr/bin/env bash
# checks_m9.sh [STEP...] -- every m9 check, one after another; run it under `taskset -c 6,7 nice -n 10` (all children inherit
# the two CPUs).  Outputs: runs/m9/*.txt.  Steps (default all, in this order):
#   cmp     M5c-2's cmp34 (compat rulec_size --signoff, "slow fast", tag a1) on tm_r1-r4, cl_r1, cl_r4 at c100d8aad5
#   round   round34 (compat round, NO --signoff: the round picks the sign-off itself, hash check on) on the six, tag a1
#   roundF  round34 with the flow build's rulec_round (tag a1F) on tm_r1 and cl_r1
#   soincr  the sign-off's INCR = FULL (--mode check --check-every 1) and threads 2 = 1 on tm_r1 and cl_r1
#   tests   tests_m9.sh (fix2's unit tests, the band test tree, negctl, review)
#   refuse  refuse_m9.sh with the flow rulec_round
#   c1      c1_m9.sh run + ref (M5d's five-job compat bar, and m9 = m8 on the band rule)
#   incr    incr_m9.sh (INCR = FULL, threads 1 = 2 on the band rule)
set -u
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/m9; O=$N/runs/m9; B=$O/npnr/xilinx/rulec
export CPUS=$(taskset -pc $$ | sed 's/.*: //')
for step in ${@:-cmp round roundF soincr tests refuse c1 incr}; do
  echo "#### $step start $(date -u +%T)"
  case $step in
    cmp)    for id in tm_r1 tm_r2 tm_r3 tm_r4 cl_r1 cl_r4; do bash $S/cmp34.sh $id "slow fast" a1; done > $O/cmp_a1.txt 2>&1 ;;
    round)  for id in tm_r1 tm_r2 tm_r3 tm_r4 cl_r1 cl_r4; do bash $S/round34.sh $id a1; done > $O/round_a1.txt 2>&1 ;;
    roundF) for id in tm_r1 cl_r1; do bash $S/round34.sh $id a1F; done > $O/round_a1F.txt 2>&1 ;;
    soincr) { for id in tm_r1 cl_r1; do
                bash $S/cmp34.sh $id "slow fast" a1chk --mode check --check-every 1
                grep -h "runs checked against full\|CHECK" $O/cx/$id/a1chk_*.err | sort | uniq -c
                bash $S/cmp34.sh $id "slow fast" a1t2 --threads 2
                for c in slow fast; do
                  n=0; d=""
                  for f in $(cd $O/cx/$id/a1_$c && find . -type f | sort); do
                    n=$((n+1)); cmp -s $O/cx/$id/a1_$c/$f $O/cx/$id/a1t2_$c/$f || d="$d $f"; done
                  echo "== $id $c threads 2 vs 1: $n files, differ:${d:- none}"
                done
              done; } > $O/soincr.txt 2>&1 ;;
    tests)  CPU=${CPUS%%[,-]*} bash $S/tests_m9.sh > $O/tests.out 2>&1 ;;
    refuse) bash $S/refuse_m9.sh $B/rulec_round $O/refuse > $O/refuse.txt 2>&1 ;;
    c1)     CPU=${CPUS##*[,-]} bash $S/c1_m9.sh run > $O/c1_run.txt 2>&1; bash $S/c1_m9.sh ref > $O/c1_ref.txt 2>&1 ;;
    incr)   bash $S/incr_m9.sh > $O/incr.txt 2>&1 ;;
  esac
  echo "#### $step done $(date -u +%T)"
done
