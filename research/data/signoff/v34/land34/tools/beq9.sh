#!/usr/bin/env bash
# beq.sh NAME [TREE] -- sosize v3's beq.sh (LANDING item 7) on TREE (default the stack): B's signoff_verdict.sh on the route
# vs the sizer's base runs (signoff_size --no-size, rule()'s env), test_b_equal at both corners + test_equal (sosize's);
# NEG: the VARIANT=a sizer at FAST must make test_b_equal FAIL. Then test_fork_eq at FAST (+ its --neg).
set -uo pipefail
. /tmp/bot/tmp/l34/tools/so_env.sh
n=$1; F=${2:-/tmp/bot/tmp/wt_l34s}; S=/tmp/bot/tmp/l34/so; RD=$S/routes/$n/seed1; O=$S/beq/${n}_$(basename $F)
# SKIPB=1: keep B's output of an earlier run on the same tree (B reads no sizes.vh); the sizer runs need RD/pnr/sizes.vh
# (size_io.py cur on the judged route with the spec's SIZES, as sosize's mk_route.sh)
if [ "${SKIPB:-0}" = 1 ]; then rm -rf $O/sz $O/sz_nega $O/forkeq*; else rm -rf $O; mkdir -p $O; fi
TS="taskset -c 19-21"
KN="BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1"
[ "${SKIPB:-0}" = 1 ] || /usr/bin/time -o $O/B.time -f "%e s wall %U+%S cpu %M KB" $TS $F/research/tools/verdict/signoff_verdict.sh $RD/pnr/soak_routed.json $RD/pnr/soak_xray.sdf $O/B > $O/B.txt 2>&1
echo "$n B: $(tail -1 $O/B.txt) | $(head -1 $O/B.time)"; grep -h 'B gate rows' $O/B/slow/summary.txt $O/B/fast/summary.txt | sed 's/.*; B gate rows/  B gate rows/'
for c in slow fast; do
  env $KN /usr/bin/time -o $O/sz_$c.time -f "%e s wall %U+%S cpu %M KB" $TS python3 $F/research/tools/signoff_size.py $RD --corner $c --prefix bridge_i.udut. --out $O/sz/rule_$c --no-size > $O/sz_$c.txt 2>&1
  echo "-- $c: test_b_equal"; python3 $F/research/tools/verdict/test_b_equal.py $O/B $O/sz/rule_$c $c | tail -12; echo "rc ${PIPESTATUS[0]}"
  echo "-- $c: test_equal"; python3 $F/research/data/signoff/sosize/tests/test_equal.py $O/B/$c/$c.tsv $O/sz/rule_$c | tail -1; echo "rc ${PIPESTATUS[0]}"
done
env $KN $TS python3 $F/research/data/signoff/sosize/tests/run_variant.py a $RD --corner fast --prefix bridge_i.udut. --out $O/sz_nega/rule_fast --no-size > $O/sz_nega.txt 2>&1
echo "NEG (VARIANT=a sizer): $(python3 $F/research/tools/verdict/test_b_equal.py $O/B $O/sz_nega/rule_fast fast | tail -1)"
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_FAST=1
for neg in "" --neg; do rm -rf $O/forkeq$neg; mkdir -p $O/forkeq$neg
  $TS python3 $F/research/data/signoff/sosize/tests/test_fork_eq.py $RD fast $O/forkeq$neg $neg > $O/forkeq$neg.log 2>&1
  echo "test_fork_eq fast ${neg:-(plain)}: rc $? $(tail -1 $O/forkeq$neg.log)"; done
echo "$n beq done $(date -u +%H:%M:%S)"
