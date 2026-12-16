#!/bin/bash
# ctl20.sh K... -- flow v20's route of each (K, seed 1-4) as research/data/suite/board/v20 records it: the farm source, its
# lat_call_sum_ns, nvec, P and rw (from the source's result.txt on origin/claude/cluster)
cd /tmp/bot/repo
for K in "$@"; do for S in 1 2 3 4; do
  sp=research/data/suite/board/v20/${K}_s$S.spec; [ -f $sp ] || { echo "$K $S NO-SPEC"; continue; }
  src=$(head -1 $sp | grep -oP '(?<=farm results )[^ ):,]+' | head -1)
  if [ -z "$src" ]; then echo "$K $S SRC? $(head -1 $sp | cut -c1-120)"; continue; fi
  r=$(git show origin/claude/cluster:results/$src/result.txt 2>/dev/null | grep "^$K $S " | head -1)
  echo "$K $S $src lat=$(echo "$r" | grep -oP 'lat_call_sum_ns=\K\S+') nvec=$(echo "$r" | grep -oP 'nvec=\K\S+') P=$(echo "$r" | grep -oP ' P=\K\S+') rw=$(echo "$r" | grep -oP 'rw=\K\S+') sdf=$(echo "$r" | grep -oP 'sdf=\K\S+')/$(grep -oP '^SDF=\K\S+' $sp)"
done; done
