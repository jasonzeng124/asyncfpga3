#!/bin/bash
# rj_local.sh -- rj_ship_a's body (research/tools/static/rj_task.sh, routes_rj_a.tsv) for TASKS, under HEAD's rule
# (wt_ixhead = origin/claude/research 5d295773a7) and then v2's (wt_ixv2f = the same + ixrow_v2.patch), on CPUs 19-21
# (JOBS=3), npnr_a18, a PRIVATE routed-file cache (the head arm's build fills it, the v2 arm hits it: the same route).
M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
export TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000 JOBS=3 TMPDIR=/tmp/bot/tmp/ixq RCACHE_DIR=/tmp/bot/tmp/ixrj/rcache
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL
for t in ${TASKS:-136 97 146}; do
  for arm in head v2; do
    tree=/tmp/bot/tmp/wt_ixhead; [ $arm = v2 ] && tree=/tmp/bot/tmp/wt_ixv2f
    OUT=/tmp/bot/tmp/ixrj/out_${arm}_$t; RUNS=/tmp/bot/tmp/ixrj/runs_${arm}_$t; rm -rf "$OUT" "$RUNS"; mkdir -p "$OUT" "$RUNS"
    while [ $(( $(cat $M) / 1073741824 )) -ge 46 ]; do echo "wait mem $(( $(cat $M) / 1048576 )) MB $(date -u +%FT%TZ)"; sleep 60; done
    echo "start $t $arm $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB tree $(git -C $tree rev-parse --short=10 HEAD)$(git -C $tree diff --quiet || echo +v2)"
    (cd $tree && TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain_pre.txt" 2>&1) || { echo "TOOLCHAIN FAILED $t $arm"; continue; }
    (cd $tree && RUNS=$RUNS taskset -c 19-21 research/tools/static/rj_task.sh research/data/reaudit/routes_rj_a.tsv $t "$OUT" > "$OUT/rj.log" 2>&1)
    echo "end $t $arm $(date -u +%FT%TZ) $(cut -c1-300 "$OUT/result.txt" 2>/dev/null)"
  done
done
echo "ALL DONE $(date -u +%FT%TZ)"
