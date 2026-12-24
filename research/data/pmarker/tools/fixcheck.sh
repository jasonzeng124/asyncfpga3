#!/bin/bash
# fixcheck.sh BASE NEW [PMARK] -- the fixed comparison (research/tools/auto/pmark.py) on two rebuilt routes' stacks
# (keep/out/graphs/NAME: check.txt, nodes.tsv, benchres.txt, line.txt as lane2_run.sh left them), as auto_size.sh's search
# phase makes it: records of both (pmark.py rec), then cmp NEW BASE with the two lines' P. Prints both records' first
# lines, the old decision (P_new < P_base) and the fixed one. PMARK: another pmark.py (the negative controls' mutants).
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/pmarker
B=$1; N=$2; PM=${3:-$WD/wt/research/tools/auto/pmark.py}; G=$WD/keep/out/graphs; T=/tmp/bot/tmp/pmarker/fc; mkdir -p $T
for x in $B $N; do python3 $PM rec $G/$x $G/$x/line.txt > $T/pm_$x.txt; echo "rec $x: $(head -1 $T/pm_$x.txt)"; done
pb=$(grep -o 'P=[0-9]*' $G/$B/line.txt | head -1 | cut -d= -f2); pn=$(grep -o 'P=[0-9]*' $G/$N/line.txt | head -1 | cut -d= -f2)
l=$(python3 $PM cmp $T/pm_$N.txt $T/pm_$B.txt $pn $pb "search:"); rc=$?
echo "old: P $pn vs $pb: $([ "$pn" -lt "$pb" ] && echo lower || echo 'not lower')"
echo "fixed (rc $rc): $l"
