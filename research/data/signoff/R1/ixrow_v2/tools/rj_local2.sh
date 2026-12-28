#!/bin/bash
# rj_local2.sh -- rj_local.sh's remaining arms (97 v2, 146 head, 146 v2).  Before each v2 arm the head arm's route is
# packed into the private cache (rcpack.sh), so the v2 arm is a cache hit on the SAME route (md5-checked; board_rebuild
# then checks the spec's SDF and trimmed fasm as for any hit) instead of a second rebuild.
M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 COLUMNS=1000 JOBS=3 TMPDIR=/tmp/bot/tmp/ixq RCACHE_DIR=/tmp/bot/tmp/ixrj/rcache
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL
for ta in ${ARMS:-97:v2 146:head 146:v2}; do
  t=${ta%%:*} arm=${ta#*:}
  tree=/tmp/bot/tmp/wt_ixhead; [ $arm = v2 ] && tree=/tmp/bot/tmp/wt_ixv2f
  OUT=/tmp/bot/tmp/ixrj/out_${arm}_$t; RUNS=/tmp/bot/tmp/ixrj/runs_${arm}_$t; rm -rf "$OUT" "$RUNS"; git -C /tmp/bot/repo worktree prune; mkdir -p "$OUT" "$RUNS"
  if [ $arm = v2 ]; then
    SPEC=$(awk -F'\t' -v t=$t '$1==t {print $6}' $tree/research/data/reaudit/routes_rj_a.tsv)
    (cd /tmp/bot/tmp/wt_ixhead && bash /tmp/bot/tmp/ixv2/tools/rcpack.sh "$SPEC" /tmp/bot/tmp/ixrj/runs_head_$t/bq) > /tmp/bot/tmp/ixrj/pack_$t.txt 2>&1
    echo "pack $t rc $? $(tail -1 /tmp/bot/tmp/ixrj/pack_$t.txt | cut -c1-200)"
  fi
  while [ $(( $(cat $M) / 1073741824 )) -ge 52 ]; do echo "wait mem $(( $(cat $M) / 1048576 )) MB $(date -u +%FT%TZ)"; sleep 60; done
  echo "start $t $arm $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB tree $(git -C $tree rev-parse --short=10 HEAD)$(git -C $tree diff --quiet || echo +v2)"
  (cd $tree && TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain_pre.txt" 2>&1) || { echo "TOOLCHAIN FAILED $t $arm"; continue; }
  (cd $tree && RUNS=$RUNS taskset -c 19-21 research/tools/static/rj_task.sh research/data/reaudit/routes_rj_a.tsv $t "$OUT" > "$OUT/rj.log" 2>&1)
  echo "end $t $arm $(date -u +%FT%TZ) $(cut -c1-300 "$OUT/result.txt" 2>/dev/null)"
done
echo "ALL DONE $(date -u +%FT%TZ)"
