#!/bin/bash
# dyn_gate.sh NAME SRC_BUILD_DIR -- one Dynamatic route: the PATCHED gls38.sh (generator gate) on a copy of the build dir,
# then iverilog's gate (gls38.sh's old two lines, verbatim) on the same WORK -> annotate_ivl.log
set -uo pipefail
NAME=$1; SRC=$2
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; WT=$SH/helpers/gen_annot/wt; G=$WT/cells/gls
export TMPDIR=/tmp/bot/tmp/gen_annot
B=/tmp/bot/tmp/gen_annot/dynb/$NAME; rm -rf $B; mkdir -p $B/route
for f in $SRC/route/*; do ln -s $(readlink -f $f) $B/route/; done
cp -r $SRC/host $B/host; cp $SRC/memgeo $B/memgeo
echo "src $SRC; fasm $(md5sum < $SRC/route/dynsil_top.fasm | cut -c1-8) sdf $(md5sum < $SRC/route/dynsil_top.sdf | cut -c1-8)" > $B/src.txt
T0=$(date +%s)
$WT/research/tools/dyn38/gls38.sh $B $B/gls > $B/gls.log 2>&1; echo "gls38 rc=$? $(( $(date +%s) - T0 )) s" >> $B/src.txt
cd $B/gls || exit 1
T1=$(date +%s)
/usr/bin/time -f "%e %U %M" -o ivl.time iverilog -gspecify -DDYN38_TOP=tb_gate.dut -I. -o gate.vvp "$G/tb_gate.v" netlist.v \
    "$G/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v > gate_compile.log 2>&1
/usr/bin/time -a -f "%e %U %M" -o ivl.time vvp gate.vvp > annotate_ivl.log 2>&1
echo "ivl gate $(( $(date +%s) - T1 )) s: DONE=$(grep -c ANNOTATE_DONE annotate_ivl.log) warn/err=$(grep -ciE 'SDF (WARNING|ERROR)' annotate_ivl.log)" >> $B/src.txt
rm -f gate.vvp
/usr/bin/time -f "%e %U %M" -o gen.time python3 $WT/research/data/speed/gen/annot_gate.py . netlist_baked.v > annotate_gen2.log 2>&1
echo "gen gate (timed rerun): $(tail -2 annotate_gen2.log | head -1 | cut -c1-80) $(cat gen.time)" >> $B/src.txt
