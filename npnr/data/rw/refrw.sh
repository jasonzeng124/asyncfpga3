#!/usr/bin/env bash
# refrw.sh ID... -- rw copy of scratch/v341b/ref341.sh: research's Python at 203da2033c2 + part1_rule_w.patch +
# part2_ctl_static_all1.patch (v34.1c's parts, rule code cc78d91194c6; my worktree runs/rw/res) on one round, as
# size_step.sh runs it there.  One change besides the paths: the xray SDF is NOT re-made -- xray_delay.py is the same file
# at 203da2033c2 and c2d4f478bc3 (md5 9e772f05), so v341b's runs/v341b/ref/ID/route/pnr/soak_xray.sdf is copied (its md5
# checked against v341b's source.txt).  Out: runs/rw/ref/ID.  CPUs 6-7 (CPUS), nice 10.  v341b header:
# ref341.sh ID... -- v341b copy of scratch/m5c2/ref34.sh: research's Python at c2d4f478bc3 (v34.1b, rule code 9e84d69e6af3;
# my clean worktree runs/v341b/res) on one round, as size_step.sh runs it there:
#   xray_delay.py (v34.1b: CARRY4 DI arcs, sdf_unescape) on the round's routed.json + nextpnr.sdf -> route/pnr/soak_xray.sdf
#   (+ arcs.tsv, xray.log kept for check 1); signoff_size.py at SLOW and FAST through scratch/m5c/so_dump.py (every audit
#   run's rows dumped); merge_rules.py; signoff_size.py --dip-gate; then size_step.sh's v34.1b tail: with AUTO_RACE_Z
#   unset and (no short row or round >= 3) the R! row "the race check did not run" (racehole); status.txt.
# ID: tm_rN = runs/m5c2/tm_ref's round N (test_memory_10 s2); pr_rN = runs/prime/pr2/keep/rN (prime s1 x2, A'j credit);
#   cl_rN = runs/m5c2/ref1a/cl_rN/round (countloop; NO nextpnr.sdf survives: its c100d8aad5 xray SDF is used as is, so
#   countloop's references carry no DI arc -- the same SDF goes to the C++).
# DIP: pr_rN (N > 1) gets --dip = this script's pr_r(N-1)/rule/dip.tsv when non-empty (as size_step.sh passes ST/dip.tsv);
#   tm / cl none (as M5c-2 / m9).  The round number for the R! tail is N.
# Out: runs/v341b/ref/ID/{route/pnr, rule_slow, rule_fast, dump_slow, dump_fast, rule, jd, status.txt, time.txt, *.txt}.
# Two corners at once (2 cores, CPUS, nice 10).
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/rw/res; O=$N/runs/rw/ref; S=$N/scratch/m5c; V=$N/runs/v341b/ref
CPUS=${CPUS:-6,7}
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  I=${id#*_r}; PD=""; SDFIN=""
  case $id in
    tm_r*) rd=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r$I ;;
    pr_r*) rd=$N/runs/prime/pr2/keep/r$I
           [ "$I" -gt 1 ] && [ -s $O/pr_r$((I-1))/rule/dip.tsv ] && PD=$O/pr_r$((I-1))/rule/dip.tsv ;;
    cl_r*) rd=$N/runs/m5c2/ref1a/cl_r$I/round; SDFIN=$N/runs/m5c2/ref1a/cl_r$I/route/pnr/soak_xray.sdf ;;
    *) echo "$id: unknown"; continue ;;
  esac
  d=$O/$id; rm -rf $d; mkdir -p $d/route/pnr
  echo "$id $rd${PD:+ dip $PD}" > $d/source.txt
  ln -sfn $rd/routed.json $d/route/pnr/soak_routed.json
  case $id in cl_r*) cp $N/runs/m5c2/ref1a/cl_r$I/route/pnr/sizes.vh $d/route/pnr/sizes.vh ;;
              *) cp $rd/sizes.vh $d/route/pnr/sizes.vh ;; esac
  if [ -s $V/$id/route/pnr/soak_xray.sdf ]; then
    cp $V/$id/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf; echo "xray: v341b's ref SDF copied (xray_delay.py unchanged)" > $d/xray.log
    grep -q "soak_xray.sdf $(md5sum < $d/route/pnr/soak_xray.sdf | cut -c1-32)" $V/$id/source.txt && echo "xray md5 = v341b source.txt" >> $d/xray.log \
      || echo "xray md5 DIFFERS from v341b source.txt" >> $d/xray.log
  elif [ -n "$SDFIN" ]; then
    cp $SDFIN $d/route/pnr/soak_xray.sdf; echo "xray: c100d8aad5's SDF copied (no nextpnr.sdf)" > $d/xray.log
  else
    /usr/bin/time -f "xray %e s wall %U user %S sys" -a -o $d/time.txt env PYTHONPATH=$TC/openxc7-src/prjxray \
      nice -n 10 taskset -c $CPUS python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json --sdf $rd/nextpnr.sdf \
      --out $d/route/pnr/soak_xray.sdf.tmp --arcs $d/arcs.tsv > $d/xray.log 2>&1 \
      && mv $d/route/pnr/soak_xray.sdf.tmp $d/route/pnr/soak_xray.sdf || { echo "$id xray FAILED rc=$?"; continue; }
  fi
  echo "$id soak_xray.sdf $(md5sum < $d/route/pnr/soak_xray.sdf | cut -c1-32)" >> $d/source.txt
  for c in slow fast; do
    ( /usr/bin/time -f "$c %e s wall %U user %S sys %M KB" -a -o $d/time.txt env SO_R=$R SO_DUMP=$d/dump_$c \
        CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
        BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
        BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
        nice -n 10 taskset -c $CPUS python3 $S/so_dump.py $d/route --corner $c --prefix bridge_i.udut. --out $d/rule_$c \
        ${PD:+--dip $PD} > $d/ca_rule_$c.txt 2>&1 \
        || echo "$id $c FAILED rc=$?" >> $d/time.txt ) &
  done
  wait
  if [ -s $d/rule_slow/sizes.vh ] && [ -s $d/rule_fast/sizes.vh ]; then
    python3 $R/research/tools/auto/merge_rules.py $d/rule $d/rule_slow $d/rule_fast > $d/merge.txt 2>&1
    cp $d/rule/negative_sized.tsv $d/rule/negative_sized.premerge_dip.tsv
    python3 $R/research/tools/signoff_size.py --dip-gate $d $d/rule/negative_sized.tsv $d/rule/dip.tsv > $d/joindip.txt 2>&1 \
      || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> $d/rule/negative_sized.tsv
    cp $d/rule/negative_sized.tsv $d/rule/negative_sized.pre_race.tsv
    neg() { tail -n +2 $d/rule/negative_sized.tsv | grep -c . ; }
    n=$(neg)
    if { [ "$n" = 0 ] || [ "$I" -ge 3 ]; } && [ -z "${AUTO_RACE_Z:-}" ]; then   # size_step.sh at c2d4f478bc3, verbatim test
      echo "R!	-1	R! the race check did not run (AUTO_RACE_Z unset)	unfixable" >> $d/rule/negative_sized.tsv; n=$(neg)
    fi
    if [ "$n" = 0 ]; then echo "clean 0"; else echo "short $n"; fi > $d/status.txt
  fi
  echo "$id done $(date -u +%H:%M:%S): $(cat $d/status.txt 2>/dev/null) $(tr '\n' ';' < $d/time.txt)"
done
