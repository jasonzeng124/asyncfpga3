#!/usr/bin/env bash
# run_rule.sh TREE ROUTE_CA_DIR SPEC OUTDIR [corners] -- auto_size.sh rule()'s corner_audit call with rejudge_rule.sh's
# --no-size and the spec's ENV exported (as rejudge_rule.sh does); CA_JOBS forced to 1. Auditor helper b1 (T273).
set -uo pipefail
TREE=$1 CA=$2 SPEC=$3 OUT=$4; CORNERS=${5:-0.20 0.31}
XE=$(sed -n 's/^ENV=//p' "$SPEC"); export $XE; export CA_JOBS=1
unset NEXTPNR_ASYNC_GRAPH
GE=""; [ -n "${AUTO_GUARD_E:-}" ] && GE="--guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,}"
mkdir -p "$OUT"
for c in $CORNERS; do
  BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
  PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=${CA_FAST:-1} BD_RAM_GUARD_PS=${BD_RAM_GUARD_PS:-400} \
  BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    python3 "$TREE/research/tools/corner_audit.py" "$CA/seed1" --prefix bridge_i.udut. \
      --band "$c" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' $GE --no-size --out "$OUT/rule_$c" > "$OUT/ca_$c.txt" 2>&1 &
done; wait
