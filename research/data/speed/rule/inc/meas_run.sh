#!/bin/bash
# meas_run.sh TREE ROUNDDIR BAND OUT [PREVOUT] -- rule_run.sh's corner_audit invocation (flow v30 env) on ROUNDDIR, with
# rule_inc's measurement hooks (CA_INC_MEAS=OUT/meas_BAND, CA_INC_PREV=PREVOUT/meas_BAND), stopped after the base run
# (CA_INC_BASEONLY=1) unless MEAS_FULL=1.  TREE must hold the measurement build (inc_meas.py).
set -uo pipefail
T=$(cd "$1" && pwd); RD=$(cd "$2" && pwd); B=$3; O=$4; PO=${5:-}
mkdir -p "$O/in/seed1/pnr"; O=$(cd "$O" && pwd)
ln -sf "$RD/xray.sdf" "$O/in/seed1/pnr/soak_xray.sdf"; ln -sf "$RD/routed.json" "$O/in/seed1/pnr/soak_routed.json"
cp "$RD/sizes.vh" "$O/in/seed1/pnr/sizes.vh"
rm -rf "$O/rule_$B" "$O/meas_$B"
BO=1; [ "${MEAS_FULL:-0}" = 1 ] && BO=
env TMPDIR=${TMPDIR:-/tmp} CA_INC_MEAS="$O/meas_$B" CA_INC_PREV="${PO:+$PO/meas_$B}" CA_INC_BASEONLY=$BO \
  BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
  CA_PAD_STALL_PS=10 CA_JOBS=${CA_JOBS:-1} JOBS=1 \
  /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$O/time_$B.txt" \
  python3 "$T/research/tools/corner_audit.py" "$O/in/seed1" --prefix bridge_i.udut. --band "$B" \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$O/rule_$B" > "$O/stdout_$B.txt" 2>&1 < /dev/null
