#!/usr/bin/env bash
# ref4.sh: ref3.sh plus MODE band (the band rule 0.20 only, for the CPU A/B).
# ref3.sh [ID[:MODE]...] -- as ref2.sh, on sosize v2: research a3cb05fa07 + sosize.patch + sosize_v2.patch
# (runs/m5c/research2), into runs/m5c/ref2/; the xray SDF taken from runs/m5c/ref/ID when it is there; after the merge,
# v2's join dip gate (signoff_size.py --dip-gate, as size_step.sh runs it) into rule/negative_sized.tsv + dip.tsv.
# ref.sh [ID...] -- M5c part 1's reference: research a3cb05fa07 + sosize.patch (runs/m5c/research), the sign-off sizer
# (signoff_size.py through so_dump.py, which dumps every run's rows) at SLOW and FAST, merge_rules, and corner_audit's
# band rule 0.20 (the same code's band rule, for the CPU A/B), on each fixed round.  One run at a time (one core),
# nice 10, CA_JOBS=1, CA_FAST=1 as size_step.sh; /usr/bin/time per run (user+sys include the forks).
# Per round: runs/m5c/ref/ID/{route/pnr, rule_slow, rule_fast, rule, band_0.20, dump_slow, dump_fast, time.txt, *.txt}.
# ID[:MODE]: MODE full (both corners sized, merge, band 0.20), fullnb (no band), base (--no-size at both corners: the
# base run's rows only, for the C++ check), slow (the SLOW corner sized only).  WAITPID: wait for that pid first.
set -uo pipefail
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/m5c/research2; O=$N/runs/m5c/ref2; O1=$N/runs/m5c/ref; S=$N/scratch/m5c
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m6
round_dir() {
  case $1 in
    tm_r1) echo $N/runs/m5/tm_p/lane/sizer/bq_test_memory_10_2/r1;;
    hn_r1) echo $N/runs/m5b/hn_pA/lane/sizer/bq_horner_2/r1;;
    *) local top=${1%%_*} rest=${1#*_}; local r=${rest##*_} v=${rest%_*}; ls -d $N/runs/$top/fx/$v/sizer/bq_countloop_*/$r;;
  esac
}
IDS=("$@"); [ ${#IDS[@]} = 0 ] && IDS=(cyc4_sel_s1_r1 cyc4_sel_s1_r2 cyc4_sel_s5_r1 cyc4_sel2_s1_r4 cyc_base_ip_r1
  cyc_base_s2_r3 cyc_base_s3_r1 cyc_cw8_s2_r1 cyc_cw8_s3_r2 cyc_cw8_s5_r1 tm_r1 hn_r1)
if [ -n "${WAITPID:-}" ]; then while kill -0 $WAITPID 2>/dev/null; do sleep 10; done; fi
for idm in "${IDS[@]}"; do
  id=${idm%%:*}; mode=full; [ "$idm" != "$id" ] && mode=${idm#*:}
  rd=$(round_dir $id); d=$O/$id; mkdir -p $d/route/pnr
  echo "$id $rd" > $d/source.txt
  ln -sfn $rd/routed.json $d/route/pnr/soak_routed.json
  cp $rd/ca/seed1/pnr/sizes.vh $d/route/pnr/sizes.vh
  [ -s $O1/$id/route/pnr/soak_xray.sdf ] && [ ! -e $d/route/pnr/soak_xray.sdf ] && ln -s $O1/$id/route/pnr/soak_xray.sdf $d/route/pnr/soak_xray.sdf
  if [ ! -s $d/route/pnr/soak_xray.sdf ]; then
    /usr/bin/time -f "xray %e s wall %U user %S sys" -a -o $d/time.txt env PYTHONPATH=$TC/openxc7-src/prjxray \
      nice -n 10 python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json --sdf $rd/nextpnr.sdf \
      --out $d/route/pnr/soak_xray.sdf.tmp --arcs $d/arcs.tsv > $d/xray.log 2>&1 \
      && mv $d/route/pnr/soak_xray.sdf.tmp $d/route/pnr/soak_xray.sdf || { echo "$id xray FAILED" >> $O/ref.log; continue; }
    rm -f $d/arcs.tsv
  fi
  CS="slow fast"; NS=""; R_=rule
  case $mode in slow) CS=slow;; base) NS=--no-size; R_=base;; band) CS="";; esac
  for c in $CS; do
    [ -s $d/${R_}_$c/sizes.vh ] && continue
    [ $mode = base ] && [ -s $d/${R_}_$c/signoff_rows.tsv ] && continue
    rm -rf $d/${R_}_$c $d/dump${NS:+b}_$c
    /usr/bin/time -f "$c$NS %e s wall %U user %S sys %M KB" -a -o $d/time.txt env SO_R=$R SO_DUMP=$d/dump${NS:+b}_$c \
      CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 \
      BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
      BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
      nice -n 10 python3 $S/so_dump.py $d/route --corner $c --prefix bridge_i.udut. --out $d/${R_}_$c $NS > $d/ca_${R_}_$c.txt 2>&1 \
      || echo "$id $c FAILED rc=$?" >> $O/ref.log
  done
  if [ -s $d/rule_slow/sizes.vh ] && [ -s $d/rule_fast/sizes.vh ]; then
    python3 $R/research/tools/auto/merge_rules.py $d/rule $d/rule_slow $d/rule_fast > $d/merge.txt 2>&1
    cp $d/rule/negative_sized.tsv $d/rule/negative_sized.premerge_dip.tsv
    python3 $R/research/tools/signoff_size.py --dip-gate $d $d/rule/negative_sized.tsv $d/rule/dip.tsv > $d/joindip.txt 2>&1 \
      || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> $d/rule/negative_sized.tsv
  fi
  if { [ $mode = full ] || [ $mode = band ]; } && [ ! -s $d/band_0.20/sizes.vh ]; then
    /usr/bin/time -f "band0.20 %e s wall %U user %S sys %M KB" -a -o $d/time.txt env \
      CA_BENCHCAP=1 CA_PAD_STALL_PS=10 CA_JOBS=1 CA_CELL_BAND=m36 \
      BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
      BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
      nice -n 10 python3 $R/research/tools/corner_audit.py $d/route --prefix bridge_i.udut. --band 0.20 \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $d/band_0.20 > $d/ca_band.txt 2>&1 \
      || echo "$id band FAILED rc=$?" >> $O/ref.log
  fi
  echo "$id done $(date -u +%H:%M:%S): $(tr '\n' ';' < $d/time.txt)" >> $O/ref.log
done
echo "ALL DONE $(date -u +%H:%M:%S)" >> $O/ref.log
