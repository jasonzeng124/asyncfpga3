#!/usr/bin/env bash
# ca.sh O BAND [WRAP...]: corner_audit as size_step.sh runs it in scratch/rp/run.sh's sizing env (AUTO_GUARD_E=0.90,1.10,
# CA_CELL_BAND=m36, CA_PAD_STALL_PS=10, CA_BENCHCAP=1); rule code from $CA_R (default wt/res17s = claude/research's)
O=$1; c=$2; shift 2
R=${CA_R:-$HOME/dev2/proj/afpga-npnr/wt/res17s}; . ~/.venvs/afpga/bin/activate
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=${CA_JOBS:-1} \
  "$@" python3 "$R/research/tools/corner_audit.py" "$O/ca/seed1" --prefix bridge_i.udut. \
    --band "$c" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$O/rule_$c" > "$O/ca_$c.txt" 2>&1
