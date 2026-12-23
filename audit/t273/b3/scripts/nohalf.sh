#!/bin/bash
# nohalf.sh SRCENV DIR GSPLIT_PY NEG CPU -- auditor: research's "HEAD with GSPLIT_NEG=nohalf reproduces the farm's xorshift s2 FAIL 2/19"
set -uo pipefail
SRC=$1; D=$2; GS=$3; NEGV=$4; CPU=$5; P=12000
R=/tmp/bot/t273/b3/rs; G=$R/cells/gls; export TMPDIR=/tmp/bot/t273/b3/tmp
RJ=$(readlink -f "$SRC/routed.json")
rm -rf "$D"; mkdir -p "$D"; cd "$D" || exit 1
for f in names.map nets.map kwin_mon.v ps_vec.hex routed.json routed.sdf provenance.txt netlist_baked.v; do [ -e "$SRC/$f" ] && ln -s "$(readlink -f "$SRC/$f")" .; done
GSPLIT_NEG=$NEGV GSPLIT_PERIOD=$P taskset -c $CPU python3 $GS . "$RJ" netlist_split.v kwin_mon.v > gsplit.log 2>&1 || { echo "GSPLIT FAILED" > result.txt; exit 1; }
taskset -c $CPU $R/research/tools/eventgraph/gensim.sh build . netlist_split.v /tmp/bot/t273/b3/gcache > build.log 2>&1 || { echo "BUILD FAILED $(tail -1 build.log)" > result.txt; exit 1; }
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v taskset -c $CPU $R/research/tools/eventgraph/gensim.sh run . \
  +FCLK_PS=$P +MODE=1 +NRUNS=2 +VECFILE=$R/research/data/eventgraph/gate/xor19.hex +TBATCH=1200000 +TEND=2000000000 > run.log 2> run.err
python3 $G/ps/kwin_sum.py run.log --tsv kwin.tsv > kwin.txt 2>&1
echo "P=$P split $(md5sum < netlist_split.v | cut -c1-12) $(grep -c '^BENCHRES' run.log) BENCHRES; $(python3 -I /tmp/bot/repo/audit/t272/a1/scripts/aud_verdict.py run.log /tmp/bot/repo/audit/t272/a1/oracle/xorshift19.exp | head -1)" > result.txt
