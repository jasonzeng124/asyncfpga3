#!/bin/bash
# run_ca.sh REPO ROUNDDIR OUT -- size_step.sh's rule step (corner_audit at 0.20 / 0.31 + merge_rules) on a saved round
R=$1; RD=$2; OUT=$3; rm -rf "$OUT"; mkdir -p "$OUT/seed1/pnr"
cp "$RD/ca/seed1/pnr/"* "$OUT/seed1/pnr/"
for c in 0.20 0.31; do
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=2 \
    python3 "$R/research/tools/corner_audit.py" "$OUT/seed1" --prefix bridge_i.udut. --band "$c" \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$OUT/rule_$c" > "$OUT/ca_$c.txt" 2>&1 &
done; wait
python3 "$R/research/tools/auto/merge_rules.py" "$OUT/rule" "$OUT/rule_0.20" "$OUT/rule_0.31" > "$OUT/merge.txt" 2>&1
