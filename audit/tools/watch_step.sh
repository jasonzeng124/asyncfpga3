#!/usr/bin/env bash
# One bounded watch step (<= ~9 min): if no real wait_change.sh process runs, start one; wait until its output file is
# non-empty or the step's time is up; print what changed (or "quiet"). The newest /tmp/bot/wait_*.out is the live one.
cd /tmp/bot/repo
live() { ps -eo args | grep -cE '^bash audit/tools/wait_change.sh 3000'; }
if [ "$(live)" -eq 0 ]; then nohup bash audit/tools/wait_change.sh 3000 > /tmp/bot/wait_$(date -u +%H%M).out 2>&1 & sleep 1; fi
W=$(ls -t /tmp/bot/wait_*.out | head -1); t0=$(date +%s)
while [ $(( $(date +%s) - t0 )) -lt 530 ]; do
  if [ -s "$W" ]; then grep -q '^timeout' "$W" || { cat "$W"; exit 0; }; break; fi
  sleep 20
done
echo "quiet $(date -u +%H:%M) ($(basename $W))"
