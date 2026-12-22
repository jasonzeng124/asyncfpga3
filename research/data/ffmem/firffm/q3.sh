#!/bin/bash
# q2.sh -- the queue after 14:17 (GLS at ~12-20 us of simulated time per minute on this node: one GLS ~50-90 min):
# when the s1 meas GLS is done, rebuild arm_s4_it1 and run pc.sh at meas only (<= 3 cores: the s1 worst GLS still runs).
SHARED=${SHARED:-/orcd/scratch/orcd/012/zjason/afpga/shared}; WD=$SHARED/helpers/firffm; T=/tmp/bot/tmp/firffm
# q3: started at once (the worst GLS of s1 was stopped at 14:26 after its dump gave P 886707 to the ps)
N=arm_s4_it1; echo "$(date -u +%FT%TZ) $N rebuild start (q2)" >> $WD/chain.log
bash $WD/keep/rebuild.sh $N $T/wt_ffm; tail -1 $WD/rebuild.log >> $WD/chain.log
grep -q " $N .* MATCH " <(tail -1 $WD/rebuild.log) || { echo "$(date -u +%FT%TZ) $N: no sdf MATCH, no GLS" >> $WD/chain.log; exit 0; }
H=$(ls -d $T/bq/$N/hw/bq_edn_fir_* | head -1)
bash $WD/keep/pc.sh $H edn_fir $T/gls/${N}_meas $T/wt_ffm/kernels/edn_fir/vec.hex meas $T/wt_ffm > $T/gls/${N}_meas.out 2>&1
echo "$(date -u +%FT%TZ) $N meas: $(head -2 $T/gls/${N}_meas.out | tr '\n' ' ')" >> $WD/chain.log
