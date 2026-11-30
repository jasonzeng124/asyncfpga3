#!/bin/bash
#CLUSTER array=1-46 cores=2 mem=8G time=90
# npnr: np_tmpl_v14s1 again, with today's npnr/tools/mk_template.py, which also writes each node's E line (edge R / F,
# role) that NEXTPNR_ASYNC_RDISC needs (np_tmpl_v14s1's templates, 00:00-01:16 UTC, predate it: the same P / N / C / A
# lines, no E lines). Output: $SHARED/npnr/tmpl/v14s1e/K_s1.tsv. Event-graph templates for nextpnr's cycle-time timing
# (npnr/patches/npnr-async-timing.patch, NEXTPNR_ASYNC_GRAPH), one per judged seed-1 route of flow v14: npnr/data/specs/v14s1 (research/tools/suite/mk_board_specs.py --all
# --stagefix --part-env from results/suite13t_s5a_v14_1a, _1b and _1b_r1; 46 routes). Each task: the route rebuilt by
# the image's toolchain and checked by its sdf (board_rebuild.sh, BQ_FASM_REPORT=1: the farm keeps no trimmed-fasm md5),
# timed by the event graph at the flow column (p_corner.sh worst: P must be the recorded P), and written as a template
# (npnr/tools/mk_template.py) to $OUT and to $SHARED/npnr/tmpl/v14s1e/K_s1.tsv for the A/B request that follows.
set -uo pipefail
R=$(pwd)
SPECS=($(ls npnr/data/specs/v14s1/*.spec | sort))
SPEC=${SPECS[$((TASK - 1))]}
B=$(basename "$SPEC" .spec)
K=$(sed -n 's/^K=//p' "$SPEC"); S=$(sed -n 's/^SEED=//p' "$SPEC")
WANT=$(sed -n '1s/.*P=\([0-9]*\);.*/\1/p' "$SPEC")
scrub() { for f in "$OUT"/*; do [ -f "$f" ] && sed -i "s|$TC|\$TC|g; s|$SHARED|\$SHARED|g; s|$RUNS|\$RUNS|g; s|$R/||g" "$f"; done; }
trap scrub EXIT
echo "$B: K=$K seed $S, recorded P $WANT" > "$OUT/summary.txt"
export BQ_RUNS=$RUNS/bq BQ_LANE=bq BQ_FASM_REPORT=1
research/tools/suite/board_rebuild.sh "$SPEC" > "$OUT/rebuild.txt" 2>&1 || { echo "REBUILD FAILED: $(tail -1 "$OUT/rebuild.txt")" >> "$OUT/summary.txt"; exit 1; }
tail -1 "$OUT/rebuild.txt" >> "$OUT/summary.txt"
VF=kernels/$K/vec.hex; [ -f "$VF" ] || VF=research/data/suite/vec/$K.hex
research/tools/corner/p_corner.sh "$RUNS/bq/hw/bq_${K}_$S" "$K" "$RUNS/pc" "$VF" worst > "$OUT/pc.txt" 2>&1
P=$(grep -o 'P=[0-9]*' "$OUT/pc.txt" | head -1 | cut -d= -f2)
echo "event graph P=$P (recorded $WANT) $(grep -o 'VERDICT: [A-Z ]*' "$OUT/pc.txt" | head -1)" >> "$OUT/summary.txt"
[ -n "$P" ] && [ -f "$RUNS/pc/eventgraph/arcs.tsv" ] || { echo "NO GRAPH" >> "$OUT/summary.txt"; exit 1; }
python3 npnr/tools/mk_template.py "$RUNS/pc/eventgraph" "$OUT/$B.tsv" >> "$OUT/summary.txt" 2>&1 || exit 1
mkdir -p "$SHARED/npnr/tmpl/v14s1e" && cp "$OUT/$B.tsv" "$SHARED/npnr/tmpl/v14s1e/$B.tsv.tmp.$$" && \
  mv "$SHARED/npnr/tmpl/v14s1e/$B.tsv.tmp.$$" "$SHARED/npnr/tmpl/v14s1e/$B.tsv"
[ "$P" = "$WANT" ] && echo "MATCH" >> "$OUT/summary.txt" || echo "P DIFFERS from the recorded P" >> "$OUT/summary.txt"
