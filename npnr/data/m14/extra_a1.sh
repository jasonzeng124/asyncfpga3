#!/usr/bin/env bash
# extra_a1.sh -- after after_chk1.sh (runs/m14/after.done), two more A1 checks:
#   a1c:  the A1 lane with tc/m14c (compat, in-process at the patched tree) against a1_m13 (the patched step's lane), round
#         by round (cmp_round.py), then pruned;
#   ref0: research's Python at ea5c9fd7c4c UNPATCHED (runs/m14/res0: a clean worktree, made here and removed after) on the
#         A1 round (refm14.sh RES= REFO=runs/m14/ref0), against m13's drivers (rulec_size --signoff compat: cmp14.sh BIN=
#         REFD= CXD=runs/m14/cx13u; rulec_round_compat with the hash check on at the unpatched tree: round14.sh RBIN= RES=
#         REFD= RND=runs/m14/rnd13u) and m14's rulec_size (CXD=runs/m14/cx14u: must differ, the fix's own rows); and the
#         unpatched Python against the patched one (scratch/m13/cmp_pydumps.py, verdict / negative_sized / status).
# Log runs/m14/extra.log.  CPUs 4,5, nice 10.
set -u
D=$HOME/dev2/proj/afpga-npnr; O=$D/runs/m14; S=$D/scratch/m14; R0=$O/res0; M13=$D/runs/m13/npnr/xilinx/rulec
log() { echo "$(date -u +%T) $*" >> $O/extra.log; }
while [ ! -e $O/after.done ]; do sleep 30; done
. ~/.venvs/afpga/bin/activate; export PYTHONDONTWRITEBYTECODE=1
A=lane/sizer/bq_varshift_1
bash $S/lane_a1.sh a1_m14c $D/tc/m14c > $O/a1_m14c_lane.out 2>&1; log "a1_m14c lane rc=$?"
{ grep -E '^final|^round|^synthesis|^backslash' $O/a1_m14c/info.txt; grep -h -E 'in-process rounds: ' $O/a1_m14c/pnr.log | tail -1; } | sed "s#$D/##g" | while read -r l; do log "  $l"; done
python3 $D/scratch/m5b/cmp_round.py $O/a1_m13/$A $O/a1_m14c/$A > $O/a1c_cmp.txt 2>&1; log "cmp_round a1_m13 (the step, pruned) vs a1_m14c: rc=$? $(tail -1 $O/a1c_cmp.txt)"
grep -E '^r[0-9]' $O/a1c_cmp.txt | cut -c1-400 | while read -r l; do log "    $l"; done
bash $D/repo/npnr/tools/prune_lane.sh $O/a1_m14c 2>&1 | sed "s#$D/##g" | while read -r l; do log "  $l"; done
[ -d $R0 ] || { git -C $D/repo worktree add -q --detach $R0 ea5c9fd7c4c && log "made runs/m14/res0 (ea5c9fd7c4c, clean)"; }
log "res0: $(git -C $R0 rev-parse --short=11 HEAD), $(git -C $R0 status --porcelain -uno | wc -l) tracked files changed"
RES=$R0 REFO=$O/ref0 bash $S/refm14.sh a1_r1 > $O/ref0.log 2>&1; log "unpatched Python on A1: $(tail -1 $O/ref0.log | cut -c1-200)"
P0=$O/ref0/a1_r1; P1=$O/ref/a1_r1
for c in slow fast; do
  python3 $D/scratch/m13/cmp_pydumps.py $P1/dump_$c $P0/dump_$c > $O/pyd_unpatched_$c.txt 2>&1
  log "  $c: patched vs unpatched Python dumps: $(head -1 $O/pyd_unpatched_$c.txt); $(tail -1 $O/pyd_unpatched_$c.txt); verdict.tsv $(cmp -s $P1/rule_$c/verdict.tsv $P0/rule_$c/verdict.tsv && echo SAME || echo DIFFER); negative_sized $(cmp -s $P1/rule_$c/negative_sized.tsv $P0/rule_$c/negative_sized.tsv && echo SAME || echo DIFFER)"
done
log "  status: patched $(cat $P1/status.txt), unpatched $(cat $P0/status.txt)"
BIN=$M13/rulec_size REFD=$O/ref0 CXD=$O/cx13u bash $S/cmp14.sh a1_r1 "slow fast" a1 > $O/cmp13u_a1_r1.txt 2>&1
log "  m13 rulec_size vs the unpatched Python: $(grep -c DIFFER $O/cmp13u_a1_r1.txt) DIFFER / $(grep -c 'RESULT SAME' $O/cmp13u_a1_r1.txt) RESULT SAME; W rows $(grep '^W ' $O/cmp13u_a1_r1.txt | awk '{s=s" "$4"/"$7} END{print s}'); $(grep -E 'verdict.tsv|sizes.vh|negative_sized' $O/cmp13u_a1_r1.txt | tr '\n' ';' | cut -c1-300)"
REFD=$O/ref0 CXD=$O/cx14u bash $S/cmp14.sh a1_r1 "slow fast" a1 > $O/cmp14u_a1_r1.txt 2>&1
log "  m14 rulec_size vs the unpatched Python (must differ): $(grep -c DIFFER $O/cmp14u_a1_r1.txt) DIFFER / $(grep -c 'RESULT SAME' $O/cmp14u_a1_r1.txt) RESULT SAME"
RBIN=$M13/rulec_round_compat RES=$R0 REFD=$O/ref0 RND=$O/rnd13u bash $S/round14.sh a1_r1 a1 > $O/round13u_a1_r1.txt 2>&1
log "  m13 rulec_round_compat at the unpatched tree (hash check on): $(head -1 $O/round13u_a1_r1.txt | cut -c1-160); $(grep -c DIFFER $O/round13u_a1_r1.txt) DIFFER / $(grep -c SAME $O/round13u_a1_r1.txt) SAME; DIFFER items: $(grep DIFFER $O/round13u_a1_r1.txt | sed -E 's/^ *//; s/ DIFFER.*//' | sort -u | tr '\n' ' ')"
find $O/cx13u $O/cx14u $O/rnd13u -name 'signoff_m*.sdf' -delete 2>/dev/null
rm -f $P0/rule_*/signoff_m*.sdf $P0/rule_*/soak.sdf
git -C $D/repo worktree remove --force $R0 && log "removed the worktree runs/m14/res0"
log "runs/ $(du -sh $D/runs | cut -f1), runs/m14 $(du -sh $O | cut -f1)"
log "#### extra done"; touch $O/extra.done
