#!/usr/bin/env bash
# test_target.sh ARM CHECKOUT HW K START_VH ROUTE_DIR KEY OUT -- does the FLOW'S sizing round (CHECKOUT's
# research/tools/inplace/size_step.sh, round 1: exactly what nextpnr's in-place sizer runs) fix a row that is below 0 in
# the corner sign-off at FAST only?
#   HW/K: the built route (K_bench_gen_routed.json, K_bench_gen.sdf); START_VH its start sizes; ROUTE_DIR the same route
#   as a corner_audit route dir (pnr/soak_xray.sdf four-value, soak_routed.json, sizes.vh = its sizes as built);
#   KEY the FAST-only row (variant (b) < 0 at FAST, >= 0 at SLOW on the route as built).
#   ARM: head | patched | neg (neg = the patched round with its FAST corner removed: RULE_CORNERS="slow").
# The round's proposal is then judged by tests/so_eval.py (the sign-off's own runs, from THIS tree) at FAST and SLOW with
# each changed line's chain at its predicted delay. PASS: KEY >= 0 at FAST and no sized / gate-only row below 0 at either
# corner. Expected: head FAIL (the band rule leaves the FAST row: the route is band-clean), patched PASS, neg FAIL.
set -uo pipefail
ARM=$1 CK=$2 HW=$3 K=$4 START=$5 RDIR=$6 KEY=$7 OUT=$8
HERE=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$OUT/r1"; OUT=$(cd "$OUT" && pwd); D=$OUT/r1
ln -sfn "$HW/${K}_bench_gen_routed.json" "$D/routed.json"; ln -sfn "$HW/${K}_bench_gen.sdf" "$D/nextpnr.sdf"
SS=$CK/research/tools/inplace/size_step.sh
if [ "$ARM" = neg ]; then
  mkdir -p "$OUT/negtool"; cp "$CK/research/tools/inplace/size_io.py" "$OUT/negtool/"
  sed 's/^RULE_CORNERS="slow fast"/RULE_CORNERS="slow"/' "$SS" > "$OUT/negtool/size_step.sh"; chmod +x "$OUT/negtool/size_step.sh"
  grep -q '^RULE_CORNERS="slow"' "$OUT/negtool/size_step.sh" || { echo "test_target $ARM: NO-CHECK (no RULE_CORNERS line to cut)"; exit 2; }
  SS=$OUT/negtool/size_step.sh
fi
unset AUTO_RULE_CORNERS AUTO_GUARD_E AUTO_RACE_Z
SZ_R=$CK SZ_START=$START bash "$SS" "$D" 1 > "$OUT/size_step.log" 2>&1
P=$D/ca/rule/sizes.vh
[ -s "$P" ] || { echo "test_target $ARM: NO-CHECK (the round wrote no proposal; $OUT/size_step.log)"; exit 2; }
for c in fast slow; do
  python3 "$HERE/so_eval.py" "$RDIR" --corner "$c" --sizes "$P" --out "$OUT/eval_$c" --key "$KEY" > "$OUT/eval_$c.txt" 2>&1 \
    || { echo "test_target $ARM: NO-CHECK (so_eval $c failed; $OUT/eval_$c.txt)"; exit 2; }
done
kf=$(sed -n "s/^  KEY \([-0-9]*\) .*/\1/p" "$OUT/eval_fast.txt"); nf=$(grep -c '^  BELOW' "$OUT/eval_fast.txt"); ns=$(grep -c '^  BELOW' "$OUT/eval_slow.txt")
kl=$(grep -h "define BD_SZ_[A-Z0-9_]*$(echo "$KEY" | sed 's/.*\.//' | tr a-z A-Z)\b" "$P" | head -1 | awk '{print $2"="$3}')
v=FAIL; [ -n "$kf" ] && [ "$kf" -ge 0 ] && [ "$nf" = 0 ] && [ "$ns" = 0 ] && v=PASS
echo "test_target $ARM: $v -- KEY at FAST ${kf:-absent} ($KEY; its line in the proposal: ${kl:-?}); rows below 0: FAST $nf, SLOW $ns; $(grep -h '^size_step:' "$OUT/size_step.log" | cut -c1-160)"
