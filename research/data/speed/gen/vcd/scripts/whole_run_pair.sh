#!/usr/bin/env bash
# run_pair.sh NAME ARMDIR VEC -- the whole-netlist run both ways on a copy of ARMDIR's files: NAME (vvp: whole_dump.sh as
# HEAD's fullstack_dump.sh writes it) and NAMEg (the patched tree's gensim_dump.sh on netlist_baked.v; lfsr_s1's first pair ran wt2, a copy of it, rerun from wt), then run_whole.log / dump.vcd
set -uo pipefail
R=/tmp/bot/runs/gen_vcd; WT=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/gen_vcd/wt
G=$WT/cells/gls; n=$1; A=$2; VEC=$3
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_vcd
for d in $([ -s $R/whole/$n/run_whole.log ] || echo $R/whole/$n) $R/whole/${n}g; do rm -rf $d; mkdir -p $d; cp $A/{netlist_baked.v,dump.v,nets.map,names.map,routed.json,dump_split.flag} $d/; cp -r $A/fid $d/; done
if [ ! -s $R/whole/$n/run_whole.log ]; then cd $R/whole/$n
/usr/bin/time -f "iverilog\t%e\t%U\t%S" -a -o phase.tsv iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$G -I. -o run_whole.vvp $G/ps/tb_ps.v netlist_baked.v $G/prims.v $G/ps/ps7_bench.v dump.v 2>&1 | grep -v "procedural continuous" > whole.log
/usr/bin/time -f "vvp\t%e\t%U\t%S" -a -o phase.tsv vvp run_whole.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=1200000 +TEND=2000000000 > run_whole.log 2>&1
rm -f run_whole.vvp; fi
cd $R/whole/${n}g
$WT/research/tools/eventgraph/gensim_dump.sh . $R/whole/cache netlist_baked.v - run_whole.log +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=1200000 +TEND=2000000000 > whole.log 2>&1
echo "gensim_dump rc=$?"
cmp -s $R/whole/$n/run_whole.log run_whole.log && echo "run_whole.log IDENTICAL ($(grep -c BENCHRES run_whole.log) BENCHRES)" || echo "run_whole.log DIFFERENT"
python3 $WT/research/data/speed/gen/vcd/vcd_cmp.py $R/whole/$n/dump.vcd dump.vcd
cat $R/whole/$n/phase.tsv timing.tsv
