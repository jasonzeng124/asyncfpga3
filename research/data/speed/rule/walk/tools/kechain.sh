#!/bin/bash
# kechain.sh OUTROOT ROUND... -- tools/ke_cmp.sh (rulefast8's: rv3_task.sh's knife-edge comparison, ke_rule.sh with
# CA_JOBS=2, OLD then NEW) of $WD/wto vs $WD/wt on each kept sizer round in turn; rows -> OUTROOT/rows_ke.tsv
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_walk; O=$1; shift; mkdir -p "$O"
export TMPDIR=/tmp/bot/tmp/rule_walk
for r in "$@"; do
  "$WD/tools/ke_cmp.sh" "$WD/wto" "$WD/wt" /tmp/bot/speed/rule/rounds/$r "${r%/*}" "$O/ke_${r%/*}_${r#*/}" >> "$O/rows_ke.tsv" 2> "$O/ke_${r%/*}_${r#*/}.err"
done
