#!/usr/bin/env bash
# chk2_13.sh -- m13 check 2 (divack4 at the patched tree runs/rw/res): for du_r1-3 (divmodu s1, runs/dack/du_py KEEP), once
# refdu13.sh's Python re-run at the patched tree is written (runs/m13/ref/du_rN): cmpdu13.sh (rulec_size --signoff compat,
# both corners: rows of every run with family W, ACKCUT lines, verdict, sizes, negative_sized, merge) and rounddu13.sh
# (rulec_round_compat at the patched tree: every file, status, ACKCUT lines); then prime pr2 r1-4 (check 1's rw references
# at the patched tree): ACKCUT lines on both sides and uhold$LUT5 cells in the routes; then drv13.sh.
# Log runs/m13/chk2.log.  CPUs 6-7, nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m13; S=$D/scratch/m13
log() { echo "$(date -u +%T) $*" >> $O/chk2.log; }
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1
for id in du_r1 du_r2 du_r3; do
  while ! grep -q "^$id done" $O/refdu.log 2>/dev/null; do sleep 20; done
  log "$id ref: $(grep "^$id done" $O/refdu.log | cut -c1-300)"
  log "  ref vs c2d4f478bc3's (runs/dack/ref/$id): $(grep -c DIFFER $O/ref/$id/vs_c2d4.txt) differ; $(grep -E 'W rows|dumps vs' $O/ref/$id/vs_c2d4.txt | tr '\n' ';' | cut -c1-500)"
  bash $S/cmpdu13.sh $id "slow fast" f > $O/cx_$id.txt 2>&1
  log "$id cmp: $(grep -c 'SAME' $O/cx_$id.txt) SAME / $(grep -c 'DIFFER' $O/cx_$id.txt) DIFFER lines; $(grep -h '^ACKCUT lines\|RESULT\|^W ' $O/cx_$id.txt | tr '\n' ' ' | cut -c1-500)"
  bash $S/rounddu13.sh $id f > $O/rnd_$id.txt 2>&1
  log "$id round: $(grep -c 'SAME' $O/rnd_$id.txt) SAME / $(grep -c 'DIFFER' $O/rnd_$id.txt) DIFFER lines; $(grep -h 'status\|ACKCUT' $O/rnd_$id.txt | sed 's/^ *//' | tr '\n' ' ' | cut -c1-400)"
  grep -h 'DIFFER' $O/cx_$id.txt $O/rnd_$id.txt | head -8 | while read -r l; do log "    $l"; done
  find $O/rnd $O/cx -name '*.sdf' -delete 2>/dev/null
done
for i in 1 2 3 4; do
  rd=$(awk 'NR==1{print $2}' $D/runs/rw/ref/pr_r$i/source.txt)
  log "pr_r$i (pr2): uhold\$LUT5 cells in routed.json $(grep -o 'uhold[$]LUT5' $rd/routed.json | sort -u | wc -l); ACKCUT lines Python $(cat $D/runs/rw/ref/pr_r$i/ca_rule_*.txt | grep -c '^ACKCUT'), C++ round $(cat $O/rnd/pr_r${i}_a1/r$i/ca_*.txt 2>/dev/null | grep -c '^ACKCUT'); $(grep -h 'RESULT\|^W ' $O/cmp_pr_r$i.txt | tr '\n' ' ' | cut -c1-200)"
done
log "#### chk2 done"; touch $O/chk2.done
bash $S/drv13.sh
