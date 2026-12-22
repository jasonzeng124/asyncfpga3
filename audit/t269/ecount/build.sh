#!/usr/bin/env bash
# T269 ecount: own rebuild of one v30 shipped route from its board spec (adapted from audit/t205/build.sh, the auditor's
# own builder). Differences from t205: no git worktree (the source is a COPY of the read-only clean checkout
# /tmp/bot/w/research = origin/claude/research 4c3a1e07df, flow v30's code but bdc/emit.py's 12-22 memtree change);
# INPLACE=1 specs get the in-place sizer (NEXTPNR_SIZER=research/tools/inplace/size_step.sh, as board_rebuild.sh /
# lane2.sh pass it); validation kernels get their fixture as vedge.sh supplies it; the prjxray SDF (xray.sdf) is made
# from the UNTRIMMED route as lane2.sh LANE_NORUN=1 does (auto_size.sh's trim steps read that same xray.sdf with the
# trimmed routed json).  TC = npnr_a18 (cells/verify/toolchain.sh must pass, sha 8eb763d9512916cd).
# usage: build.sh NAME SPEC (SPEC relative to the research tree or absolute)
#   -> /tmp/bot/t269/ecount/out/NAME/{K_bench_gen.sdf, K_bench_gen_routed.json (trimmed), untrimmed json, fasm, xray.sdf}
#      log /tmp/bot/t269/ecount/logs/NAME.log
set -u
NAME=$1; SPF=$2
SRC=/tmp/bot/w/research; E=/tmp/bot/t269/ecount
export TC=$SHARED/research_tc/npnr_a18
L=$E/logs/$NAME.log; O=$E/out/$NAME; B=$E/bld/$NAME
case $SPF in /*) ;; *) SPF=$SRC/$SPF;; esac
get() { sed -n "s/^$1=//p" $SPF | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); M=$(get MLIR); XE=$(get ENV); WS=$(get SDF); WF=$(get FASM); IP=$(get INPLACE)
echo "T269 $NAME $(date -u +%FT%TZ); spec $SPF; K=$K S=$S INPLACE=$IP sizes=$Z trims=$TR mlir=$M want sdf $WS" > $L
[ "$(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)" = 8eb763d9512916cd ] || { echo "WRONG NEXTPNR" >> $L; exit 1; }
TC=$TC BD_TOOLCHAIN_LOG=/dev/null bash $SRC/cells/verify/toolchain.sh > $E/logs/$NAME.toolchain.txt 2>&1 || { echo "toolchain.sh FAILED" >> $L; exit 1; }
rm -rf $B; mkdir -p $B
( cd $SRC && tar cf - --exclude=.git . ) | ( cd $B && tar xf - )
mkdir -p $B/build; cp -r $B/cloud/fixtures/frontend $B/build/frontend
case $SPF in
  */research/data/validation/specs/*)   # a validation kernel: its fixture of the route's FORM (vedge.sh / vbuild.sh)
    F=$(basename $(dirname $SPF)); V=$B/research/data/validation; FXD=$B/build/frontend/$K/comp
    rm -rf $FXD; mkdir -p $FXD; cp $V/fixtures/frontend/$K/comp/* $FXD/
    [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir $FXD/handshake_transformed.mlir
    echo "validation fixture form $F md5 $(md5sum < $FXD/handshake_transformed.mlir | cut -c1-8)" >> $L;;
esac
[ "$M" != - ] && [ -n "$M" ] && cp $B/$M $B/build/frontend/$K/comp/handshake_transformed.mlir && echo "mlir $M $(md5sum < $B/$M | cut -c1-8)" >> $L
SZE=""
if [ "$IP" = 1 ]; then SZE="NEXTPNR_SIZER=$B/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$B/sizer SZ_R=$B SZ_START=$B/$Z"; fi
source $TC/openxc7/export.sh >/dev/null 2>&1
T=${K}_bench_gen
( cd $B/cells && env BDC_AUTO_REWRITES=0 BDC_AUTO=1 $XE $SZE NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 \
    BD_SIZES=$B/$Z ./hw/build_bench.sh $K ) > $E/logs/${NAME}_build.log 2>&1
echo "build rc=$? $(date -u +%FT%TZ)" >> $L
D=$B/cells/build/hw/$T; rm -rf $O; mkdir -p $O
sdf=$(md5sum < $D/$T.sdf | cut -c1-8)
echo "sdf $sdf (want $WS) $([ "$sdf" = "$WS" ] && echo MATCH || echo MISMATCH)" >> $L
cp $D/$T.sdf $O/; cp $D/${T}_routed.json $O/${T}_routed.untrimmed.json; cp $D/$T.fasm $O/$T.untrimmed.fasm
PYTHONPATH=$TC/openxc7-src/prjxray python3 $B/cells/gls/fid/xray_delay.py --routed $D/${T}_routed.json --sdf $D/$T.sdf \
  --out $O/xray.sdf > $O/xray.log 2>&1; echo "xray rc=$? md5 $(md5sum < $O/xray.sdf | cut -c1-8)" >> $L
if [ "$TR" != - ] && [ -n "$TR" ]; then
  ( cd $B && env $XE python3 research/tools/auto/trim_lines.py --partial $O/${T}_routed.untrimmed.json $O/$T.untrimmed.fasm \
      $O/${T}_routed.json $O/$T.fasm $(cat $B/$TR) ) > $O/trim.log 2>&1
  echo "trim rc=$?; recorded trims $(wc -l < $B/$TR); REFUSED $(grep -c '^REFUSED' $O/trim.log)" >> $L
else cp $O/$T.untrimmed.fasm $O/$T.fasm; cp $O/${T}_routed.untrimmed.json $O/${T}_routed.json; fi
echo "trimmed fasm $(md5sum < $O/$T.fasm | cut -c1-8) (spec FASM $WF)" >> $L
rm -rf $B/cells/build/tighten_loop 2>/dev/null
echo DONE >> $L
