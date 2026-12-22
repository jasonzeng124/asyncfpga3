#!/bin/bash
# mycpu_now.sh SECONDS ROOTPID... -- instantaneous CPU (cores) of each root's process tree over SECONDS, from /proc/PID/stat utime+stime deltas
D=${1:-10}; shift
snap() { ps -eo pid=,ppid= > /tmp/bot/tmp/fofall/pp_now.txt; for r in "$@"; do awk -v r=$r '{pp[$1]=$2} END{for (p in pp){q=p; while(q!="" && q!=r && q>1) q=pp[q]; if(q==r) print r, p}}' /tmp/bot/tmp/fofall/pp_now.txt; done | while read r p; do [ -r /proc/$p/stat ] && awk -v r=$r -v p=$p '{print r, p, $14+$15}' /proc/$p/stat 2>/dev/null; done; }
snap "$@" > /tmp/bot/tmp/fofall/cpu_a.txt; sleep $D; snap "$@" > /tmp/bot/tmp/fofall/cpu_b.txt
awk -v d=$D -v hz=$(getconf CLK_TCK) 'NR==FNR{a[$2]=$3; next} ($2 in a){c[$1]+=($3-a[$2])} END{for (r in c) printf "tree %s %.2f cores\n", r, c[r]/hz/d}' /tmp/bot/tmp/fofall/cpu_a.txt /tmp/bot/tmp/fofall/cpu_b.txt
