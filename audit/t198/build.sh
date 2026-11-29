#!/usr/bin/env bash
# T189: own rebuild of a board route at research RC, outputs to /tmp/bot/t189_out/NAME (sdf / trimmed fasm / own bit).
# usage: build.sh NAME RC spec SPEC_RELPATH        (a board_rebuild.sh spec: K SEED SIZES TRIMS MLIR ENV SDF FASM)
#        build.sh NAME RC cmd  K SEED SIZES_RELPATH WANT_SDF "ENV..."   (a plain build_bench.sh build, no trims)
set -u
NAME=$1; RC=$2; MODE=$3; shift 3
A=/tmp/bot/repo/audit; W=/tmp/bot/wt-t198-$NAME; L=$A/t198/$NAME.log; O=/tmp/bot/t198_out/$NAME
PDB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PART=xc7z010clg400-1
[ -d $W ] || git -C /tmp/bot/repo worktree add -q --detach $W $RC
if [ $MODE = spec ]; then SP=$1
  get() { sed -n "s/^$1=//p" $W/$SP | head -1; }
  M=$(get MLIR); K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); XE=$(get ENV); WS=$(get SDF); WF=$(get FASM)
else K=$1; S=$2; Z=$3; WS=$4; XE=$5; M=-; TR=-; WF=-; fi
T=${K}_bench_gen
echo "T198 $NAME at $RC $(date -u); K=$K S=$S sizes=$(md5sum < $W/$Z | cut -c1-8) ENV=[$XE] want sdf $WS fasm $WF" > $L
rm -rf $W/build $W/cells/build/hw/$T; mkdir -p $W/build; cp -r $W/cloud/fixtures/frontend $W/build/
[ "$M" != - ] && cp $W/$M $W/build/frontend/$K/comp/handshake_transformed.mlir && echo "mlir $(md5sum < $W/$M | cut -c1-8)" >> $L
source $TC/openxc7/export.sh >/dev/null 2>&1
if [ $MODE = spec ]; then
  ( cd $W/cells && env BDC_AUTO=1 BDC_AUTO_REWRITES=0 $XE NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 \
      BD_SIZES=$W/$Z PNR_TIMEOUT=7200 ./hw/build_bench.sh $K ) > /tmp/bot/t198_${NAME}_build.log 2>&1
else
  ( cd $W/cells && env $XE NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 BD_SIZES=$W/$Z PNR_TIMEOUT=7200 ./hw/build_bench.sh $K ) > /tmp/bot/t198_${NAME}_build.log 2>&1
fi
echo "build rc=$?" >> $L
D=$W/cells/build/hw/$T; rm -rf $O; mkdir -p $O
echo "sdf $(md5sum < $D/$T.sdf | cut -c1-8) (want $WS); untrimmed fasm $(md5sum < $D/$T.fasm | cut -c1-8)" >> $L
if [ "$TR" != - ]; then
  ( cd $W && env $XE python3 research/tools/auto/trim_lines.py --partial $D/${T}_routed.json $D/$T.fasm $O/${T}_routed.json $O/$T.fasm $(cat $W/$TR) ) > $O/trim.log 2>&1
  echo "trim rc=$?; recorded trims $(wc -l < $W/$TR); REFUSED $(grep -c '^REFUSED' $O/trim.log)" >> $L
else cp $D/$T.fasm $O/$T.fasm; cp $D/${T}_routed.json $O/; fi
echo "fasm $(md5sum < $O/$T.fasm | cut -c1-8) (want $WF); diff lines $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep -c '^[<>]'), non-INIT $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep '^[<>]' | grep -vc INIT)" >> $L
cp $D/$T.sdf $O/; cp $D/$T.fasm $O/untrimmed.fasm
PYTHONPATH=$TC/openxc7-src/prjxray:$TC/openxc7/lib/python python3 $TC/openxc7-src/prjxray/utils/fasm2frames.py --db-root $PDB --part $PART $O/$T.fasm > $O/$T.frames 2>$O/frames.log
$TC/openxc7/bin/xc7frames2bit --part_file $PDB/$PART/part.yaml --part_name $PART --frm_file $O/$T.frames --output_file $O/$T.bit > $O/bit.log 2>&1
echo "bit $(md5sum < $O/$T.bit | cut -c1-8)" >> $L
python3 $A/t67/scan_ff_own.py $O/$T.fasm > $O/ff.txt 2>&1; echo "ff: $(tail -1 $O/ff.txt)" >> $L
echo DONE >> $L
