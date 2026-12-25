#!/bin/bash
# trial.sh LABEL SPEC [KEY=VALUE...] -- npnr place13 placement trial: rebuild SPEC's route with research's
# board_rebuild.sh (the route's BUILD code, the flow's in-place sizer, NEXTPNR_SEED = the spec's seed) on the toolchain
# $TC (the place13 test build) with the given environment (the knobs, e.g. NEXTPNR_ASYNC_EN_C=0.5), then time it
# at SLOW_MAX with the BUILD code's research/tools/corner/p_corner.sh (P and the timed event graph, as h13b's
# q_stack2.sh).  A knob that moves the placement makes a new route, so board_rebuild's sdf check refuses it by design:
# its outputs are used anyway.  With no KEY=VALUE and $TC = the m13 build this re-times the route itself (a check).
# Run from the top of a claude/research checkout.  Env: TC, BQ_RUNS (src/$BQ_LANE must exist: a worktree at BUILD),
# KEEP (outputs go to KEEP/LABEL), VEC (the kernel's vec.hex).
set -u
L=$1; SP=$(readlink -f "$2"); shift 2
: "${TC:?}" "${BQ_RUNS:?}" "${KEEP:?}" "${VEC:?}"
export BQ_LANE=${BQ_LANE:-place13t} COLUMNS=1000 JOBS=${JOBS:-2}
[ -e "$BQ_RUNS/src/$BQ_LANE/.git" ] || { echo "trial.sh: no worktree $BQ_RUNS/src/$BQ_LANE"; exit 2; }
K=$(sed -n 's/^K=//p' "$SP"); S=$(sed -n 's/^SEED=//p' "$SP"); N=bq_${K}_$S
O=$KEEP/$L; mkdir -p "$O"
t0=$(date +%s)
env "$@" nice -n 10 research/tools/suite/board_rebuild.sh "$SP" > "$O/rebuild.log" 2>&1
echo "$(date -u +%FT%TZ) $L rebuild rc=$? $(( $(date +%s) - t0 ))s: $(tail -1 "$O/rebuild.log" | cut -c1-160)"
H=$BQ_RUNS/hw/$N
[ -s "$H/${K}_bench_gen_routed.json" ] || { echo "trial.sh: no routed json"
  tail -40 "$BQ_RUNS/wt/$BQ_LANE/cells/build/hw/${K}_bench_gen/pnr.log" > "$O/pnr_tail.log" 2>/dev/null
  tail -40 "$H/build.log" > "$O/build_tail.log" 2>/dev/null; exit 1; }
grep -h "place13 knob\|async-dpath: template-free: call 1:" "$BQ_RUNS/wt/$BQ_LANE/cells/build/hw/${K}_bench_gen/pnr.log" \
  > "$O/knob.txt" 2>/dev/null
cp "$H/${K}_bench_gen_routed.json" "$H/${K}_bench_gen.sdf" "$O/"
W=$BQ_RUNS/r/${N}_smax_$L; rm -rf "$W"
t0=$(date +%s)
( cd "$BQ_RUNS/src/$BQ_LANE" && nice -n 10 research/tools/corner/p_corner.sh "$H" "$K" "$W" "$VEC" slowmax > "$O/p_corner.log" 2>&1 )
echo "$(date -u +%FT%TZ) $L p_corner $(( $(date +%s) - t0 ))s: $(head -1 "$W/p.txt" 2>/dev/null | cut -c1-120)"
mkdir -p "$O/graph"
cp "$W"/eventgraph/{nodes.tsv,arcs.tsv,check.txt} "$W/p.txt" "$O/graph/" 2>/dev/null
rm -rf "$W"
( cd "$O" && md5sum "${K}_bench_gen.sdf" > md5.txt )
# bounded storage: the route's work files go (the routed JSON, SDF and graph are kept in KEEP/LABEL)
rm -rf "$H" "$BQ_RUNS/sizer/$N" "$BQ_RUNS/r/$N"
