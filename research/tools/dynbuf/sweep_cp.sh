#!/usr/bin/env bash
# sweep_cp.sh K FIXROOT RUNS "ALGOS" "CPS" -- front_milp.sh for every (algorithm, target CP), one at a time, into
# RUNS/K/<algo>_<cp>/, with RUNS/K/freq_vec.csv (mkfreq.py) as the profile. Appends one line per run to
# RUNS/K/sweep.txt (front_milp.sh's line: buffers, cycles_sum, dyn_vsim, MILP wall time, hw.mlir md5).
set -uo pipefail
K=$1; FR=$2; RU=$3; ALGOS=$4; CPS=$5
H=$(cd "$(dirname "$0")" && pwd)
for A in $ALGOS; do for CP in $CPS; do
  D=$RU/$K/${A}_$CP
  if [ -f "$D/line.txt" ]; then cat "$D/line.txt"; continue; fi
  mkdir -p "$D"
  MILP_TIMEOUT=${MILP_TIMEOUT:-300} bash "$H/front_milp.sh" "$K" "$FR" "$D" "$A" "$CP" "$RU/$K/freq_vec.csv" > "$D/line.txt" 2>&1
  cat "$D/line.txt" | tee -a "$RU/$K/sweep.txt"
done; done
