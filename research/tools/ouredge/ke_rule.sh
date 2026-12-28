#!/bin/bash
# ke_rule.sh HWDIR XRAY_SDF SIZES OUT -- the sizing rule (research/tools/corner_audit.py, CA_SIZERULE=1, trim mode
# CA_TRIM=1) on one route as built and trimmed, at the board's MEASURED band with NO guard: the knife-edge proposal.
#   HWDIR     the route (its collatz_bench_gen_routed.json, trimmed: the rule reads the trimmed lines' entries)
#   XRAY_SDF  the route's prjxray SDF (lane2.sh's r/NAME/xray.sdf; trims change LUT INITs only, so it is the trimmed
#             route's too)
#   SIZES     the line lengths as the route stands (the flow's sizes with every trim applied)
#   OUT       corner_audit's --out; the proposal is OUT/sizes.vh, the short constraints OUT/negative_sized.tsv
# What differs from flow v16's rule() (research/tools/auto/auto_size.sh; the farm request suite13t_s5a_v16_*):
#   * ONE corner, the board's measured band (margin_gate.sh meas, research/tools/corner/measband.sh): LUT / wire and
#     the delay chains 0.2305, CARRY4 0.365, MUXF7/F8 (SELMUX2_1) 0.32, slice FF 0.40, RAMB18 0.30. The flow: two
#     corners (0.20, 0.31; chains 0.20) merged by the max, CARRY4 / F7 by CA_CELL_BAND=m36 (0.355-0.482), FF / RAMB at
#     SLOW_MAX (1.0). CA_CELL_BAND and CA_RAM_BAND unset here.
#   * every guard off: --guard-lo 1.0 --guard-hi 1.0 (rule E / J and cells/verify/skew.py + arb_fork.py GUARD_LO /
#     GUARD_HI: the flow 0.90 / 1.10 via AUTO_GUARD_E, skew.py's own 0.772 / 1.155), --a-frac 0 --a-min 0 (rule A /
#     A' / A'j: the flow max(0.03 t, 50 ps)), BD_RAM_GUARD_PS=0 (the flow 400; collatz has no RAM). --slack 0 (as the
#     flow).
#   * KE_TRIM= (empty: CA_TRIM unset) gives the rule's REBUILD proposal instead (a shortened line priced at its own mean
#     step, every line movable, LUT1 lines included): what a re-route at knife-edge sizes would ask for. Diagnosis only.
#   * CA_PAD_STALL_PS: as the flow (10). It only UNDOES a pad that bought < 10 ps (research/data/padstall/); it never
#     adds margin, so it is not a guard. KE_PAD_STALL= (empty) unsets it.
#   * kept as the flow: CA_SIZERULE=1 CA_FAST=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 BD_SKEW_STEER_SELF=1 BD_SKEW_MUXN=1
#     PYTHONHASHSEED=1 CA_BENCHCAP=1 (the bench's clocked capture of out0, CA_BENCHCAP_PS 19000 = two FCLK0 periods at
#     100 MHz less 1 ns: a property of the harness, which runs at 83.33 MHz on the board and in the GLS).
#   (The flow's race checks -- AUTO_RACE_Z 4.5, AUTO_RACE_KAPPA 0.13, AUTO_RACE_KEEP=1 -- and AUTO_TRIM_SCOPE=cycle are
#   trim-step policies in auto_size.sh, not rule knobs: ke_trim.sh applies none of them.)
set -uo pipefail
HW=$(readlink -f "$1"); XS=$(readlink -f "$2"); Z=$(readlink -f "$3"); OUT=$4
R=$(cd "$(dirname "$0")/../../.." && pwd); D=collatz_bench_gen
[ -n "${KE_D:-}" ] && D=$KE_D
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
C=$OUT/route/seed1; rm -rf "$OUT/route"; mkdir -p "$C/pnr"
ln -sf "$XS" "$C/pnr/soak_xray.sdf"; ln -sf "$HW/${D}_routed.json" "$C/pnr/soak_routed.json"; cp "$Z" "$C/pnr/sizes.vh"
unset CA_CELL_BAND CA_RAM_BAND CA_CHAIN_BAND_REL BD_SKEW_E_JOIN
B=${KE_BAND:-0.2305}
env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=0 BD_SKEW_STEER_SELF=1 \
    CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_TRIM=${KE_TRIM-1} CA_BENCHCAP=1 CA_JOBS=${CA_JOBS:-2} \
    ${KE_PAD_STALL-CA_PAD_STALL_PS=10} \
  python3 "$R/research/tools/corner_audit.py" "$C" --prefix bridge_i.udut. \
    --band "$B" --cell "${KE_CELL:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30}" \
    --inst-rx "\\.chain\\.g\\[\\d+\\]\\.u\$:${KE_CHAIN:-$B}" \
    --guard-lo "${KE_GLO:-1.0}" --guard-hi "${KE_GHI:-1.0}" --a-frac "${KE_AFRAC:-0}" --a-min "${KE_AMIN:-0}" \
    --out "$OUT/rule" > "$OUT/ca.txt" 2>&1
rc=$?
[ -f "$OUT/rule/sizes.vh" ] && [ -f "$OUT/rule/negative_sized.tsv" ] || { echo "ke_rule: FAILED rc=$rc (see $OUT/ca.txt)"; exit 1; }
echo "ke_rule: $(awk 'NR>1' "$OUT/rule/negative_sized.tsv" | wc -l) short row(s); $(grep -c 'was' "$OUT/rule/sizes.vh") line(s) moved"
