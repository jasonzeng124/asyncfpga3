#!/bin/bash
# mkxray.sh ROUNDDIR... -- xray_delay.py as size_step.sh runs it (the round's routed.json + nextpnr.sdf -> xray.sdf)
TC=$SHARED/research_tc/npnr_a18; R=/tmp/bot/speed/rule/wt
for d in "$@"; do
  PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$d/routed.json" \
    --sdf "$d/nextpnr.sdf" --out "$d/xray.sdf" --arcs "$d/arcs.tsv" > "$d/xray.regen.log" 2>&1 || echo "FAILED $d"
  rm -f "$d/arcs.tsv"
done
