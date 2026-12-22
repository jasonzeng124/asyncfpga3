#!/bin/bash
# negq.sh OUTROOT TREE... -- cmp1.sh (NEWTREE's rule run vs the old code's outputs of the same inputs) for each TREE in
# turn on usqrt r1 at 0.31: the negative controls (nc1-3: rulefast8_c + negctl_ncN.patch) and the Python fallback (fb:
# rulefast8_c with cells/verify/__pycache__ read-only, so _walkc cannot be built). Rows -> OUTROOT/rows_neg.tsv.
set -uo pipefail
R=$1; shift; K=$(dirname "$(readlink -f "$0")")
for t in "$@"; do
  "$K/cmp1.sh" "$t" /tmp/bot/speed/rule/rounds/usqrt/r1 0.31 "$R/neg_$(basename "$t")_usqrt_r1" /tmp/bot/speed/rule/chk/usqrt_r1/old \
    | sed "s|\$|\t$(basename "$t")|" >> "$R/rows_neg.tsv"
done
