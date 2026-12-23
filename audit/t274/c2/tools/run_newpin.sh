#!/bin/bash
# run_newpin.sh TASK TAG -- research's vdyn.sh body (current Dynamatic pin, generator) for one tasks_dyn.txt line, run
# uninterrupted (no DYN38_RESUME, so the pin's edge38.sh runs unchanged and no saved state is read), in a fresh research
# worktree at RS_COMMIT. Output under /tmp/bot/t274/c2/run/TAG/{out,runs}. Audit T274 C2.
set -uo pipefail
T=$1; TAG=$2; RS_COMMIT=${RS_COMMIT:-9fe13b205c}
R=/tmp/bot/t274/c2/run/$TAG; mkdir -p $R/out $R/runs
cd /tmp/bot/repo && git worktree add -q -f --detach $R/rs $RS_COMMIT || exit 1
cd $R/rs && unset DYN38_RESUME && TASK=$T OUT=$R/out RUNS=$R/runs JOBS=${J:-5} RQ=audit_c2_$TAG \
  bash research/data/validation/vdyn.sh > $R/vdyn.log 2>&1
echo "rc=$? $(date -u +%FT%TZ)" > $R/done
