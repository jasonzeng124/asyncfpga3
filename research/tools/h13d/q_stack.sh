#!/usr/bin/env bash
# q_stack.sh K:S... -- for each rebuilt route (board_rebuild.sh names it bq_K_SEED; SEED is the placer seed, which is not
# the row's seed on two routes): the flow column's full stack + timed event graph with the BUILD commit's own code
# (research/tools/fifteen/lane2_run.sh: fullstack_dump.sh's bands, must reproduce the farm's P), CPU 20.  Graph files to
# /tmp/bot/tmp/s13d/eg/<K>_s<S>/ (helper h13d; after helper h13b's q_stack2.sh, flow column only).
SRC=/tmp/bot/tmp/s13d/bq/src/s13d; G0=$SRC/research/data/eventgraph/graphs; Q=/tmp/bot/tmp/s13d/q.log
mkdir -p /tmp/bot/tmp/s13d/eg
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}
  while [ ! -e /tmp/bot/tmp/s13d/bq/ok_${K}_$S ] && [ ! -e /tmp/bot/tmp/s13d/bq/fail_${K}_$S ]; do sleep 20; done
  [ -e /tmp/bot/tmp/s13d/bq/ok_${K}_$S ] || continue
  SEED=$(cat /tmp/bot/tmp/s13d/bq/ok_${K}_$S); N=bq_${K}_$SEED
  VEC=/tmp/bot/tmp/wt_s13d/kernels/$K/vec.hex; [ -f $VEC ] || VEC=/tmp/bot/tmp/wt_s13d/research/data/suite/vec/$K.hex
  O=/tmp/bot/tmp/s13d/eg/${K}_s${S}
  [ -s $O/check.txt ] && continue
  rm -rf $O $G0/$N
  t0=$(date +%s)
  (cd $SRC && env DUMP_FIELD= RUNS=/tmp/bot/tmp/s13d/bq TMPDIR=/tmp/bot/tmp/s13d/t COLUMNS=1000 JOBS=1 taskset -c 20 \
     research/tools/fifteen/lane2_run.sh $N $K $VEC > /tmp/bot/tmp/s13d/eg_${K}_s${S}.log 2>&1)
  mkdir -p $O; cp $G0/$N/* $O/ 2>/dev/null; cp /tmp/bot/tmp/s13d/bq/r/$N/eventgraph*.log $O/ 2>/dev/null
  echo "$(date -u +%FT%TZ) stack $K s$S ($(( $(date +%s) - t0 )) s): $(tail -1 /tmp/bot/tmp/s13d/eg_${K}_s${S}.log | cut -c1-200)" >> $Q
done
