#!/bin/bash
#CLUSTER array=1 cores=1 mem=2G time=15
# npnr probe (2026-12-05): can a task of this branch run research's flow? claude/npnr carries flow v14 only, and merging
# claude/research would bring files this branch's scrub refuses. This tests the alternative: the task fetches research's
# commit (flow v20 head abcc4c60ad) into its own checkout, switches to it, and applies npnr/data/race/race_every_round.patch,
# as research's own A/Bs apply theirs at task start. Prints only yes / no lines and short shas (no URLs, no paths).
# PREDICTION: the commit is not in the checkout; a fetch from origin works (the runner cloned from it); the patch applies.
set -uo pipefail
C=abcc4c60ad90baf7f9036a1dbfe9ee39aacd86b1
{
  echo "head $(git rev-parse --short HEAD) remotes $(git remote | tr '\n' ' ')"
  git cat-file -e "$C^{commit}" 2>/dev/null && echo "have_commit_before_fetch yes" || echo "have_commit_before_fetch no"
  for how in "--depth=1" ""; do
    timeout 300 git fetch -q $how origin "$C" > /dev/null 2>&1; rc=$?
    git cat-file -e "$C^{commit}" 2>/dev/null && { echo "fetch_origin${how:+ $how} rc=$rc ok"; break; } || echo "fetch_origin${how:+ $how} rc=$rc fail"
  done
  cp npnr/data/race/race_every_round.patch "$RUNS/p.patch"
  git -c advice.detachedHead=false checkout -q --detach "$C" 2>/dev/null && echo "checkout ok $(git rev-parse --short HEAD)" || echo "checkout fail"
  git apply --check "$RUNS/p.patch" 2>/dev/null && echo "patch_applies yes" || echo "patch_applies no"
  [ -x research/tools/inplace/size_step.sh ] && echo "size_step present" || echo "size_step missing"
  ls build/frontend 2>/dev/null | head -3 | sed 's/^/frontend: /'
} > "$OUT/probe.txt" 2>&1
cat "$OUT/probe.txt"
exit 0
