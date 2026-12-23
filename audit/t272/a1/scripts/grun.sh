#!/bin/bash
# grun.sh DIR NETLIST VEC [extra plusargs...] -- auditor: gensim build + run (bench_gate's plusargs) -> DIR/run.log
set -uo pipefail
D=$(readlink -f "$1"); N=$2; VEC=$(readlink -f "$3"); shift 3
WT=/tmp/bot/t272/a1/rs; G=$WT/cells/gls; export TMPDIR=/tmp/bot/t272/a1/tmp
cd "$D" || exit 1
if [ "$N" = netlist_baked.v ]; then export GENSIM_VCD=1; fi
"$WT/research/tools/eventgraph/gensim.sh" build . "$N" /tmp/bot/t272/a1/gcache > build.log 2>&1 || { echo "BUILD FAILED $D: $(tail -1 build.log)"; exit 1; }
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v "$WT/research/tools/eventgraph/gensim.sh" run . \
  +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000 "$@" > run.log 2> run.err
echo "rc=$? $D $(grep -c '^BENCHRES' run.log) BENCHRES"
