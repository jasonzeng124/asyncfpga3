#!/bin/bash
# pin_arm.sh -- pins research/data/v34sel/v34_code.sh's V34_RULE_CODE / V34_FLOW_CODE to the ARM's codes: in a scratch
# worktree of HEAD (research/data/v34sel committed), the patch applied and committed as arm.sh does it in a task, then
# research/data/v34sel/pin_codes.sh there; the pinned v34_code.sh is copied back (it is in neither path list: pinning moves
# neither code).  Commit it afterwards.  Ends with the check both ways: v34sel's v34_check rc 0 on the patched worktree, and
# (NEG) rc 1 on this unpatched checkout.
set -uo pipefail
R=$(git rev-parse --show-toplevel) && cd "$R" || exit 1
D=research/data/v34sel
die() { echo "pin_arm.sh: $*" >&2; exit 1; }
[ -z "$(git status --porcelain --untracked-files=no)" ] || die "the tree is dirty: commit $D first"
W=$(mktemp -d "${TMPDIR:-/tmp}/selp.XXXXXX"); git worktree add -q --detach "$W/wt" HEAD || die "worktree"
cleanup() { git worktree remove --force "$W/wt" 2>/dev/null; rm -rf "$W"; git worktree prune; }
trap cleanup EXIT
( cd "$W/wt" && git apply --index $D/selline.patch && git -c user.name=selab -c user.email=selab@localhost commit -qm arm \
  && bash $D/pin_codes.sh ) || die "pin in the patched worktree"
cp "$W/wt/$D/v34_code.sh" $D/v34_code.sh || die "copy back"
why=$(cd "$W/wt" && . $D/v34_code.sh && v34_check) && echo "pin_arm.sh: v34sel v34_check rc 0 on the patched worktree" \
  || die "v34sel v34_check fails on the patched worktree: $why"
why=$(. $D/v34_code.sh; v34_check) && die "NEG FAILED: v34sel's v34_check passes WITHOUT the patch" \
  || echo "pin_arm.sh: NEG ok, v34sel v34_check refuses this unpatched checkout: $why"
grep -E '^V34_(RULE|FLOW)_CODE=' $D/v34_code.sh
