#!/usr/bin/env bash
# bench_gate_m50.sh HWDIR DESIGN WORK VECFILE EXPFILE K -- one draw of the delay model with every cell class the board
# has measured at its measured band ("m50"), and the draws of one route spread over each band by strata.
#
# What the board said (claude/board, 2026-11-29):
#   item 36 (night): CARRY4 y 0.37 / 0.36, MUXF7 0.32, LUT-only rings x 0.233 / 0.228   (as bench_gate_m36.sh)
#   item 48 (evening): a kernel's loop did not move with the ring route; simulated at the measured band it matches
#     the board (93.61 vs 93.2 ns): chains and logic share one band within a session      (as bench_gate_m36s.sh)
#   item 50 (evening): RAMB18 CLK -> DO (write-first) y 0.30 +- 0.01 on both routes, slice FF C -> Q y 0.36 / 0.46
#     +- 0.04, LUT-only rings x 0.229 / 0.228 (x0 = 0.2285)
# The draw:
#   rest XR in [0.20, 0.31]; chains XC = XR + d, d uniform [-0.02, 0.02] (m36s); CARRY4 / F7 m36's point carried to
#   XR, +- 0.025;
#   RAMB18 y0 in [0.25, 0.35] and slice FF y0 in [0.30, 0.52] at x0 (item 50's value +- its spread and the routes'
#   difference), carried to XR by one die-wide delay scale s = (0.314 + 0.686 XR) / (0.314 + 0.686 x0) (the ring's
#   rho, as m36) at each class's own rho (RAMB CLK -> DO 585 / 2454 = 0.238, FF C -> Q 102 / 322 = 0.317).
# STRATA (claude/audit T206: suite_one.sh's K = 10000 + 100 SEED + j has no kernel term, so every kernel's route of one
# seed was judged at the same four points, and FF / RAMB never fell in the band's fast part): j = K mod 100 (1..4)
# takes, for each of XR, RAMB and FF, its own quarter of that band, in an order shuffled per (DESIGN, seed) -- a Latin
# hypercube over a route's four draws; the point inside the quarter and d / the carry spreads come from a stream
# seeded by (DESIGN, K). A fifth draw and beyond repeat the quarters in the same order. Scatter: setting M as
# draw:K (region 0.02, wire 0.126, wire mode, seed K).
# Writes WORK/draw_K.txt (bench_gate.sh's fields + "model m50 carry .. f7f8 .. ram .. ff .. strata ..") and runs in
# WORK/env (bench_gate.sh's env column); prints bench_gate.sh's verdict line.  New file (2026-11-29 evening): the
# m36 / m36s files and every memo key that holds their git ids are unchanged.
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); VEC=$(readlink -f "$4"); EXP=$(readlink -f "$5"); K=$6
R=$(cd "$(dirname "$0")/../../.." && pwd)
read -r XC XR YC YF YR YFF ST <<< "$(python3 - "$D" "$K" <<'PY'
import random, sys, zlib
D, K = sys.argv[1], int(sys.argv[2])
j, seed = K % 100, K // 100
route = random.Random(zlib.crc32(("%s/%d" % (D, seed)).encode()))
perms = [route.sample(range(4), 4) for _ in range(3)]          # XR, RAMB, FF quarters over j = 1..4
q = [p[(j - 1) % 4] for p in perms]
r = random.Random(zlib.crc32(("%s/%d/draw" % (D, K)).encode()))
def strat(lo, hi, k):
    return lo + (hi - lo) * (k + r.random()) / 4.0
xr = strat(0.20, 0.31, q[0])
xc = max(0.0, xr + r.uniform(-0.02, 0.02))
s36 = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2305)          # item 36's night
yc = (s36 * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + r.uniform(-0.025, 0.025)
yf = (s36 * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + r.uniform(-0.025, 0.025)
s50 = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2285)          # item 50's session
def carry(y0, rho):
    return max(0.0, (s50 * (rho + y0 * (1 - rho)) - rho) / (1 - rho))
yr = carry(strat(0.25, 0.35, q[1]), 585.0 / 2454.0)
yff = carry(strat(0.30, 0.52, q[2]), 102.0 / 322.0)
print("%.4f %.4f %.4f %.4f %.4f %.4f %d/%d/%d" % (xc, xr, yc, yf, yr, yff, q[0], q[1], q[2]))
PY
)"
echo "draw $K chains $XC rest $XR carry/f7f8/ff $YFF region 0.02 wire 0.126 seed $K model m50 carry $YC f7f8 $YF ram $YR ff $YFF strata $ST" > "$W/draw_$K.txt"
python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$XC" "$W/chains_$K.band" > /dev/null
export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$YC,SELMUX2_1=$YF,SLICE_FFX=$YFF,RAMB18E1_RAMB18E1=$YR \
       GLS_SDF_BAND_INST=@$W/chains_$K.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K
"$R/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$W" "$VEC" "$EXP" env
