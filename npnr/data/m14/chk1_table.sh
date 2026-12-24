#!/usr/bin/env bash
# chk1_table.sh -- check 1's table from runs/m14/chk1.log and the files: per round, the m14 Python reference's status; the
# reference against rw's (files SAME / DIFFER; sizes.vh's `define lines compared apart: the header names the route dir);
# the dumps; cmp14 (DIFFER lines, RESULT SAME, W rows slow / fast); round14 (the DIFFER items); against m13's output files.
O=$HOME/dev2/proj/afpga-npnr/runs/m14; RW=$HOME/dev2/proj/afpga-npnr/runs/rw/ref
echo "| round | m14 Python status | vs rw's reference | sizes.vh defines vs rw (slow / fast / merged) | dumps vs rw (slow / fast) | cmp: DIFFER lines, RESULT SAME, W rows slow / fast | round: status; DIFFER items | vs m13's output files |"
echo "|---|---|---|---|---|---|---|---|"
for id in a1_r1 tm_r1 tm_r2 tm_r3 tm_r4 pr_r1 pr_r2 pr_r3 pr_r4 pr_r5 pr_r6 cl_r1 cl_r4; do
  L=$(awk -v id=$id '$2==id && $3=="ref:"{f=1} f&&/done in/{print; exit} f' $O/chk1.log)
  [ -n "$L" ] || { echo "| $id | (not run) |"; continue; }
  st=$(cat $O/ref/$id/status.txt 2>/dev/null)
  vr=$(echo "$L" | grep "vs rw's reference" | grep -o 'DIFFER' | wc -l); vs=$(echo "$L" | grep "vs rw's reference" | grep -o 'SAME' | wc -l)
  vd=$(echo "$L" | grep "vs rw's reference" | grep -o '[a-z_/]*\.[a-z]* DIFFER' | sed 's/ DIFFER//' | tr '\n' ' ')
  dz=""; if [ -d $RW/$id ]; then for f in rule_slow/sizes.vh rule_fast/sizes.vh rule/sizes.vh; do diff <(grep define $RW/$id/$f) <(grep define $O/ref/$id/$f) > /dev/null && dz+="SAME " || dz+="DIFFER "; done; else dz="-"; fi
  dp=$(echo "$L" | grep 'dumps' | grep -o 'RESULT [A-Z]*' | tr '\n' ' ')
  cm=$(echo "$L" | grep '  cmp: ' | sed -E 's/.*cmp: ([0-9]+) DIFFER .* ([0-9]+) RESULT SAME; W rows (.*)/\1, \2 \/ 2, \3/')
  rs=$(grep 'status.txt' $O/round_$id.txt | sed 's/^ *//' | cut -c1-40); ri=$(grep DIFFER $O/round_$id.txt | sed -E 's/^ *//; s/ DIFFER.*//' | sort -u | tr '\n' ' ')
  v13=$(echo "$L" | grep "vs m13's" | sed 's/.*masked): //')
  echo "| $id | $st | ${vs} SAME, ${vr} DIFFER (${vd:-none}) | ${dz} | ${dp:--} | ${cm} | ${rs}; ${ri} | ${v13:--} |"
done
