#!/bin/bash
# neg.sh NAME KERNEL OUT -- negative controls on envs/NAME with the bar's binaries (bar_ours/NAME/{b,n}):
#  NEG1 (the brief's): +1 ps on the D of the ICBUF driving the busiest net of [0, 3 us] (perturb.py, as gs_task.sh GS_NEG=1) in
#       the per-draw delay table; both binaries, -trace over [0, 3 us]: clean vs perturbed must be DIFFERENT on each side, and
#       the two sides' perturbed traces / logs identical to each other.
#  NEG2 (the split's own): model_gen.c with DB_OUTQ off by one (the model reads its out-queue delays one slot late), compiled
#       through the patched gensim.sh into a separate cache: the run must DIFFER from the clean new-path run.
set -u
N=$1; K=$2; O=$3; S=/tmp/bot/tmp/genfast; E=$S/envs/$N; V=$S/vec/$K.hex; GEN=$S/wt/research/data/speed/gen
mkdir -p $O; O=$(cd $O && pwd); cd $O
export GENSIM_BENCH_SRC=$S/wt/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$S/wt/cells/gls/ps/tb_ps.v
python3 -I $GEN/gen_sim.py code $E/netlist_split.v g > gen.log
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V +TBATCH=1200000 +TEND=2000000000"
BB=$(cat $S/bar_ours/$N/b/gensim.bin); BN=$(cat $S/bar_ours/$N/n/gensim.bin)
$BN -d g/delays.bin $PA -trace pick.trace -trace-end 3000000 > pick.log 2>&1
for net in $(awk '{c[$2]++} END {for (k in c) print c[k], k}' pick.trace | sort -rn | awk '{print $2}' | head -50); do
  python3 $GEN/perturb.py $E/netlist_split.v g/delays.bin g/delays_neg.bin $net 1 > perturb.txt 2>&1 && break
done
echo "NEG1 edit: $(cat perturb.txt)"
for side in b n; do
  [ $side = b ] && X=$BB || X=$BN
  $X -d g/delays.bin $PA -trace clean_$side.trace -trace-end 3000000 > clean_$side.log 2> clean_$side.err
  $X -d g/delays_neg.bin $PA -trace neg_$side.trace -trace-end 3000000 > neg_$side.log 2> neg_$side.err
  first=$(cmp clean_$side.trace neg_$side.trace 2>&1 | head -1)
  d=$(diff clean_$side.trace neg_$side.trace | grep -c '^[<>]')
  echo "NEG1 side $side: clean vs +1ps trace: $( [ -n "$first" ] && echo DIFFERENT || echo IDENTICAL ) ($d differing lines; first $(diff clean_$side.trace neg_$side.trace | grep -m1 '^[<>]')); run.log $(cmp -s clean_$side.log neg_$side.log && echo identical || echo differs)"
done
echo "NEG1 old vs new, +1ps: trace $(cmp -s neg_b.trace neg_n.trace && echo IDENTICAL || echo DIFFERENT), log $(cmp -s neg_b.log neg_n.log && echo IDENTICAL || echo DIFFERENT); clean: trace $(cmp -s clean_b.trace clean_n.trace && echo IDENTICAL || echo DIFFERENT)"
# NEG2: the split's own defect
mkdir -p neg2; cp g/net_gen.c g/net_tab.c neg2/; sed 's/^#define DB_OUTQ \([0-9]*\)u$/echo "#define DB_OUTQ $((\1 + 1))u"/e' g/model_gen.c > neg2/model_gen.c
echo "NEG2 edit: $(diff g/model_gen.c neg2/model_gen.c | grep '^[<>]' | tr '\n' ' ')"
mkdir -p neg2w/gensim; cp neg2/* neg2w/gensim/; cp g/delays.bin neg2w/
# compile exactly as gensim.sh does (model object + tables), from the edited model_gen.c
( cd neg2w && cp $GEN/rt.c gensim/ && gcc -O1 -w -c -DGS_MODEL_TU -o model.o gensim/rt.c && mkdir -p b && cp $GEN/rt.c $GEN/rt_ext.c $GEN/bench.c $GEN/bench_dyn.c b/ && cp gensim/net_tab.c b/net_gen.c && gcc -O1 -w -o gensim_neg b/rt.c model.o -lm )
neg2w/gensim_neg -d g/delays.bin $PA > neg2.log 2> neg2.err
echo "NEG2 run.log vs clean new path: $(cmp -s neg2.log clean_n.log && echo IDENTICAL || echo DIFFERENT) ($(diff neg2.log clean_n.log | grep -c '^[<>]') differing lines)"
python3 $S/scripts/verdict.py $E/exp.txt neg2.log "VERDICT: EQUIVALENT" "" "" 2>&1 | tail -1 | sed 's/^/NEG2 verdict: /'
python3 $S/scripts/verdict.py $E/exp.txt clean_n.log "VERDICT: EQUIVALENT" "" "" 2>&1 | tail -1 | sed 's/^/clean verdict: /'
rm -f g/delays*.bin neg2w/delays.bin *.trace
