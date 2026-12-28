#!/bin/bash
# evidence.sh PAIR... (PAIR = BASE:NEW, e.g. e1_it0:e1_it1) -- (i) the fixed comparison on each rebuilt pair, (iii) its
# negative controls on the same records: the swap (the slower route offered as the new one, with the LOWER-reading P)
# and three mutants of pmark.py (keep/negctl/: latency comparison inverted; every pair of markers taken as one loop;
# P comparison inverted). Writes keep/out/evidence.txt.
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/pmarker; NC=$WD/keep/negctl
{ echo "# evidence.sh $* -- $(date -u +%FT%TZ); pmark.py md5 $(md5sum < $WD/wt/research/tools/auto/pmark.py | cut -c1-8)"
for p in "$@"; do B=${p%%:*}; N=${p##*:}
  echo; echo "## $N (search route) vs $B (base): the fixed comparison, as the search phase makes it"
  bash $WD/keep/fixcheck.sh $B $N
  echo "## NC swap: $B offered as the new route against $N (the old test accepts it: its P reads lower)"
  bash $WD/keep/fixcheck.sh $N $B | tail -2
  for m in mut_inv mut_oneloop mut_pinv; do echo "## NC $m: $N vs $B"; bash $WD/keep/fixcheck.sh $B $N $NC/pmark_$m.py | tail -1; done
done; } > $WD/keep/out/evidence.txt 2>&1
cat $WD/keep/out/evidence.txt
