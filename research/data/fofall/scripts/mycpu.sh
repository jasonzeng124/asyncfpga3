#!/bin/bash
# mycpu.sh PID... -- the processes under each PID (its tree) with their %CPU, and the sum per tree
ps -eo pid=,ppid=,pcpu=,etime=,comm= > /tmp/bot/tmp/fofall/ps.txt
for root in "$@"; do
  awk -v r=$root '{pp[$1]=$2; cpu[$1]=$3; cm[$1]=$5} END{tot=0; for (p in pp){q=p; while(q!="" && q!=r && q!=1 && q!=0) q=pp[q]; if(q==r){tot+=cpu[p]; if(cpu[p]>5) printf "  %s %s %.0f\n", p, cm[p], cpu[p]}} printf "tree %s total %.0f%%\n", r, tot}' /tmp/bot/tmp/fofall/ps.txt
done
