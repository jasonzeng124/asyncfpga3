#!/bin/bash
# ixrow v2 corpus: rebuild fofall_a2 task 170 prime s1 (BUILD 63b6bca298, npnr_a21) on CPUs 19-21, job cgroup checked first
M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
cd /tmp/bot/tmp/wt_ixhead || exit 1
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a21 BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/ixpq2 BQ_LANE=ixpq2 TMPDIR=/tmp/bot/tmp/ixpt2 JOBS=3 COLUMNS=1000 RCACHE_DIR=/tmp/bot/tmp/ixpq2/rcache
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL
while [ $(( $(cat $M) / 1073741824 )) -ge 54 ]; do echo "wait mem $(( $(cat $M) / 1048576 )) MB $(date -u +%FT%TZ)"; sleep 60; done
echo "start prime $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB"
taskset -c 19-21 research/tools/suite/board_rebuild.sh research/data/ixrow_spec/prime_fof170.spec > /tmp/bot/tmp/ixpq2/rebuild_prime.log 2>&1
echo "exit prime $? $(date -u +%FT%TZ) $(tail -1 /tmp/bot/tmp/ixpq2/rebuild_prime.log | cut -c1-160)"
