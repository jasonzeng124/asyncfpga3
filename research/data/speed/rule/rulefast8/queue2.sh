#!/bin/bash
# queue.sh BASETREE NEWTREE OUTROOT TAG ROUND:BAND... -- cmp3.sh on each round:band in turn (old outputs from
# /tmp/bot/speed/rule/chk/<kernel>_<round>/old, the earlier helper's rv.sh runs of the unpatched code)
set -uo pipefail
B=$1; N=$2; R=$3; TAG=$4; shift 4
K=$(dirname "$(readlink -f "$0")")
for rb in "$@"; do
  r=${rb%:*}; b=${rb#*:}; k=${r%/*}; rr=${r#*/}
  "$K/${CMP:-cmp3.sh}" "$B" "$N" /tmp/bot/speed/rule/rounds/$r "$b" "$R/${TAG}_${k}_${rr}" /tmp/bot/speed/rule/chk/${k}_${rr}/old \
    | sed "s/\$/\t$TAG/" >> "$R/rows_$TAG.tsv"
done
