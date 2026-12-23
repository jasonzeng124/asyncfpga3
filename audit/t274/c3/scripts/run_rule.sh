#!/usr/bin/env bash
# run_rule.sh TREE CA_DIR SPEC_REL CPU [corners] -- auditor helper c3 (T274): auto_size.sh rule()'s v34 call
# (signoff_size.py per corner, same env knobs, spec ENV exported, CA_JOBS=1), one corner after the other on CPU.
set -uo pipefail
TREE=$1 CA=$2 SP=$3 CPU=$4; CORNERS=${5:-slow fast}
XE=$(sed -n 's/^ENV=//p' "/tmp/bot/t274/c3/rs/$SP"); export $XE; export CA_JOBS=1
unset NEXTPNR_ASYNC_GRAPH AUTO_GUARD_E
for c in $CORNERS; do
  BD_SKEW_MUXN=${BD_SKEW_MUXN-1} BD_SKEW_E_JOIN=${BD_SKEW_E_JOIN:-} BD_SKEW_E_JOIN_DEPTH=${BD_SKEW_E_JOIN_DEPTH:-1} \
  PYTHONHASHSEED=${PYTHONHASHSEED:-1} CA_FAST=1 \
  BD_SKEW_STEER_SELF=${BD_SKEW_STEER_SELF:-1} CA_JOINAWARE=${CA_JOINAWARE:-1} BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
    taskset -c $CPU python3 "$TREE/research/tools/signoff_size.py" "$CA/seed1" --corner "$c" --prefix bridge_i.udut. \
      --out "$CA/rule_$c" > "$CA/ca_$c.txt" 2>&1
  echo "$(date -u +%H:%M:%S) $CA $c rc $?"
done
