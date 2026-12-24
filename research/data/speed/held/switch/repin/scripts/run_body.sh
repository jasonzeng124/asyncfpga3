#!/bin/bash
# run_body.sh NAME BODY TASK [VAR=VAL ...] -- one Dynamatic body run locally at the re-pinned checkout ($WD/wt), as the farm
# runs it (TASK / OUT / RUNS / JOBS=4), on 3 CPUs (taskset), TMPDIR on /tmp; keeps OUT plus the edge dir's small files.
set -uo pipefail
NAME=$1; BODY=$2; TASK=$3; shift 3
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/dynrepin
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared TC=${TC:-$HOME/dev2/lib/fpgatoolchain} TMPDIR=/tmp/bot/tmp/dynrepin
R=${RB_RUNS:-/tmp/bot/tmp/dynrepin/runs/$NAME}; OUT=$WD/out/$NAME   # RB_RUNS: one RUNS path for both starts of a resume test (the farm's is always /tmp/task/runs; yosys names, hence the sdf md5, carry it)
rm -rf $R $OUT; git -C $WD/wt worktree prune; mkdir -p $R $OUT
cd $WD/wt || exit 1
echo "start $(date -u +%FT%TZ) checkout $(git rev-parse --short=10 HEAD) body $BODY task $TASK env $*" > $OUT/run.txt
env "$@" SHIM_LOG=$OUT/shim_calls.log PATH=$WD/scripts/shim:$PATH TASK=$TASK OUT=$OUT RUNS=$R JOBS=${RB_JOBS:-4} taskset -c 13-15 bash $BODY > $OUT/body.log 2>&1
echo "end $(date -u +%FT%TZ) rc=$?" >> $OUT/run.txt
E=$(ls -d $R/dyn38/*/edge $R/jd/runs/dyn38/*/edge 2>/dev/null | head -1)
if [ -n "$E" ]; then
  mkdir -p $OUT/edge_keep && cp $E/sweep/sweep.tsv $E/sweep/*.judge $E/sweep/sim.txt $OUT/edge_keep/ 2>/dev/null
  cp $E/cache.txt $E/cache_use.txt $E/flip.judge $OUT/edge_keep/ 2>/dev/null; [ -d $E/sweep_other ] && echo "sweep_other: $(wc -l < $E/sweep_other/sweep.tsv) rows" > $OUT/edge_keep/sweep_other.txt
  ( cd $E/../route && md5sum *.fasm *.sdf ) > $OUT/edge_keep/route.md5 2>/dev/null
  cp $E/../gls/timing.tsv $E/../gls/gensim.log $OUT/edge_keep/ 2>/dev/null
fi
rm -rf $R; git -C $WD/wt worktree prune
