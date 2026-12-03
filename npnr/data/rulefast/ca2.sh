#!/usr/bin/env bash
# ca2.sh IN OUT BAND [WRAP...]: corner_audit as size_step.sh runs it (scratch/rp/run.sh's sizing env) on IN's prepared
# round (prep.sh), rule code from $CA_R; writes OUT/rule_BAND, OUT/ca_BAND.txt, and "BAND wall user sys" to OUT/time_BAND
I=$(cd "$1" && pwd); O=$2; c=$3; shift 3; mkdir -p "$O"; O=$(cd "$O" && pwd)
R=${CA_R:?CA_R: the rule checkout}; . ~/.venvs/afpga/bin/activate
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=${CA_JOBS:-1} \
  /usr/bin/time -f "$c %e %U %S" -o "$O/time_$c" "$@" python3 "$R/research/tools/corner_audit.py" "$I/ca/seed1" \
    --prefix bridge_i.udut. --band "$c" --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 \
    --out "$O/rule_$c" > "$O/ca_$c.txt" 2>&1
echo "$(basename "$O") $c rc $? $(cat "$O/time_$c")"
