#!/bin/bash
# dsp_cmp.sh RUN_DIR [NP_TSV] -- nextpnr's in-process hold check (NEXTPNR_HOLD_REPORT=RUN_DIR/hold_np.tsv, written before the
# repair) against research's hold_fast.py on the same route (dynsta's own inputs: gls/xray_sta.sdf, arcs.tsv, crpr.json),
# endpoint by endpoint (npnr/data/hold's hold_dump.py and cmp_report.py). Research's SDF is the sanitized netlist's
# ('\' and '/' in names become '_'), so both sides' names are mapped the same way first.
set -uo pipefail
D=$(cd "$1" && pwd); H=$HOME/dev2/proj/afpga-npnr
RT=$H/runs/holddyn/rtree
G=$(ls -d "$D"/dyn38/*/gls | head -1)
X=$G/xray_sta.sdf; [ -f "$X" ] || X=$G/xray.sdf   # hold.txt names the one dynsta checked
# dynsta_route.sh deletes its arcs.tsv: made again as it makes it (XRAY_DSP_REG=1, its default; the SDF must equal xray_sta.sdf)
if [ ! -f "$D/arcs.tsv" ]; then
  ( export PYTHONPATH=$H/tc/hold2/openxc7-src/prjxray XRAY_DSP_REG=1 XRAY_DB_ORDER=1
    python3 "$RT/cells/gls/fid/xray_delay.py" --routed "$G/san_routed.json" --sdf "$G/san.sdf" --out "$D/xray_arcs.sdf" \
      --arcs "$D/arcs.tsv" ) > "$D/xray_arcs2.log" 2>&1 || { echo "xray_delay.py --arcs failed"; exit 1; }
  cmp -s "$D/xray_arcs.sdf" "$X" && echo "arcs.tsv made again; its SDF = $(basename "$X")" || echo "WARNING: its SDF differs from $(basename "$X")"
fi
python3 "$H/repo/npnr/data/hold/hold_dump.py" "$RT/research/tools/static" "$X" "$D/arcs.tsv" "$D/crpr.json" "$D/hold_py.tsv" || exit 1
norm() { awk -F'\t' 'BEGIN{OFS="\t"} NR == 1 {print; next} {gsub(/[\\\/]/, "_", $1); gsub(/[\\\/]/, "_", $2); print}' "$1"; }
f=${2:-$D/hold_np.tsv}; [ -f "$f" ] || f=$(ls "$D"/hold_np*.tsv | head -1)
N=$(dirname "$(readlink -f "$f")"); norm "$f" > "$N/hold_np_norm.tsv"
# the pin part keeps its '/': restore the last '_' before the pin name on both sides is not needed when both are mapped
norm "$D/hold_py.tsv" > "$D/hold_py_norm.tsv"
python3 "$H/repo/npnr/data/hold/cmp_report.py" "$D/hold_py_norm.tsv" "$N/hold_np_norm.tsv"
