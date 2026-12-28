#!/bin/bash
# job_misc.sh -- (1) NEGATIVE CONTROL: lfsrfind s1 draw:10101 through the switched bench_gate.sh with draw 10102's delay
#   table hooked in (bench_gate_negctl.sh = bench_gate.sh + 2 lines; same structure, wrong draw): must come out DIFFERENT
#   from the vvp arm's draw:10101.
# (2) REFUSAL at generate time: PS_MON_GEN (a monitor the generator does not cover) -> ONE line GENSIM-REFUSED, exit 3,
#   no run.log, no vvp (shim log empty).
# (3) REFUSAL at run time (exit 4, end to end): a vector file with an x word -> GENSIM-REFUSED run: ..., exit 3.
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_switch; S=$WD/wt/research/tools/eventgraph
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_switch PATH=$WD/shim:$PATH SHIM_LOG=$WD/shim/misc.log
R=$WD/routes/lfsr
N=$WD/tmp/negnet; rm -rf $N; mkdir -p $N; cp $R/gen/d10102/draw_10102/{netlist_split.v,runt_mon.v} $N/
O=$R/neg/d10101; rm -rf $O; mkdir -p $O
NEG_NETLIST=$N/netlist_split.v GATE_RUNTS=1 $S/bench_gate_negctl.sh $R/hw lfsrfind_bench_gen $O $R/vec.hex $R/exp.txt draw:10101 > $O.out 2>&1
tail -1 $O.out > $O.verdict
O=$R/refuse_gen/d10101; rm -rf $O; mkdir -p $O
PS_MON_GEN=$WD/wt/cells/gls/ps/gen_runt_mon.py $S/bench_gate.sh $R/hw lfsrfind_bench_gen $O $R/vec.hex $R/exp.txt draw:10101 > $O.out 2>&1; echo "rc $?" > $O.rc
tail -1 $O.out > $O.verdict; ls $O/draw_10101/ > $O.files
O=$R/refuse_run/d10101; rm -rf $O; mkdir -p $O
awk 'NR == 2 {sub(/^[0-9a-fA-F]+/, "xxxxxxxx")} {print}' $R/vec.hex > $WD/tmp/vec_x.hex
GATE_RUNTS=1 $S/bench_gate.sh $R/hw lfsrfind_bench_gen $O $WD/tmp/vec_x.hex $R/exp.txt draw:10101 > $O.out 2>&1; echo "rc $?" > $O.rc
tail -1 $O.out > $O.verdict; ls $O/draw_10101/ > $O.files
echo DONE > $WD/tmp/misc.done
