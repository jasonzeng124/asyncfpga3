#!/usr/bin/env bash
# run_ca.sh TREE ROUTE OUT -- the plain run: research/data/signoff/tools/run_ca.sh's corner_audit call (the shipped flow's
# env, band 0.20, --no-size: the verdict only), cores 54,55, TMPDIR /tmp/bot/tmp/a6
T=$1 n=$2 OUT=$3
cd /tmp/bot/tmp/a6/routes; mkdir -p "$(dirname "$OUT")"
export TMPDIR=/tmp/bot/tmp/a6 PYTHONDONTWRITEBYTECODE=1
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 \
CA_JOBS=1 /usr/bin/time -f "time %e s %M KB" taskset -c 54,55 \
  python3 "$T/research/tools/corner_audit.py" "$n/seed1" --prefix bridge_i.udut. --band 0.20 \
  --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$OUT" --no-size > "$OUT.txt" 2>&1
echo "rc $?" >> "$OUT.txt"
