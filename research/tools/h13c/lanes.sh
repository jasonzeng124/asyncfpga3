#!/bin/bash
# lanes.sh LANE CPUS NAME... -- rebuild.sh each NAME (bfspec/NAME.spec in wt_h13e) in turn in lane LANE; skips a NAME whose
# log already says OK; after each, removes the lane's build trees (the route lives in $SHARED/rcache once it passes)
L=$1; C=$2; shift 2
for N in "$@"; do
  LOG=/tmp/bot/tmp/h13c/rblog/rb_$N.log
  [ -s $LOG ] && grep -q "^board_rebuild: .* OK -- sdf" $LOG && continue
  /tmp/bot/tmp/h13c/bin/rebuild.sh $N $L $C
  echo "$(date -u +%FT%TZ) $N lane $L $(grep -E '^board_rebuild: .* (OK|FAIL|differ|not)' $LOG | tail -1 | cut -c1-160) $(tail -1 $LOG)" >> /tmp/bot/tmp/h13c/rblog/lanes.log
done
