#!/usr/bin/env bash
# beq.sh NAME [JUDGE] -- LANDING item 7 at the landing tree (wt_sov3 = b959b62212 + sosize_combined + B_v34): B's
# signoff_verdict.sh on the route vs the sizer's base runs (signoff_size --no-size, rule()'s env), test_b_equal at both
# corners + test_equal (sosize's); NEG: the VARIANT=a sizer at FAST; JUDGE=1: judge's original signoff_verdict.sh on the
# same route, test_b_equal on it (must FAIL)
set -uo pipefail
. /tmp/bot/tmp/s3/env.sh
n=$1 J=${2:-0}; S=/tmp/bot/tmp/s3; F=/tmp/bot/tmp/wt_sov3; RD=$S/routes/$n/seed1; O=$S/beq/$n; mkdir -p $O; rm -rf $O/sz $O/sz_nega
KN="BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1"
[ "${SKIPB:-0}" = 1 ] || /usr/bin/time -o $O/B.time -f "%e s wall %U+%S cpu %M KB" $F/research/tools/verdict/signoff_verdict.sh $RD/pnr/soak_routed.json $RD/pnr/soak_xray.sdf $O/B > $O/B.txt 2>&1
echo "$n B: $(tail -1 $O/B.txt) | $(head -1 $O/B.time)"; grep -h 'B gate rows' $O/B/slow/summary.txt $O/B/fast/summary.txt | sed 's/.*; B gate rows/  B gate rows/'
for c in slow fast; do
  env $KN /usr/bin/time -o $O/sz_$c.time -f "%e s wall %U+%S cpu %M KB" python3 $F/research/tools/signoff_size.py $RD --corner $c --prefix bridge_i.udut. --out $O/sz/rule_$c --no-size > $O/sz_$c.txt 2>&1
  python3 $F/research/tools/verdict/test_b_equal.py $O/B $O/sz/rule_$c $c | tail -12
  python3 $F/research/data/signoff/sosize/tests/test_equal.py $O/B/$c/$c.tsv $O/sz/rule_$c | tail -1
done
env $KN python3 $F/research/data/signoff/sosize/tests/run_variant.py a $RD --corner fast --prefix bridge_i.udut. --out $O/sz_nega/rule_fast --no-size > $O/sz_nega.txt 2>&1
echo "NEG (VARIANT=a sizer): $(python3 $F/research/tools/verdict/test_b_equal.py $O/B $O/sz_nega/rule_fast fast | tail -1)"
if [ "$J" = 1 ]; then
  JT=$S/arm_judge; [ "${SKIPB:-0}" = 1 ] || $JT/research/tools/verdict/signoff_verdict.sh $RD/pnr/soak_routed.json $RD/pnr/soak_xray.sdf $O/Bjudge > $O/Bjudge.txt 2>&1
  echo "judge's original B: $(tail -1 $O/Bjudge.txt)"
  for c in slow fast; do echo "  judge: $(python3 $F/research/tools/verdict/test_b_equal.py $O/Bjudge $O/sz/rule_$c $c | tail -1)"; done
fi
echo "$n beq done $(date -u +%H:%M:%S)"
