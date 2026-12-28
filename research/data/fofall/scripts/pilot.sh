#!/bin/bash
# pilot.sh TASK -- one task of fofall_ab.sh run locally as the farm would: from the private worktree $WD/wt at the local
# commit carrying research/data/fofall/ (HEAD f3c7be6ebc + those files), fresh RUNS on /tmp, OUT on scratch,
# FOF_LOCAL_JOBS=1 (the 3-core budget: 3 pilots at once), TMPDIR on /tmp (yosys-abc hangs with TMPDIR on scratch).
T=$1; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TMPDIR=/tmp/bot/tmp/fofall/tmp_t$T
RUNS=/tmp/bot/tmp/fofall/runs_t$T; OUT=$WD/pilots/t$T
rm -rf "$RUNS" "$OUT"; git -C $WD/wt worktree prune; mkdir -p "$RUNS" "$OUT" "$TMPDIR"
echo "pilot t$T start $(date -u +%FT%TZ) head $(git -C $WD/wt rev-parse --short HEAD)" > "$OUT/pilot.txt"
cd $WD/wt && TASK=$T OUT=$OUT RUNS=$RUNS FOF_LOCAL_JOBS=1 bash research/data/fofall/fofall_ab.sh > "$OUT/body.log" 2>&1
echo "pilot t$T end $(date -u +%FT%TZ)" >> "$OUT/pilot.txt"
