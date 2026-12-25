#!/usr/bin/env bash
# refm15_lf.sh ID... -- refm15.sh + lf_r1 (lfsrfind x2 s1 round 1, runs/lfsr/k/sizer/r1, its xray.inproc.sdf 8d25bc31 as
# refpolf2.sh used it).  refm15.sh: research's Python at the COMBINED test tree runs/m15/res = ea5c9fd7c4c (v34.1c) +
# sdf_unescape_all.patch (b97ee4f4) + kwin_start.patch (6d94778d) + research's polf_rule_f_polarity.patch (b4472d82) +
# polf's find_chains name-order emulation (runs/polf/res2's line) on one round, as size_step.sh runs it there.  Union of
# scratch/m14/refm14.sh (a1_r1 = the backslash fixture runs/m14/a1/r1, its xray SDF as made there at the same
# xray_delay.py) and npnr/data/polf/refpolf.sh (if3_r1 = research's evidence route, runs/polf/if3r1, sizes from
# size_io.py cur).  xray SDF NOT re-made (xray_delay.py 9e772f05 unchanged): rw's reference SDF (md5 against rw's
# source.txt) for tm / pr / cl (cl falls back to m5c2's ref1a SDF), A1's and if3's as said.  TC=tc/m14 (only its
# openxc7-src/prjxray, which signoff_size.py's in-net split imports).  Out runs/m15/ref/ID.  CPUS (6,7), nice 10; both
# corners at once.  pr_rN (N > 1) gets --dip = this script's pr_r(N-1)/rule/dip.tsv when non-empty.
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; R=${RES:-$N/runs/m15/res}; O=${REFO:-$N/runs/m15/ref}; S=$N/scratch/m5c; V=$N/runs/rw/ref
CPUS=${CPUS:-6,7}
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m14 PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  I=${id#*_r}; PD=""; SDFIN=""
  case $id in
    tm_r*) rd=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r$I ;;
    pr_r*) rd=$N/runs/prime/pr2/keep/r$I
           [ "$I" -gt 1 ] && [ -s $O/pr_r$((I-1))/rule/dip.tsv ] && PD=$O/pr_r$((I-1))/rule/dip.tsv ;;
    cl_r*) rd=$N/runs/m5c2/ref1a/cl_r$I/round; SDFIN=$N/runs/m5c2/ref1a/cl_r$I/route/pnr/soak_xray.sdf ;;
    a1_r1) rd=$N/runs/m14/a1/r1; SDFIN=$rd/xray.sdf ;;
    if3_r1) rd=$N/runs/polf/if3r1; SDFIN=$rd/xray.sdf ;;
    lf_r1) rd=$N/runs/lfsr/k/sizer/r1; SDFIN=$rd/xray.inproc.sdf ;;   # npnr/data/lfsr case 1: the SLOW tie UACK / SDELAY 949 ps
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
  if [ "$id" != a1_r1 ] && [ "$id" != if3_r1 ] && [ "$id" != lf_r1 ] && [ -s $V/$id/route/pnr/soak_xray.sdf ]; then
    cp $V/$id/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf; echo "xray: rw's ref SDF copied (xray_delay.py unchanged)" > $d/xray.log
    grep -q "soak_xray.sdf $(md5sum < $d/route/pnr/soak_xray.sdf | cut -c1-32)" $V/$id/source.txt && echo "xray md5 = rw source.txt" >> $d/xray.log \
      || echo "xray md5 DIFFERS from rw source.txt" >> $d/xray.log
  elif [ -n "$SDFIN" ]; then
    cp $SDFIN $d/route/pnr/soak_xray.sdf; echo "xray: $SDFIN copied" > $d/xray.log
  else
    echo "$id: no xray SDF"; continue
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
