#!/bin/bash
# run_stale.sh -- the cross-pin resume guard on a whole vdynr.sh task (fibcall s3 x2, task 35), sequentially, one RUNS path
# (that of dynrepinC2, whose saved route md5 the fake states carry, so the wrappers' saver DOES hand the rows to edge38):
#  E: farm rows (8acc13adfc's vvp, val_dyn_s3n/35) with EDGE's m0 row tampered, NO sim.txt  -> must be refused, result SAME
#  F: the same rows WITH sim.txt = this pin's commit (the control)                          -> rows used, result must DIFFER
set -uo pipefail
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/dynrepin; S=$WD/scripts; REF=origin/claude/cluster:results/val_dyn_s3n/35
L=$WD/out/stale_driver.log; : > $L; log() { echo "$(date -u +%FT%TZ) $*" | tee -a $L; }
PINC=$(cd $WD/wt && . research/tools/dyn38c/pin38.sh && pin38_commit)
for T in dynrepinE dynrepinF; do
  SIM=""; [ $T = dynrepinF ] && SIM="gensim $PINC"
  log "$T: $($S/make_stale_state.sh $T 35 $REF $WD/out/dynrepinC2_saved_route.md5 "$SIM")"
  RB_RUNS=/tmp/bot/tmp/dynrepin/runs/dynrepinC2_r $S/run_body.sh ${T}_run research/data/validation/vdynr.sh 35 VR_TAG=$T VR_TIMEOUT=7779
  log "$T: $(cat $WD/out/${T}_run/result_line.txt)"
  log "$T: cache.txt: $(tr '\n' ' ' < $WD/out/${T}_run/cache.txt 2>/dev/null)"
  $S/cmp_farm.sh $WD/out/${T}_run $REF > $WD/out/${T}_run/cmp.txt; log "$T: cmp_farm rc=$? $(tail -1 $WD/out/${T}_run/cmp.txt)"
done
