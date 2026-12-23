#!/usr/bin/env bash
# run_rule.sh ROUTE_DIR SPEC_REL OUTDIR CPU [corners] -- auditor c4: HEAD's (v34) auto_size.sh rule() call, one corner
# per call: signoff_size.py ROUTE/seed1 --corner slow|fast --prefix bridge_i.udut., with the spec's ENV exported (as
# rejudge does) and rule()'s inline knobs (auto_size.sh:185-190).
set -uo pipefail
CA=$1; SPEC=/tmp/bot/t274/c4/rs/$2; OUT=$3; CPU=$4; CORNERS=${5:-slow fast}; R=/tmp/bot/t274/c4/rs
XE=$(sed -n 's/^ENV=//p' "$SPEC"); export $XE; export TMPDIR=/tmp/bot/t274/c4/tmp
unset NEXTPNR_ASYNC_GRAPH AUTO_GUARD_E
mkdir -p "$OUT"
for c in $CORNERS; do
  BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
  PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=1 \
  BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    taskset -c $CPU python3 "$R/research/tools/signoff_size.py" "$CA/seed1" --corner "$c" --prefix bridge_i.udut. \
      --out "$OUT/rule_$c" > "$OUT/ca_$c.txt" 2>&1
  echo "rc $?" > "$OUT/ca_$c.rc"
done
