#!/bin/bash
# kill.sh N -- record what a SIGKILL of the running start loses, kill its whole session, clean RUNS (a fresh farm task),
# and launch start N+1. Accounting in core-seconds (each gensim run uses one core).
M=/tmp/bot/tmp/ck/m2; N=$1
ST=$SHARED/local_parts/val_dyn/dynstate/ck2_prime_s2_x2_g0f0c8cdc
W=$M/r/jd/runs/dyn38/prime_s2
SID=$(ps -o sid= -C go.sh -o args= 2>/dev/null | awk -v n="$N" '$NF == n && $(NF-1) ~ /go.sh/ {print $1}' | head -1)
[ -n "$SID" ] || { echo "no session for start $N"; exit 1; }
K=$M/kill$N.txt; now=$(date +%s)
{ echo "kill of start $N at $(date -u +%FT%TZ) epoch $now session $SID"
  echo "phases:"; cat $W/phases.txt 2>/dev/null
  echo "live rows: $(wc -l < $W/edge/sweep/sweep.tsv 2>/dev/null)"; cut -f1,2,3,13 $W/edge/sweep/sweep.tsv 2>/dev/null | tr '\t' ' '
  echo "saved rows: $(wc -l < $ST/sweep/sweep.tsv 2>/dev/null)"; cut -f1,2,3,13 $ST/sweep/sweep.tsv 2>/dev/null | tr '\t' ' '
  echo "in flight (pid etimes cputime period):"
  ps -o pid=,etimes=,times=,args= -s $SID | awk '$4 ~ /gensim$/ {for (i = 5; i <= NF; i++) if ($i ~ /^\+FCLK_PS=/) print $1, $2, $3, $i}'
  echo "in flight, lost core-s (kill time - mtime of the run's checkpoint in the SAVED state, else - run start):"
  ps -o pid=,etimes=,args= -s $SID | awk '$3 ~ /gensim$/ {for (i = 4; i <= NF; i++) if ($i ~ /^\+FCLK_PS=/) {sub(/^\+FCLK_PS=/, "", $i); print $2, $i}}' | while read -r et p; do
    ck=$ST/sweep/mem_p${p}_m0.ckpt; ms=$(stat -c %Y $ck 2>/dev/null)
    if [ -n "$ms" ] && [ "$ms" -ge $(( now - et )) ]; then echo "  p$p elapsed $et saved-ckpt at +$(( ms - now + et )) s lost $(( now - ms ))"; else echo "  p$p elapsed $et no saved ckpt lost $et"; fi
  done
  echo "live ckpt files:"; ls -la --time-style=+%s $W/edge/sweep/*.ckpt 2>/dev/null | awk '{print "  " $5, $6, $7}'
  echo "saved ckpt files:"; ls -la --time-style=+%s $ST/sweep/*.ckpt 2>/dev/null | awk '{print "  " $5, $6, $7}'
  echo "other phase processes:"; ps -o pid=,etimes=,args= -s $SID | awk '$3 ~ /yosys|nextpnr|python3|gcc|cc1/' | cut -c1-120
} > $K
kill -9 $(ps -o pid= -s $SID) 2>/dev/null; sleep 1
rm -rf $M/r; git -C /tmp/bot/repo worktree prune
echo "killed; remaining in session: $(ps -o pid= -s $SID | wc -l)" >> $K
cd $M && setsid taskset -c 22-23 nohup ./go.sh $((N + 1)) > go$((N + 1)).log 2>&1 < /dev/null &
sleep 1; echo "launched start $((N + 1))" >> $K; cat $K
