#!/usr/bin/env bash
# T191: own rebuild of one formal suite route (a board_rebuild.sh-style spec) at research 8333509189, copied from
# audit/t189/build.sh with: no git (the research tree is an rsync copy of /tmp/bot/wt-r191 = 8333509189, .git excluded),
# the spec / SIZES / TRIMS read from formal's worktree (paths formal/... resolved against /tmp/bot/wt-f191),
# outputs to /tmp/bot/t191/out/NAME.
# usage: build.sh NAME SPEC_ABS_PATH
set -u
NAME=$1; SP=$2; A=/tmp/bot/repo/audit; W=/tmp/bot/t191/wt-$NAME; L=$A/t191/${NAME}_build.log; O=/tmp/bot/t191/out/$NAME
F=/tmp/bot/wt-f191
PDB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PART=xc7z010clg400-1
[ -d $W ] || rsync -a --exclude=/.git /tmp/bot/wt-r191/ $W/
get() { sed -n "s/^$1=//p" $SP | head -1; }
M=$(get MLIR); K=$(get K); S=$(get SEED); Z=$(get SIZES); TR=$(get TRIMS); XE=$(get ENV); WS=$(get SDF); WF=$(get FASM)
case $Z in formal/*) Z=$F/$Z;; esac; case $TR in formal/*) TR=$F/$TR;; esac
T=${K}_bench_gen
echo "T191 $NAME at research copy of 8333509189 $(date -u); spec $(md5sum < $SP | cut -c1-8); K=$K S=$S sizes=$(md5sum < $Z | cut -c1-8) trims=$(md5sum < $TR | cut -c1-8) ENV=[$XE] want sdf $WS fasm $WF" > $L
rm -rf $W/build $W/cells/build/hw/$T; mkdir -p $W/build; cp -r $W/cloud/fixtures/frontend $W/build/
[ "$M" != - ] && cp $W/$M $W/build/frontend/$K/comp/handshake_transformed.mlir && echo "mlir $(md5sum < $W/$M | cut -c1-8)" >> $L
source $TC/openxc7/export.sh >/dev/null 2>&1
( cd $W/cells && env BDC_AUTO=1 BDC_AUTO_REWRITES=0 $XE NEXTPNR_SEED=$S BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 \
    BD_SIZES=$Z PNR_TIMEOUT=7200 ./hw/build_bench.sh $K ) > /tmp/bot/t191/${NAME}_build.log 2>&1
echo "build rc=$?" >> $L
D=$W/cells/build/hw/$T; rm -rf $O; mkdir -p $O
echo "sdf $(md5sum < $D/$T.sdf | cut -c1-8) (want $WS); untrimmed fasm $(md5sum < $D/$T.fasm | cut -c1-8)" >> $L
if [ "$TR" != - ]; then
  ( cd $W && env $XE python3 research/tools/auto/trim_lines.py --partial $D/${T}_routed.json $D/$T.fasm $O/${T}_routed.json $O/$T.fasm $(cat $TR) ) > $O/trim.log 2>&1
  echo "trim rc=$?; recorded trims $(wc -l < $TR); REFUSED $(grep -c '^REFUSED' $O/trim.log)" >> $L
else cp $D/$T.fasm $O/$T.fasm; cp $D/${T}_routed.json $O/; fi
echo "fasm $(md5sum < $O/$T.fasm | cut -c1-8) (want $WF; formal A43 names c3883647); diff lines $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep -c '^[<>]'), non-INIT $(diff <(sort $D/$T.fasm) <(sort $O/$T.fasm) | grep '^[<>]' | grep -vc INIT)" >> $L
cp $D/$T.sdf $O/; cp $D/$T.fasm $O/untrimmed.fasm; cp $D/${T}_routed.json $O/untrimmed_routed.json; cp $D/$T.json $O/ 2>/dev/null
cp $W/cells/build/gen/$T.v $W/cells/build/gen/${K}_kernel_bench.v $O/ 2>/dev/null
PYTHONPATH=$TC/openxc7-src/prjxray:$TC/openxc7/lib/python python3 $TC/openxc7-src/prjxray/utils/fasm2frames.py --db-root $PDB --part $PART $O/$T.fasm > $O/$T.frames 2>$O/frames.log
$TC/openxc7/bin/xc7frames2bit --part_file $PDB/$PART/part.yaml --part_name $PART --frm_file $O/$T.frames --output_file $O/$T.bit > $O/bit.log 2>&1
echo "bit $(md5sum < $O/$T.bit | cut -c1-8)" >> $L
python3 $A/t67/scan_ff_own.py $O/$T.fasm > $O/ff.txt 2>&1; echo "ff: $(tail -1 $O/ff.txt)" >> $L
echo DONE >> $L
