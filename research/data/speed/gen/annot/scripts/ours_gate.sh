#!/bin/bash
# ours_gate.sh NAME D VEC EXP -- one of our routes: the PATCHED bench_gate.sh with GATE_ANNOTATE=1 (generator gate) at
# draw:10101 on my copy of the route dir, then iverilog's GATE_ANNOTATE (the pre-patch lines, with $J set: broken at HEAD)
# in the same draw dir -> annotate_ivl.log
set -uo pipefail
NAME=$1; D=$2; VEC=$3; EXP=$4
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; WT=$SH/helpers/gen_annot/wt; G=$WT/cells/gls
export TMPDIR=/tmp/bot/tmp/gen_annot TC=$SH/research_tc/npnr_a18
SRC=/tmp/bot/runs/gen_vcd/routes/$NAME
O=/tmp/bot/tmp/gen_annot/ours/$NAME; rm -rf $O; mkdir -p $O/hw
for f in $SRC/*.bit $SRC/*.fasm $SRC/*.sdf $SRC/*_routed.json $SRC/*_kernel_bench.v; do ln -s $(readlink -f $f) $O/hw/; done
echo "src $SRC; sdf $(md5sum < $O/hw/$D.sdf | cut -c1-8) fasm $(md5sum < $O/hw/$D.fasm | cut -c1-8)" > $O/src.txt
T0=$(date +%s)
GATE_ANNOTATE=1 $WT/research/tools/eventgraph/bench_gate.sh $O/hw $D $O/w $VEC $EXP draw:10101 > $O/bench.out 2>&1
echo "bench_gate rc=$? $(( $(date +%s) - T0 )) s: $(tail -1 $O/bench.out | cut -c1-300)" >> $O/src.txt
cd $O/w/draw_10101 || exit 1
J=$O/hw/${D}_routed.json; PS_HOST=ps7_bench.v
T1=$(date +%s)
GSPLIT_NETLIST=netlist.v python3 "$G/ps/gsplit.py" . "$J" netlist_split_annot.v $(ls runt_mon.v mon_gen.v bundle_mon.v 2>/dev/null) > gsplit_annot.log 2>&1 \
  && python3 "$G/ps/gsplit_sdf.py" annot.sdf netlist_split_annot.v annot_split.sdf > gsplit_sdf.log && mv annot.sdf annot_full.sdf && cp annot_split.sdf annot.sdf
/usr/bin/time -f "%e %U %M" -o ivl.time iverilog -gspecify -I. -o gate.vvp "$G/tb_gate.v" netlist_split_annot.v "$G/prims.v" "$G/ps/$PS_HOST" > gate_build.log 2>&1
/usr/bin/time -a -f "%e %U %M" -o ivl.time vvp gate.vvp > annotate_ivl.log 2>&1
[ -f annot_full.sdf ] && mv annot_full.sdf annot.sdf
echo "ivl gate $(( $(date +%s) - T1 )) s: DONE=$(grep -c ANNOTATE_DONE annotate_ivl.log) warn/err=$(grep -ciE 'SDF (WARNING|ERROR)' annotate_ivl.log); $(cat gsplit_sdf.log)" >> $O/src.txt
rm -f gate.vvp
/usr/bin/time -f "%e %U %M" -o gen.time python3 $WT/research/data/speed/gen/annot_gate.py . netlist_split.v netlist_split.v.class.tsv > annotate_gen2.log 2>&1
echo "gen gate (timed rerun): $(tail -2 annotate_gen2.log | head -1 | cut -c1-80) $(cat gen.time)" >> $O/src.txt
