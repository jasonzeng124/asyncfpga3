#!/usr/bin/env bash
# rebuild_variant.sh SPEC OUTDIR -- a route of a board_rebuild.sh SPEC built AGAIN under a changed build environment
# (exported by the caller, e.g. BD_PNR_EXTRA=--no-tmdriv), for placement / build experiments: the same kernel, sizes,
# seed, proved MLIR, ENV and recorded trims as the spec, NOT checked against the spec's SDF / FASM (a different
# placement is the point).  Prints the new route's sdf md5 and the trims that applied / were refused.  The route is NOT
# a judged route: never a board item, never a headline figure; time it with p_corner.sh beside the spec's own rebuild.
# Work files: OUTDIR (its hw/bq_K_S is the route; lane worktree vb_<basename of OUTDIR>).  Needs toolchain.sh passing.
# research/JOURNAL.md 2026-11-29: the --no-tmdriv experiment.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); SPEC=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(cd "$2" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); M=$(get MLIR); XE=$(get ENV)
[ -n "$K" ] && [ -n "$S" ] && [ -n "$Z" ] || { echo "rebuild_variant: $SPEC lacks a key"; exit 2; }
"$R/cells/verify/toolchain.sh" > /dev/null 2>&1 || { echo "rebuild_variant: cells/verify/toolchain.sh FAILED"; exit 1; }
export RUNS=$OUT; N=bq_${K}_$S; D=${K}_bench_gen; H=$RUNS/hw/$N
cd "$R"
if [ "$M" != - ] && [ -n "$M" ]; then export MLIR_OVERRIDE=$M; else unset MLIR_OVERRIDE; fi
VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh "vb_$(basename "$OUT")" "$N" "$K" "$R/$Z" "$S" "$VF" \
  BDC_AUTO=1 $XE > "$RUNS/$N.build.txt" 2>&1 || { echo "rebuild_variant: build FAILED ($(tail -1 "$RUNS/$N.build.txt"))"; exit 1; }
cp "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json"; cp "$H/$D.fasm" "$H/$D.untrimmed.fasm"
ref=0
if [ "$TR" != - ] && [ -n "$TR" ]; then
  env $XE python3 research/tools/auto/trim_lines.py --partial "$H/${D}_routed.untrimmed.json" "$H/$D.untrimmed.fasm" \
    "$H/${D}_routed.json" "$H/$D.fasm" $(cat "$R/$TR") > "$H/trim.log" 2>&1 || { echo "rebuild_variant: trim FAILED"; exit 1; }
  ref=$(grep -c '^REFUSED' "$H/trim.log")
fi
echo "rebuild_variant: $K seed $S built under '${BD_PNR_EXTRA:-}': sdf $(md5sum < "$H/$D.sdf" | cut -c1-8), trims refused $ref, in $H"
