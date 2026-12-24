#!/usr/bin/env bash
# checks_m10.sh [STEP...] -- m9's offline checks with m10's standalone drivers (runs/m10/npnr/xilinx/rulec, built from
# npnr-m10's HEAD), one after another; run under `taskset -c 6,7 nice -n 10`.  Outputs: runs/m10/*.txt.  Steps (default
# all, in this order): cmp round roundF soincr refuse tests c1 incr prime vsm9 (checks_m9.sh's, plus the prime re-check
# on pr2 r1-6 and vsm9: every output file of m10 against m9's own, paths masked).  Before each step it waits while
# runs/m10/pause exists (a timed lane runs alone); runs/m10/step.running marks a step in progress.
set -u
N=$HOME/dev2/proj/afpga-npnr; S=$N/scratch/m10; O=$N/runs/m10; B=$O/npnr/xilinx/rulec
export CPUS=$(taskset -pc $$ | sed 's/.*: //') PYTHONDONTWRITEBYTECODE=1
for step in ${@:-cmp round roundF soincr refuse tests c1 incr prime vsm9}; do
  while [ -e $O/pause ]; do sleep 10; done
  echo "$step" > $O/step.running
  echo "#### $step start $(date -u +%T)"
  case $step in
    cmp)    for id in tm_r1 tm_r2 tm_r3 tm_r4 cl_r1 cl_r4; do bash $S/cmp34.sh $id "slow fast" a1; done > $O/cmp_a1.txt 2>&1 ;;
    round)  for id in tm_r1 tm_r2 tm_r3 tm_r4 cl_r1 cl_r4; do bash $S/round34.sh $id a1z; done > $O/round_a1z.txt 2>&1 ;;
    roundF) for id in tm_r1 cl_r1; do bash $S/round34.sh $id a1zF; done > $O/round_a1zF.txt 2>&1 ;;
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
    refuse) bash $S/refuse_m10.sh $B/rulec_round $O/refuse > $O/refuse.txt 2>&1 ;;
    tests)  CPU=${CPUS%%[,-]*} bash $S/tests_m10.sh > $O/tests.out 2>&1 ;;
    c1)     CPU=${CPUS##*[,-]} bash $S/c1_m10.sh run > $O/c1_run.txt 2>&1; bash $S/c1_m10.sh ref > $O/c1_ref.txt 2>&1 ;;
    incr)   bash $S/incr_m10.sh > $O/incr.txt 2>&1 ;;
    prime)  for i in 1 2 3 4 5 6; do mkdir -p $O/prime; bash $S/chk_round_m10.sh pr2 $i > $O/prime/r$i.txt 2>&1; done ;;
    vsm9)   { for d in cx rnd c1 incr ut; do echo "=== $d"; python3 $S/cmp_tree.py $N/runs/m9/$d $O/$d; done
              for f in negctl_cxx negctl_script review refuse56 refuse; do :; done; } > $O/vsm9.txt 2>&1 ;;
  esac
  echo "#### $step done $(date -u +%T)"
  rm -f $O/step.running
done
