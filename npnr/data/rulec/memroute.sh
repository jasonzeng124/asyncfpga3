#!/bin/bash
# memroute.sh SRC_ROUTE_DIR OUT -- a RAM route for rules B / C (the countloop corpus has no RAM): copy routed.json +
# nextpnr's SDF (out.sdf), run xray_delay.py and corner_sdf.py at both bands as size_step.sh / corner_audit.py do,
# then the Python reference (ref_run.py) and rulec, and compare.
set -u
IN=$(cd "$1" && pwd); mkdir -p "$2"; OUT=$(cd "$2" && pwd)
N=~/dev2/proj/afpga-npnr; SRC=${RULEC_SRC:-$N/runs/rulec/src}; tc=$HOME/dev2/lib/fpgatoolchain
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
mkdir -p "$OUT"
cp "$IN/routed.json" "$OUT/routed.json"; cp "$IN/out.sdf" "$OUT/nextpnr.sdf"
PYTHONPATH=$tc/openxc7-src/prjxray nice -n 10 python3 "$SRC/cells/gls/fid/xray_delay.py" --routed "$OUT/routed.json" \
  --sdf "$OUT/nextpnr.sdf" --out "$OUT/xray.sdf" --arcs "$OUT/arcs.tsv" > "$OUT/xray.log" 2>&1 || { echo xray_delay FAILED; exit 1; }
for b in 0.20 0.31; do
  d=$OUT/rule_$b; mkdir -p "$d"; ln -sf "$OUT/routed.json" "$d/soak_routed.json"
  CA_CELL_BAND=m36 nice -n 10 python3 "$SRC/research/tools/corner_sdf.py" "$OUT/xray.sdf" "$OUT/routed.json" "$d/soak.sdf" \
    --band $b --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1 --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' > "$d/corner_sdf.log" 2>&1 || { echo corner_sdf FAILED; exit 1; }
  PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 nice -n 10 python3 "$N/scratch/rulec/ref_run.py" "$SRC" "$d" "$d/ref.json" 2> "$d/ref.err"
  tail -1 "$d/ref.err"
  "$N/runs/rulec/bin/rulec_cli" --sdf "$d/soak.sdf" --json "$OUT/routed.json" --rows "$d/rulec.tsv" 2> "$d/rulec.err"
  grep '^time\|^rows\|^order' "$d/rulec.err"
  python3 "$N/scratch/rulec/compare.py" "$SRC" "$d/ref.json" "$d/rulec.tsv"
  "$N/runs/rulec/bin/rulec_cli" --sdf "$d/soak.sdf" --json "$OUT/routed.json" --arcs "$OUT/arcs.tsv" --emulate-band $b \
    --weights emul --rows "$d/rulec_emul.tsv" 2>&1 | grep '^weights'
  cmp "$d/rulec.tsv" "$d/rulec_emul.tsv" && echo "emulated-band rows identical"
done
