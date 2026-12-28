#!/bin/bash
# make_patch.sh -- gen_annot.patch (= the worktree's annot gate, gls38.sh, bench_gate.sh, annot/ against the held base
# tree) and gen_annot_repin.patch (pin38.sh only, on top), then the check: HEAD e845f4f0d7 + the seven held patches in
# their order + gen_annot.patch (+ repin) on a scratch index gives the same trees.
set -euo pipefail
SH=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_annot; WT=$SH/wt; K=$SH/keep; BASE=189dc84e8b7b9654690d2b2299ee3af234338ac3
cd $WT
export GIT_INDEX_FILE=/tmp/bot/tmp/gen_annot/idx_mk
git read-tree $BASE
git add -A research/data/speed/gen/annot_gate.py research/data/speed/gen/annot research/tools/dyn38/gls38.sh research/tools/eventgraph/bench_gate.sh
T1=$(git write-tree)
git add -A research/tools/dyn38c/pin38.sh
T2=$(git write-tree)
git diff --no-color --full-index $BASE $T1 > $K/gen_annot.patch
git diff --no-color --full-index $T1 $T2 > $K/gen_annot_repin.patch
echo "T1 $T1 (base + gen_annot.patch)"; echo "T2 $T2 (+ gen_annot_repin.patch)"
git diff --stat $BASE $T1 | tail -1; git diff --stat $T1 $T2 | tail -1
# the check, from HEAD's tree
H=e845f4f0d7ee069f77683043ba34c5eba946872f
export GIT_INDEX_FILE=/tmp/bot/tmp/gen_annot/idx_chk
git read-tree $H
for p in gen_s6.patch gen_dyn_wide.patch gen_dyn_portb.patch gendyn_campaign.patch switch/gensim_switch.patch switch/repin/repin.patch gen_vcd.patch; do
  git show $H:research/data/speed/held/$p | git apply --cached --whitespace=nowarn - || { echo "FAILED at held $p"; exit 1; }
done
echo "held base $(git write-tree) (expect $BASE)"
git apply --cached --whitespace=nowarn $K/gen_annot.patch; echo "after gen_annot.patch $(git write-tree) (expect $T1)"
[ -s $K/gen_annot_repin.patch ] && { git apply --cached --whitespace=nowarn $K/gen_annot_repin.patch; echo "after gen_annot_repin.patch $(git write-tree) (expect $T2)"; }
# and from the research branch (since 13:1x the four first held patches are LANDED: a81e2b3a33, a5168e0168; still held:
# gensim_switch, repin, gen_vcd), in the held README's order: at b685d00778 (HEAD when the coordinator wrote) and at the
# branch's current head. A held patch that no longer applies there is reported and skipped (not gen_annot's).
for N in b685d00778472eb7c73c5dea016a387883b0be0b $(git rev-parse claude/research); do
  git read-tree $N; skipped=""
  for p in switch/gensim_switch.patch switch/repin/repin.patch gen_vcd.patch; do
    git show $N:research/data/speed/held/$p | git apply --cached --whitespace=nowarn - 2>/tmp/bot/tmp/gen_annot/apply_err.txt \
      || { skipped="$skipped $p ($(head -1 /tmp/bot/tmp/gen_annot/apply_err.txt))"; }
  done
  B2=$(git write-tree)
  echo "${N:0:10} + gensim_switch + repin + gen_vcd -> $B2${skipped:+; NOT APPLIED:$skipped}"
  for d in research/data/speed/gen research/tools/dyn38 research/tools/dyn38c research/tools/eventgraph cells/gls; do
    [ "$(git rev-parse $B2:$d)" = "$(git rev-parse $BASE:$d)" ] && echo "  base $d SAME as the worktree's base" || echo "  base $d DIFFERS from the worktree's base"; done
  git apply --cached --whitespace=nowarn $K/gen_annot.patch && echo "  gen_annot.patch applies -> $(git write-tree)" || echo "  gen_annot.patch FAILS"
  git apply --cached --whitespace=nowarn $K/gen_annot_repin.patch && echo "  gen_annot_repin.patch applies -> $(git write-tree)" || echo "  gen_annot_repin.patch FAILS"
  N2=$(git write-tree)
  for d in research/data/speed/gen/annot research/data/speed/gen/annot_gate.py research/tools/dyn38 research/tools/dyn38c research/tools/eventgraph cells/gls; do
    [ "$(git rev-parse $N2:$d)" = "$(git rev-parse $T2:$d)" ] && echo "  result $d = the tested worktree's" || echo "  result $d DIFFERS from the tested worktree's"; done
  ( . <(git show $T2:research/tools/dyn38c/pin38.sh); pin38_ok $N2 && echo "  pin38_ok on the result: yes (pin values hold)" || echo "  pin38_ok on the result: NO (generator $(pin38_gen $N2) vs pin $PIN38_GEN: recompute at landing, pin38_show)" )
done
rm -f /tmp/bot/tmp/gen_annot/idx_mk /tmp/bot/tmp/gen_annot/idx_chk
md5sum $K/gen_annot.patch $K/gen_annot_repin.patch
