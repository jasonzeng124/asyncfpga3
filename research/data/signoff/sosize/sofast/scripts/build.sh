#!/usr/bin/env bash
# build.sh ARM LANE SPEC [SIZES_OVERRIDE NAME] -- sosize's after.sh, one spec, arm h (HEAD e755f19a1d sizer) or p (HEAD +
# sosize.patch): the spec's start sizes, seed, MLIR and ENV (CA_JOBS=1), in-place sizer of the arm's worktree, no trims.
# ARM n (NEG / its base): no in-place sizer; SIZES_OVERRIDE (absolute) is built as is (BD_SIZES, BD_NO_TIGHTEN=1), same seed.
set -uo pipefail
A=$1 L=$2 SPEC=$3
case $A in h|p) R=/tmp/bot/tmp/wt_sofast_$A;; n) R=/tmp/bot/tmp/wt_sofast_h;; *) echo "ARM?"; exit 2;; esac
cd "$R"
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000 RUNS=/tmp/bot/tmp/sof/runs JOBS=3
mkdir -p "$RUNS" "$TMPDIR"
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); M=$(get MLIR); XE=$(get ENV)
XE=$(echo "$XE" | sed 's/CA_JOBS=[0-9]*/CA_JOBS=1/')
N=${A}_${K}_$S; [ $A = n ] && N=$5
SDZ=$RUNS/sizer/$N; rm -rf "$SDZ" "$RUNS/hw/$N" "$RUNS/r/$N"
if [ "$M" != - ] && [ -n "$M" ]; then export MLIR_OVERRIDE=$M; else unset MLIR_OVERRIDE; fi
VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
echo "== $N start $(date -u +%FT%TZ) R=$R $(git -C $R rev-parse --short=10 HEAD) diff-md5 $(git -C $R diff | md5sum | cut -c1-8)"
if [ $A = n ]; then
  /usr/bin/time -o "$RUNS/$N.time" -f "%e s wall %U+%S cpu %M KB" env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh "$L" "$N" "$K" "$4" "$S" "$VF" \
    BDC_AUTO=1 $XE > "$RUNS/$N.build.txt" 2>&1; echo "rc $?" >> "$RUNS/$N.time"
else
  /usr/bin/time -o "$RUNS/$N.time" -f "%e s wall %U+%S cpu %M KB" env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh "$L" "$N" "$K" "$R/$Z" "$S" "$VF" \
    BDC_AUTO=1 $XE NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z \
    > "$RUNS/$N.build.txt" 2>&1; echo "rc $?" >> "$RUNS/$N.time"
fi
echo "== $N end $(date -u +%FT%TZ) $(tail -1 "$RUNS/$N.build.txt") $(cat "$RUNS/$N.time" | tr '\n' ' ')"
