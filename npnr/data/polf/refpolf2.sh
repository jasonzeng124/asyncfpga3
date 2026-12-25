#!/usr/bin/env bash
# refpolf2.sh = refpolf.sh with RES= (the research tree, e.g. runs/polf/res2) and lf_r1 (runs/lfsr/k/sizer/r1).
# refpolf.sh ID... -- polf copy of scratch/rw/refrw.sh: research's Python at runs/polf/res = ea5c9fd7c4c (v34.1c, rule
# code f21ecea3e632) + research/data/signoff/polf/patches/polf_rule_f_polarity.patch (md5 b4472d82: rule F's t_back by
# polarity, shortest_to_pol) on one round, as size_step.sh runs it there.  The xray SDF is NOT re-made: xray_delay.py is
# 9e772f05 at ea5c9fd7c4c as at 203da2033c2, so rw's runs/rw/ref/ID/route/pnr/soak_xray.sdf is copied (md5 checked
# against rw's source.txt).  if3_r1: research's evidence route research/data/signoff/polf/evidence/if3_r1 (if_loop_3 x2
# s1 round 1, tar md5 94cd308e, extracted in runs/polf/if3r1): its xray.sdf as is; sizes.vh = size_io.py cur of its
# routed.json from research/data/validation/specs/x2/if_loop_3_s1_start.vh.  Out: runs/polf/ref/ID.  CPUS (6,7), nice 10.
# Both corners at once.  rw header follows (unchanged semantics):
#   signoff_size.py at SLOW and FAST through scratch/m5c/so_dump.py (every audit run's rows dumped); merge_rules.py;
#   signoff_size.py --dip-gate; then size_step.sh's tail: with AUTO_RACE_Z unset and (no short row or round >= 3) the R!
#   row; status.txt.  pr_rN (N > 1) gets --dip = this script's pr_r(N-1)/rule/dip.tsv when non-empty.
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; R=${RES:-$N/runs/polf/res}; O=${REFO:-$N/runs/polf/ref}; S=$N/scratch/m5c; V=$N/runs/rw/ref
CPUS=${CPUS:-6,7}
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  I=${id#*_r}; PD=""
  case $id in
    tm_r*) rd=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r$I ;;
    pr_r*) rd=$N/runs/prime/pr2/keep/r$I
           [ "$I" -gt 1 ] && [ -s $O/pr_r$((I-1))/rule/dip.tsv ] && PD=$O/pr_r$((I-1))/rule/dip.tsv ;;
    cl_r*) rd=$N/runs/m5c2/ref1a/cl_r$I/round ;;
    if3_r1) rd=$N/runs/polf/if3r1 ;;
    lf_r1) rd=$N/runs/lfsr/k/sizer/r1 ;;   # lfsrfind x2 s1 round 1 (npnr/data/lfsr case 1: the SLOW tie UACK / SDELAY 949 ps)
    *) echo "$id: unknown"; continue ;;
  esac
  d=$O/$id; rm -rf $d; mkdir -p $d/route/pnr
  echo "$id $rd${PD:+ dip $PD}" > $d/source.txt
  ln -sfn $rd/routed.json $d/route/pnr/soak_routed.json
  case $id in
    cl_r*) cp $N/runs/m5c2/ref1a/cl_r$I/route/pnr/sizes.vh $d/route/pnr/sizes.vh ;;
    if3_r1) python3 $R/research/tools/inplace/size_io.py cur $R $rd/routed.json $R/research/data/validation/specs/x2/if_loop_3_s1_start.vh $d/route/pnr/sizes.vh > $d/size_io.log 2>&1 ;;
    *) cp $rd/sizes.vh $d/route/pnr/sizes.vh ;;
  esac
  if [ "$id" = lf_r1 ]; then
    cp $rd/xray.inproc.sdf $d/route/pnr/soak_xray.sdf; echo "xray: lfsr k round 1's xray.inproc.sdf (= rp/cx_r1's ref, 8d25bc31)" > $d/xray.log
  elif [ "$id" = if3_r1 ]; then
    cp $rd/xray.sdf $d/route/pnr/soak_xray.sdf; echo "xray: research's evidence if3_r1 xray.sdf as is" > $d/xray.log
  else
    cp $V/$id/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf; echo "xray: rw's ref SDF copied (xray_delay.py unchanged)" > $d/xray.log
    grep -q "soak_xray.sdf $(md5sum < $d/route/pnr/soak_xray.sdf | cut -c1-32)" $V/$id/source.txt && echo "xray md5 = rw source.txt" >> $d/xray.log \
      || echo "xray md5 DIFFERS from rw source.txt" >> $d/xray.log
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
    if { [ "$n" = 0 ] || [ "$I" -ge 3 ]; } && [ -z "${AUTO_RACE_Z:-}" ]; then
      echo "R!	-1	R! the race check did not run (AUTO_RACE_Z unset)	unfixable" >> $d/rule/negative_sized.tsv; n=$(neg)
    fi
    if [ "$n" = 0 ]; then echo "clean 0"; else echo "short $n"; fi > $d/status.txt
  fi
  rm -f $d/rule_*/signoff_m*.sdf $d/rule_*/soak.sdf
  echo "$id done $(date -u +%H:%M:%S): $(cat $d/status.txt 2>/dev/null) $(tr '\n' ';' < $d/time.txt)"
done
