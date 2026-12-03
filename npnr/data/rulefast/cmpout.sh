#!/usr/bin/env bash
# cmpout.sh A B: compare two out/TAG/NAME dirs' rule outputs (paths normalized); prints "same" or the differing files
A=$(cd "$1" && pwd); B=$(cd "$2" && pwd); bad=""
for c in 0.20 0.31; do
  [ -d "$A/rule_$c" ] && [ -d "$B/rule_$c" ] || continue
  for f in lines.tsv negative_sized.tsv sizes.vh tighten.log skew.log arb_fork.log verify.txt report.txt; do
    cmp -s <(sed "s#$A#X#g" "$A/rule_$c/$f" 2>/dev/null) <(sed "s#$B#X#g" "$B/rule_$c/$f" 2>/dev/null) || bad="$bad $c/$f"
  done
  cmp -s <(sed "s#$A#X#g" "$A/ca_$c.txt") <(sed "s#$B#X#g" "$B/ca_$c.txt") || bad="$bad $c/ca.txt"
done
echo "$(basename "$A") ${bad:- same}"
