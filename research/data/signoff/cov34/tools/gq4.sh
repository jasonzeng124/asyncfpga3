#!/usr/bin/env bash
# gq4.sh WAITPID -- after WAITPID: the GLS NEGs of A (prime s1, +3000 ps on ucond_br15's condition wires, FAST_MIN, the race
# monitor) and D (iterative_sqrt s1, +10000 ps on umux3's 17 acknowledge feedback wires, SLOW_MAX, the rule W / E monitor).
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
while kill -0 "$1" 2>/dev/null; do sleep 20; done
S=/tmp/bot/tmp/cov34/scripts; H=/tmp/bot/tmp/cov34/bq/hw; N=/tmp/bot/tmp/cov34/neg; G=/tmp/bot/tmp/cov34/gls/run
neg() {  # neg NAME K HWDIR MON NEGDIR CORNER
  local W=$G/${1}_$6; rm -rf $W; mkdir -p $W
  cp $5/neg.sdf $W/xray.sdf; cp $5/sdf_neg.txt $W/sdf_neg.txt
  GLS_KEEP_W=1 $S/gls.sh $1 $2 $3 $6 PS_MON_GEN=$4
}
neg prime_s1_negA_p3000 prime $H/bq_prime_1001 $S/mon_prime.py $N/prime_br15_gls_p3000 min
neg iterative_sqrt_s1_negD_p10000 iterative_sqrt $H/bq_iterative_sqrt_1001 $S/mon_isqrt.py $N/isqrt_ackfb_p10000 max
echo "GQ4 DONE $(date -u +%FT%TZ)" >> /tmp/bot/tmp/cov34/gls/gls.log
