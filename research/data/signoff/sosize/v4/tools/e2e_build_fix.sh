#!/usr/bin/env bash
# e2e_build.sh NAME SPEC -- the spec's route re-sized through the real in-place flow (lane2.sh + nextpnr's sizer:
# NEXTPNR_SIZER=size_step.sh of the sizer tree wt_s3f = b959b62212 + sosize_combined + derive_ro.patch), as board_rebuild.sh's build()
# for INPLACE=1 and phase 1's after.sh; the spec's start sizes, seed, MLIR (fixture md5 = PIN) and ENV (CA_JOBS=1); no trims.
set -uo pipefail
N=$1; SPEC=$2
R=/tmp/bot/tmp/wt_s3f; cd "$R"
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/s3/t COLUMNS=1000 RUNS=/tmp/bot/tmp/s3/runs_f
mkdir -p "$RUNS"
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); XE=$(get ENV); XE=$(echo "$XE" | sed 's/CA_JOBS=[0-9]*/CA_JOBS=1/')
unset MLIR_OVERRIDE
SDZ=$RUNS/sizer/$N; rm -rf "$SDZ" "$RUNS/hw/$N" "$RUNS/r/$N"
VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
echo "== $N start $(date -u +%FT%TZ) K=$K S=$S Z=$Z nextpnr $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
/usr/bin/time -o "$RUNS/$N.time" -f "%e s wall %U+%S cpu %M KB" env LANE_NORUN=1 BDC_AUTO_REWRITES=0 research/tools/fifteen/lane2.sh s3f_$N "$N" "$K" "$R/$Z" "$S" "$VF" \
  BDC_AUTO=1 $XE NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z \
  > "$RUNS/$N.build.txt" 2>&1; echo "rc $?" >> "$RUNS/$N.time"
echo "== $N end $(date -u +%FT%TZ) $(tail -1 "$RUNS/$N.build.txt") $(tr '\n' ' ' < "$RUNS/$N.time")"
for d in "$SDZ"/r*; do [ -f "$d/status.txt" ] && echo "$(basename $d) $(cat $d/status.txt) $(cat $d/joindip.txt 2>/dev/null | tail -1)"; done
