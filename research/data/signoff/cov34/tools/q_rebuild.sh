#!/usr/bin/env bash
# q_rebuild.sh NAME... -- board_rebuild.sh each spec research/data/cov34/specs/NAME.spec in turn (helper cov34, after
# h13d's q_rebuild.sh), npnr m13 (v34.1c), CPUs 21-23.  ok_NAME / fail_NAME markers in /tmp/bot/tmp/cov34/bq.
cd /tmp/bot/tmp/wt_cov34
mkdir -p /tmp/bot/tmp/cov34/bq /tmp/bot/tmp/cov34_t
for nm in "$@"; do
  sp=research/data/cov34/specs/$nm.spec
  t0=$(date +%s)
  env TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/cov34/bq BQ_LANE=cov34 TMPDIR=/tmp/bot/tmp/cov34_t COLUMNS=1000 JOBS=3 \
    taskset -c 21-23 research/tools/suite/board_rebuild.sh $sp > /tmp/bot/tmp/cov34/bq_$nm.log 2>&1
  rc=$?
  echo "$(date -u +%FT%TZ) rebuild $nm rc=$rc $(( $(date +%s) - t0 ))s $(tail -1 /tmp/bot/tmp/cov34/bq_$nm.log | cut -c1-200)" >> /tmp/bot/tmp/cov34/q.log
  [ $rc = 0 ] && touch /tmp/bot/tmp/cov34/bq/ok_$nm || touch /tmp/bot/tmp/cov34/bq/fail_$nm
done
