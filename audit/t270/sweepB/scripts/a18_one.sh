#!/usr/bin/env bash
# a18_one.sh KERNEL SEED TAG NEXTPNR_BIN -- build Dynamatic's route of KERNEL (rolled input, $SHARED/dyn38/front/K) with
# research's build38.sh and the given nextpnr binary, then prjxray SDF (xray_delay.py, as gls38.sh) and dyn_sta.py at the
# measured band and at SLOW_MAX. Writes only under /tmp/bot/t270/sweepB/a18test/.
set -uo pipefail
K=$1; S=$2; T=$3; NB=$4
R=/tmp/bot/t270/research; SH=/orcd/scratch/orcd/012/zjason/afpga/shared
W=/tmp/bot/t270/sweepB/a18test/${K}_s${S}_$T; rm -rf "$W"; mkdir -p "$W"
export PYTHONDONTWRITEBYTECODE=1 BD_TOOLCHAIN_LOG=$W/toolchain.log TMPDIR=/tmp/bot/t270/sweepB/a18test/tmp
export NEXTPNR=$NB
t0=$(date +%s)
timeout 5400 bash "$R/research/tools/dyn38/build38.sh" "$SH/dyn38/front/$K" "$K" "$W/b" "$S" > "$W/build.log" 2>&1 || { echo "$K s$S $T BUILD-FAILED $(tail -2 $W/build.log | tr '\n' ' ')"; exit 0; }
TC=$HOME/dev2/lib/fpgatoolchain; export PYTHONPATH=$TC/openxc7-src/prjxray
O=$W/b/route; mkdir -p "$W/g"
python3 "$R/research/tools/dynsil/sanitize_names.py" "$O/dynsil_top_routed.json" "$O/dynsil_top.sdf" "$W/g/san_routed.json" "$W/g/san.sdf" > /dev/null
timeout 3600 python3 "$R/cells/gls/fid/xray_delay.py" --routed "$W/g/san_routed.json" --sdf "$W/g/san.sdf" --out "$W/g/xray.sdf" > "$W/g/xray.log" 2>&1
meas=$(python3 "$R/research/tools/suite/dyn_sta.py" "$W/g/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 --paths 0 | head -1)
smax=$(python3 "$R/research/tools/suite/dyn_sta.py" "$W/g/xray.sdf" --band 1.0 --paths 0 | head -1)
np=$(python3 "$R/research/tools/suite/dyn_sta.py" "$O/dynsil_top.sdf" --band 1.0 --paths 0 | head -1)
echo "$K s$S $T | $(tail -1 $O/route.txt) | meas: $meas | smax: $smax | nextpnr-sdf: $np | wall $(( $(date +%s) - t0 )) s"
