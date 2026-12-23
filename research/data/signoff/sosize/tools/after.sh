#!/usr/bin/env bash
# after.sh LANE SPEC... -- each spec's route rebuilt with the PATCHED in-place sizer (this worktree's size_step.sh /
# signoff_size.py): the spec's start sizes, seed, MLIR and ENV, as board_rebuild.sh's build() for INPLACE=1, no trims.
set -uo pipefail
L=$1; shift
R=/tmp/bot/tmp/wt_sosize; cd "$R"
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/ss COLUMNS=1000 RUNS=/tmp/bot/tmp/ss/after
mkdir -p "$RUNS"
for SPEC in "$@"; do
  get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
  K=$(get K); S=$(get SEED); Z=$(get SIZES); M=$(get MLIR); XE=$(get ENV)
  XE=$(echo "$XE" | sed 's/CA_JOBS=[0-9]*/CA_JOBS=1/')
  N=af_${K}_$S; SDZ=$RUNS/sizer/$N; rm -rf "$SDZ" "$RUNS/hw/$N" "$RUNS/r/$N"
  if [ "$M" != - ] && [ -n "$M" ]; then export MLIR_OVERRIDE=$M; else unset MLIR_OVERRIDE; fi
  VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
  echo "== $N start $(date -u +%FT%TZ)"
  /usr/bin/time -o "$RUNS/$N.time" -f "%e s wall %U+%S cpu" env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh "$L" "$N" "$K" "$R/$Z" "$S" "$VF" \
    BDC_AUTO=1 $XE NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z \
    > "$RUNS/$N.build.txt" 2>&1; echo "rc $?" >> "$RUNS/$N.time"
  echo "== $N end $(date -u +%FT%TZ) $(tail -1 "$RUNS/$N.build.txt") $(cat "$RUNS/$N.time" | tr '\n' ' ')"
done
