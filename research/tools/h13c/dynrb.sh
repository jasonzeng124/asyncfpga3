#!/bin/bash
# dynrb.sh LISTFILE WORKER CPUS -- rebuild Dynamatic held-out routes (request task) with KEEP_BUILD=1, one at a time.
# LISTFILE lines: kernel seed request task farm_fasm12 ; a worker takes lines i where i % 3 == WORKER.
L=$1; W=$2; CPUS=$3
WT=/tmp/bot/tmp/wt_h13d; D=/tmp/bot/tmp/h13c/dyn
n=0
while read -r K S RQ T FM; do
  n=$((n+1)); [ $(( (n-1) % ${NW:-3} )) = "$W" ] || continue
  O=$D/${K}_s$S; [ -s $O/result.txt ] && grep -q "fasm_md5=$FM" $O/result.txt && continue
  rm -rf $O $D/runs_${K}_s$S; mkdir -p $O $D/runs_${K}_s$S /tmp/bot/tmp/h13c_t/w$W
  t0=$(date +%s)
  ( cd $WT && KEEP_BUILD=1 TASK=$T OUT=$O RUNS=$D/runs_${K}_s$S JOBS=2 TMPDIR=/tmp/bot/tmp/h13c_t/w$W LC_ALL=C COLUMNS=1000 \
      taskset -c $CPUS bash research/cluster/requests/$RQ.sh > $O.stdout 2>&1 )
  rc=$?
  got=$(grep -o 'fasm_md5=[^ ]*' $O/result.txt 2>/dev/null | head -1)
  echo "$(date -u +%FT%TZ) $K s$S $RQ/$T rc=$rc wall=$(( $(date +%s)-t0 ))s $got farm=$FM $( [ "${got#fasm_md5=}" = "$FM" ] && echo FASM-EQUAL || echo FASM-DIFFERS)" >> $D/rebuild.log
done < $L
