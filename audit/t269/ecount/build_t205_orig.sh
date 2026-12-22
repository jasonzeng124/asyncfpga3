#!/usr/bin/env bash
# T205: own rebuild of a farm route from a board_rebuild-style spec (absolute path) at research commit RC.
# usage: build.sh NAME RC SPEC_ABS     outputs /tmp/bot/t205_out/NAME (sdf / trimmed fasm / own bit); log audit/t205/NAME.log
set -u
NAME=$1; RC=$2; SPF=$3
A=/tmp/bot/repo/audit; W=/tmp/bot/wt-t205-$RC; L=$A/t205/$NAME.log; O=/tmp/bot/t205_out/$NAME
PDB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PART=xc7z010clg400-1
[ -d $W ] || git -C /tmp/bot/repo worktree add -q --detach $W $RC
SD=$(dirname $SPF)
get() { sed -n "s/^$1=//p" $SPF | head -1; }
M=$(get MLIR); K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); XE=$(get ENV); WS=$(get SDF); WF=$(get FASM)
# SIZES / TRIMS: relative to the research tree if they exist there, else beside the spec
if [ -f "$W/$Z" ]; then Z=$W/$Z; else Z=$SD/$(basename $Z); fi
if [ "$TR" != - ]; then if [ -f "$W/$TR" ]; then TR=$W/$TR; else TR=$SD/$(basename $TR); fi; fi
T=${K}_bench_gen; B=/tmp/bot/t205_bld/$NAME; rm -rf $B; mkdir -p $B
# a private copy of the tree's cells/ + build/frontend per route (several builds in parallel at one commit)
cp -r $W/cells $B/cells; cp -r $W/bdc $B/bdc; mkdir -p $B/build $B/research; cp -r $W/cloud $B/cloud
cp -r $W/research/tools $B/research/; cp -r $W/research/data $B/research/ 2>/dev/null; cp -r $W/cloud/fixtures/frontend $B/build/
echo "T205 $NAME at $RC $(date -u); K=$K S=$S sizes=$(md5sum < $Z | cut -c1-8) ENV=[$XE] want sdf $WS fasm $WF" > $L
[ "$M" != - ] && cp $W/$M $B/build/frontend/$K/comp/handshake_transformed.mlir && echo "mlir $(md5sum < $W/$M | cut -c1-8)" >> $L
source $TC/openxc7/export.sh >/dev/null 2>&1
( cd $B/cells && env BDC_AUTO=1 BDC_AUTO_REWRITES=0 $XE NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 \
    BD_SIZES=$Z PNR_TIMEOUT=7200 ./hw/build_bench.sh $K ) > /tmp/bot/t205_${NAME}_build.log 2>&1
echo "build rc=$?" >> $L
D=$B/cells/build/hw/$T; rm -rf $O; mkdir -p $O
echo "sdf $(md5sum < $D/$T.sdf | cut -c1-8) (want $WS); untrimmed fasm $(md5sum < $D/$T.fasm | cut -c1-8)" >> $L
if [ "$TR" != - ]; then
  ( cd $B && env $XE python3 research/tools/auto/trim_lines.py --partial $D/${T}_routed.json $D/$T.fasm $O/${T}_routed.json $O/$T.fasm $(cat $TR) ) > $O/trim.log 2>&1
  echo "trim rc=$?; recorded trims $(wc -l < $TR); REFUSED $(grep -c '^REFUSED' $O/trim.log)" >> $L
else cp $D/$T.fasm $O/$T.fasm; cp $D/${T}_routed.json $O/; fi
echo "fasm $(md5sum < $O/$T.fasm | cut -c1-8) (want $WF); diff lines $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep -c '^[<>]'), non-INIT $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep '^[<>]' | grep -vc INIT)" >> $L
cp $D/$T.sdf $O/; cp $D/$T.fasm $O/untrimmed.fasm
PYTHONPATH=$TC/openxc7-src/prjxray:$TC/openxc7/lib/python python3 $TC/openxc7-src/prjxray/utils/fasm2frames.py --db-root $PDB --part $PART $O/$T.fasm > $O/$T.frames 2>$O/frames.log
$TC/openxc7/bin/xc7frames2bit --part_file $PDB/$PART/part.yaml --part_name $PART --frm_file $O/$T.frames --output_file $O/$T.bit > $O/bit.log 2>&1
echo "bit $(md5sum < $O/$T.bit | cut -c1-8)" >> $L
python3 $A/t67/scan_ff_own.py $O/$T.fasm > $O/ff.txt 2>&1; echo "ff: $(tail -1 $O/ff.txt)" >> $L
echo DONE >> $L
