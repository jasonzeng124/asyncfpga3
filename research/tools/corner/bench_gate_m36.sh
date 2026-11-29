#!/usr/bin/env bash
# bench_gate_m36.sh HWDIR DESIGN WORK VECFILE EXPFILE K -- one draw of the delay model with board item 36's CARRY4 /
# MUXF7 band ("m36"), run through research/tools/eventgraph/bench_gate.sh's own `env` column (the caller's GLS_* bands),
# so that research/tools/eventgraph stays byte-identical while flows that key their resume memos on its git tree are
# in flight (auto_size.sh / suite_one.sh AUTO_CKPT; 2026-11-29).  Fold it into bench_gate.sh's draw:K as an option once
# they are done.
#
# The draw: chains XC, rest XR and the FF / RAMB band XK exactly as bench_gate.sh draw:K draws them (random.Random(7919 K
# + 17): XC, XR uniform [0.20, 0.31], XK uniform [0.20, 1.0], rounded to 4 decimals; setting M scatter: region 0.02, wire
# 0.126, wire mode, seed K).  CARRY4 and MUXF7/F8 from the board (BOARD-QUEUE item 36, claude/board
# results/2026-11-29-item36-carry: CARRY4 y 0.37 / 0.36 +- 0.01, MUXF7 0.32 +- 0.01, measured with the LUT-only rings
# at x 0.233 / 0.228 that night): the measured point (x0 0.2305, CARRY4 0.365, F7 0.32) carried to the draw's own
# operating point by one delay scale s = D(XR) / D(x0) of a ring (rho = FAST_MIN / SLOW_MAX 0.314, the rho that maps
# August's ring band 0.288 to x0 at the measured 0.9229), applied to each class at its own rho (CARRY4 0.30, F7 0.296:
# the arcs' FAST_MIN / SLOW_MAX on collatz s1's prjxray SDF), then +- 0.025 uniform (the next two numbers of the same
# stream).  Over XR 0.20-0.31: CARRY4 0.305-0.482, F7 0.262-0.431.  research/tools/draw_sdf.py --model m36 writes the
# same draw as an SDF for the static rules.
# Writes WORK/draw_K.txt (bench_gate.sh's line plus "model m36 carry Y f7f8 Z") and runs in WORK/env (bench_gate.sh's
# directory for the env column); prints bench_gate.sh's verdict line.
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); VEC=$(readlink -f "$4"); EXP=$(readlink -f "$5"); K=$6
R=$(cd "$(dirname "$0")/../../.." && pwd)
read -r XC XR XK YC YF <<< "$(python3 -c "
import random; r=random.Random(7919*$K+17); a=r.uniform(.20,.31); b=r.uniform(.20,.31); u=r.random(); vc=r.random(); vf=r.random()
xc, xr, xk = (float('%.4f' % v) for v in (a, b, 0.20 + u * 0.80))
s = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2305)
yc = (s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + (vc - 0.5) * 0.05
yf = (s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + (vf - 0.5) * 0.05
print('%.4f %.4f %.4f %.4f %.4f' % (xc, xr, xk, yc, yf))")"
echo "draw $K chains $XC rest $XR carry/f7f8/ff $XK region 0.02 wire 0.126 seed $K model m36 carry $YC f7f8 $YF" > "$W/draw_$K.txt"
python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$XC" "$W/chains_$K.band" > /dev/null
export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$YC,SELMUX2_1=$YF,SLICE_FFX=$XK,RAMB18E1_RAMB18E1=$XK \
       GLS_SDF_BAND_INST=@$W/chains_$K.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K
"$R/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$W" "$VEC" "$EXP" env
