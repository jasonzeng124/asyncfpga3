#!/bin/bash
# run_e2e.sh ARM WT SHARED_FOR_ARM CPU -- research/data/v32/v32_build.sh task 3 (fibcall s3, set v, x2) in WT, as a farm task
ARM=$1; WT=$2; S=$3; C=$4; E=/tmp/bot/tmp/fasm_tmp/e2e
export TASK=3 OUT=$E/$ARM/out RUNS=$E/$ARM/runs SHARED=$S RQ=fasm_e2e_$ARM TMPDIR=/tmp/bot/tmp/fasm_tmp/tmp_e2e_$ARM JOBS=2
mkdir -p "$TMPDIR"; cd "$WT"
echo "$ARM start $(date -u +%FT%TZ) head $(git rev-parse --short HEAD) SHARED $SHARED" > "$E/$ARM/info.txt"
taskset -c "$C" /usr/bin/time -f "TOTAL %U %S %e %M" -o "$E/$ARM/total.time" bash research/data/v32/v32_build.sh > "$E/$ARM/v32_build.log" 2>&1
echo "$ARM end $(date -u +%FT%TZ) rc=$?" >> "$E/$ARM/info.txt"
