#!/usr/bin/env bash
# run_ca.sh TREE ROUTE BAND OUT [args]: corner_audit --no-size in the shipped flow's env (research/data/signoff/tools/run_ca.sh)
set -uo pipefail
TREE=$1 RD=$2 c=$3 OUT=$4; shift 4
export TMPDIR=/tmp/bot/tmp/icap_tmp PYTHONDONTWRITEBYTECODE=1
mkdir -p "$(dirname "$OUT")"
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 \
CA_JOBS=1 /usr/bin/time -f "time %e s %M KB" taskset -c 16-18 \
  python3 "$TREE/research/tools/corner_audit.py" "$RD/seed1" --prefix bridge_i.udut. --band "$c" \
  --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --no-size --out "$OUT" "$@" > "$OUT.txt" 2>&1
echo "rc $?" >> "$OUT.txt"
