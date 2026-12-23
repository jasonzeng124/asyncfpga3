#!/usr/bin/env bash
# scratch/prime copy of npnr/data/cyc/rebuild_variant_ip.sh (claude/npnr) with ONE change: the in-place sizer step
# (NEXTPNR_SIZER, SZ_R, SZ_START) comes from the checkout SZR (default: RV_R, as the original), so the design can be
# built by the spec's BUILD tree (RV_R: bdc, cells, the fixture MLIR) while every round runs another tree's rule.
# rebuild_variant.sh SPEC OUTDIR -- a route of a board_rebuild.sh SPEC built AGAIN under a changed build environment
# (exported by the caller, e.g. BD_PNR_EXTRA=--no-tmdriv), for placement / build experiments: the same kernel, sizes,
# seed, proved MLIR, ENV and recorded trims as the spec, NOT checked against the spec's SDF / FASM (a different
# placement is the point).  Prints the new route's sdf md5 and the trims that applied / were refused.  The route is NOT
# a judged route: never a board item, never a headline figure; time it with p_corner.sh beside the spec's own rebuild.
# Work files: OUTDIR (its hw/bq_K_S is the route; lane worktree vb_<basename of OUTDIR>).  Needs toolchain.sh passing.
# research/JOURNAL.md 2026-11-29: the --no-tmdriv experiment.
set -uo pipefail
# RV_R: the checkout to build in (default: the one this script sits in, research/tools/corner/)
R=${RV_R:-$(cd "$(dirname "$0")/../../.." && pwd)}; SPEC=$(readlink -f "$1"); mkdir -p "$2"; OUT=$(cd "$2" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); M=$(get MLIR); XE=$(get ENV)
[ -n "$K" ] && [ -n "$S" ] && [ -n "$Z" ] || { echo "rebuild_variant: $SPEC lacks a key"; exit 2; }
"$R/cells/verify/toolchain.sh" > /dev/null 2>&1 || { echo "rebuild_variant: cells/verify/toolchain.sh FAILED"; exit 1; }
export RUNS=$OUT; N=bq_${K}_$S; D=${K}_bench_gen; H=$RUNS/hw/$N
cd "$R"
if [ "$M" != - ] && [ -n "$M" ]; then export MLIR_OVERRIDE=$M; else unset MLIR_OVERRIDE; fi
VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
# npnr scratch copy (rebuild_variant_ip.sh): INPLACE=1 runs nextpnr's sizer exactly as board_rebuild.sh does
SZE=""; if [ "$(get INPLACE)" = 1 ]; then SDZ=$RUNS/sizer/$N; rm -rf "$SDZ"
  SZR=${SZR:-$R}; SZE="NEXTPNR_SIZER=$SZR/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$SZR SZ_START=$SZR/$Z"; fi
env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh "vb_$(basename "$OUT")" "$N" "$K" "$R/$Z" "$S" "$VF" \
  BDC_AUTO=1 $XE $SZE > "$RUNS/$N.build.txt" 2>&1 || { echo "rebuild_variant: build FAILED ($(tail -1 "$RUNS/$N.build.txt"))"; exit 1; }
cp "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json"; cp "$H/$D.fasm" "$H/$D.untrimmed.fasm"
ref=0
if [ "$TR" != - ] && [ -n "$TR" ]; then
  env $XE python3 research/tools/auto/trim_lines.py --partial "$H/${D}_routed.untrimmed.json" "$H/$D.untrimmed.fasm" \
    "$H/${D}_routed.json" "$H/$D.fasm" $(cat "$R/$TR") > "$H/trim.log" 2>&1 || { echo "rebuild_variant: trim FAILED"; exit 1; }
  ref=$(grep -c '^REFUSED' "$H/trim.log")
fi
# the .bit from the fasm as trimmed, as board_rebuild.sh does (p_corner.sh decodes the .bit; before 2026-11-30 this
# script left the build's UNTRIMMED .bit here, so its routes were timed untrimmed -- claude/npnr FOR-RESEARCH 00:4x).
# For a fixed-size A/B of two placements prefer research/tools/corner/variant_bit.sh ... untrimmed on both arms:
# trims chosen for one route's margins can break another placement's (FOR-RESEARCH 00:53).
P=xc7z010clg400-1; DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PX=$TC/openxc7-src/prjxray
PYTHONPATH="$PX:$TC/openxc7/lib/python" python3 "$PX/utils/fasm2frames.py" --db-root "$DB" --part "$P" "$H/$D.fasm" \
  > "$H/$D.frames" 2> "$H/frames.log" &&
"$TC/openxc7/bin/xc7frames2bit" --part_file "$DB/$P/part.yaml" --part_name "$P" --frm_file "$H/$D.frames" \
  --output_file "$H/$D.bit" > "$H/bit.log" 2>&1 || { echo "rebuild_variant: bitstream FAILED (see $H/frames.log, bit.log)"; exit 1; }
echo "rebuild_variant: $K seed $S built under '${BD_PNR_EXTRA:-}': sdf $(md5sum < "$H/$D.sdf" | cut -c1-8), trims refused $ref, in $H"
