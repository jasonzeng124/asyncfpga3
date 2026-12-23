#!/bin/bash
# second worker: the sizer-round list from the end; a round another worker has started (its dir exists) is skipped
cd /tmp/bot/t270/divack3
while read p; do
  N=$(echo "${p#./}" | sed 's#/bq/sizer/#/#; s#/sizer/#/#; s#/#_#g')
  mkdir runs/sr/$N.claim 2>/dev/null || continue
  [ -d runs/sr/$N/old ] && continue
  SR_CLAIMED=1 scripts/sr_one.sh $p
done < sr_pick2_rev.txt
