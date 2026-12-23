#!/usr/bin/env bash
# offline7.sh NAME BIN SPEC A_SIZER [THREADS] -- M7: data/m5/offline.sh (rulec_round, the in-process round outside
# nextpnr, on a finished run's rounds in order) into runs/m7/off/NAME with the rulec_round binary BIN, then
# cmp_round.py against A_SIZER (offline.sh's last step).  OFFLINE_ARGS passes through.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; N=$1; B=$(readlink -f "$2"); SPEC=$3; A=$4; TH=${5:-1}
mkdir -p $D/runs/m7/off
BIN=$B $D/scratch/m5/offline.sh "$SPEC" "$A" "$D/runs/m7/off/$N" "$TH" > "$D/runs/m7/off/$N.out" 2>&1
tail -1 "$D/runs/m7/off/$N.out"
