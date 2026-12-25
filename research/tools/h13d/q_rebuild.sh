#!/usr/bin/env bash
# q_rebuild.sh K:S... -- board_rebuild.sh each spec research/data/s13d/K_sS.spec in turn (helper h13d; after helper
# h13b's q_rebuild.sh), npnr m13 (v34.1c), CPUs 18-19; a route that rebuilds OK gets /tmp/bot/tmp/s13d/bq/ok_<K>_<S>.
cd /tmp/bot/tmp/wt_s13d
mkdir -p /tmp/bot/tmp/s13d/bq
for ks in "$@"; do
  K=${ks%%:*}; S=${ks##*:}; sp=research/data/s13d/${K}_s$S.spec
  SEED=$(sed -n 's/^SEED=//p' $sp)
  env TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/s13d/bq BQ_LANE=s13d TMPDIR=/tmp/bot/tmp/s13d/t COLUMNS=1000 JOBS=2 \
    taskset -c 18-19 research/tools/suite/board_rebuild.sh $sp > /tmp/bot/tmp/s13d/bq_${K}_s$S.log 2>&1
  rc=$?
  echo "$(date -u +%FT%TZ) rebuild ${K}_s$S rc=$rc $(tail -1 /tmp/bot/tmp/s13d/bq_${K}_s$S.log | cut -c1-160)" >> /tmp/bot/tmp/s13d/q.log
  [ $rc = 0 ] && echo $SEED > /tmp/bot/tmp/s13d/bq/ok_${K}_$S
  [ $rc = 0 ] || touch /tmp/bot/tmp/s13d/bq/fail_${K}_$S
done
