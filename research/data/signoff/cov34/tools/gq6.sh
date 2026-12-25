#!/usr/bin/env bash
# gq6.sh -- the GLS NEGs and rule E's fix control again, with NEG files from the fixed sdf_neg.py (the first files carried a
# comment gen.py does not accept: the planted lines were dropped, 34 SDF warnings; those runs are not results).  Each run
# pre-places the NEG file as WORK/xray.sdf (bench_gate.sh reuses it); the verdict line must say "sdf-warn/err 0".
#   fixE  iterative_sqrt s1: +6000 ps on the 17 decode tops' request-pin wires (rule E's fix control), FAST_MIN then SLOW_MAX
#   NEG A prime s1: +3000 ps on ucond_br15's 2 condition-pin wires, FAST_MIN (race monitor min 953 ps there)
#   NEG C fold64 s1: +10000 ps on ulink_n53__4 stage[0]'s 128 data-pin wires, FAST_MIN (setup-to-close min 6178 ps)
#   NEG B iir s1: +9000 ps on ulink_n5's 64 data-pin wires, FAST_MIN (setup-to-close min 6200 ps)
#   NEG D iterative_sqrt s1: +10000 ps on umux3's 17 acknowledge feedback wires, SLOW_MAX (rule W; the monitor's slack >= 422 ns)
# then the patched static base run on the fixE file (fast, slow).
export SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared
S=/tmp/bot/tmp/cov34/scripts; H=/tmp/bot/tmp/cov34/bq/hw; N=/tmp/bot/tmp/cov34/neg; G=/tmp/bot/tmp/cov34/gls/run
run() {  # run NAME K HWDIR MON NEGDIR CORNER
  local W=$G/${1}_$6; rm -rf $W; mkdir -p $W
  cp $5/neg.sdf $W/xray.sdf; cp $5/sdf_neg.txt $W/sdf_neg.txt
  GLS_KEEP_W=1 $S/gls.sh $1 $2 $3 $6 PS_MON_GEN=$4
}
run iterative_sqrt_s1_fixE_p6000 iterative_sqrt $H/bq_iterative_sqrt_1001 $S/mon_isqrt.py $N/isqrt_req_p6000 min
run prime_s1_negA_p3000 prime $H/bq_prime_1001 $S/mon_prime.py $N/prime_br15_gls_p3000 min
run fold64_s1_negC_p10000 fold64 $H/bq_fold64_1 $S/mon_fold64.py $N/fold64_n53_4_p10000 min
run iir_s1_negB_p9000 iir $H/bq_iir_1 $S/mon_iir.py $N/iir_n5_p9000 min
run iterative_sqrt_s1_fixE_p6000 iterative_sqrt $H/bq_iterative_sqrt_1001 $S/mon_isqrt.py $N/isqrt_req_p6000 max
run iterative_sqrt_s1_negD_p10000 iterative_sqrt $H/bq_iterative_sqrt_1001 $S/mon_isqrt.py $N/isqrt_ackfb_p10000 max
cd /tmp/bot/tmp/cov34
[ -e $N/isqrt_req_p6000/slow_clean ] || ln -s $N/isqrt_ackfb_p10000/slow_clean $N/isqrt_req_p6000/slow_clean
for c in fast slow; do
  $S/neg_static.sh isqrt_req_p6000 bq/hw/bq_iterative_sqrt_1001/iterative_sqrt_bench_gen_routed.json bq/r/bq_iterative_sqrt_1001/xray.sdf \
    unused 6000 $c 'umux3' > $N/isqrt_req_p6000/$c.static.out 2>&1
done
echo "GQ6 DONE $(date -u +%FT%TZ)" >> /tmp/bot/tmp/cov34/gls/gls.log
