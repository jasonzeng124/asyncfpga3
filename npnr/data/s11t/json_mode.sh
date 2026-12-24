#!/usr/bin/env bash
# json_mode.sh ARM -- build_ps.sh in json mode (the netlist from the routed JSON, not the bits; PS_NO_RUN=1: gen.py and the
# monitors only, no simulation) on ARM's route with the fixed prjxray SDF (py_new/xray.sdf), once with ea5c9fd7c4c's
# gen.py (old unescape) and once with the patched tree's; counts the routed-JSON LUT / CARRY4 cells whose baked instance has
# no timing parameter (.T...), by backslash name; then the new kwin monitor on the json-mode work dir (names.map = cell names).
set -u
D=$HOME/dev2/proj/afpga-npnr; A=$D/runs/s11t/arms/$1_s1
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m13t PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=$D/tc/m13t/openxc7-src/prjxray
for t in res arm; do
  W=$A/json_$t; rm -rf $W
  env PS_NO_RUN=1 GLS_SDF=$A/py_new/xray.sdf GLS_SDF_FIELD=max GLS_MODEL=fid PS_DESIGN=varshift_bench_gen PS_HOST=ps7_bench.v \
    nice -n 10 taskset -c 4,5 $D/runs/s11t/$t/cells/gls/ps/build_ps.sh $A $W "" json > $A/json_$t.log 2>&1; echo "build_ps json $t rc=$?"
  python3 - $A $W <<'PY'
import json, re, sys, collections
A, W = sys.argv[1:3]
cells = list(json.load(open(A + "/varshift_bench_gen_routed.json"))["modules"].values())[0]["cells"]
gen = {}
for l in open(W + "/names.map"):
    p = l.split(None, 1)
    if len(p) == 2 and not l.startswith("#"): gen[p[1].strip()] = p[0]
txt = open(W + "/netlist_baked.v").read()
st = {}
for s in txt.split(";"):
    m = re.match(r"\s*(\w+)\s*(#\((.*)\))?\s*(c_\d+)\s*\(", s, re.S)
    if m: st[m.group(4)] = (m.group(1), m.group(3) or "")
c = collections.Counter()
for n, cc in cells.items():
    if cc["type"] not in ("SLICE_LUTX", "CARRY4"): continue
    g = gen.get(n); k = st.get(g)
    if k is None: c[(cc["type"], "\\" in n, "not in netlist")] += 1; continue
    c[(cc["type"], "\\" in n, "timed" if ".T" in k[1] else "NO TIMING PARAMETER")] += 1
for k, v in sorted(c.items()): print("  %-10s %-14s %-20s %d" % (k[0], "backslash" if k[1] else "plain", k[2], v))
PY
done
python3 $D/runs/s11t/arm/cells/gls/ps/gen_kwin_mon.py $A/json_arm $A/json_arm/kwin_new.v | sed 's/^/  json mode, new monitor: /'
python3 $D/runs/s11t/res/cells/gls/ps/gen_kwin_mon.py $A/json_res $A/json_res/kwin_old.v 2>&1 | sed 's/^/  json mode, old monitor: /'
