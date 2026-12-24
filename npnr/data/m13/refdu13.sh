#!/usr/bin/env bash
# refdu13.sh ID... -- m13 copy of scratch/dack/refdack.sh at the PATCHED tree runs/rw/res (research 203da2033c2 + v34.1c parts 1-2,
# rule W): research's Python step on lane rounds (du_rN: runs/dack/du_py KEEP), every audit run dumped; out runs/m13/ref/ID; then
# the re-run against dack's at c2d4f478bc3 (runs/dack/ref/ID): verdict, negative_sized, signoff_rows, sizes, ACKCUT lines.  CPUs 6-7.
# refdack.sh ID... -- dack copy of scratch/v341b/ref341.sh: research's Python at c2d4f478bc3 (v34.1b; runs/v341b/res) on
# one round of a lane, as size_step.sh runs it there, with every audit run's rows dumped (scratch/m5c/so_dump.py):
#   the round's own xray SDF (the step's xray.sdf, linked; when the lane pruned it, xray_delay.py at c2d4f478bc3 again
#   from the round's nextpnr.sdf + routed.json, its arcs.tsv compared with the step's); signoff_size.py at SLOW and FAST through so_dump.py; merge_rules.py; signoff_size.py --dip-gate; the
#   v34.1b tail (R! when AUTO_RACE_Z is unset and (no short row or round >= 3)); status.txt.  The stderr of each corner
#   (ca_rule_<c>.txt) carries corner_audit's "ACKCUT CUT|REFUSED at ..." lines.
# ID: dv_rN = runs/v341b/divui (test_divui s1, KEEP fixture) round N; dd_rN = runs/dack/dd_py (digitdiv s1) round N;
#   X_rN with LANE_X=<sizer bq dir> for another lane.
# DIP: X_rN (N > 1) gets --dip = this script's X_r(N-1)/rule/dip.tsv when non-empty (as size_step.sh passes ST/dip.tsv).
# Out: runs/dack/ref/ID/{route/pnr, rule_slow, rule_fast, dump_slow, dump_fast, rule, jd, status.txt, time.txt, *.txt}.
# Two corners at once on CPUS (default 4,5), nice 10.  CA_DEBUG=1: also CA_DEBUG_FOREIGN logs (ackcut_<c>.log; this
# bypasses CA_FAST's per-site memo, as in v341b's ackdec.sh).
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/rw/res; O=$N/runs/m13/ref; S=$N/scratch/m5c
CPUS=${CPUS:-6,7}
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  I=${id#*_r}; P=${id%_r*}; PD=""
  case $P in
    dv) bq=$N/runs/v341b/divui/lane/sizer/bq_test_divui_1 ;;
    dd) bq=$N/runs/dack/dd_py/lane/sizer/bq_digitdiv_1 ;;
    du) bq=$N/runs/dack/du_py/lane/sizer/bq_divmodu_1 ;;
    pr) bq=$N/runs/dack/pr_py/lane/sizer/bq_prime_1 ;;
    dm) bq=$N/runs/dack/dm_py/lane/sizer/bq_divmods_1 ;;
    *) bq=${LANE_X:?LANE_X for $id} ;;
  esac
  rd=$bq/r$I
  [ -d "$rd" ] || { echo "$id: no $rd"; continue; }
  [ "$I" -gt 1 ] && [ -s $O/${P}_r$((I-1))/rule/dip.tsv ] && PD=$O/${P}_r$((I-1))/rule/dip.tsv
  d=$O/$id; rm -rf $d; mkdir -p $d/route/pnr
  echo "$id $rd${PD:+ dip $PD}" > $d/source.txt
  ln -sfn $rd/routed.json $d/route/pnr/soak_routed.json
  cp $rd/ca/seed1/pnr/sizes.vh $d/route/pnr/sizes.vh
  if [ -s $rd/xray.sdf ]; then ln -sfn $rd/xray.sdf $d/route/pnr/soak_xray.sdf; echo "xray: the step's own xray.sdf" > $d/xray.log
  else   # the lane's xray.sdf was pruned: xray_delay.py at c2d4f478bc3 again (as size_step.sh), arcs.tsv checked against the step's
    /usr/bin/time -f "xray %e s wall %U user %S sys" -a -o $d/time.txt env PYTHONPATH=$TC/openxc7-src/prjxray \
      nice -n 10 taskset -c $CPUS python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json --sdf $rd/nextpnr.sdf \
      --out $d/route/pnr/soak_xray.sdf.tmp --arcs $d/arcs.tsv > $d/xray.log 2>&1 \
      && mv $d/route/pnr/soak_xray.sdf.tmp $d/route/pnr/soak_xray.sdf || { echo "$id xray FAILED rc=$?"; continue; }
    cmp -s $d/arcs.tsv $rd/arcs.tsv && echo "arcs.tsv = the step's" >> $d/source.txt || echo "arcs.tsv DIFFERS from the step's" >> $d/source.txt
    rm -f $d/arcs.tsv
  fi
  echo "$id soak_xray.sdf $(md5sum < $d/route/pnr/soak_xray.sdf | cut -c1-32)" >> $d/source.txt
  for c in slow fast; do
    ( /usr/bin/time -f "$c %e s wall %U user %S sys %M KB" -a -o $d/time.txt env SO_R=$R SO_DUMP=$d/dump_$c \
        ${CA_DEBUG:+CA_DEBUG_FOREIGN=$d/ackcut_$c.log} \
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
  grep -h '^ACKCUT' $d/ca_rule_slow.txt > $d/ackcut_slow.txt 2>/dev/null; grep -h '^ACKCUT' $d/ca_rule_fast.txt > $d/ackcut_fast.txt 2>/dev/null
  # the step's own recorded outputs vs this re-run (the same Python on the same inputs)
  for c in slow fast; do for f in verdict.tsv negative_sized.tsv signoff_rows.tsv; do
    cmp -s $rd/ca/rule_$c/$f $d/rule_$c/$f && echo "$id $c $f = step's" || echo "$id $c $f DIFFERS from the step's"; done; done >> $d/vs_step.txt
  rm -f $d/rule_*/signoff_min.sdf $d/rule_*/signoff_max.sdf $d/rule_*/soak.sdf   # (route/pnr/soak_xray.sdf kept for cmpdack.sh)
  echo "$id done $(date -u +%H:%M:%S): $(cat $d/status.txt 2>/dev/null) (step: $(cat $rd/status.txt)); ACKCUT $(cat $d/ackcut_slow.txt | wc -l)/$(cat $d/ackcut_fast.txt | wc -l); $(grep -c DIFFERS $d/vs_step.txt) differ from step; $(tr '\n' ';' < $d/time.txt)"
  K=$N/runs/dack/ref/$id; for c in slow fast; do for f in verdict.tsv negative_sized.tsv signoff_rows.tsv; do cmp -s $K/rule_$c/$f $d/rule_$c/$f && echo "$id $c $f = c2d4f478bc3's" || echo "$id $c $f DIFFERS from c2d4f478bc3's"; done
    diff <(grep define $K/rule_$c/sizes.vh) <(grep define $d/rule_$c/sizes.vh) > /dev/null && echo "$id $c sizes.vh = c2d4f478bc3's" || echo "$id $c sizes.vh DIFFERS from c2d4f478bc3's"
    cmp -s $K/ackcut_$c.txt $d/ackcut_$c.txt && echo "$id $c ACKCUT lines = c2d4f478bc3's ($(wc -l < $d/ackcut_$c.txt))" || echo "$id $c ACKCUT lines DIFFER from c2d4f478bc3's"
    echo "$id $c W rows in the dump: $(python3 -c 'import json,glob,sys; print(sum(k.startswith("W ") for f in glob.glob(sys.argv[1]+"/*.json") for k in json.load(open(f)).get("rows",{})))' $d/dump_$c)"
    echo "$id $c dumps vs c2d4f478bc3's (cmp_runs_w.py): $(python3 $N/scratch/rw/cmp_runs_w.py $K/dump_$c $d/dump_$c --how 2>&1 | grep -E 'RESULT|^runs' | tr '\n' ' ')"; done > $d/vs_c2d4.txt
  echo "   vs c2d4f478bc3: $(grep -c DIFFER $d/vs_c2d4.txt) differ: $(grep DIFFER $d/vs_c2d4.txt | tr "\n" ";")"
done
