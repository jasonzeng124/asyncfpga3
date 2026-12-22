#!/bin/bash
# keq.sh BASETREE NEWTREE OUTROOT ROUND... -- ke_cmp.sh (rv3_task.sh's knife-edge comparison: ke_rule.sh, CA_JOBS=2,
# base then new) on each sizer round (kernel/round under /tmp/bot/speed/rule/rounds) in turn. Rows -> OUTROOT/rows_ke.tsv.
set -uo pipefail
B=$1; N=$2; R=$3; shift 3; K=$(dirname "$(readlink -f "$0")")
for r in "$@"; do
  "$K/ke_cmp.sh" "$B" "$N" /tmp/bot/speed/rule/rounds/$r "${r%/*}" "$R/ke_${r%/*}_${r#*/}" >> "$R/rows_ke.tsv"
done
