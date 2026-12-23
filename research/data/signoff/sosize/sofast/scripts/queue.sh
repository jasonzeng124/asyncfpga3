#!/usr/bin/env bash
# queue.sh QFILE LOG -- one worker: takes the next line of QFILE (under flock), runs it; on an empty queue waits (30 s
# polls) until QFILE.stop exists
Q=$1; LOG=$2
while true; do
  exec 8> "$Q.lock"; flock 8
  line=$(head -1 "$Q"); [ -n "$line" ] && sed -i 1d "$Q"
  flock -u 8; exec 8>&-
  if [ -z "$line" ]; then [ -f "$Q.stop" ] && break; sleep 30; continue; fi
  echo "$(date -u +%FT%TZ) START $line" >> "$LOG"
  bash -c "$line" >> "$LOG" 2>&1
  echo "$(date -u +%FT%TZ) DONE rc $? $line" >> "$LOG"
done
