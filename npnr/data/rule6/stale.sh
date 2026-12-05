#!/bin/bash
# rule6b: how many stale gates come out with the base run's result (the room for value-checked read sets), r6s shadow
P=$HOME/dev2/proj/afpga-npnr; O=$P/scratch/r6/stale; rm -rf $O; mkdir -p $O
for j in "gcd_s1 0.31" "collatz_s1 0.20"; do set -- $j
  CA_SHADOW_LOG=$O/sh_$1_$2.log $P/scratch/prof/one4.sh $P/wt/r6s $1 $2 $O/r6s_$1_$2 & done; wait
for f in $O/sh_*.log; do awk -v n=$(basename $f) '{k++; c+=$2; m+=$3; s+=$7; ss+=$8; h+=$4; st+=$5} END{printf "%s: %d forks, hit %d stale %d (per fork %.1f / %.1f); stale with the base result %d of %d (%.1f%%); shadow mismatches %d of %d\n", n, k, h, st, h/k, st/k, ss, s, 100*ss/(s?s:1), m, c}' $f; done
