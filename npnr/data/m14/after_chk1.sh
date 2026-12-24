#!/usr/bin/env bash
# after_chk1.sh -- after runs/m14/chk1.done: trim_ref.sh, then the lanes (lanes_m14.sh tm e ea d tm13 tmf: checks 4, 3, 2),
# then check 2's varshift A1 lanes (lane_a1.sh): a1_m14 (tc/m14, in-process at the patched tree) and a1_m13 (tc/m13:
# refuses the patched tree by hash, so every round runs the patched step), compared round by round (cmp_round.py), each
# pruned after its rows.  Log runs/m14/after.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14; S=$D/scratch/m14
log() { echo "$(date -u +%T) $*" >> $O/after.log; }
while [ ! -e $O/chk1.done ]; do sleep 30; done
bash $S/trim_ref.sh >> $O/after.log 2>&1
log "lanes start"; bash $S/lanes_m14.sh tm e ea d tm13 tmf > $O/lanes.out 2>&1; log "lanes done rc=$?"
. ~/.venvs/afpga/bin/activate
A=lane/sizer/bq_varshift_1
for v in m14 m13; do
  bash $S/lane_a1.sh a1_$v $D/tc/$v > $O/a1_${v}_lane.out 2>&1; log "a1_$v lane rc=$?"
  { tail -1 $O/a1_$v/info.txt; grep -E '^final|^round|^synthesis|^backslash' $O/a1_$v/info.txt; grep -h -E 'in-process rounds: ' $O/a1_$v/pnr.log | tail -1
    grep -h -E 'IN-PROCESS ROUND FAILED' $O/a1_$v/pnr.log | cut -c1-400; } | sed "s#$D/##g" | while read -r l; do log "  $l"; done
done
python3 $D/scratch/m5b/cmp_round.py $O/a1_m13/$A $O/a1_m14/$A > $O/a1_cmp.txt 2>&1; log "cmp_round a1_m13 (the step) vs a1_m14: rc=$? $(tail -1 $O/a1_cmp.txt)"
grep -E '^r[0-9]' $O/a1_cmp.txt | cut -c1-400 | while read -r l; do log "    $l"; done
for v in m14 m13; do bash $D/repo/npnr/tools/prune_lane.sh $O/a1_$v 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done; done
log "runs/ $(du -sh $D/runs | cut -f1), runs/m14 $(du -sh $O | cut -f1)"
log "#### after done"; touch $O/after.done
