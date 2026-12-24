#!/usr/bin/env bash
# after_m13.sh -- after runs/m13/lanes.done: per round and corner, the ACKCUT lines (corner_audit's / the C++'s, the rounds'
# ca_<c>.txt, kept by prune_lane.sh) of lane pairs: du_m13 vs du_m12 (the patched step) and vs du_py (the c2d4f478bc3 step),
# du_m13_c2d4 vs du_py, pr_m13 vs pr_m12; the rounds' report lines that name rule W (rows / gaps) in pr_m13; then the cleanup
# of what this run made outside runs/m13: runs/holddyn (its rtree worktree removed with git worktree remove --force) and
# prime's fixture frontend copy in runs/rw/res/build/frontend/prime.  Log runs/m13/after.log.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m13; DK=$D/runs/dack
log() { echo "$(date -u +%T) $*" >> $O/after.log; }
while [ ! -e $O/lanes.done ]; do sleep 20; done
ack() { grep -h '^ACKCUT' "$1" 2>/dev/null | sort -u; }
pair() { # TAG A_SIZER B_SIZER
  local a=$2 b=$3 r c line=""
  for r in $(ls -d $b/r[0-9]* 2>/dev/null | xargs -n1 basename); do for c in slow fast; do
    if [ "$(ack $a/$r/ca_$c.txt)" = "$(ack $b/$r/ca_$c.txt)" ]; then line+=" $r/$c SAME($(ack $b/$r/ca_$c.txt | grep -c .))"; else line+=" $r/$c DIFFER($(ack $a/$r/ca_$c.txt | grep -c .)/$(ack $b/$r/ca_$c.txt | grep -c .))"; fi
  done; done; log "$1 ACKCUT lines:$line"
}
pair "du_m13 vs du_m12" $O/du_m12/lane/sizer/bq_divmodu_1 $O/du_m13/lane/sizer/bq_divmodu_1
pair "du_m13 vs du_py" $DK/du_py/lane/sizer/bq_divmodu_1 $O/du_m13/lane/sizer/bq_divmodu_1
pair "du_m13_c2d4 vs du_py" $DK/du_py/lane/sizer/bq_divmodu_1 $O/du_m13_c2d4/lane/sizer/bq_divmodu_1
pair "pr_m13 vs pr_m12" $O/pr_m12/lane/sizer/bq_prime_1 $O/pr_m13/lane/sizer/bq_prime_1
for r in $(ls -d $O/pr_m13/lane/sizer/bq_prime_1/r[0-9]* 2>/dev/null); do for c in slow fast; do
  log "pr_m13 $(basename $r) $c: W lines in report.txt $(grep -c '^W \| W bridge' $r/ca/rule_$c/report.txt 2>/dev/null); W in lines.tsv $(grep -c 'W bridge' $r/ca/rule_$c/lines.tsv 2>/dev/null); step (pr_m12) lines.tsv W $(grep -c 'W bridge' $O/pr_m12/lane/sizer/bq_prime_1/$(basename $r)/ca/rule_$c/lines.tsv 2>/dev/null); verdict.tsv $(cmp -s $r/ca/rule_$c/verdict.tsv $O/pr_m12/lane/sizer/bq_prime_1/$(basename $r)/ca/rule_$c/verdict.tsv && echo SAME || echo DIFFER) as the step's"
done; done
# cleanup of what this run made outside runs/m13
if [ -d $D/runs/holddyn/rtree ]; then git -C $D/repo worktree remove --force $D/runs/holddyn/rtree && log "removed worktree runs/holddyn/rtree"; fi
[ -d $D/runs/holddyn ] && rm -rf $D/runs/holddyn && log "deleted runs/holddyn (made by this run's stage_m152.sh at 09:08)"
grep -q "copied prime's fixture frontend" $O/lanes.log && [ -d $D/runs/rw/res/build/frontend/prime ] && rm -rf $D/runs/rw/res/build/frontend/prime && log "deleted the prime fixture copy runs/rw/res/build/frontend/prime (made by lanes_m13.sh)"
log "#### after done"; touch $O/after.done
