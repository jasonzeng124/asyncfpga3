#!/usr/bin/env bash
# settle.sh BUILD_DIR OUT PERIOD_PS VECDIR... -- diagnosis (no verdict): gen_ffmon.py's monitor compiled into the GLS
# image exactly as gls_build.sh compiles run_baked.vvp, run once per VECDIR (BUILD_DIR itself or a vecset.sh dir) at
# PERIOD_PS, then sta_vs_seen.py: per capture pin, dyn_sta.py's static requirement at the measured band against the
# longest path the runs' data sensitized (latest pin change after the flop's CK rise + setup). Writes OUT/{ffmon.v,
# ffmon.names, run_mon.vvp, <vecdir name>_p<ps>.log, sta_vs_seen.txt}.
set -euo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd); P=$3; shift 3
R=$(cd "$(dirname "$0")/../../.." && pwd); G=$R/cells/gls; D=$R/research/tools/dynsil
python3 "$D/gen_ffmon.py" "$B/gls" "$B/route/dynsil_top_routed.json" "$O/ffmon.v" "$O/ffmon.names"
( cd "$B/gls" && "$R/research/tools/compile_slot.sh" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. \
    -o "$O/run_mon.vvp" "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$B/host/dynsil_ps7.v" "$O/ffmon.v" 2>&1 \
    | grep -v 'procedural continuous' || true )
logs=()
for V in "$@"; do
  V=$(cd "$V" && pwd); n=$(basename "$V")
  ( cd "$B/gls" && vvp -n "$O/run_mon.vvp" +FCLK_PS="$P" +NWORDS="$(cat "$V/nwords")" +VECFILE="$V/vec.hex" +TCALL=1600 \
      +TEND=2000000 > "$O/${n}_p$P.log" 2>&1 ) &
  logs+=("$O/${n}_p$P.log")
done
wait
for L in "${logs[@]}"; do grep -h DYNSUMMARY "$L"; done
python3 "$D/sta_vs_seen.py" "$B/gls/xray.sdf" "$O/ffmon.names" "${logs[@]}" > "$O/sta_vs_seen.txt"
cat "$O/sta_vs_seen.txt"
