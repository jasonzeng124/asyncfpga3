#!/bin/bash
# run_oldpin_s2.sh -- audit T274 C2: finish the OLD pin's (8acc13adfc, iverilog + vvp) prime s2 x2 edge search, which
# stopped with 61 rows (val_dyn_pr / pr2 / pr3) before its META-2 refinement rows ran. Runs research's old body
# (research/data/validation/vdyn.sh at 77c16037c9, the commit of val_dyn_pr2, which works in a worktree at 8acc13adfc) with
# DYN38_RESUME=1 and the 61 saved rows as DYN38_SEED_ROWS; edge38_cache.patch takes them only if this rebuild's five STA
# columns equal the seed's (DYN38_SEED_STA), and replays the search from the top, running only what is missing. EDGE's
# META-0 log and the per-period logs are copied from the saved state so the flip control re-judges the saved log.
# Output under /tmp/bot/t274/c2/old_s2/{out,runs}.
set -uo pipefail
R=/tmp/bot/t274/c2/old_s2; mkdir -p $R/out $R/runs
ST=$SHARED/local_parts/val_dyn/dynstate/val_prime_s2_x2/sweep
SEED=/tmp/bot/t274/c2/rs/research/data/validation/prime_s2_xpin/vvp_8acc13adfc_sweep.tsv
cmp -s $SEED $ST/sweep.tsv || { echo "seed differs from the saved state"; exit 1; }
cp $SEED $R/seed_rows.tsv
mkdir -p $R/runs/dyn38/prime_s2/edge/sweep
( cd $ST && cp -r p*_m*.log p*_m*.judge mem_p* $R/runs/dyn38/prime_s2/edge/sweep/ ) 2>/dev/null
find $R/runs/dyn38/prime_s2/edge/sweep -name 'p*_m*.log' -size 0 -delete
cd /tmp/bot/repo && git worktree add -q -f --detach $R/rs 77c16037c9 || exit 1
cd $R/rs && TASK=19 OUT=$R/out RUNS=$R/runs JOBS=${J:-9} RQ=audit_c2_old_s2 DYN38_RESUME=1 DYN38_SEED_ROWS=$R/seed_rows.tsv \
  DYN38_SEED_STA="15554.5 15555.0 19058.0 10811.3 10845.9" bash research/data/validation/vdyn.sh > $R/vdyn.log 2>&1
echo "rc=$? $(date -u +%FT%TZ)" > $R/done
