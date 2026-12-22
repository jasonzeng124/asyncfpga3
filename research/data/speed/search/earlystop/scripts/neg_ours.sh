#!/bin/bash
# neg_ours.sh W HW EXP VEC TBATCH -- negative controls on a PASSING judge W (ours_run.sh's dir, meas/env kept): the binary of
# that run made again (gensim.sh build: same netlist, same delays, cached binary), run with bench_gate.sh's plusargs plus
#  N1: +STOPEXP=a defective table (EXP with line 0 replaced) -- a stop rule that stops a passing run (at batch 0);
#  N2: +STOPEXP=EXP (the real one) -- must not stop: run.log byte-identical to W's;
# each judged by bench_gate.sh's own verdict code (cut from the patched bench_gate.sh, as gs_task.sh cuts it) with the REAL
# EXP: N1 must come out "GENSIM-FAILED stop rule ..." (exit 3), never FAIL. N1b: the same N1 log judged by that code with
# the guard taken out (the BENCHSTOP line ignored) -> "FAIL 0/n": the word a guard-less stop would have given a PASS run.
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop; R=$WD/wt
W=$1 HW=$2 E=$3 V=$4 TB=$5; N=$W/neg; mkdir -p $N
cd $W/meas/env || exit 1
$R/research/tools/eventgraph/gensim.sh build . netlist_split.v "$HW/gls_cache/gensim" > $N/build.log 2>&1 || { echo "build failed"; exit 1; }
awk 'NR == 1 {$0 = "deadbeef"} {print}' "$E" > $N/exp_bad.txt
PA="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V +TBATCH=$TB +TEND=2000000000"
export GENSIM_BENCH_SRC=$R/cells/gls/ps/ps7_bench.v GENSIM_TB_SRC=$R/cells/gls/ps/tb_ps.v
$R/research/tools/eventgraph/gensim.sh run . $PA +STOPEXP=$N/exp_bad.txt > $N/n1.log 2> $N/n1.err; echo "N1 rc=$?"
$R/research/tools/eventgraph/gensim.sh run . $PA +STOPEXP=$E > $N/n2.log 2> $N/n2.err; echo "N2 rc=$?"
rm -f delays.bin gensim.bin
awk 'f && /^PY$/ {exit} f {print} /<<.PY.$/ {f = 1}' $R/research/tools/eventgraph/bench_gate.sh > $N/verdict.py
EQ=$(grep -o 'VERDICT: [A-Z_ ]*' fid/equiv.txt | head -1)
python3 $N/verdict.py "$E" $N/n1.log "$EQ" "" "" > $N/n1.verdict 2>&1; echo "N1 verdict rc=$?: $(cat $N/n1.verdict)"
grep -v '^BENCHSTOP ' $N/n1.log > $N/n1_noguard.log
python3 $N/verdict.py "$E" $N/n1_noguard.log "$EQ" "" "" > $N/n1b.verdict 2>&1; echo "N1b (guard out) rc=$?: $(cat $N/n1b.verdict)"
python3 $N/verdict.py "$E" $N/n2.log "$EQ" "" "" > $N/n2.verdict 2>&1; echo "N2 verdict rc=$?: $(cat $N/n2.verdict)"
cmp $N/n2.log $W/run.log && echo "N2 run.log == W/run.log (byte-identical)"
echo "W verdict: $(cat $W/verdict.txt)"
