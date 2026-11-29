#!/usr/bin/env bash
# launch.sh OUTROOT [NWORKERS] [NDYN] -- the corner restatement's local run (research/data/corner/README.md), both sides:
#   ours:      every spec in research/data/corner/specs_v10 (one per judged clean route of flow v10), dealt round robin
#              over NWORKERS (default 6) research/tools/corner/corner_routes.sh workers, seed 1 of every kernel first
#              (so each kernel has a route early), at the corners worst / slowmax / meas; the kernels whose headline
#              figure is a fit of call latency on trip count (branchloop, brhash) again with VEC=all (OUTROOT/fit);
#   Dynamatic: research/tools/suite/dyn_corner.sh on every kernel of research/data/suite/dynamatic/routed, NDYN
#              (default 2) at a time, rows in OUTROOT/dyn/K.tsv.
# BQ_FASM_REPORT=1 for the specs with no judged-fasm md5 (corner_routes.sh then needs P at worst = the recorded P).
# Rebuilds are serialized to RB_SLOTS (default 3) at once machine-wide.  Prints the PIDs; each worker logs to OUTROOT.
# SIDES=ours|dyn (default both): launch one side only.  corner_routes.sh resumes (finished rows, rebuilds and corners
# are kept), so a second launch on the same OUTROOT continues where the first stopped.
set -uo pipefail
OR=$1; NW=${2:-6}; ND=${3:-2}
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OR/lists" "$OR/dyn" "$OR/fit"; OR=$(cd "$OR" && pwd)
git -C "$R" worktree prune
ls "$R"/research/data/corner/specs_v10/*.spec | awk -F/ '{f=$NF; s=f; sub(/\.spec$/,"",s); n=s; sub(/_s[0-9]+$/,"",n);
  sd=s; sub(/.*_s/,"",sd); print sd "\t" n "\t" $0}' | sort -k1,1n -k2,2 | cut -f3 > "$OR/lists/all.txt"
rm -f "$OR"/lists/w_*.txt
awk -v nw="$NW" -v d="$OR/lists" '{print > (d "/w_" ((NR-1) % nw) ".txt")}' "$OR/lists/all.txt"
if [ "${SIDES:-both}" != dyn ]; then
# routes not timed: the kernels with no ratio in flow v10's headline (13 kernels, 49 routes: no Dynamatic figure, or no
# event-graph P on any of our routes -- loop-free kernels), which no corner can give a ratio; a row "SKIPPED" per route
# (corner_routes.sh's resume skips a route with a row; corner_table.py counts them apart).  NORATIO= (empty) times them.
NORATIO=${NORATIO-divmods divmodu simple_example_1 straight test_bitint test_bool_array test_divui test_flatten_array test_int16 test_loop_free test_memory_1 test_memory_2 unused_arg}
: > "$OR/rows_skip.tsv.tmp"
while read -r spec; do
  k=$(sed -n 's/^K=//p' "$spec"); s=$(sed -n 's/^SEED=//p' "$spec")
  for x in $NORATIO; do [ "$k" = "$x" ] && printf '%s\t%s\tNA\tSKIPPED (no ratio in the v10 headline: no Dynamatic figure or no P on our side)\n' "$k" "$s" >> "$OR/rows_skip.tsv.tmp"; done
done < "$OR/lists/all.txt"
mv "$OR/rows_skip.tsv.tmp" "$OR/rows_skip.tsv"
for w in $(seq 0 $((NW - 1))); do
  BQ_FASM_REPORT=1 nohup "$R/research/tools/corner/corner_routes.sh" "$OR/lists/w_$w.txt" "$w" "$OR" worst slowmax meas \
    > "$OR/worker_$w.log" 2>&1 &
  echo "ours worker $w pid $! ($(wc -l < "$OR/lists/w_$w.txt") routes)"
done
grep -E '/(branchloop|brhash)_s[0-9]+\.spec$' "$OR/lists/all.txt" > "$OR/lists/fit.txt"
VEC=all BQ_FASM_REPORT=1 nohup "$R/research/tools/corner/corner_routes.sh" "$OR/lists/fit.txt" "$NW" "$OR/fit" \
  worst slowmax meas > "$OR/worker_fit.log" 2>&1 &
echo "fit worker pid $! ($(wc -l < "$OR/lists/fit.txt") routes)"
fi
[ "${SIDES:-both}" = ours ] && exit 0
# a kernel with OUTROOT/dyn/K.done finished in an earlier launch (persist.sh restore brings those back after a requeue)
find "$R/research/data/suite/dynamatic/routed" -mindepth 2 -maxdepth 2 -name route.txt | awk -F/ '{print $(NF-1)}' | sort |
  while read -r k; do [ -f "$OR/dyn/$k.done" ] || echo "$k"; done > "$OR/lists/dyn.txt"
nohup bash -c "xargs -P $ND -I{} sh -c '\"$R/research/tools/suite/dyn_corner.sh\" {} \"$OR/dyn/work\" > \"$OR/dyn/{}.tsv\" 2>&1 && touch \"$OR/dyn/{}.done\"' \
  < \"$OR/lists/dyn.txt\"; echo done > \"$OR/dyn/ALL.done\"" > "$OR/dyn.log" 2>&1 &
echo "dynamatic pid $! ($(wc -l < "$OR/lists/dyn.txt") kernels, $ND at a time)"
