#!/usr/bin/env bash
# ref34.sh ID... -- M5c part 2's reference: the v34 pin's Python (research 5b6a08845e, a clean worktree runs/m5c2/res34:
# its signoff_size.py = sosize v3's, through scratch/m5c/so_dump.py, which dumps every audit run's rows) at SLOW and FAST
# on a round of the rebuilt test_memory_10 lane runs/m5c2/tm_ref (ID tm_rN = its sizer round N) or of the countloop
# lane runs/m5c2/cl_sdf (ID cl_rN; M5's cl_fk rebuilt with NEXTPNR_SIZER_SDF=1: its pruned rounds lack nextpnr.sdf, and
# its in-process xray SDF predates xray_delay.py's FAST_MAX comments, which the sign-off reads) or of the prime s1 x2 lane runs/m5c2/pr_ref (ID
# pr_rN; research's land34 shows A'j sibling credits on prime), then merge_rules and
# the join dip gate (signoff_size.py --dip-gate), as size_step.sh runs them.  The env is size_step.sh's / ref3.sh's.
# The two corners run at once (2 cores), nice 10.  Out: runs/m5c2/ref34/ID/{route/pnr, rule_slow, rule_fast, dump_slow,
# dump_fast, rule, time.txt, *.txt}.  MODE=base: --no-size (the base run only) into base_C / dumpb_C.  DIP=FILE: the
# previous round's join dips (signoff_size.py --dip, as size_step.sh passes $ST/dip.tsv) into runs/m5c2/ref34/ID_dip
# (the xray SDF copied from ID's).  SEQ=1: the corners one after the other (1 core).
set -uo pipefail
# REF=1a (default, from 18:45): research c100d8aad5 (v34.1a) in my worktree runs/m5c2/res1a (runs/r34/res1a is read-only,
# and skew.py writes its _walkc build into the tree), out runs/m5c2/ref1a/ID; REF=34: the pin, runs/m5c2/res34 -> ref34/ID.
REF=${REF:-1a}
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/m5c2/res$REF; O=$N/runs/m5c2/ref$REF; S=$N/scratch/m5c
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m6
for id in "$@"; do
  case $id in
    tm_r*) rd=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r${id#tm_r} ;;
    cl_r*) rd=$N/runs/m5c2/cl_sdf/lane/sizer/bq_countloop_1/r${id#cl_r} ;;  # countloop rebuilt as M5's cl_fk (lane_m5c2.sh)
    pr_r*) rd=$N/runs/m5c2/pr_ref/lane/sizer/bq_prime_1/r${id#pr_r} ;;      # prime s1 x2 (lane_m5c2.sh): A'j sibling credits
    *) echo "$id: unknown"; continue ;;
  esac
  d=$O/$id; [ -n "${DIP:-}" ] && d=$O/${id}_dip; mkdir -p $d/route/pnr
  echo "$id $rd${DIP:+ dip $DIP}" > $d/source.txt
  [ -n "${DIP:-}" ] && [ ! -s $d/route/pnr/soak_xray.sdf ] && [ -s $O/$id/route/pnr/soak_xray.sdf ] \
    && cp $O/$id/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf
  ln -sfn $rd/routed.json $d/route/pnr/soak_routed.json
  cp $rd/ca/seed1/pnr/sizes.vh $d/route/pnr/sizes.vh
  if [ ! -s $d/route/pnr/soak_xray.sdf ]; then
    /usr/bin/time -f "xray %e s wall %U user %S sys" -a -o $d/time.txt env PYTHONPATH=$TC/openxc7-src/prjxray \
      nice -n 10 python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json --sdf $rd/nextpnr.sdf \
      --out $d/route/pnr/soak_xray.sdf.tmp --arcs $d/arcs.tsv > $d/xray.log 2>&1 \
      && mv $d/route/pnr/soak_xray.sdf.tmp $d/route/pnr/soak_xray.sdf || { echo "$id xray FAILED"; continue; }
    rm -f $d/arcs.tsv
  fi
  echo "$id soak_xray.sdf $(md5sum < $d/route/pnr/soak_xray.sdf | cut -c1-32)" >> $d/source.txt
  NS=""; R_=rule; [ "${MODE:-full}" = base ] && { NS=--no-size; R_=base; }
  for c in slow fast; do
    ( rm -rf $d/${R_}_$c $d/dump${NS:+b}_$c
      /usr/bin/time -f "$c$NS %e s wall %U user %S sys %M KB" -a -o $d/time.txt env SO_R=$R SO_DUMP=$d/dump${NS:+b}_$c \
        CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
        BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
        BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
        nice -n 10 python3 $S/so_dump.py $d/route --corner $c --prefix bridge_i.udut. --out $d/${R_}_$c $NS \
        ${DIP:+--dip $DIP} > $d/ca_${R_}_$c.txt 2>&1 \
        || echo "$id $c FAILED rc=$?" >> $d/time.txt ) &
    [ "${SEQ:-0}" = 1 ] && wait
  done
  wait
  if [ -s $d/rule_slow/sizes.vh ] && [ -s $d/rule_fast/sizes.vh ]; then
    python3 $R/research/tools/auto/merge_rules.py $d/rule $d/rule_slow $d/rule_fast > $d/merge.txt 2>&1
    cp $d/rule/negative_sized.tsv $d/rule/negative_sized.premerge_dip.tsv
    python3 $R/research/tools/signoff_size.py --dip-gate $d $d/rule/negative_sized.tsv $d/rule/dip.tsv > $d/joindip.txt 2>&1 \
      || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> $d/rule/negative_sized.tsv
  fi
  echo "$id done $(date -u +%H:%M:%S): $(tr '\n' ';' < $d/time.txt)"
done
