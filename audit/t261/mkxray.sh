#!/bin/bash
# mkxray.sh WORKTREE HWDIR K -- audit T261: the prjxray SDF (xray.sdf, all corners) of a rebuilt route, as lane2.sh makes
# it for corner_audit / ceret_gate (cells/gls/fid/xray_delay.py); written to HWDIR/xray.sdf
W=$1; H=$2; K=$3
PYTHONPATH=$SHARED/research_tc/npnr_a18/openxc7-src/prjxray python3 "$W/cells/gls/fid/xray_delay.py" \
  --routed "$H/${K}_bench_gen_routed.json" --sdf "$H/${K}_bench_gen.sdf" --out "$H/xray.sdf" > "$H/xray.log" 2>&1
echo "xray.sdf $(md5sum < $H/xray.sdf | cut -c1-8) rc=$?"
