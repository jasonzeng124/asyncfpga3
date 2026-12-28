#!/bin/bash
# usq_bisect.sh LO HI -- bisect USELECT7 between a failing LO and a passing HI with usq_exp.sh (META 0 decides the step;
# a passing length is also run at META 1 and 2 by usq_exp.sh), until HI - LO <= 4.
WD=$SHARED/helpers/valslow2; LO=$1; HI=$2
while [ $((HI - LO)) -gt 4 ]; do
  M=$(( (LO + HI) / 2 )); $WD/keep/usq_exp.sh $M
  if tail -1 $WD/usq/results.txt | grep -q "USELECT7=$M META .*| PASS"; then HI=$M; else LO=$M; fi
  grep "USELECT7=$M META" $WD/usq/results.txt | grep -qv "| PASS" && LO=$M
done
echo "$(date -u +%FT%TZ) bisect done: fails at $LO, passes at $HI" >> $WD/usq/results.txt
