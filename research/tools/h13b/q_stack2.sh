#!/usr/bin/env bash
# q_stack2.sh K:S... -- for each rebuilt route bq_K_S (board_rebuild.sh, $BQ_RUNS=/tmp/bot/tmp/h13b/bq): the flow's full
# stack + timed event graph with the BUILD commit's own code (helper h13b, PROGRAM 13 b), at two columns:
#   flow    research/tools/fifteen/lane2_run.sh (fullstack_dump.sh's bands: must reproduce the farm's P);
#   max     research/tools/corner/p_corner.sh ... slowmax (every arc at SLOW_MAX, bench clock at bench_sta.py's period:
#           fullstack_dump.sh's DUMP_FIELD=max refuses with BENCHCLK-REFUSED because the bench misses 12 ns there).
# Graph files to /tmp/bot/tmp/h13b/eg/<K>_s<S>_{flow,max}/.  Replaces q_stack.sh, whose max column was the refused run
# (eventgraph.py then read the flow run's stale graph: an identical copy, discarded).  A flow dir that already holds a
# check.txt is kept.
SRC=/tmp/bot/tmp/h13b/bq/src/h13b; G0=$SRC/research/data/eventgraph/graphs; Q=/tmp/bot/tmp/h13b/q.log
mkdir -p /tmp/bot/tmp/h13b/eg
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}; N=bq_${K}_$S
  while [ ! -e /tmp/bot/tmp/h13b/bq/ok_${K}_$S ]; do sleep 20; done
  VEC=/tmp/bot/tmp/wt_h13b2/kernels/$K/vec.hex
  O=/tmp/bot/tmp/h13b/eg/${K}_s${S}_flow
  if [ ! -s $O/check.txt ]; then
    rm -rf $O $G0/$N
    (cd $SRC && env DUMP_FIELD= RUNS=/tmp/bot/tmp/h13b/bq TMPDIR=/tmp/bot/tmp/h13b COLUMNS=1000 JOBS=1 taskset -c 23 \
       research/tools/fifteen/lane2_run.sh $N $K $VEC > /tmp/bot/tmp/h13b/eg_${K}_s${S}_flow.log 2>&1)
    mkdir -p $O; cp $G0/$N/* $O/ 2>/dev/null; cp /tmp/bot/tmp/h13b/bq/r/$N/eventgraph.log $O/ 2>/dev/null
    echo "$(date -u +%FT%TZ) stack $K s$S flow: $(tail -1 /tmp/bot/tmp/h13b/eg_${K}_s${S}_flow.log | cut -c1-200)" >> $Q
  fi
  O=/tmp/bot/tmp/h13b/eg/${K}_s${S}_max; W=/tmp/bot/tmp/h13b/bq/r/${N}_smax
  rm -rf $O $W
  (cd $SRC && env RUNS=/tmp/bot/tmp/h13b/bq TMPDIR=/tmp/bot/tmp/h13b COLUMNS=1000 JOBS=1 taskset -c 23 \
     research/tools/corner/p_corner.sh /tmp/bot/tmp/h13b/bq/hw/$N $K $W $VEC slowmax > /tmp/bot/tmp/h13b/eg_${K}_s${S}_max.log 2>&1)
  mkdir -p $O; cp $W/eventgraph/{nodes.tsv,arcs.tsv,check.txt} $W/p.txt $W/provenance.txt $W/eventgraph.log $O/ 2>/dev/null
  cp /tmp/bot/tmp/h13b/bq/hw/$N/${K}_kernel_bench.v $O/kernel.v 2>/dev/null
  echo "$(date -u +%FT%TZ) stack $K s$S max: $(head -1 $W/p.txt 2>/dev/null | cut -c1-200)" >> $Q
  rm -f $W/annot.sdf $W/routed.json $W/routed.sdf $W/netlist.v
done
