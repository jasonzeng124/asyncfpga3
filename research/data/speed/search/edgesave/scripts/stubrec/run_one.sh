#!/bin/bash
# run_one.sh CHECKOUT TASKDIR OUT -- edge38.sh of CHECKOUT on the task's fake build dir against its recorded rows, in its
# own process group (STUB_KILL_AFTER kills only this search). Extra env (DYN38_RESUME, STUB_MISSING, STUB_KILL_AFTER)
# passes through.
C=$1; T=$2; O=$3
export STUB_REC=$T/rec.tsv STUB_STA="$(cat $T/sta)" DYN38_J=${DYN38_J:-$(cat $T/J)}
mkdir -p "$O"
setsid "$C/research/tools/dyn38/edge38.sh" "$T/B" "$O" >> "$O.log" 2>&1 < /dev/null
