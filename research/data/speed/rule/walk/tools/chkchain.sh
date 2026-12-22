#!/bin/bash
# chkchain.sh ROUND:BAND... -- the self-check build ($WD/wtc: rule_walk + the dropped level_dag + tools/mk_chk.py) on
# each kept sizer round in turn; per-call lines in /tmp/bot/runs/rule_walk/chk/<round>_<band>/st.<pid>
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_walk; R=/tmp/bot/runs/rule_walk/chk
export TMPDIR=/tmp/bot/tmp/rule_walk
for x in "$@"; do r=${x%:*}; b=${x#*:}; n=${r/\//_}_$b; rm -rf $R/$n; mkdir -p $R/$n
  RW_STATS=$R/$n/st "$WD/tools/rule_run.sh" "$WD/wtc" /tmp/bot/speed/rule/rounds/$r $b $R/$n > $R/$n/run.log 2>&1
done
