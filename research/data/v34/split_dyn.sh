#!/bin/bash
# split_dyn.sh SRC_DIR OUT_DIR [PART] -- copies of dynwave's drafted requests with more than 96 tasks, split into parts of at most
# PART (default 80) tasks by array range (task N = row N in their body, so only the #CLUSTER array= line and NAME= change).
# Names: NAME1, NAME2, ... (same prefix, so file-name order and dynwave's collect over results/dynrj341b_* are unchanged).
# Why: the farm counts at most 250 tasks queued or running over every request (ours and formal's), and a waiting request is
# taken in file-name order: a 240-task request can start only when <= 10 others are queued, i.e. behind the v34 PICK part
# (58 tasks, x8 rows up to 12 h) it would wait for all of it and hold every request named after it.
set -uo pipefail
S=$1; O=$2; PART=${3:-80}
mkdir -p "$O"
for f in "$S"/*.sh; do
  n=$(basename "$f" .sh); a=$(sed -n 's/^#CLUSTER array=\([^ ]*\) .*/\1/p' "$f")
  case "$a" in *,*) echo "$n: array $a not one range, kept whole"; continue;; esac
  lo=${a%-*}; hi=${a#*-}; [ "$a" = "$lo" ] && hi=$lo
  t=$((hi - lo + 1))
  if [ "$t" -le 96 ]; then echo "$n: $t tasks, kept whole"; continue; fi
  np=$(( (t + PART - 1) / PART )); per=$(( (t + np - 1) / np )); i=1; s=$lo
  while [ "$s" -le "$hi" ]; do
    e=$((s + per - 1)); [ "$e" -gt "$hi" ] && e=$hi
    o="$O/${n}$i.sh"
    sed -e "s/^#CLUSTER array=$a /#CLUSTER array=$s-$e /" -e "s/^NAME=$n\$/NAME=${n}$i/" "$f" \
      | awk -v n="$n" -v m="${n}$i" -v s="$s" -v e="$e" -v t="$t" 'NR == 2 {print; print "# " m ": SPLIT COPY (helper v34flow, 2026-12-23) of dynwave'"'"'s draft " n " (" t " tasks): its tasks " s "-" e " only, same body;"; print "# the farm'"'"'s 250-task cap (queued or running) would hold the whole " t "-task request behind any running wave."; next} {print}' > "$o"
    grep -q "^#CLUSTER array=$s-$e " "$o" && grep -q "^NAME=${n}$i\$" "$o" || { echo "SPLIT FAILED $o"; exit 1; }
    echo "$n -> ${n}$i: tasks $s-$e ($((e - s + 1)))"; i=$((i + 1)); s=$((e + 1))
  done
done
