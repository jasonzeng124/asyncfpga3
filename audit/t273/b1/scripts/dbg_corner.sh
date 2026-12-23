#!/usr/bin/env bash
# dbg_corner.sh ROUTE_CA_DIR SPEC OUTDIR W_SUBSTR CORNER -- my instrumented copy (st_dbg = v2 stack + CA_DBG_W prints of
# each Ix leg's pin chain and close terms) at one corner: CORNER = 0.20 | 0.31 (rule bands, chains 0.20) | fastmin.
set -uo pipefail
CA=$1 SPEC=$2 OUT=$3 WS=$4 C=$5
XE=$(sed -n 's/^ENV=//p' "$SPEC"); export $XE; export CA_JOBS=1
unset NEXTPNR_ASYNC_GRAPH
GE=""; [ -n "${AUTO_GUARD_E:-}" ] && GE="--guard-lo ${AUTO_GUARD_E%,*} --guard-hi ${AUTO_GUARD_E#*,}"
if [ "$C" = fastmin ]; then CARG=(--fast-min); else CARG=(--band "$C" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20'); fi
mkdir -p "$OUT"; rm -f "$OUT/dbg_$C.txt"
CA_DBG_W="$WS" CA_DBG_OUT="$OUT/dbg_$C.txt" \
BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=${CA_FAST:-1} BD_RAM_GUARD_PS=${BD_RAM_GUARD_PS:-400} \
BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  python3 /tmp/bot/t273/b1/st_dbg/research/tools/corner_audit.py "$CA/seed1" --prefix bridge_i.udut. \
    "${CARG[@]}" $GE --no-size --out "$OUT/rule_$C" > "$OUT/ca_$C.txt" 2>&1
