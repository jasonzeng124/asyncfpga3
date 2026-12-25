#!/usr/bin/env bash
# rjq.sh LIST -- for each "NAME PART/TASK" line: wait for the rebuild's ok_/fail_ marker, then rj.sh with the head tree
# (tag head) and the patched tree (tag pAll), one at a time.  Log: /tmp/bot/tmp/cov34/rjq.log
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
L=/tmp/bot/tmp/cov34/rjq.log
while read -r NM T; do
  [ -z "$NM" ] && continue
  while [ ! -e /tmp/bot/tmp/cov34/bq/ok_$NM ] && [ ! -e /tmp/bot/tmp/cov34/bq/fail_$NM ]; do sleep 30; done
  if [ -e /tmp/bot/tmp/cov34/bq/fail_$NM ]; then echo "$(date -u +%FT%TZ) $NM rebuild FAILED, skipped" >> $L; continue; fi
  for tt in "head /tmp/bot/tmp/wt_cov34h" "pAll /tmp/bot/tmp/wt_cov34p"; do
    set -- $tt
    [ -s /tmp/bot/tmp/cov34/rj/${NM}_$1/result.txt ] && continue
    /tmp/bot/tmp/cov34/scripts/rj.sh $NM $T $2 $1 >> $L 2>&1
  done
done < "$1"
echo "$(date -u +%FT%TZ) rjq done $1" >> $L
