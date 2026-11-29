#!/usr/bin/env bash
# bench_gate_m36s.sh HWDIR DESIGN WORK VECFILE EXPFILE K -- one draw of the m36 delay model (research/tools/corner/
# bench_gate_m36.sh: CARRY4 / MUXF7 from board item 36) with the delay chains in the SAME band as the rest of the die
# ("s": one session), for a sizing rule that assumes it (research/tools/corner_sdf.py CA_CHAIN_BAND_REL).
#
# Why a separate model (research/JOURNAL.md 2026-11-29 05:36): draw:K and m36 take the chains and "the rest" (LUT logic,
# routing) from two INDEPENDENT bands over [0.20, 0.31], because in August the 128 rings sat at 0.288 and the kernels
# at 0.211-0.227. If that gap was the two sessions (the rings 2026-08-23 evening, the kernels the next day) and not the
# circuits, one die in one session puts its LUT chains and its LUT logic at one band: on 2026-11-29 the August ring
# route sat at 0.2306 and item 36's LUT-only rings at 0.233 / 0.228, within 0.005 of each other. BOARD-QUEUE item 48 is
# the test (a kernel re-run beside the ring route); THIS MODEL IS FOR AFTER IT SAYS SO, not before.
#
# The draw: the rest XR, the FF / RAMB band XK and the CARRY4 / F7 points exactly as bench_gate_m36.sh draws them for
# the same K (the same random stream), and the chains XC = XR + d, d uniform in [-0.02, +0.02] (the fifth number of a
# second stream, so XR / XK / carry / F7 equal m36's draw K and only the chains move): a same-session split four times
# the 2026-11-29 spread. Writes WORK/draw_K.txt ("model m36s ..."), runs in WORK/env, prints bench_gate.sh's verdict.
set -euo pipefail
HW=$(cd "$1" && pwd); D=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); VEC=$(readlink -f "$4"); EXP=$(readlink -f "$5"); K=$6
R=$(cd "$(dirname "$0")/../../.." && pwd)
read -r XC XR XK YC YF <<< "$(python3 -c "
import random; r=random.Random(7919*$K+17); a=r.uniform(.20,.31); b=r.uniform(.20,.31); u=r.random(); vc=r.random(); vf=r.random()
xr, xk = (float('%.4f' % v) for v in (b, 0.20 + u * 0.80))
d = random.Random(104729*$K+31).uniform(-0.02, 0.02)
xc = float('%.4f' % max(0.0, xr + d))
s = (0.314 + 0.686 * xr) / (0.314 + 0.686 * 0.2305)
yc = (s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70 + (vc - 0.5) * 0.05
yf = (s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704 + (vf - 0.5) * 0.05
print('%.4f %.4f %.4f %.4f %.4f' % (xc, xr, xk, yc, yf))")"
echo "draw $K chains $XC rest $XR carry/f7f8/ff $XK region 0.02 wire 0.126 seed $K model m36s carry $YC f7f8 $YF" > "$W/draw_$K.txt"
python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$XC" "$W/chains_$K.band" > /dev/null
export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$YC,SELMUX2_1=$YF,SLICE_FFX=$XK,RAMB18E1_RAMB18E1=$XK \
       GLS_SDF_BAND_INST=@$W/chains_$K.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K
"$R/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$W" "$VEC" "$EXP" env
