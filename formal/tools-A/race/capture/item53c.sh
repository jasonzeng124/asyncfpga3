#!/bin/bash
# board item 53c: every capture pair the walks tie (rule I, A65's form), per route; fill s1's are item 51's (A80)
cd /tmp/a-work/cap53c; rm -f results.txt
for k in brhash collatz collatz64 divmodu dot2 gather horner ipow lfsrfind memsum nested quadrec sqrtsub straight twoloops varshift xorshift; do
  M=/tmp/a-work/out_v14_1a/${k}_s1/bs/band/m; i=0
  while IFS=$'\t' read -r C U; do
    nice -n 5 bash /tmp/a-work/allcap/run1.sh cap_$k $M $i "$C" "$U" &
    i=$((i + 1))
    while [ $(jobs -r | wc -l) -ge 8 ]; do sleep 3; done
  done < cap_$k/pairs.txt
done
wait
echo GEN-DONE >> results.txt
cd /tmp/bot/repo/formal
for k in brhash collatz collatz64 divmodu dot2 gather horner ipow lfsrfind memsum nested quadrec sqrtsub straight twoloops varshift xorshift; do
  N=$(echo $k | sed -E 's/(^|_)([a-z0-9])/\U\2/g')Capture
  python3 /tmp/a-work/stl_merge.py cap_$k lean/Formal/Band/Inst/Item53c/$N.lean Formal.Band.Inst.Item53c.$N "Board item 53c (flow v14 part 1a on silicon): $k s1, the rebuild whose sdf and trimmed fasm equal item 53c's spec; every capture pair the walks tie." /tmp/a-work/cap53c > /tmp/a-work/cap53c/merge_$k.txt 2>&1
done
echo MERGE-DONE >> /tmp/a-work/cap53c/results.txt
ls lean/Formal/Band/Inst/Item53c/*Capture.lean | xargs -n1 basename | sed 's/.lean$//' | xargs -P 3 -I{} bash -c './check.sh Formal/Band/Inst/Item53c/{}.lean > /tmp/a-work/cap53c/chk_{}.txt 2>&1; echo "{} $(tail -1 /tmp/a-work/cap53c/chk_{}.txt)" >> /tmp/a-work/cap53c/checks.txt'
echo CHECK-DONE >> /tmp/a-work/cap53c/results.txt
