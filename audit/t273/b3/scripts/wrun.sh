#!/bin/bash
# wrun.sh SRCENV DIR VEC PERIOD CPU -- auditor: WHOLE netlist (no split) gensim build + run at +FCLK_PS=PERIOD (bench_gate's plusargs)
set -uo pipefail
SRC=$(readlink -f "$1"); D=$2; VEC=$(readlink -f "$3"); P=$4; CPU=$5
R=/tmp/bot/t273/b3/rs; G=$R/cells/gls; export TMPDIR=/tmp/bot/t273/b3/tmp
rm -rf "$D"; mkdir -p "$D"; cd "$D" || exit 1
for f in names.map nets.map kwin_mon.v ps_vec.hex routed.json routed.sdf provenance.txt netlist_baked.v; do [ -e "$SRC/$f" ] && ln -s "$(readlink -f "$SRC/$f")" .; done
date -u +%T > start.txt
GENSIM_VCD=1 taskset -c $CPU $R/research/tools/eventgraph/gensim.sh build . netlist_baked.v /tmp/bot/t273/b3/gcache > build.log 2>&1 || { echo "BUILD FAILED $(tail -1 build.log)" > result.txt; exit 1; }
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v taskset -c $CPU $R/research/tools/eventgraph/gensim.sh run . \
  +FCLK_PS=$P +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 "${@:6}" > run.log 2> run.err
echo "rc=$? P=$P $(grep -c '^BENCHRES' run.log) BENCHRES; BENCHRES $(grep '^BENCHRES' run.log | md5sum | cut -c1-8) KW $(grep -E "^(KWIN|KWTAIL)" run.log | md5sum | cut -c1-8) MEM $(grep -E "^(BENCHMEM|MEMPORTMON)" run.log | md5sum | cut -c1-8) end $(date -u +%T)" > result.txt
