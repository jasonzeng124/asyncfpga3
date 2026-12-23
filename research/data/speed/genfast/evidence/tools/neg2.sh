#!/bin/bash
# neg2.sh NAME KERNEL OUT -- the split's own negative controls on envs/NAME, compiled exactly as the patched gensim.sh does
# (model.o from model_gen.c with -DGS_MODEL_TU, then net_tab.c + runtime linked with it):
#  NEG2a: model_gen.c with DB_OUTQ one slot late (the model reads its out-queue delays shifted by one): -trace over
#         [0, 3 us] must DIFFER from the clean split binary's (the cached model object is what runs, with the draw's delays).
#  NEG2b: model_gen.c with the first gs_outq output inverted (k_xor(.., V1) on the value the model drives): a data /
#         control defect larger than the harness can hide: the verdict must change (FAIL, timeout or a changed log).
set -u
N=$1; K=$2; O=$3; S=/tmp/bot/tmp/genfast; E=$S/envs/$N; V=$S/vec/$K.hex; GEN=$S/wt/research/data/speed/gen
mkdir -p $O; O=$(cd $O && pwd); cd $O
python3 -I $GEN/gen_sim.py code $E/netlist_split.v g > gen.log
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V +TBATCH=1200000 +TEND=2000000000"
build() {   # build DIR MODEL_C -> DIR/gensim
  local d=$1; rm -rf $d; mkdir -p $d/m $d/b
  cp $2 $d/m/model_gen.c; cp $GEN/rt.c $d/m/
  gcc -O1 -w -c -DGS_MODEL_TU -o $d/model.o $d/m/rt.c || return 1
  cp $GEN/rt.c $GEN/rt_ext.c $GEN/bench.c $GEN/bench_dyn.c $d/b/; cp g/net_tab.c $d/b/net_gen.c
  gcc -O1 -w -o $d/gensim $d/b/rt.c $d/model.o -lm
}
build clean g/model_gen.c
sed 's/^#define DB_OUTQ \([0-9]*\)u$/echo "#define DB_OUTQ $((\1 + 1))u"/e' g/model_gen.c > m_a.c
awk 'BEGIN{d=0} !d && /^    if \(nowf\) set_sig\(/ { match($0, /set_sig\([0-9]+, (M\[[0-9]+\])\)/); m=substr($0, RSTART, RLENGTH); sub(/^set_sig\([0-9]+, /, "", m); sub(/\)$/, "", m); gsub(/M\[/, "M\\[", m); gsub(/\]/, "\\]", m); gsub(m, "k_xor(&, V1)"); d=1 } {print}' g/model_gen.c > m_b.c
echo "NEG2a edit: $(diff g/model_gen.c m_a.c | grep '^[<>]' | tr '\n' ' ')"
echo "NEG2b edit: $(diff g/model_gen.c m_b.c | grep '^[<>]' | tr '\n' ' ')"
build nega m_a.c; build negb m_b.c
clean/gensim -d g/delays.bin $PA -trace clean.trace -trace-end 3000000 > clean.log 2> clean.err
nega/gensim -d g/delays.bin $PA -trace a.trace -trace-end 3000000 > a.log 2> a.err
timeout 1200 negb/gensim -d g/delays.bin $PA > b.log 2> b.err; echo "rc negb $?" > b.rc
echo "clean split binary vs bar's new-path run.log: $(cmp -s clean.log $S/bar_ours/$N/n/run.log && echo IDENTICAL || echo DIFFERENT)"
echo "NEG2a trace vs clean: $(cmp -s clean.trace a.trace && echo IDENTICAL || echo DIFFERENT) ($(diff clean.trace a.trace | grep -c '^[<>]') differing lines; first $(diff clean.trace a.trace | grep -m1 '^[<>]')); run.log $(cmp -s clean.log a.log && echo identical || echo differs)"
echo "NEG2b run.log vs clean: $(cmp -s clean.log b.log && echo IDENTICAL || echo DIFFERENT) ($(diff clean.log b.log | grep -c '^[<>]') differing lines); $(cat b.rc)"
for x in clean a b; do python3 $S/scripts/verdict.py $E/exp.txt $x.log "VERDICT: EQUIVALENT" "" "" 2>&1 | tail -1 | sed "s/^/verdict $x: /"; done
rm -f g/delays.bin *.trace; rm -rf clean/b nega/b negb/b clean/m nega/m negb/m
