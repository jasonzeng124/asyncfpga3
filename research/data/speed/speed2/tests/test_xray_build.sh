#!/bin/bash
# test_xray_build.sh OLD_TREE NEW_TREE ROUTES TASK REF_INPUTS WORK -- speed2's board_rebuild.sh fix on one BUILD-pinned
# route (rj_task.sh TASK of ROUTES), each arm on one core (CPU 55, run_rj2.sh):
#   oldm  OLD_TREE (origin/claude/research as is), empty private cache  -> head: board_rebuild.sh with BUILD's code; fills
#   oldh  OLD_TREE, the cache oldm filled                               -> a hit on that entry
#   newm  NEW_TREE (+ speed2_v2.patch), empty private cache             -> the same build, r/xray.sdf made again here; fills
#   newh  NEW_TREE, the cache newm filled                               -> a hit
# REF_INPUTS: an inputs_md5.txt of the same route whose r/xray.sdf THIS code made (a built_at run, or an earlier one).
# PASS (exit 0) only if: every arm's verdict files = oldm's (cmp_rj.sh); newm's and newh's rule inputs (routed json, SDF,
# fasm, r/xray.sdf, xray_tool, FAST_MAX count) = REF_INPUTS line for line; and oldm's routed files = REF's.  oldm's and
# oldh's r/xray.sdf are printed with their FAST_MAX count: the defect the fix removes (0 comments under this XT stamp).
set -uo pipefail
OT=$(readlink -f "$1"); NT=$(readlink -f "$2"); RT=$3; N=$4; REF=$(readlink -f "$5"); W=$(readlink -f "$6")
H=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$W"
"$H/run_rj2.sh" "$OT" "$RT" "$N" "$W/oldm$N" "$W/rc_old$N" "$W/runs_oldm$N"
"$H/run_rj2.sh" "$OT" "$RT" "$N" "$W/oldh$N" "$W/rc_old$N" "$W/runs_oldh$N"
"$H/run_rj2.sh" "$NT" "$RT" "$N" "$W/newm$N" "$W/rc_new$N" "$W/runs_newm$N"
"$H/run_rj2.sh" "$NT" "$RT" "$N" "$W/newh$N" "$W/rc_new$N" "$W/runs_newh$N"
rc=0
for b in oldh newm newh; do echo "== oldm$N vs $b$N"; "$H/cmp_rj.sh" "$W/oldm$N/out" "$W/$b$N/out" || rc=1; done
for a in oldm oldh newm newh; do
  echo "$a$N: $(sed -n 's/.*\(tries=[^ ]*\).*/\1/p' "$W/$a$N/out/result.txt") xray.sdf $(grep 'xray.sdf$' "$W/$a$N/inputs_md5.txt" | cut -c1-8) $(tail -2 "$W/$a$N/inputs_md5.txt" | tr '\n' ' ') cpu $(sed -n 's/^TIME wall \([0-9.]*\) user \([0-9.]*\) sys \([0-9.]*\)/wall \1 user \2 sys \3/p' "$W/$a$N/time.txt")"
done
for b in newm newh; do cmp -s "$REF" "$W/$b$N/inputs_md5.txt" && echo "$b$N inputs = REF" || { echo "$b$N inputs DIFFER from REF"; diff "$REF" "$W/$b$N/inputs_md5.txt"; rc=1; }; done
head -4 "$REF" | cmp -s - <(head -4 "$W/oldm$N/inputs_md5.txt") && echo "oldm$N routed files = REF" || { echo "oldm$N routed files DIFFER from REF"; rc=1; }
for d in "$W"/runs_*"$N"; do rm -rf "$d"; done; git -C "$OT" worktree prune; git -C "$NT" worktree prune
[ $rc = 0 ] && echo "TEST PASS" || echo "TEST FAIL"
exit $rc
