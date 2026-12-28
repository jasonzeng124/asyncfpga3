#!/bin/bash
# run_rows.sh WAVE:TASK ... -- re-run farm rows from their request scripts in the patched run tree (wt_cfrun), KEEP_BUILD=1,
# CPUs 25,32, sequential; one line per row with result.txt's status / ctl, wall and maxrss
T=/tmp/bot/tmp/wt_cfrun; R=/tmp/bot/tmp/ctlfix/real
for wt in "$@"; do w=${wt%%:*}; t=${wt#*:}; O=$R/${w}_$t; rm -rf "$O"; mkdir -p "$O"
  ( cd "$T" && env OUT="$O" TASK="$t" JOBS=2 RUNS=/tmp/bot/tmp/ctlfix/runs KEEP_BUILD=1 TMPDIR=/tmp/bot/tmp/cf \
      /usr/bin/time -o "$O/time.txt" -f "%e s wall, maxrss %M KB" taskset -c 25,32 bash research/cluster/requests/$w.sh ) > "$O/stdout.txt" 2>&1
  echo "$w $t $(date -u +%T) $(tail -1 "$O/time.txt") :: $(head -1 "$O/result.txt" 2>/dev/null | grep -oP 'status=\S+|ctl_neg=\S+|ctl_flip=\S+|fasm_md5=\S+|sta_meas=\S+' | tr '\n' ' ')"
done
