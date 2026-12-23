#!/bin/bash
# run_ca.sh WT ROUTED_JSON XRAY_SDF SIZES OUT BAND [--no-size] -- corner_audit.py as auto_size.sh's rule() runs it in flow
# v30 (the spec ENV's CA_ / BD_ knobs, CA_TRIM=1 as in the trim steps, chains at 0.20, AUTO_GUARD_E 0.90 / 1.10), on one
# xray SDF at one band. OUT/report.txt, lines.tsv.
WT=$1; J=$2; X=$3; Z=$4; O=$5; B=$6; shift 6
mkdir -p "$O/seed1/pnr"; ln -sf "$X" "$O/seed1/pnr/soak_xray.sdf"; ln -sf "$J" "$O/seed1/pnr/soak_routed.json"; cp "$Z" "$O/seed1/pnr/sizes.vh"
cd "$WT"
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_TRIM=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 BD_SKEW_GATE_LAPS_OFF=1 \
CA_PAD_STALL_PS=10 CA_JOBS=1 \
  timeout 3000 python3 research/tools/corner_audit.py "$O/seed1" --prefix bridge_i.udut. --band "$B" \
  --inst-rx "\.chain\.g\[\d+\]\.u$:${CH:-0.20}" --guard-lo 0.90 --guard-hi 1.10 --out "$O/rule_$B" "$@" > "$O/ca_$B.txt" 2>&1
echo "exit $? $O/rule_$B"
