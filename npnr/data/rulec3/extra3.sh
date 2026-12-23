#!/bin/bash
# extra3.sh SRC_ROUTE_DIR OUT BIN -- one route outside the countloop corpus (a RAM route, other kernels): routed.json +
# nextpnr's SDF (out.sdf) -> xray_delay.py and corner_sdf.py at both bands as size_step.sh / corner_audit.py do (m36),
# then the Python reference (ref3_run.py: corner_audit.worker itself, flow environment) and rulec (full precision and
# --py-round), compared by compare3.py.  If OUT/rule_B/soak.sdf exists already (memroute.sh's), it is reused.
set -u
IN=$(cd "$1" && pwd); mkdir -p "$2"; OUT=$(cd "$2" && pwd); BIN=$3
N=~/dev2/proj/afpga-npnr; SRC=${RULEC_SRC:-$N/runs/rulec3/src}; tc=$HOME/dev2/lib/fpgatoolchain
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
if [ ! -f "$OUT/rule_0.31/soak.sdf" ]; then
  cp "$IN/routed.json" "$OUT/routed.json"; cp "$IN/out.sdf" "$OUT/nextpnr.sdf"
  PYTHONPATH=$tc/openxc7-src/prjxray nice -n 10 python3 "$SRC/cells/gls/fid/xray_delay.py" --routed "$OUT/routed.json" \
    --sdf "$OUT/nextpnr.sdf" --out "$OUT/xray.sdf" --arcs "$OUT/arcs.tsv" > "$OUT/xray.log" 2>&1 || { echo xray_delay FAILED; exit 1; }
  for b in 0.20 0.31; do
    d=$OUT/rule_$b; mkdir -p "$d"; ln -sf "$OUT/routed.json" "$d/soak_routed.json"
    CA_CELL_BAND=m36 nice -n 10 python3 "$SRC/research/tools/corner_sdf.py" "$OUT/xray.sdf" "$OUT/routed.json" "$d/soak.sdf" \
      --band $b --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' > "$d/corner_sdf.log" 2>&1 || { echo corner_sdf FAILED; exit 1; }
  done
fi
for b in 0.20 0.31; do
  d=$OUT/rule_$b
  /usr/bin/time -f "ref3 wall %e s cpu %U+%S s maxrss %M kB" env -u CA_FAST -u BD_SKEW_E_JOIN PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_MUXN=1 \
    BD_SKEW_STEER_SELF=1 BD_SKEW_AND_JOIN=1 CA_JOINAWARE=1 CA_SIZERULE=1 CA_BENCHCAP=1 \
    nice -n 10 python3 "$N/scratch/rulec3/ref3_run.py" "$SRC" "$d" "$d/ref3.json" 2> "$d/ref3.err"
  tail -2 "$d/ref3.err"
  for v in "" "--py-round"; do
    /usr/bin/time -f "rulec wall %e s cpu %U+%S s maxrss %M kB" nice -n 10 "$BIN" --sdf "$d/soak.sdf" \
      --json "$OUT/routed.json" --rows "$d/rulec3$v.tsv" $v 2> "$d/rulec3$v.err"
    grep '^time\|^levels\|^m3\|^rows\|^rulec wall' "$d/rulec3$v.err"
    python3 "$N/scratch/rulec3/compare3.py" "$SRC" "$d/ref3.json" "$d/rulec3$v.tsv" | cut -c1-600 | head -30
  done
done
