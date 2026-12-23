#!/bin/bash
# worker.sh QUEUE LOG -- pop rows (routes file, N, tag) from QUEUE under flock and rebuild them with run_row.sh, J=1
Q=$1; LOG=$2
while true; do
  L=$(flock "$Q.lock" -c "head -1 '$Q'; sed -i '1d' '$Q'")
  [ -n "$L" ] || break
  IFS=$'\t' read -r RT N TAG _ <<< "$L"
  [ -f /tmp/bot/t272/h/runs/$TAG/out/result.txt ] && continue
  J=1 /tmp/bot/t272/h/scripts/run_row.sh "$RT" "$N" "$TAG" >> "$LOG" 2>&1
done
