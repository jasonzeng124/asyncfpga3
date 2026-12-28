#!/bin/bash
# cleanup_wt.sh -- once the three routes started on $WD/wt (PIDs 121499 121501 161201) are gone and no process has its
# cwd in $WD/wt: text results of their GLS / gate dirs to routes/, the dumps and gate work moved to /tmp, then the
# scratch worktree removed (rm + prune on one line). PROGRAM 23:16 item 1 (scratch file limit).
WD=$SHARED/helpers/dctl
while kill -0 121499 2>/dev/null || kill -0 121501 2>/dev/null || kill -0 161201 2>/dev/null; do sleep 30; done
while ls -l /proc/[0-9]*/cwd 2>/dev/null | grep -q "helpers/dctl/wt"; do sleep 30; done
for d in $WD/gls/*/; do
  n=$(basename $d); O=$WD/routes/$n; [ -d $O ] || continue
  cp $d/annotate.txt $O/ 2>/dev/null; grep BENCHRES $d/run.log > $O/benchres.txt 2>/dev/null
  for c in min max; do tail -5 $WD/gate/$n/$c/*.log > $O/gate_${c}_tail.txt 2>/dev/null; done
  mkdir -p /tmp/bot/tmp/dctl/gls /tmp/bot/tmp/dctl/gate
  [ -e /tmp/bot/tmp/dctl/gls/$n ] || mv $d /tmp/bot/tmp/dctl/gls/$n
  [ -d $WD/gate/$n ] && { [ -e /tmp/bot/tmp/dctl/gate/$n ] || mv $WD/gate/$n /tmp/bot/tmp/dctl/gate/$n; }
done
rmdir $WD/gls $WD/gate 2>/dev/null
rm -rf $WD/wt; git -C /tmp/bot/repo worktree prune
echo "$(date -u +%FT%TZ) cleanup done: wt removed ($( [ -e $WD/wt ] && echo STILL THERE || echo gone)); scratch files under $WD: $(find $WD | wc -l)"
