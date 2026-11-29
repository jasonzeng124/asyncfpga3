#!/usr/bin/env bash
# dieshift.sh HWDIR KERNEL WORK [POINTS...] -- does a route's margin survive the die moving outside the draws' range?
# (owner, 2026-11-29: the August ring route ran 7.7 % faster that night than in August, "a margin has to survive at
# least that much".)  The draws (bench_gate.sh draw:K) put chains and the rest each in [0.20, 0.31]; a uniform die shift
# of 7.7 % moves a ring's band by ~0.057 (rho 0.314: 0.288 -> 0.2305).  Each POINT is one full-stack gate run
# (bench_gate.sh env: decoded bits, prjxray SDF, fid, the kernel's gate vectors, answers from the C oracle, runt monitor
# on) with every LUT / routing / chain arc at band X, CARRY4 and MUXF7/F8 carried to X from board item 36's point as
# research/tools/corner/bench_gate_m36.sh carries them (no +- spread: the centre), slice FF and RAMB18 at X, and setting
# M's within-die scatter (region 0.02, wire 0.126) with seed SD.  POINT = X:SD (default: 0.15:1 0.15:2 0.40:1 0.40:2).
# 0.15 is a die 7.7 % faster than the draws' bottom end (0.20) and below tonight's kernels (x ~0.17 if a kernel moved
# with the rings); 0.40 is ~10 % slower than their top (0.31).
# Writes WORK/X_SD/{run.log, verdict.txt}; prints one line per point: "X SD carry Y f7 Z :: <bench_gate verdict>".
set -uo pipefail
HW=$(cd "$1" && pwd); K=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); shift 3
PTS=("$@"); [ ${#PTS[@]} -gt 0 ] || PTS=(0.15:1 0.15:2 0.40:1 0.40:2)
R=$(cd "$(dirname "$0")/../../.." && pwd); D=${K}_bench_gen
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
[ -f "$W/exp.txt" ] || ( cd "$R" && $OC < "$V" ) > "$W/exp.txt" 2> "$W/oracle.err" || { echo "dieshift: oracle failed"; exit 2; }
[ "$(grep -c . "$W/exp.txt")" = "$(grep -c . "$R/$V")" ] || { echo "dieshift: oracle line count"; exit 2; }
for p in "${PTS[@]}"; do
  X=${p%%:*}; SD=${p#*:}; P=$W/${X}_$SD; mkdir -p "$P"
  read -r YC YF <<< "$(python3 -c "
s = (0.314 + 0.686 * $X) / (0.314 + 0.686 * 0.2305)
print('%.4f %.4f' % ((s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70, (s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704))")"
  python3 "$R/research/tools/band_inst_list.py" "$HW/${D}_routed.json" '\.chain\.g\[\d+\]\.u$' "$X" "$P/chains.band" > /dev/null
  ( export GLS_SDF_FIELD=band GLS_SDF_BAND=$X GLS_SDF_BAND_CELL=CARRY4=$YC,SELMUX2_1=$YF,SLICE_FFX=$X,RAMB18E1_RAMB18E1=$X \
           GLS_SDF_BAND_INST=@$P/chains.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire \
           GLS_SCATTER_SEED=$SD GATE_RUNTS=1
    "$R/research/tools/eventgraph/bench_gate.sh" "$HW" "$D" "$P" "$R/$V" "$W/exp.txt" env ) > "$P/gate.out" 2>&1 &
done
wait
for p in "${PTS[@]}"; do
  X=${p%%:*}; SD=${p#*:}
  read -r YC YF <<< "$(python3 -c "
s = (0.314 + 0.686 * $X) / (0.314 + 0.686 * 0.2305)
print('%.4f %.4f' % ((s * (0.30 + 0.365 * 0.70) - 0.30) / 0.70, (s * (0.296 + 0.32 * 0.704) - 0.296) / 0.704))")"
  echo "$K x $X seed $SD carry $YC f7 $YF :: $(tail -1 "$W/${X}_$SD/gate.out")" | tee "$W/${X}_$SD/verdict.txt"
done
