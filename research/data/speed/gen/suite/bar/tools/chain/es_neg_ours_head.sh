#!/bin/bash
# es_neg_ours.sh -- earlystop's scripts/neg_ours.sh (results/ours/quadrec_s4/neg_d6.out) re-run on the RE-CUT chain applied at HEAD d8b4c087c4 (helper genbar): COPIES of the
# earlystop helper's quadrec s4 x8 d6 rung (HW, its gls_cache/gensim removed so the re-cut tree's gensim.sh compiles the binary)
# and its d6_stop judge dir (meas/env, run.log), then N1 / N1b / N2 exactly as neg_ours.sh (R = the re-cut tree).
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; R=/tmp/bot/tmp/genbar/wtc
export TMPDIR=/tmp/bot/tmp/genbar
X=/tmp/bot/tmp/genbar/es/qr; rm -rf $X; mkdir -p $X
cp -a /tmp/bot/tmp/earlystop/qr/d6 $X/d6; rm -rf $X/d6/gls_cache/gensim; cp -a /tmp/bot/tmp/earlystop/qr/d6_stop $X/d6_stop; rm -rf $X/d6_stop/neg
cp /tmp/bot/tmp/earlystop/qr/exp.txt $X/exp.txt
W=$X/d6_stop HW=$X/d6 E=$X/exp.txt V=$R/kernels/quadrec/vec.hex TB=36384; N=$W/neg; mkdir -p $N
cd $W/meas/env || exit 1
$R/research/tools/eventgraph/gensim.sh build . netlist_split.v "$HW/gls_cache/gensim" > $N/build.log 2>&1 || { echo "build failed"; exit 1; }
echo "build: $(tail -1 $N/build.log)"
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
cmp $N/n2.log $W/run.log && echo "N2 run.log == W/run.log (byte-identical)" || { echo "N2 run.log differs raw; with the tree path normalised (the bench prints GENSIM_BENCH_SRC's path):"
  cmp <(sed "s|$R/|<R>/|g" $N/n2.log) <(sed "s|$SHARED/helpers/earlystop/wt/|<R>/|g" $W/run.log) && echo "N2 run.log == W/run.log (byte-identical after path normalisation)"; }
echo "W verdict: $(cat $W/verdict.txt)"
