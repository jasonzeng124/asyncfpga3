#!/bin/bash
# memdog.sh PID LOG [LIMIT_KB] -- every 5 s, the summed RSS of PID and all its descendants; above LIMIT_KB (default
# 11.5 GB) kill the whole tree by PID (never by pattern) and log it. Exits when PID is gone.
P=$1; LOG=$2; LIM=${3:-11534336}; PEAK=0
desc() { local p=$1; echo "$p"; for c in $(ps -o pid= --ppid "$p" 2>/dev/null); do desc "$c"; done; }
while kill -0 "$P" 2>/dev/null; do
  pids=$(desc "$P" | tr '\n' ',' | sed 's/,$//')
  tot=$(ps -o rss= -p "$pids" 2>/dev/null | awk '{s+=$1} END{print s+0}')
  [ "$tot" -gt "$PEAK" ] && PEAK=$tot
  if [ "$tot" -gt "$LIM" ]; then
    echo "$(date -u +%FT%TZ) memdog: RSS ${tot} kB > ${LIM}: killing tree of $P ($pids)" >> "$LOG"
    for q in $(echo "$pids" | tr ',' '
' | tac); do kill "$q" 2>/dev/null; done
    sleep 5; for q in $(echo "$pids" | tr ',' ' '); do kill -9 "$q" 2>/dev/null; done
    break
  fi
  sleep 5
done
echo "$(date -u +%FT%TZ) memdog: $P gone, peak RSS ${PEAK} kB" >> "$LOG"
