#!/bin/bash
# memguard.sh -- every 20 s: total PSS of processes on CPUs 30-31; above 9400 MB SIGSTOP the side jobs (tie_run.py,
# v341d_census.py python processes, by PID); below 7000 MB SIGCONT them.  The routed run is never stopped.  Ends after
# MAXSEC (default 13 h) or when /tmp/bot/tmp/v341d/memguard.stop exists; on exit it SIGCONTs whatever it stopped.
MAXSEC=${MAXSEC:-46800}; END=$(( $(date +%s) + MAXSEC )); L=/tmp/bot/tmp/v341d/memguard.log; STOPPED=""
side() { ps -eo pid,args | awk '$2=="python3" && ($3 ~ /tie_run\.py$/ || $3 ~ /v341d_census\.py$/) {print $1}'; }
cont() { for p in $STOPPED; do kill -CONT $p 2>/dev/null; done; STOPPED=""; }
trap 'cont; exit 0' TERM INT
while [ $(date +%s) -lt $END ] && [ ! -f /tmp/bot/tmp/v341d/memguard.stop ]; do
  tot=0
  for p in $(ps -eo pid,psr | awk '$2==30||$2==31 {print $1}'); do
    v=$(awk '/^Pss:/ {print $2}' /proc/$p/smaps_rollup 2>/dev/null); tot=$((tot + ${v:-0}))
  done
  mb=$((tot / 1024))
  if [ $mb -gt 9400 ] && [ -z "$STOPPED" ]; then
    STOPPED=$(side | tr '\n' ' '); for p in $STOPPED; do kill -STOP $p; done
    echo "$(date -u +%T) PSS $mb MB: SIGSTOP $STOPPED" >> $L
  elif [ $mb -lt 7000 ] && [ -n "$STOPPED" ]; then
    echo "$(date -u +%T) PSS $mb MB: SIGCONT $STOPPED" >> $L; cont
  fi
  echo "$(date -u +%T) $mb" > /tmp/bot/tmp/v341d/memguard.now
  [ $(( $(date +%s) % 600 )) -lt 20 ] && echo "$(date -u +%T) PSS $mb MB" >> $L
  sleep 20
done
cont; echo "$(date -u +%T) memguard exit" >> $L
