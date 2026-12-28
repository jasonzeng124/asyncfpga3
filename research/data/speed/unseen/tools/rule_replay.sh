#!/bin/bash
# rule_replay.sh TREE ROUNDDIR BAND OUT [SHIM] -- corner_audit.py as size_step.sh runs it in flow v30 (env from size_step.sh
# + u8b_v30.sh's export line: CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 AUTO_GUARD_E=0.90,1.10, CA_JOBS=2) on
# ROUNDDIR's xray.sdf / routed.json / sizes.vh. SHIM: an LD_PRELOAD logger (log OUT/ev_BAND.log). Adapted from
# /tmp/bot/speed/rule/rule_run.sh. Writes OUT/rule_BAND/, OUT/stdout_BAND.txt, OUT/time_BAND.txt.
set -uo pipefail
T=$(cd "$1" && pwd); RD=$(cd "$2" && pwd); B=$3; O=$4; SH=${5:-}
mkdir -p "$O/in/seed1/pnr"; O=$(cd "$O" && pwd)
ln -sf "$RD/xray.sdf" "$O/in/seed1/pnr/soak_xray.sdf"; ln -sf "$RD/routed.json" "$O/in/seed1/pnr/soak_routed.json"
cp "$RD/sizes.vh" "$O/in/seed1/pnr/sizes.vh"
rm -rf "$O/rule_$B" "$O/ev_$B.log"
PRE=(); [ -n "$SH" ] && PRE=(PROCLOG_FILE="$O/ev_$B.log" LD_PRELOAD="$SH")
env "${PRE[@]}" BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 \
  BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
  CA_PAD_STALL_PS=10 CA_JOBS=${CA_JOBS:-2} JOBS=2 TMPDIR=/tmp/bot/tmp \
  /usr/bin/time -f "wall %e user %U sys %S maxrss_kb %M" -o "$O/time_$B.txt" \
  python3 "$T/research/tools/corner_audit.py" "$O/in/seed1" --prefix bridge_i.udut. --band "$B" \
    --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$O/rule_$B" > "$O/stdout_$B.txt" 2>&1 < /dev/null
