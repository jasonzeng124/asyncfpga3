#!/bin/bash
# egate.sh -- at most ONE eventgraph.py runs at a time across all local tasks (an x8 quadrec timed graph took 27 GB and was
# OOM-killed at 00:35 while another ran beside it): every 5 s, the oldest running one keeps going, any other is SIGSTOPped;
# when none is running, the oldest stopped one is resumed. Pausing changes no result. Log: /tmp/bot/scripts/egate.log
L=/tmp/bot/scripts/egate.log
while true; do
  mapfile -t P < <(ps -u $(id -u) -o pid=,stat=,etimes=,args= | awk '$4 ~ /python3$/ && $5 ~ /eventgraph\/eventgraph\.py$/ {print $1, substr($2,1,1), $3}' | sort -k3,3nr)
  run=(); stp=()
  for l in "${P[@]}"; do read -r pid st et <<< "$l"; if [ "$st" = T ]; then stp+=($pid); else run+=($pid); fi; done
  if [ ${#run[@]} -gt 1 ]; then
    for pid in "${run[@]:1}"; do kill -STOP $pid 2>/dev/null && echo "$(date -u +%FT%TZ) STOP eventgraph $pid ($(readlink /proc/$pid/cwd | cut -c1-40)); running ${run[0]}" >> $L; done
  elif [ ${#run[@]} -eq 0 ] && [ ${#stp[@]} -gt 0 ]; then
    kill -CONT ${stp[0]} 2>/dev/null && echo "$(date -u +%FT%TZ) CONT eventgraph ${stp[0]}" >> $L
  fi
  sleep 5
done
