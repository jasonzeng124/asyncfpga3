#!/usr/bin/env bash
# m1_check.sh NAME ROUND_DIR -- M5b's M1 check: xray_delay.py at f095e385ee (runs/m5b/res) and its unrounded twin
# (npnr/data/rc/xray_delay_raw.py) vs the C++ core of npnr-m5b (runs/m5b/m1/drv: xray_rc_core.cc alone, the code
# nextpnr's in-process xray runs) on ROUND_DIR's routed.json + nextpnr.sdf; cmp of the SDFs and arcs.tsv, compare.py on
# all four corners rounded and unrounded.  -> runs/m5b/m1/NAME/check.txt
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; S=$D/repo/npnr/data/rc; X=$D/runs/m5b/res/cells/gls/fid/xray_delay.py
O=$D/runs/m5b/m1/$1; R=$(readlink -f "$2"); mkdir -p "$O"; cd "$O"
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1; tc=$(readlink -f $HOME/dev2/lib/fpgatoolchain)
{
echo "== $(date -u +%FT%TZ) $1: $R (xray_delay.py md5 $(md5sum < "$X" | cut -c1-8))"
/usr/bin/time -f "xray_delay.py: wall %e s" env PYTHONPATH=$tc/openxc7-src/prjxray nice -n 10 python3 "$X" \
  --routed "$R/routed.json" --sdf "$R/nextpnr.sdf" --out py.sdf --arcs py_arcs.tsv 2> py.log; echo "xray_delay.py rc=$?"
env PYTHONPATH=$tc/openxc7-src/prjxray nice -n 10 python3 "$S/xray_delay_raw.py" "$X" --routed "$R/routed.json" \
  --sdf "$R/nextpnr.sdf" --out py_raw.sdf --arcs py_raw.tsv 2> py_raw.log; echo "xray_delay_raw.py rc=$?"; rm -f py_raw.sdf
/usr/bin/time -f "drv (C++ core): wall %e s" nice -n 10 "$D/runs/m5b/m1/drv" "$R/routed.json" "$R/nextpnr.sdf" c.sdf c_arcs.tsv c_raw.tsv 2> c.log
echo "drv rc=$?"
cmp py.sdf c.sdf && echo "cmp xray.sdf: IDENTICAL"
cmp py_arcs.tsv c_arcs.tsv && echo "cmp arcs.tsv: IDENTICAL"
echo "FAST_MAX comments: py $(grep -c 'FAST_MAX' py.sdf), c $(grep -c 'FAST_MAX' c.sdf)"
python3 "$S/compare.py" py_arcs.tsv c_arcs.tsv py_raw.tsv c_raw.tsv
} 2>&1 | tee check.txt
rm -f py_raw.tsv c_raw.tsv
