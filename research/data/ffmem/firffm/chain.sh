#!/bin/bash
# chain.sh NAME... -- per route: rebuild.sh NAME, then pc.sh at the flow's column (worst: must give the farm's P) and at
# the meas corner, the two in parallel (<= 3 cores: one rebuild at a time, then two vvp). Logs in $WD/chain.log.
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/firffm; T=/tmp/bot/tmp/firffm
for N in "$@"; do
  REPO=$T/wt_ffm; case $N in ctl_*) REPO=$T/wt_ctl;; esac
  echo "$(date -u +%FT%TZ) $N rebuild start (repo $REPO)" >> $WD/chain.log
  bash $WD/keep/rebuild.sh $N $REPO
  tail -1 $WD/rebuild.log >> $WD/chain.log
  H=$(ls -d $T/bq/$N/hw/bq_edn_fir_* 2>/dev/null | head -1)
  grep -q " $N .* MATCH " <(tail -1 $WD/rebuild.log) || { echo "$(date -u +%FT%TZ) $N: no sdf MATCH, no GLS" >> $WD/chain.log; continue; }
  for C in worst meas; do
    ( bash $WD/keep/pc.sh $H edn_fir $T/gls/${N}_$C $REPO/kernels/edn_fir/vec.hex $C $REPO > $T/gls/${N}_$C.out 2>&1
      echo "$(date -u +%FT%TZ) $N $C: $(head -2 $T/gls/${N}_$C.out | tr '\n' ' ')" >> $WD/chain.log ) &
  done
  wait
done
echo "$(date -u +%FT%TZ) chain done: $*" >> $WD/chain.log
