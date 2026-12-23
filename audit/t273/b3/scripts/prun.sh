#!/bin/bash
# prun.sh SRCENV DIR LINE FROM TO PERIOD|sta [CPU] -- auditor: plant ICBUF D FROM->TO at netlist_baked.v LINE in a copy of
# SRCENV, then the patched flow's steps by hand: bench_sta.py -> period (or a forced PERIOD), gsplit at it, gensim at it.
set -uo pipefail
SRC=$1; D=$2; LN=$3; FROM=$4; TO=$5; PM=$6; CPU=${7:-63}
R=/tmp/bot/t273/b3/rs; G=$R/cells/gls; export TMPDIR=/tmp/bot/t273/b3/tmp
RJ=$(readlink -f "$SRC/routed.json")
rm -rf "$D"; mkdir -p "$D"; cd "$D" || exit 1
for f in names.map nets.map kwin_mon.v ps_vec.hex routed.json routed.sdf provenance.txt; do [ -e "$SRC/$f" ] && ln -s "$(readlink -f "$SRC/$f")" .; done
if [ "$LN" = 0 ]; then cp "$SRC/netlist_baked.v" .; else sed "${LN}s/#(.D($FROM))/#(.D($TO))/" "$SRC/netlist_baked.v" > netlist_baked.v; fi
diff "$SRC/netlist_baked.v" netlist_baked.v > plant.diff
taskset -c $CPU python3 $G/ps/bench_sta.py . "$RJ" --period 12000 > bench_sta.txt 2>&1
P=$(sed -n 's/^BENCHSTA period_ps=\([0-9]*\).*/\1/p' bench_sta.txt); [ "$PM" = sta ] || P=$PM
echo "$P" > period.txt
GSPLIT_PERIOD=$P taskset -c $CPU python3 $G/ps/gsplit.py . "$RJ" netlist_split.v kwin_mon.v > gsplit.log 2>&1 || { echo "GSPLIT FAILED"; exit 1; }
taskset -c $CPU $R/research/tools/eventgraph/gensim.sh build . netlist_split.v /tmp/bot/t273/b3/gcache > build.log 2>&1 || { echo "BUILD FAILED $(tail -1 build.log)"; exit 1; }
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v taskset -c $CPU $R/research/tools/eventgraph/gensim.sh run . \
  +FCLK_PS=$P +MODE=1 +NRUNS=2 +VECFILE=$R/kernels/twoloops/vec.hex +TBATCH=1200000 +TEND=2000000000 > run.log 2> run.err
python3 $G/ps/kwin_sum.py run.log --tsv kwin.tsv > kwin.txt 2>&1
echo "P=$P $(grep -c '^BENCHRES' run.log) BENCHRES; $(python3 -I /tmp/bot/repo/audit/t272/a1/scripts/aud_verdict.py run.log /tmp/bot/repo/audit/t272/a1/oracle/twoloops.exp | head -1)" > result.txt
cat result.txt
