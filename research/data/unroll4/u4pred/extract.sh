#!/bin/bash
# extract.sh: copy the 48 x2 (control_v20.txt) and 48 x4 (suite13t_s5a_v21u4) routes' result lines and timed-graph
# cycle files out of origin/claude/cluster into data/{x2,x4}/<kernel>_s<seed>/.  Read-only on the repo.
set -e
R=/tmp/bot/repo
S=$(dirname "$(readlink -f "$0")")/data
B=origin/claude/cluster
mkdir -p "$S/x2" "$S/x4"
while read -r k s rt rest; do
  d=$S/x2/${k}_s$s; mkdir -p "$d"
  git -C $R show $B:results/$rt/result.txt > "$d/result.txt"
  git -C $R show $B:results/$rt/auto/result.txt > "$d/auto_result.txt"
  for f in $(git -C $R ls-tree -r --name-only $B results/$rt/auto/ | grep -E '/(cyc|it)_[0-9]+(_untrimmed)?\.txt$'); do
    git -C $R show $B:"$f" > "$d/$(basename "$f")"
  done
  echo "$rt" > "$d/src.txt"
done < $R/research/data/unroll4/control_v20.txt
for t in $(seq 1 48); do
  r=$(git -C $R show $B:results/suite13t_s5a_v21u4/$t/result.txt)
  k=$(echo "$r" | awk '{print $1}'); s=$(echo "$r" | awk '{print $2}')
  d=$S/x4/${k}_s$s; mkdir -p "$d"
  echo "$r" > "$d/result.txt"
  git -C $R show $B:results/suite13t_s5a_v21u4/$t/auto/result.txt > "$d/auto_result.txt"
  for f in $(git -C $R ls-tree -r --name-only $B results/suite13t_s5a_v21u4/$t/auto/ | grep -E '/(cyc|it)_[0-9]+(_untrimmed|_r2)?\.txt$'); do
    git -C $R show $B:"$f" > "$d/$(basename "$f")"
  done
  echo "suite13t_s5a_v21u4/$t" > "$d/src.txt"
done
