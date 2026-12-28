#!/usr/bin/env bash
# rnd2.sh TREE OUT -- size_step.sh's rule and dip-gate steps (lines 20-41 of TREE's research/tools/inplace/size_step.sh:
# size_io cur, signoff_size at SLOW and FAST, merge_rules, signoff_size --dip-gate) on lfsr_s1's in-place round-2 route
# (v4/r2route: routed.json, xray.sdf; no race step), with TREE as SZ_R. Prints the dip gate's lines and the short count
# size_step would write before its race step (which runs only on a rule-clean round or from round 3 on).
set -uo pipefail
. /tmp/bot/tmp/s3/env.sh
R=$(cd "$1" && pwd) O=$2; D=/tmp/bot/tmp/s3/v4/r2route; T=$R/research/tools/auto; H=$R/research/tools/inplace
START=$R/research/data/tripfuse/board_cutall/lfsrfind_s1_start.vh
rm -rf "$O"; mkdir -p "$O"; CA=$O/ca; mkdir -p "$CA/seed1/pnr"
python3 "$H/size_io.py" cur "$R" "$D/routed.json" "$START" "$O/sizes.vh" || exit 1
ln -sf "$D/xray.sdf" "$CA/seed1/pnr/soak_xray.sdf"; ln -sf "$D/routed.json" "$CA/seed1/pnr/soak_routed.json"
cp "$O/sizes.vh" "$CA/seed1/pnr/sizes.vh"
for c in slow fast; do
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 \
  BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    python3 "$R/research/tools/signoff_size.py" "$CA/seed1" --corner "$c" --prefix bridge_i.udut. --out "$CA/rule_$c" \
      > "$O/ca_$c.txt" 2>&1
done
python3 "$T/merge_rules.py" "$CA/rule" "$CA/rule_slow" "$CA/rule_fast" > "$O/merge.txt" 2>&1 || { echo "merge failed"; exit 1; }
echo "rule rows short before the dip gate: $(tail -n +2 "$CA/rule/negative_sized.tsv" | grep -c .)"
python3 "$R/research/tools/signoff_size.py" --dip-gate "$CA" "$CA/rule/negative_sized.tsv" "$O/dip.tsv" > "$O/joindip.txt" 2>&1 \
  || echo "dip gate did not run (rc $?)"
cut -c1-300 "$O/joindip.txt"
echo "size_step would write: short $(tail -n +2 "$CA/rule/negative_sized.tsv" | grep -c .) (0 = clean 0; the race step then runs this round)"
cmp -s "$O/sizes.vh" "$D/sizes.vh" && echo "sizes.vh = the round's own (r2/sizes.vh)" || echo "sizes.vh differs from r2/sizes.vh"
