#!/usr/bin/env bash
# gq3.sh WAITPID -- after WAITPID: iir s1 min again with the file-based monitor (the first one split BENCHMEM), then the GLS
# NEGs of B and C at FAST_MIN: the route's prjxray SDF with neg_static.sh's planted delay (the SAME file the static NEG read)
# pre-placed as WORK/xray.sdf (bench_gate.sh reuses it), the same monitor.
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
while kill -0 "$1" 2>/dev/null; do sleep 20; done
S=/tmp/bot/tmp/cov34/scripts; H=/tmp/bot/tmp/cov34/bq/hw; N=/tmp/bot/tmp/cov34/neg; G=/tmp/bot/tmp/cov34/gls/run
$S/gls.sh iir_s1_mon iir $H/bq_iir_1 min PS_MON_GEN=$S/mon_iir.py
neg() {  # neg NAME K HWDIR MON NEGDIR
  local W=$G/${1}_min; rm -rf $W; mkdir -p $W
  while [ ! -s $5/neg.sdf ] || [ ! -s $5/fast.cmp.txt ]; do sleep 20; done
  cp $5/neg.sdf $W/xray.sdf; cp $5/sdf_neg.txt $W/sdf_neg.txt
  GLS_KEEP_W=1 $S/gls.sh $1 $2 $3 min PS_MON_GEN=$4
}
neg iir_s1_negB_p9000 iir $H/bq_iir_1 $S/mon_iir.py $N/iir_n5_p9000
neg fold64_s1_negC_p10000 fold64 $H/bq_fold64_1 $S/mon_fold64.py $N/fold64_n53_4_p10000
echo "GQ3 DONE $(date -u +%FT%TZ)" >> /tmp/bot/tmp/cov34/gls/gls.log
