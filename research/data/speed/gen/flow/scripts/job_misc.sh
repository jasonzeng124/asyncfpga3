#!/bin/bash
# job_misc.sh -- (1) negative control: lfsrfind s1 draw:10101 through the patched bench_gate.sh with draw 10102's delay
# table hooked in (bench_gate_negctl.sh; same structure, wrong draw): must come out DIFFERENT from vvp's draw:10101.
# (2) refusal: PS_BUNDLE=1 (a monitor the generator does not cover) must end bench_gate.sh with GENSIM-REFUSED.
# (3) gcc -O0 / -O1 / -O2: compile and run CPU on lfsr and binary_search draw 1, run.log against vvp's.
WD=$SHARED/helpers/gen_flow; S=$WD/wt/research/tools/eventgraph; GEN=$WD/wt/research/data/speed/gen
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_flow
R=$WD/routes/lfsr
N=$WD/tmp/negnet; rm -rf $N; mkdir -p $N; cp $R/gen/d10102/draw_10102/{netlist_split.v,runt_mon.v} $N/
O=$R/neg/d10101; rm -rf $O; mkdir -p $O
NEG_NETLIST=$N/netlist_split.v GATE_RUNTS=1 $S/bench_gate_negctl.sh $R/hw lfsrfind_bench_gen $O $R/vec.hex $R/exp.txt draw:10101 > $O.out 2>&1
tail -1 $O.out > $O.verdict
{ echo "negctl verdict: $(cat $O.verdict)"; echo "vvp    verdict: $(cat $R/vvp/d10101.verdict)"
  cmp -s $O/draw_10101/run.log $R/vvp/d10101/draw_10101/run.log && echo "run.log: IDENTICAL (control FAILED)" || echo "run.log: DIFFERENT ($(diff $O/draw_10101/run.log $R/vvp/d10101/draw_10101/run.log | grep -c '^[<>]') lines differ)"
  cat $O/draw_10101/neg_hookup.log; } > $R/neg/result.txt
O=$R/refuse/d10101; rm -rf $O; mkdir -p $O
PS_BUNDLE=1 GATE_RUNTS=1 $S/bench_gate.sh $R/hw lfsrfind_bench_gen $O $R/vec.hex $R/exp.txt draw:10101 > $O.out 2>&1; echo "rc $?" > $O.rc
tail -1 $O.out > $O.verdict
echo DONE > $WD/tmp/misc.done
