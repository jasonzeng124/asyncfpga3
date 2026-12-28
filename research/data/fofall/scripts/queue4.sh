#!/bin/bash
# queue4.sh T19PID FIBPID -- replaces queue2/queue3 (14:15 UTC: t19's p8 bench draws run one at a time, ~35 min each,
# so fibcall started beside it, pinned to CPUs 24,25 with taskset, its own post after). After t19 exits: post.sh 19,
# then twoloops (113) pilot + post pinned to CPU 23 while fibcall runs (FIBPID = its pilot+post wrapper); a governor
# re-pins 113's whole tree to 23-25 once fibcall is gone. Budget: t19 1 core + fibcall 2, then fibcall 2 + 113 1, then
# 113 3. Last: pilot_report.py over every pilot into pilots/report.txt.
W=$1; F=$2; S=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall/keep/scripts
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/fofall
desc() { ps -eo pid=,ppid= | awk -v r=$1 '{pp[$1]=$2} END{for (p in pp){q=p; while(q!="" && q!=r && q>1) q=pp[q]; if(q==r) print p}}'; }
while kill -0 $W 2>/dev/null; do sleep 30; done
echo "t19 gone $(date -u +%FT%TZ)"
taskset -c 23 $S/post.sh 19
echo "post 19 done $(date -u +%FT%TZ); 113 starts"
taskset -c 23 $S/pilot.sh 113 & P=$!
( wide=0; while kill -0 $P 2>/dev/null; do
    if [ $wide = 0 ] && ! kill -0 $F 2>/dev/null; then
      for p in $(desc $P) $P; do taskset -a -p -c 23-25 $p > /dev/null 2>&1; done
      echo "113 widened to 23-25 $(date -u +%FT%TZ)"; wide=1
    elif [ $wide = 1 ]; then
      for p in $(desc $P); do taskset -a -p -c 23-25 $p > /dev/null 2>&1; done
    fi
    sleep 30; done ) &
wait $P
echo "113 pilot done $(date -u +%FT%TZ)"
taskset -c 23-25 $S/post.sh 113
while kill -0 $F 2>/dev/null; do sleep 30; done
{ echo "# pilot_report.py $(date -u +%FT%TZ)"; python3 $S/pilot_report.py $WD/pilots; } > $WD/pilots/report.txt 2>&1
echo "queue4 done $(date -u +%FT%TZ)"
