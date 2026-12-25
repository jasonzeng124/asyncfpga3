#!/bin/bash
# keeprun.sh NAME -- copy a finished run's result / search / st / task / time files to keep/runs/NAME (as the first run kept them)
N=$1 X=/tmp/bot/tmp/sp13x/$1 K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/split13/keep/runs/$1
grep -q '^end ' $X/st.txt || { echo "$N not finished"; exit 1; }
mkdir -p $K && cp $X/out/result.txt $X/out/task.txt $X/st.txt $X/time.txt $K/ && cp $X/out/auto/search.txt $K/search.txt 2>/dev/null
ls $K
