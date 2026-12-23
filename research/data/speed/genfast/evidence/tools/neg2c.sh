#!/bin/bash
# neg2c.sh NAME KERNEL OUT -- NEG2c: model_gen.c with EVERY gs_outq output inverted (k_xor(M[i], V1) on each value the
# cycle model drives into the netlist), compiled as the patched gensim.sh does; the verdict must change.
set -u
N=$1; K=$2; O=$3; S=/tmp/bot/tmp/genfast; E=$S/envs/$N; V=$S/vec/$K.hex; GEN=$S/wt/research/data/speed/gen
mkdir -p $O; O=$(cd $O && pwd); cd $O
export GENSIM_BENCH_SRC=$S/wt/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$S/wt/cells/gls/ps/tb_ps.v
python3 -I $GEN/gen_sim.py code $E/netlist_split.v g > gen.log
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V +TBATCH=1200000 +TEND=2000000000"
sed -E '/^    if \(nowf\) set_sig\(/ s/(M\[[0-9]+\])/k_xor(\1, V1)/g' g/model_gen.c > m_c.c
echo "NEG2c edit: $(diff g/model_gen.c m_c.c | grep -c '^>') gs_outq lines changed, e.g. $(diff g/model_gen.c m_c.c | grep -m1 '^>')"
rm -rf c; mkdir -p c/m c/b; cp m_c.c c/m/model_gen.c; cp $GEN/rt.c c/m/
gcc -O1 -w -c -DGS_MODEL_TU -o c/model.o c/m/rt.c
cp $GEN/rt.c $GEN/rt_ext.c $GEN/bench.c $GEN/bench_dyn.c c/b/; cp g/net_tab.c c/b/net_gen.c
gcc -O1 -w -o c/gensim c/b/rt.c c/model.o -lm
timeout 1200 c/gensim -d g/delays.bin $PA > c.log 2> c.err; echo "NEG2c rc $?"
echo "NEG2c run.log vs the bar's new path: $(cmp -s c.log $S/bar_ours/$N/n/run.log && echo IDENTICAL || echo DIFFERENT) ($(diff c.log $S/bar_ours/$N/n/run.log | grep -c '^[<>]') differing lines)"
grep -m1 BENCHSUMMARY c.log
python3 $S/scripts/verdict.py $E/exp.txt c.log "VERDICT: EQUIVALENT" "" "" 2>&1 | tail -1 | sed "s/^/NEG2c verdict: /"
rm -rf g/delays.bin c/b c/m
