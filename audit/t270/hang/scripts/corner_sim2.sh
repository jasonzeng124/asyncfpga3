#!/usr/bin/env bash
# corner_sim.sh R W MODE TAG VEC FCLK_PS TBATCH_NS [EXTRA_V...] -- compile + run one variant in W/TAG:
# MODE split = gsplit.py's netlist_split.v (as fullstack_bands.sh / p_corner.sh), whole = netlist_baked.v (whole_dump.sh).
set -uo pipefail
R=$1; W=$(cd "$2" && pwd); MODE=$3; T=$4; VEC=$(readlink -f "$5"); F=$6; TB=$7; shift 7
G=$R/cells/gls; O=$W/$T; mkdir -p "$O"; cd "$W"
if [ "$MODE" = split ]; then
  GP=${GSPLIT_PERIOD:-12000}; NL=netlist_split_$GP.v
  [ "$GP" = 12000 ] && [ -f netlist_split.v ] && NL=netlist_split.v
  [ -f $NL ] || GSPLIT_PERIOD=$GP python3 "$G/ps/gsplit.py" "$W" "$W/hw_routed.json" $NL keep.v > gsplit_$GP.log 2>&1
else NL=netlist_baked.v; fi
EXV=""; for v in "$@"; do EXV="$EXV $(readlink -f "$v")"; done
# shellcheck disable=SC2086
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$G" -I. -o "$O/run.vvp" "$G/ps/tb_ps.v" $NL "$G/prims.v" \
    "$G/ps/ps7_bench.v" keep.v $EXV 2>&1 | grep -v 'procedural continuous' > "$O/compile.log" || true
cd "$O"
/usr/bin/time -f "wall %e s, maxrss %M KB" vvp run.vvp +FCLK_PS=$F +MODE=1 +NRUNS=2 +VECFILE="$VEC" +TBATCH=$TB +TEND=2000000000 \
    ${SIM_PLUSARGS:-} > run.log 2>&1
rm -f run.vvp
grep BENCHRES run.log | sed 's/sig=[0-9a-f]* //' | cut -c1-330
tail -1 run.log
