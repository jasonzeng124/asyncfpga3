#!/usr/bin/env bash
# run.sh NAME LANE TCDIR SEED [VAR=VALUE ...]: one in-place sizing build of binary_search s3 (v16 spec, the batch's start
# sizes) on SEED with TCDIR, no flow-level retry; extra env (NEXTPNR_SIZER_REPLACE=N) passed through. Prints md5s.
D=~/dev2/proj/afpga-npnr; NAME=$1; L=$2; TCX=$3; S=$4; shift 4
SPEC=$D/wt/res17/research/data/suite/board/v16/binary_search_s3.spec; START=$D/runs/sz/start_binary_search_s3.vh
export SZ_R=$D/wt/res17s SZ_START=$START
rm -rf "$D/runs/sz/sizer_$NAME"
t0=$(date +%s)
SEEDOVR=$S ZOVR=$START TC=$TCX "$D/scratch/sizing/sz_build.sh" "$SPEC" "$NAME" $L NEXTPNR_SIZER=$D/repo/npnr/tools/size_step.sh \
  NEXTPNR_SIZER_DIR=$D/runs/sz/sizer_$NAME NEXTPNR_SIZER_FMIN=83 SZ_R=$SZ_R SZ_START=$SZ_START CA_JOBS=2 \
  CA_BENCHCAP=1 AUTO_RACE_Z=4.5 AUTO_RACE_KEEP=1 PNR_TIMEOUT=3600 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 \
  CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 "$@"
echo "$NAME seed $S $(( $(date +%s) - t0 ))s"
cat "$D/runs/sz/sizer_$NAME/summary.txt" 2>/dev/null
grep -h "re-place\|below fmin\|TIMING FAILED\|Max frequency for clock 'fclk0" "$D/runs/sz/wt/$L/cells/build/hw/"*/pnr.log | cut -c1-200 | tail -8
md5sum "$D/runs/sz/hw/$NAME/"*.{sdf,fasm} "$D/runs/sz/hw/$NAME/"*_routed.json 2>/dev/null | cut -c1-12,34-
echo "RP DONE $NAME"
