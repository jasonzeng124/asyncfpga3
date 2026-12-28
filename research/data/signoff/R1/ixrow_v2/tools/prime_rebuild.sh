#!/bin/bash
# ixrow v2 corpus: rebuild v33b prime s1 (BUILD 047fffaee, npnr_a21) on CPUs 54-55, job cgroup checked first
M=/sys/fs/cgroup/memory/slurm/uid_259286/job_34200543/memory.usage_in_bytes
cd /tmp/bot/tmp/wt_ixhead || exit 1
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a21 BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/ixpq BQ_LANE=ixpq TMPDIR=/tmp/bot/tmp/ixpt JOBS=2 COLUMNS=1000 RCACHE_DIR=/tmp/bot/tmp/ixpq/rcache
unset NEXTPNR_ASYNC_GRAPH BDC_LINK_FASTFALL BDC_FORK_OUT_FASTFALL
while [ $(( $(cat $M) / 1073741824 )) -ge 50 ]; do echo "wait mem $(( $(cat $M) / 1048576 )) MB $(date -u +%FT%TZ)"; sleep 60; done
echo "start prime $(date -u +%FT%TZ) cgroup $(( $(cat $M) / 1048576 )) MB"
taskset -c 54,55 research/tools/suite/board_rebuild.sh research/data/ixrow_spec/prime_s1.spec > /tmp/bot/tmp/ixpq/rebuild_prime.log 2>&1
echo "exit prime $? $(date -u +%FT%TZ) $(tail -1 /tmp/bot/tmp/ixpq/rebuild_prime.log | cut -c1-160)"
