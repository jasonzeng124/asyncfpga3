#!/usr/bin/env bash
# q_rebuild.sh SPEC... -- board_rebuild.sh each v34c spec in turn (helper h13b); a route that rebuilds OK gets a
# marker file /tmp/bot/tmp/h13b/bq/ok_<K>_<S> that q_stack.sh waits for.
cd /tmp/bot/tmp/wt_h13b2
for sp in "$@"; do
  b=$(basename $sp .spec)
  env TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/h13b/bq BQ_LANE=h13b TMPDIR=/tmp/bot/tmp/h13b COLUMNS=1000 JOBS=2 \
    taskset -c 21-22 research/tools/suite/board_rebuild.sh $sp > /tmp/bot/tmp/h13b/bq_$b.log 2>&1
  rc=$?
  K=$(sed -n 's/^K=//p' $sp); S=$(sed -n 's/^SEED=//p' $sp)
  echo "$(date -u +%FT%TZ) rebuild $b rc=$rc $(tail -1 /tmp/bot/tmp/h13b/bq_$b.log | cut -c1-160)" >> /tmp/bot/tmp/h13b/q.log
  [ $rc = 0 ] && touch /tmp/bot/tmp/h13b/bq/ok_${K}_$S
done
