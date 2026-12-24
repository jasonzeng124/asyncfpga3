#!/bin/bash
# q4sum.sh -- per route and band: verdict.tsv / report.txt / lines.tsv md5 of each arm (head = 5d295773a7, hv2 = + v2,
# s4 = 3570d28031 + R1 1-3 + rulefast, s4v2 = s4 + v2; the 4 samples' head / hv2 from ca_<k>/), then ixsum s4 -> s4v2.
V=/tmp/bot/tmp/ixv2
for r in sqrtsub usqrt ipow digitsum il3_ship dd_ship prime_v33b il3_R1 pr_R1 fold64_ship; do for b in 0.20 0.31; do
  [ -f $V/q4/$r/s4v2_$b/verdict.tsv ] || continue
  line="$r $b:"
  for a in head hv2 s4 s4v2; do d=$V/q4/$r/${a}_$b; [ -f $d/verdict.tsv ] || { [ $a = head ] && d=$V/ca_$r/head_$b; [ $a = hv2 ] && d=$V/ca_$r/v2_$b; }
    [ -f $d/verdict.tsv ] && line="$line $a=$(cat $d/verdict.tsv | md5sum | cut -c1-6)/$(cat $d/report.txt 2>/dev/null | md5sum | cut -c1-6)/$(cat $d/lines.tsv 2>/dev/null | md5sum | cut -c1-6)" || line="$line $a=-"; done
  echo "$line"
done; done
for r in sqrtsub usqrt ipow digitsum il3_ship dd_ship prime_v33b il3_R1 pr_R1 fold64_ship; do for b in 0.20 0.31; do
  [ -f $V/q4/$r/s4v2_$b/verdict.tsv ] || continue
  echo "=== $r band $b: s4 -> s4v2"; python3 $V/tools/ixsum.py $V/q4/$r/s4_$b/verdict.tsv $V/q4/$r/s4v2_$b/verdict.tsv
done; done
