#!/usr/bin/env bash
# final2_batch.sh: every number again on the a113v2 base (fe346cfc81 + xray_fastmax + a113v2 = wt_icap2_base 3a50d86354)
# and patched (wt_icap2 = base + icap rebased); both arms, cores 16-18
set -uo pipefail
cd /tmp/bot/runs/icap; P=/tmp/bot/tmp/wt_icap2; B=/tmp/bot/tmp/wt_icap2_base; TT=/tmp/bot/tmp/icap_tests; F=final2
export TMPDIR=/tmp/bot/tmp/icap_tmp
mkdir -p $F/ca $F/so $F/tests
echo "$(date -u +%FT%TZ) final2 batch start"
taskset -c 16-18 python3 $TT/s_unit_test.py $P > $F/tests/unit_pat.out 2>&1; echo "unit pat rc $?"
taskset -c 16-18 python3 $TT/s_unit_test.py $B > $F/tests/unit_base.out 2>&1; echo "unit base rc $?"
for r in gather_s4 mul_s1 memsum_s1 binary_search_s1; do
  for b in 0.20 0.31; do ./run_ca.sh $P routes/$r $b $F/ca/${r}_pat_$b; ./run_ca.sh $B routes/$r $b $F/ca/${r}_base_$b; done
  ./run_so.sh $P routes/$r $F/so/$r --today $F/ca/${r}_pat_0.20:0.20 --today $F/ca/${r}_pat_0.31:0.31
  taskset -c 16-18 python3 $TT/s_credit_check.py $F/so/$r > $F/tests/credit_pat_$r.out 2>&1; echo "$r credit pat rc $?"
  taskset -c 16-18 python3 $TT/s_credit_check.py $F/so/$r --neg > $F/tests/creditneg_pat_$r.out 2>&1; echo "$r credit-NEG pat rc $?"
  for t in pat base; do tr=$P; [ $t = base ] && tr=$B
    taskset -c 16-18 bash $TT/s_route_test.sh $tr routes/$r $F/tests/route_${t}_$r > $F/tests/route_${t}_$r.out 2>&1; echo "$r route $t rc $?"
    taskset -c 16-18 bash $TT/s_neg_test.sh $tr routes/$r $F/tests/neg_${t}_$r 2.5 > $F/tests/neg_${t}_$r.out 2>&1; echo "$r neg $t rc $?"
    taskset -c 16-18 python3 $TT/s_twin_test.py $tr routes/$r $F/tests/twin_${t}_$r > $F/tests/twin_${t}_$r.out 2>&1; echo "$r twin $t rc $?"
  done
  taskset -c 16-18 bash $TT/s_failclosed_test.sh $P routes/$r $F/tests/fc_pat_$r > $F/tests/fc_pat_$r.out 2>&1; echo "$r failclosed pat rc $?"
  taskset -c 16-18 python3 $TT/s_twin_test.py $P routes/$r $F/tests/twinneg_pat_$r --neg > $F/tests/twinneg_pat_$r.out 2>&1; echo "$r twin-NEG pat rc $?"
done
echo "$(date -u +%FT%TZ) final2 batch done"
