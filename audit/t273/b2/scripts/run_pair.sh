#!/usr/bin/env bash
# run_pair.sh NAME TREE TAG [B|SZ|BOTH] -- B (TREE's signoff_verdict.sh) and the sizer's base run (TREE's signoff_size.py
# --no-size, rule()'s 9 knobs, at slow and fast) on routes/NAME; outputs in work/TAG/NAME/{B,sz/rule_<c>}.
# Env as the flow runs both: the spec ENV's CA_BENCHCAP=1 (unless CA_BENCHCAP is set by the caller), CA_JOBS=1.
set -uo pipefail
N=$1; T=$2; TAG=$3; WHAT=${4:-BOTH}; B=/tmp/bot/t273/b2; RD=$B/routes/$N/seed1; O=$B/work/$TAG/$N; mkdir -p $O
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=$B/tmp COLUMNS=1000 CA_BENCHCAP=${CA_BENCHCAP-1} CA_JOBS=1
KN="BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1"
if [ "$WHAT" != SZ ]; then
  rm -rf $O/B
  /usr/bin/time -o $O/B.time -f "%e s wall %U+%S cpu %M KB" $T/research/tools/verdict/signoff_verdict.sh $RD/pnr/soak_routed.json $RD/pnr/soak_xray.sdf $O/B > $O/B.txt 2>&1 &
fi
if [ "$WHAT" != B ]; then
  for c in slow fast; do
    rm -rf $O/sz/rule_$c
    env $KN /usr/bin/time -o $O/sz_$c.time -f "%e s wall %U+%S cpu %M KB" python3 $T/research/tools/signoff_size.py $RD --corner $c --prefix bridge_i.udut. --out $O/sz/rule_$c --no-size > $O/sz_$c.txt 2>&1 &
  done
fi
wait
echo "$TAG $N B: $(tail -1 $O/B.txt 2>/dev/null) | $(head -1 $O/B.time 2>/dev/null)"
for c in slow fast; do echo "  sz $c: $(head -1 $O/sz_$c.time 2>/dev/null) neg rows $(tail -n +2 $O/sz/rule_$c/negative_sized.tsv 2>/dev/null | grep -c .)"; done
