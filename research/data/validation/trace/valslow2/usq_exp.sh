#!/bin/bash
# usq_exp.sh -- is usqrt s1's edge (rung d2: USELECT7=62, first fail d3) held by its compute line or by another line the
# uniform ladder trims at the same time?  Rungs = the farm's d2 trims (val_edge_b2/50/rungs/d2.txt) with ONLY USELECT7
# (the fused 4-trip body line) moved to 61 (d3's value), 49 (s3's edge), 33 (s4's edge); each rung's bits by mkrung.sh from
# the rebuilt s1 route; judged by margin_gate.sh at `meas` (the farm judge: the C's answers in exp.txt, GATE_TBATCH 30 us)
# at META 0, and at META 1 and 2 when META 0 passes.  -> $WD/usq/<rung>/, $WD/usq/results.txt
WD=$SHARED/helpers/valslow2; cd $WD/wt; T=$WD/farm/results/val_edge_b2/50
export TMPDIR=/tmp/bot/tmp/valslow2 KE_D=usqrt_bench_gen OE_TC=$SHARED/research_tc/npnr_a18 TC=$SHARED/research_tc/npnr_a18
SPEC=research/data/validation/specs/u4/usqrt_s1.spec; BQ=$WD/bq/usqrt_s1/hw/bq_usqrt_1
for L in ${@:-61 49 33}; do
  r=sel$L; H=$WD/usq/$r; rm -rf $H; mkdir -p $H
  sed "s/^BD_SZ_BRIDGE_I_UDUT_USELECT7=.*/BD_SZ_BRIDGE_I_UDUT_USELECT7=$L/" $T/rungs/d2.txt > $WD/usq/$r.txt
  research/tools/ouredge/mkrung.sh $SPEC $BQ $WD/usq/$r.txt $H/hw > $H/mkrung.log 2>&1
  for m in 0 1 2; do
    pa=""; [ $m = 0 ] || pa="+META_SEED=$m"
    v=$(GATE_PLUSARGS=$pa GATE_TBATCH=30000 research/tools/margin/margin_gate.sh $H/hw usqrt kernels/usqrt/vec.hex $T/exp.txt $H/m$m meas < /dev/null 2>&1 | tail -1)
    echo "$(date -u +%FT%TZ) usqrt s1 d2+USELECT7=$L META $m: $(cut -c1-60 $H/hw/md5.txt) | $v" >> $WD/usq/results.txt
    case "$v" in PASS*) ;; *) break;; esac
  done
done
