#!/usr/bin/env bash
# T193: own rebuild of BOARD-QUEUE item 37 (xorshift x55a10, seed 21) by its own command, at research RC.
set -u
RC=$1; A=/tmp/bot/repo/audit; W=/tmp/bot/wt-t193; L=$A/t193/build.log; O=/tmp/bot/t193_out; T=xorshift_bench_gen
PDB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PART=xc7z010clg400-1
[ -d $W ] || git -C /tmp/bot/repo worktree add -q --detach $W $RC
echo "T193 item 37 at $RC $(date -u)" > $L
rm -rf $W/build $W/cells/build/hw/$T; mkdir -p $W/build; cp -r $W/cloud/fixtures/frontend $W/build/
cp $W/research/data/fifteen/xorshift_predec.mlir $W/build/frontend/xorshift/comp/handshake_transformed.mlir
echo "mlir $(md5sum < $W/research/data/fifteen/xorshift_predec.mlir | cut -c1-8) sizes $(md5sum < $W/research/data/xorshift_sizes_T3s50_fr4a_x55a10_bench.vh | cut -c1-8)" >> $L
source $TC/openxc7/export.sh >/dev/null 2>&1
( cd $W/cells && env BDC_LINK_DEPTHS=ulink_n_trueResult_8=2 BDC_LINK_FASTFALL=1 BDC_MERGE_RES_LINK=ucontrol_merge0 BDC_RING_COUNT_OLINKS=1 \
    BDC_FORK_OUT_LINK=n11__0 BDC_MERGE_OUT_LINK=ucontrol_merge0 NEXTPNR_SEED=21 BD_DSP=1 BD_NO_TIGHTEN=1 BD_SIZES_GATE=0 \
    BD_SIZES=../research/data/xorshift_sizes_T3s50_fr4a_x55a10_bench.vh PNR_TIMEOUT=7200 ./hw/build_bench.sh xorshift ) > /tmp/bot/t193_build.log 2>&1
echo "build rc=$?" >> $L
D=$W/cells/build/hw/$T; rm -rf $O; mkdir -p $O
echo "sdf $(md5sum < $D/$T.sdf | cut -c1-8) (want 42b4fb4c); fasm $(md5sum < $D/$T.fasm | cut -c1-8)" >> $L
cp $D/$T.sdf $D/$T.fasm $D/${T}_routed.json $O/
PYTHONPATH=$TC/openxc7-src/prjxray:$TC/openxc7/lib/python python3 $TC/openxc7-src/prjxray/utils/fasm2frames.py --db-root $PDB --part $PART $O/$T.fasm > $O/$T.frames 2>$O/frames.log
$TC/openxc7/bin/xc7frames2bit --part_file $PDB/$PART/part.yaml --part_name $PART --frm_file $O/$T.frames --output_file $O/$T.bit > $O/bit.log 2>&1
echo "bit $(md5sum < $O/$T.bit | cut -c1-8)" >> $L
( cd $W && python3 research/tools/ffmux_scan.py $O/$T.fasm > $O/ffmux.txt 2>&1; echo "ffmux_scan exit $?" ) >> $L
python3 $A/t67/scan_ff_own.py $O/$T.fasm > $O/ff.txt 2>&1; echo "ff (own): $(tail -1 $O/ff.txt)" >> $L
echo DONE >> $L
