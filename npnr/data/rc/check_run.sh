#!/usr/bin/env bash
# check_run.sh DIR ROUTED.json NEXTPNR.sdf -- M1's check of one nextpnr run made with NEXTPNR_XRAY_SDF=DIR/c.sdf
# NEXTPNR_XRAY_ARCS=DIR/c_arcs.tsv NEXTPNR_XRAY_RAW=DIR/c_raw.tsv: xray_delay.py (v29 = claude/research, identical) on
# the routed JSON + SDF that run wrote, timed; its unrounded twin (xray_delay_raw.py); cmp; compare.py.  -> DIR/check.txt
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; S=$D/scratch/rc; O=$(cd "$1" && pwd); J=$(readlink -f "$2"); F=$(readlink -f "$3")
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$HOME/dev2/lib/fpgatoolchain
X=$D/wt/v29/cells/gls/fid/xray_delay.py
cd "$O"
{
echo "== $(date -u +%FT%TZ) check of $O (load $(cut -d' ' -f1-3 /proc/loadavg))"
/usr/bin/time -f "xray_delay.py: wall %e s, user %U s, sys %S s, maxrss %M KB" env PYTHONPATH=$TC/openxc7-src/prjxray \
  nice -n 10 python3 "$X" --routed "$J" --sdf "$F" --out py.sdf --arcs py_arcs.tsv 2> py.log; echo "xray_delay.py rc=$?"
tail -1 py.log
env PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 python3 "$S/xray_delay_raw.py" "$X" --routed "$J" --sdf "$F" \
  --out py_raw.sdf --arcs py_raw.tsv 2> py_raw.log; echo "xray_delay_raw.py rc=$?"; rm -f py_raw.sdf
cmp py.sdf c.sdf && echo "cmp xray.sdf: IDENTICAL"
cmp py_arcs.tsv c_arcs.tsv && echo "cmp arcs.tsv: IDENTICAL"
diff <(grep -vE "node model|nodes in|^xray_delay: INTERCONNECT" py.log | head -n -1) <(grep -vE "^xray_delay: INTERCONNECT" c.sdf.log) > /dev/null \
  && echo "stats lines: IDENTICAL" || echo "stats lines: differ (see py.log / c.sdf.log)"
python3 "$S/compare.py" py_arcs.tsv c_arcs.tsv py_raw.tsv c_raw.tsv
[ -f c_arcs.tsv.select.tsv ] && python3 "$S/check_subset.py" py_arcs.tsv c_arcs.tsv.select.tsv "${NEXTPNR_XRAY_SELECT:-bridge_i.udut.}"
grep "xray_rc:" pnr.log 2>/dev/null
} 2>&1 | tee check.txt
