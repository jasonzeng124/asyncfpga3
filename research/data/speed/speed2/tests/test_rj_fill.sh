#!/bin/bash
# test_rj_fill.sh OLD_TREE NEW_TREE TASK WORK -- the A/B of speed2's patch on one rj_ship_a route (rj_task.sh TASK of
# research/data/reaudit/routes_rj_a.tsv), each arm on one core (CPU 55; edit run_rj2.sh for another):
#   old   OLD_TREE (origin/claude/research as is), empty private cache       -> today's path (built_at, fills nothing)
#   newm  NEW_TREE (+ speed2.patch), empty private cache                      -> pinned build through board_rebuild, fills
#   newh  NEW_TREE, the cache newm filled                                     -> a hit
# then cmp_rj.sh old/newm and old/newh (verdict files byte for byte, result.txt less how-the-route-was-got fields), the
# rule's input md5s (judged / untrimmed json, SDF, trimmed fasm, r/xray.sdf) and the CPU (user+sys) of each arm.
# Exit 0 only if both comparisons say SAME and the input md5s are equal in all three arms.
set -uo pipefail
OT=$(readlink -f "$1"); NT=$(readlink -f "$2"); N=$3; W=$(readlink -f "$4"); H=$(cd "$(dirname "$0")" && pwd)
RT=research/data/reaudit/routes_rj_a.tsv
mkdir -p "$W"
"$H/run_rj2.sh" "$OT" $RT "$N" "$W/old$N" "$W/rc_old$N" "$W/runs_old$N"
"$H/run_rj2.sh" "$NT" $RT "$N" "$W/newm$N" "$W/rc_new$N" "$W/runs_newm$N"
"$H/run_rj2.sh" "$NT" $RT "$N" "$W/newh$N" "$W/rc_new$N" "$W/runs_newh$N"
rc=0
for b in newm newh; do echo "== old$N vs $b$N"; "$H/cmp_rj.sh" "$W/old$N/out" "$W/$b$N/out" || rc=1; done
for a in old newm newh; do echo "$a$N inputs: $(grep -v FAST_MAX "$W/$a$N/inputs_md5.txt" | awk '{print $1}' | md5sum | cut -c1-8) cpu $(sed -n 's/^TIME wall \([0-9.]*\) user \([0-9.]*\) sys \([0-9.]*\)/wall \1 cpu \2+\3/p' "$W/$a$N/time.txt")"; done
[ "$(for a in old newm newh; do grep -v '^xray_tool' "$W/$a$N/inputs_md5.txt" | awk '{print $1}' | md5sum; done | sort -u | wc -l)" = 1 ] || { echo "INPUTS DIFFER"; rc=1; }
for d in "$W"/runs_*"$N"; do rm -rf "$d"; done; git -C "$OT" worktree prune; git -C "$NT" worktree prune
[ $rc = 0 ] && echo "TEST SAME" || echo "TEST DIFFERS"
exit $rc
