#!/bin/bash
# rjland.sh CPU NAME:PART/TASK ... -- for each route: rebuild (q_rebuild2-style, rcache hit expected) on CPU, then the flow's
# rejudge with the LANDED v34.1d tree (wt_cov34L0 = 98ec5b0f1ee, tag L0) and with v34.1d + cov34_on_v341d_alt (wt_cov34, tag L1).
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
C=$1; shift; LOG=$SHARED/helpers/cov34/keep/rj_landed.log
for a in "$@"; do nm=${a%%:*}; t=${a#*:}
  if [ ! -e /tmp/bot/tmp/cov34/bq/ok_$nm ]; then
    ( cd /tmp/bot/tmp/wt_cov34 && env TC=$SHARED/npnr/tc/m13 BD_NPNR_REQUIRE=a21 BQ_RUNS=/tmp/bot/tmp/cov34/bq BQ_LANE=cov34 TMPDIR=/tmp/bot/tmp/cov34_t COLUMNS=1000 JOBS=1 \
      taskset -c $C research/tools/suite/board_rebuild.sh research/data/cov34/specs/$nm.spec > /tmp/bot/tmp/cov34/bq_$nm.log 2>&1 ) && touch /tmp/bot/tmp/cov34/bq/ok_$nm
    echo "$(date -u +%FT%TZ) rebuild $nm: $(tail -1 /tmp/bot/tmp/cov34/bq_$nm.log | cut -c1-200)" >> $LOG
  fi
  [ -e /tmp/bot/tmp/cov34/bq/ok_$nm ] || continue
  for tt in "L0 /tmp/bot/tmp/wt_cov34L0" "L1 /tmp/bot/tmp/wt_cov34"; do set -- $tt
    RJ_CPU=$C /tmp/bot/tmp/cov34/scripts/rj2.sh $nm $t $2 $1 >> $LOG 2>&1
    mkdir -p $SHARED/helpers/cov34/keep/rj/${nm}_$1; cp /tmp/bot/tmp/cov34/rj/${nm}_$1/{result.txt,gating.tsv,verdict_slow.tsv,verdict_fast.tsv,negative_slow.tsv,negative_fast.tsv,race.txt,racek.txt,code.txt} $SHARED/helpers/cov34/keep/rj/${nm}_$1/ 2>/dev/null
  done
done
echo "$(date -u +%FT%TZ) rjland $C done" >> $LOG
