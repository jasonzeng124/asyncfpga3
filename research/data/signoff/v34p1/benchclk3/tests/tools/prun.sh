#!/bin/bash
# prun.sh ENVDIR PERIOD CPU -- benchclk3: the patched flow's bench steps by hand on a (planted) env (as the audit's prun.sh):
# gen_kwin_mon, gsplit at PERIOD, gensim build + run at +FCLK_PS=PERIOD on kernels/twoloops/vec.hex; verdict by the audit's
# aud_verdict.py against my own C oracle (= the audit's twoloops.exp).
set -uo pipefail
D=$1; P=$2; CPU=${3:-16}
R=/tmp/bot/tmp/wt_bc3; G=$R/cells/gls; export TMPDIR=/tmp/bot/tmp/bc3/tmp
RJ=/tmp/bot/tmp/bc3/bq/hw/bq_twoloops_1/twoloops_bench_gen_routed.json
cd "$D" || exit 1
for f in ps_vec.hex routed.json routed.sdf provenance.txt; do [ -e "$f" ] || ln -s /tmp/bot/tmp/bc3/sta/x8_twoloops_s1/smax/$f .; done
W=run_$P; rm -rf $W; mkdir -p $W; cd $W
for f in names.map nets.map netlist_baked.v ps_vec.hex routed.json routed.sdf provenance.txt; do ln -s "$(readlink -f ../$f)" .; done
taskset -c $CPU python3 $G/ps/gen_kwin_mon.py . kwin_mon.v > kwin_mon.log 2>&1
GSPLIT_PERIOD=$P taskset -c $CPU python3 $G/ps/gsplit.py . "$RJ" netlist_split.v kwin_mon.v > gsplit.log 2>&1 || { echo "GSPLIT FAILED" | tee result.txt; exit 1; }
grep -m1 "^interior timing" netlist_split.v.split.txt > split_check.txt
taskset -c $CPU $R/research/tools/eventgraph/gensim.sh build . netlist_split.v /tmp/bot/tmp/bc3/gcache > build.log 2>&1 || { echo "BUILD FAILED $(tail -1 build.log)" | tee result.txt; exit 1; }
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v taskset -c $CPU $R/research/tools/eventgraph/gensim.sh run . \
  +FCLK_PS=$P +MODE=1 +NRUNS=2 +VECFILE=$R/kernels/twoloops/vec.hex +TBATCH=1200000 +TEND=2000000000 > run.log 2> run.err
python3 $G/ps/kwin_sum.py run.log --tsv kwin.tsv > kwin.txt 2>&1
grep '^BENCHRES' run.log > benchres.txt
echo "P=$P $(grep -c '^BENCHRES' run.log) BENCHRES (fclk_ps: $(grep -o 'fclk_ps=[0-9]*' run.log | sort -u | tr '\n' ' ')); $(python3 -I /tmp/bot/tmp/bc3/aud/aud_verdict.py run.log /tmp/bot/tmp/bc3/oracle/twoloops_c.exp | head -1)" > result.txt
rm -f netlist_split.v run_baked.vvp; rm -rf gensim
cat result.txt
