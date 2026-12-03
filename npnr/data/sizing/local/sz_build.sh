#!/usr/bin/env bash
# sz_build.sh SPEC NAME LANE [VAR=VALUE ...]: build SPEC's route with $TC (default tc/x25) through research's lane2.sh (LANE_NORUN),
# extra env (e.g. NEXTPNR_SIZE_SET=...) passed to the build; work files under runs/sz
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; R=$D/wt/res17
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=${TC:-$D/tc/x25} RUNS=$D/runs/sz
SPEC=$(readlink -f "$1"); NAME=$2; LANE=$3; shift 3
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); XE=$(get ENV)
[ -n "${ZOVR:-}" ] && Z=$ZOVR
M=$(get MLIR)   # formal's proved rewrite the spec's route was built from (board_rebuild.sh does the same); - = none
if [ -n "$M" ] && [ "$M" != - ]; then export MLIR_OVERRIDE=$M; else unset MLIR_OVERRIDE; fi   # repo-relative (lane2.sh copies $R/$MLIR_OVERRIDE)
[ -n "${SEEDOVR:-}" ] && S=$SEEDOVR   # a retry seed (sz_full.sh: S+100, S+200 after a bench-clock miss)
VF=kernels/$K/vec.hex; [ -f "$R/$VF" ] || VF=research/data/suite/vec/$K.hex; [ -f "$R/$VF" ] || VF=$SPEC
case $Z in /*) ;; *) Z=$R/$Z;; esac
cd "$R"
t0=$(date +%s)
env "$@" LANE_NORUN=1 BDC_AUTO_REWRITES=0 nice -n 10 research/tools/fifteen/lane2.sh "$LANE" "$NAME" "$K" "$Z" "$S" "$VF" \
  BDC_AUTO=1 $XE "$@" > "$RUNS/$NAME.build.txt" 2>&1
rc=$?
echo "$NAME rc=$rc $(( $(date +%s) - t0 ))s $(tail -1 "$RUNS/$NAME.build.txt")"
