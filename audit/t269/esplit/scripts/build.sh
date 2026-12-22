#!/usr/bin/env bash
# T269 esplit: own rebuild of flow v30's prime s1 x2 route. Adapted from audit/t205/build.sh (the auditor's builder):
#  - the tree is a `git archive 00e44cfee` (flow v30) in scratch, NOT a worktree (no git state touched);
#  - the spec's files (research/data/validation/specs/x2/prime_s1*) copied from research 4c3a1e07df into that tree;
#  - the x2 fixture (research/data/validation/fixtures/frontend/prime/comp, md5 a15a9076) as build/frontend/prime/comp,
#    as research/data/validation/vedge.sh supplies it;
#  - INPLACE=1: nextpnr's in-place sizer exactly as research/tools/suite/board_rebuild.sh passes it
#    (NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=<fresh> SZ_R=$R SZ_START=$R/$SIZES),
#    with the spec's whole ENV, BDC_AUTO=1, BDC_AUTO_REWRITES=0, BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=start
#    (lane2.sh's flags); TC = $SHARED/research_tc/npnr_a18 (toolchain.sh must pass, checked first).
# usage: build.sh   -> /tmp/bot/t269/esplit/out (sdf, routed json, trimmed fasm, bit), log /tmp/bot/t269/esplit/build.log
set -u
R=/tmp/bot/t269/esplit/src; SPF=$R/research/data/validation/specs/x2/prime_s1.spec
O=/tmp/bot/t269/esplit/out; L=/tmp/bot/t269/esplit/build.log
export TC=$SHARED/research_tc/npnr_a18; unset NEXTPNR_ASYNC_GRAPH
PDB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PART=xc7z010clg400-1
get() { sed -n "s/^$1=//p" $SPF | head -1; }
K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); XE=$(get ENV); WS=$(get SDF); IP=$(get INPLACE)
echo "T269 esplit build $(date -u); K=$K S=$S sizes=$(md5sum < $R/$Z | cut -c1-8) INPLACE=$IP want sdf $WS" > $L
bash $R/cells/verify/toolchain.sh $TC/openxc7/bin/nextpnr-xilinx > /tmp/bot/t269/esplit/toolchain.txt 2>&1; tcr=$?
echo "toolchain.sh rc=$tcr: $(grep -c '^  ok' /tmp/bot/t269/esplit/toolchain.txt) ok, $(grep -c MISSING /tmp/bot/t269/esplit/toolchain.txt) MISSING, $(grep sha256 /tmp/bot/t269/esplit/toolchain.txt)" >> $L
[ $tcr = 0 ] || { echo "toolchain FAILED: stop" >> $L; exit 1; }
FXD=$R/build/frontend/$K/comp; rm -rf $FXD; mkdir -p $FXD; cp $R/research/data/validation/fixtures/frontend/$K/comp/* $FXD/
echo "fixture $(md5sum < $FXD/handshake_transformed.mlir | cut -c1-8)" >> $L
SDZ=/tmp/bot/t269/esplit/sizer; rm -rf $SDZ
source $TC/openxc7/export.sh >/dev/null 2>&1
echo "nextpnr used: $(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16) (TC after export.sh: $TC)" >> $L
( cd $R/cells && env BDC_AUTO_REWRITES=0 BDC_AUTO=1 $XE NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh \
    NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 \
    BD_SIZES=$R/$Z ./hw/build_bench.sh $K ) > /tmp/bot/t269/esplit/build_bench.log 2>&1
echo "build rc=$? $(date -u)" >> $L
T=${K}_bench_gen; D=$R/cells/build/hw/$T; rm -rf $O; mkdir -p $O
echo "sdf $(md5sum < $D/$T.sdf | cut -c1-8) (want $WS); untrimmed fasm $(md5sum < $D/$T.fasm | cut -c1-8)" >> $L
cp $D/$T.sdf $O/; cp $D/$T.fasm $O/untrimmed.fasm; cp $D/${T}_routed.json $O/${T}_routed.untrimmed.json
( cd $R && env $XE python3 research/tools/auto/trim_lines.py --partial $D/${T}_routed.json $D/$T.fasm $O/${T}_routed.json $O/$T.fasm $(cat $R/$TR) ) > $O/trim.log 2>&1
echo "trim rc=$?; recorded trims $(wc -l < $R/$TR); REFUSED $(grep -c '^REFUSED' $O/trim.log)" >> $L
echo "trimmed fasm $(md5sum < $O/$T.fasm | cut -c1-8) (spec FASM placeholder 00000000: not checkable); diff lines $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep -c '^[<>]'), non-INIT $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep '^[<>]' | grep -vc INIT)" >> $L
PYTHONPATH=$TC/openxc7-src/prjxray:$TC/openxc7/lib/python python3 $TC/openxc7-src/prjxray/utils/fasm2frames.py --db-root $PDB --part $PART $O/$T.fasm > $O/$T.frames 2>$O/frames.log
$TC/openxc7/bin/xc7frames2bit --part_file $PDB/$PART/part.yaml --part_name $PART --frm_file $O/$T.frames --output_file $O/$T.bit > $O/bit.log 2>&1
echo "bit $(md5sum < $O/$T.bit | cut -c1-8)" >> $L
python3 $R/research/tools/ffmux_scan.py $O/$T.fasm > $O/ffmux.txt 2>&1; echo "ffmux_scan rc=$? $(tail -1 $O/ffmux.txt)" >> $L
cp $D/../../gen/${K}_kernel_bench.v $O/ 2>/dev/null
echo DONE >> $L
