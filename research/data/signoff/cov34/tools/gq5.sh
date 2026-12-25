#!/usr/bin/env bash
# gq5.sh -- rule E's FIX CONTROL on iterative_sqrt s1 (class D): +6000 ps on the INTERCONNECTs into the request pins of
# umux3's 17 decode top LUTs (neg/isqrt_req_p6000/neg.sdf: what a sizer pad on the decode's request line does; > static
# E's worst -5180 slow / -2694 fast).  GLS FAST_MIN (the clean route FAILS 0/12 there) and SLOW_MAX with the W / E monitor,
# then the patched static base run on the same file (fast, slow) against the clean one.
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
S=/tmp/bot/tmp/cov34/scripts; H=/tmp/bot/tmp/cov34/bq/hw; N=/tmp/bot/tmp/cov34/neg/isqrt_req_p6000; G=/tmp/bot/tmp/cov34/gls/run
for c in min max; do
  W=$G/iterative_sqrt_s1_fixE_p6000_$c; rm -rf $W; mkdir -p $W
  cp $N/neg.sdf $W/xray.sdf; cp $N/sdf_neg.txt $W/sdf_neg.txt
  GLS_KEEP_W=1 $S/gls.sh iterative_sqrt_s1_fixE_p6000 iterative_sqrt $H/bq_iterative_sqrt_1001 $c PS_MON_GEN=$S/mon_isqrt.py
done
mkdir -p $N; [ -e $N/slow_clean ] || ln -s /tmp/bot/tmp/cov34/neg/isqrt_ackfb_p10000/slow_clean $N/slow_clean
cd /tmp/bot/tmp/cov34
for c in fast slow; do
  $S/neg_static.sh isqrt_req_p6000 bq/hw/bq_iterative_sqrt_1001/iterative_sqrt_bench_gen_routed.json bq/r/bq_iterative_sqrt_1001/xray.sdf \
    unused 6000 $c 'umux3' > $N/$c.static.out 2>&1
done
echo "GQ5 DONE $(date -u +%FT%TZ)" >> /tmp/bot/tmp/cov34/gls/gls.log
