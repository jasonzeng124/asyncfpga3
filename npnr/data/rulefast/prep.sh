#!/usr/bin/env bash
# prep.sh SRC_ROUND_DIR OUT: rebuild one sizer round's rule inputs (xray.sdf, ca/seed1/pnr) in OUT, as size_step.sh does
set -euo pipefail
S=$(cd "$1" && pwd); O=$2; mkdir -p "$O/ca/seed1/pnr"; O=$(cd "$O" && pwd)
R=~/dev2/proj/afpga-npnr/wt/res17s; tc=~/dev2/proj/afpga-npnr/tc/x34
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
cp "$S/routed.json" "$S/nextpnr.sdf" "$S/sizes.vh" "$O/"
PYTHONPATH=$tc/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$O/routed.json" \
  --sdf "$O/nextpnr.sdf" --out "$O/xray.sdf" --arcs "$O/arcs.tsv" > "$O/xray.log" 2>&1
ln -sf "$O/xray.sdf" "$O/ca/seed1/pnr/soak_xray.sdf"; ln -sf "$O/routed.json" "$O/ca/seed1/pnr/soak_routed.json"
cp "$O/sizes.vh" "$O/ca/seed1/pnr/sizes.vh"
