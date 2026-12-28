#!/bin/bash
# grun.sh CPU DIR NETLIST VEC PERIOD [TRACE_NETS TRACE_FROM TRACE_END] -- gensim build + run with bench_gate's plusargs at
# +FCLK_PS=PERIOD -> DIR/run.log (+ DIR/trace.txt of the named nets) (helper benchclk v2; after audit T272 a1 grun.sh)
set -uo pipefail
CPU=$1; D=$(readlink -f "$2"); N=$3; VEC=$(readlink -f "$4"); P=$5; TN=${6:-}; TF=${7:-0}; TE=${8:-0}
WT=/tmp/bot/tmp/wt_bc2; G=$WT/cells/gls; export TMPDIR=/tmp/bot/tmp/bc2/tmp
cd "$D" || exit 1
if [ "$N" = netlist_baked.v ]; then export GENSIM_VCD=1; fi
taskset -c $CPU "$WT/research/tools/eventgraph/gensim.sh" build . "$N" /tmp/bot/tmp/bc2/gcache > build.log 2>&1 || { echo "BUILD FAILED $D: $(tail -1 build.log)"; exit 1; }
PA=(+FCLK_PS=$P +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=1200000 +TEND=2000000000)
GENSIM_BENCH_SRC=$G/ps/ps7_bench.v GENSIM_TB_SRC=$G/ps/tb_ps.v taskset -c $CPU "$WT/research/tools/eventgraph/gensim.sh" run . "${PA[@]}" > run.log 2> run.err
echo "rc=$? $D $(grep -c '^BENCHRES' run.log) BENCHRES $(grep '^BENCHRES\|^KWIN\|^KWTAIL' run.log | md5sum | cut -c1-12)"
if [ -n "$TN" ]; then
  rm -f trfifo; mkfifo trfifo
  awk -v L="$TN" 'BEGIN{n=split(L,a,","); for(i=1;i<=n;i++) k[a[i]]=1} ($2 in k)' < trfifo > trace.txt &
  AW=$!
  taskset -c $CPU $(cat gensim.bin) -d delays.bin "${PA[@]}" -trace trfifo -trace-from $TF -trace-end $TE > trace_run.log 2> trace_run.err
  wait $AW; rm -f trfifo
  echo "trace $(wc -l < trace.txt) lines"
fi
