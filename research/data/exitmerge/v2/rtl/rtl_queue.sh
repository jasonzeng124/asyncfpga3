#!/bin/bash
# rtl_queue.sh JOBS OUT P -- runs rtl_run.sh (beside it) on each line "K TAG MLIR VEC EXP" of JOBS, P at a time; appends each
# result line, with its wall time, to OUT. (exitwide helper 2026-12-22)
J=$1; O=$2; P=${3:-2}; D=$(cd "$(dirname "$0")" && pwd)
xargs -P "$P" -L 1 sh -c 't0=$(date +%s); l=$("$0"/rtl_run.sh "$@"); echo "$l [$(( $(date +%s) - t0 )) s]" >> "'"$O"'"' "$D" < "$J"
echo "queue done $(date -u +%H:%M:%S)" >> "$O"
