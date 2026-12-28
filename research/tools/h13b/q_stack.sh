#!/usr/bin/env bash
# q_stack.sh K:S... -- for each rebuilt route bq_K_S: the flow's full stack + event graph (lane2_run.sh of the BUILD
# commit, the farm's own code) at the flow's column (reproduces the farm's P) and at SLOW_MAX (DUMP_FIELD=max), the
# graph files copied to /tmp/bot/tmp/h13b/eg/<K>_s<S>_{flow,max}/ (helper h13b).
SRC=/tmp/bot/tmp/h13b/bq/src/h13b; G0=$SRC/research/data/eventgraph/graphs
mkdir -p /tmp/bot/tmp/h13b/eg
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}; N=bq_${K}_$S
  while [ ! -e /tmp/bot/tmp/h13b/bq/ok_${K}_$S ]; do sleep 20; done
  VEC=/tmp/bot/tmp/wt_h13b2/kernels/$K/vec.hex
  for col in flow max; do
    O=/tmp/bot/tmp/h13b/eg/${K}_s${S}_$col; rm -rf $O $G0/$N
    if [ $col = max ]; then DF="DUMP_FIELD=max"; else DF="DUMP_FIELD="; fi
    (cd $SRC && env $DF RUNS=/tmp/bot/tmp/h13b/bq TMPDIR=/tmp/bot/tmp/h13b COLUMNS=1000 JOBS=1 taskset -c 23 \
       research/tools/fifteen/lane2_run.sh $N $K $VEC > /tmp/bot/tmp/h13b/eg_${K}_s${S}_$col.log 2>&1)
    mkdir -p $O; cp $G0/$N/* $O/ 2>/dev/null; cp /tmp/bot/tmp/h13b/bq/r/$N/eventgraph.log $O/ 2>/dev/null
    echo "$(date -u +%FT%TZ) stack $K s$S $col: $(tail -1 /tmp/bot/tmp/h13b/eg_${K}_s${S}_$col.log | cut -c1-200)" >> /tmp/bot/tmp/h13b/q.log
  done
done
