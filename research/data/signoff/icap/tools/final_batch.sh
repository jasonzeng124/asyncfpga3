#!/usr/bin/env bash
# final_batch.sh: every patched-arm number again with the delivered patch (keep/icap.patch a61a3fdc), base arms kept
set -uo pipefail
cd /tmp/bot/runs/icap; P=/tmp/bot/tmp/wt_icap; B=/tmp/bot/tmp/wt_icap_base; TT=/tmp/bot/tmp/icap_tests
export TMPDIR=/tmp/bot/tmp/icap_tmp
echo "$(date -u +%FT%TZ) final batch start"
python3 $TT/s_unit_test.py $P > final/unit_pat.txt 2>&1; echo "unit pat rc $?"
python3 $TT/s_unit_test.py /tmp/bot/tmp/wt_icap_rb > final/unit_base.txt 2>&1; echo "unit base(no station_row) rc $?"
for r in gather_s4 mul_s1 memsum_s1 binary_search_s1; do
  for b in 0.20 0.31; do ./run_ca.sh $P routes/$r $b final/ca/${r}_pat_$b; done
  ./run_so.sh $P routes/$r final/so/$r --today final/ca/${r}_pat_0.20:0.20 --today final/ca/${r}_pat_0.31:0.31
  for t in pat base; do tr=$P; [ $t = base ] && tr=$B
    taskset -c 16-18 bash $TT/s_route_test.sh $tr routes/$r final/tests/route_${t}_$r > final/tests/route_${t}_$r.out 2>&1; echo "$r route $t rc $?"
    taskset -c 16-18 bash $TT/s_neg_test.sh $tr routes/$r final/tests/neg_${t}_$r 2.5 > final/tests/neg_${t}_$r.out 2>&1; echo "$r neg $t rc $?"
    taskset -c 16-18 python3 $TT/s_twin_test.py $tr routes/$r final/tests/twin_${t}_$r > final/tests/twin_${t}_$r.out 2>&1; echo "$r twin $t rc $?"
  done
  taskset -c 16-18 bash $TT/s_failclosed_test.sh $P routes/$r final/tests/fc_pat_$r > final/tests/fc_pat_$r.out 2>&1; echo "$r failclosed pat rc $?"
  taskset -c 16-18 python3 $TT/s_twin_test.py $P routes/$r final/tests/twinneg_pat_$r --neg > final/tests/twinneg_pat_$r.out 2>&1; echo "$r twin-NEG pat rc $?"
done
echo "$(date -u +%FT%TZ) final batch done"
