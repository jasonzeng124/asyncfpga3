#!/bin/bash
# rj_local5.sh -- rj_ship_ar's prime s1-s4 (rj_ship_a rows 210-213, set v, x2), HEAD then v2, on CPUs 16-21 (JOBS=6): hits in a PRIVATE
# copy of their shared rcache entries (rcache5), so no rebuild and nothing written to the shared cache.
M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 COLUMNS=1000 JOBS=6 TMPDIR=/tmp/bot/tmp/ixq5 RCACHE_DIR=/tmp/bot/tmp/ixrj/rcache5
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL
for ta in ${ARMS:-210:head 210:v2 211:head 211:v2 212:head 212:v2 213:head 213:v2}; do
  t=${ta%%:*} arm=${ta#*:}
  tree=/tmp/bot/tmp/wt_ixhead; [ $arm = v2 ] && tree=/tmp/bot/tmp/wt_ixv2f
  OUT=/tmp/bot/tmp/ixrj/out_${arm}_$t; RUNS=/tmp/bot/tmp/ixrj/runs_${arm}_$t; rm -rf "$OUT" "$RUNS"; git -C /tmp/bot/repo worktree prune; mkdir -p "$OUT" "$RUNS"
  if [ $arm = v2 ]; then
    SPEC=$(awk -F'\t' -v t=$t '$1==t {print $6}' $tree/research/data/reaudit/routes_rj_a.tsv)
  fi
  while [ $(( $(cat $M) / 1073741824 )) -ge 52 ]; do echo "wait mem $(( $(cat $M) / 1048576 )) MB $(date -u +%FT%TZ)"; sleep 60; done
  echo "start $t $arm $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB tree $(git -C $tree rev-parse --short=10 HEAD)$(git -C $tree diff --quiet || echo +v2)"
  (cd $tree && TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain_pre.txt" 2>&1) || { echo "TOOLCHAIN FAILED $t $arm"; continue; }
  (cd $tree && RUNS=$RUNS taskset -c 16-21 research/tools/static/rj_task.sh research/data/reaudit/routes_rj_a.tsv $t "$OUT" > "$OUT/rj.log" 2>&1)
  echo "end $t $arm $(date -u +%FT%TZ) $(cut -c1-300 "$OUT/result.txt" 2>/dev/null)"
done
echo "ALL DONE $(date -u +%FT%TZ)"
