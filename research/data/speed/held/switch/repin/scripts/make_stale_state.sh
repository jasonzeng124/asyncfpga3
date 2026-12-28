#!/bin/bash
# make_stale_state.sh TAG TASK REF ROUTE_MD5 [SIM] -- a saved resume state for vdynr.sh (VR_TAG=TAG) made of the FARM's rows
# (REF = origin/claude/cluster:results/RQ/N, 8acc13adfc's vvp), with ONE row tampered: EDGE's META-0 row PASS -> FAIL
# (right = calls - 1, hang = 1). Without SIM the state is what an 8acc13adfc task leaves (no sweep/sim.txt): edge38's
# cache must refuse it and the search must come out as the farm's. With SIM (a "gensim COMMIT" line equal to the pin's)
# the cache takes the rows: the control, where the tampered row must move EDGE (the comparison must say DIFFERS).
set -uo pipefail
TAG=$1; TASK=$2; REF=$3; MD5=$4; SIM=${5:-}
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/dynrepin; SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
cd $WD/wt; . research/tools/dyn38c/pin38.sh
read -r K S F < <(grep -v '^#' research/data/validation/tasks_dyn.txt | sed -n "${TASK}p")
ST=$SHARED/local_parts/val_dyn/dynstate/${TAG}_${K}_s${S}_${F}_$PIN38_TAG
[ -e $ST ] && { echo "$ST exists"; exit 1; }
E=$(git -C /tmp/bot/repo show $REF/edge.txt | tail -1 | cut -f8)
mkdir -p $ST/sweep
git -C /tmp/bot/repo show $REF/sweep_sorted.tsv | awk -F'\t' -v OFS='\t' -v e=$E '$1 == e && $2 == 0 {$3 = "FAIL"; $5 = $4 - 1; $8 = 1; t = 1} {print} END {if (!t) exit 1}' > $ST/sweep/sweep.tsv \
  || { echo "no EDGE row $E m0 in $REF"; exit 1; }
cp $MD5 $ST/route.md5
[ -n "$SIM" ] && echo "$SIM" > $ST/sweep/sim.txt
echo "state $ST: $(wc -l < $ST/sweep/sweep.tsv) rows from $REF, EDGE $E m0 tampered: $(awk -F'\t' -v e=$E '$1 == e && $2 == 0' $ST/sweep/sweep.tsv | tr '\t' ' '); sim.txt: ${SIM:-none}"
