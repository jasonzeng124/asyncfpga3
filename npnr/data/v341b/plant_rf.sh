#!/usr/bin/env bash
# plant_rf.sh -- READ_FIRST (v34.1b part 5): tm_r1's routed.json with umem0.uram's port B made an x18 write port
# (WRITE_WIDTH_B 18) at WRITE_MODE_B = WRITE_FIRST (wf) / READ_FIRST (rf) / NO_CHANGE (nc) (runs/v341b/plant/*.json),
# research's xray_delay.py at c2d4f478bc3 against xray_rc_cli (CLI=..., default npnr-v341b's) on each: SDF / arcs.tsv
# byte for byte, rc (nc: both must refuse), and the port B SETUPHOLD lines.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/v341b/plant; R=$N/runs/v341b/res; TC=$N/tc/m9
CLI=${CLI:-$N/runs/v341b/npnr/xilinx/rulec/xray_rc_cli}; tag=${TAG:-new}
R1=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r1
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1
mkdir -p $O
[ -s $O/tm_r1_nc.json ] || python3 - "$R1/routed.json" "$O" <<'PY'
import json, sys
d = json.load(open(sys.argv[1]))
for tag, mode in (("wf", "WRITE_FIRST"), ("rf", "READ_FIRST"), ("nc", "NO_CHANGE")):
    c = d["modules"]["top"]["cells"]["bridge_i.udut.umem_controller1_uport.umem0.uram"]
    c["parameters"]["WRITE_WIDTH_B"] = "00000000000000000000000000010010"
    c["parameters"]["WRITE_MODE_B"] = mode
    json.dump(d, open("%s/tm_r1_%s.json" % (sys.argv[2], tag), "w"), indent=1)
PY
for m in wf rf nc; do
  if [ ! -e $O/py_$m.rc ]; then
    PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 taskset -c ${CPUS:-4,5} python3 $R/cells/gls/fid/xray_delay.py --routed $O/tm_r1_$m.json \
      --sdf $R1/nextpnr.sdf --out $O/py_$m.sdf --arcs $O/py_$m.arcs.tsv > $O/py_$m.log 2>&1; echo $? > $O/py_$m.rc
  fi
  nice -n 10 taskset -c ${CPUS:-4,5} $CLI --routed $O/tm_r1_$m.json --sdf $R1/nextpnr.sdf --out $O/${tag}_$m.sdf --arcs $O/${tag}_$m.arcs.tsv --log $O/${tag}_$m.log 2> $O/${tag}_$m.err; rc=$?
  echo "$m: python rc $(cat $O/py_$m.rc) ($(grep -h -o 'port B WRITE_MODE_B[^"]*' $O/py_$m.log | head -1)), C++ ($tag) rc $rc ($(grep -h -o 'port B WRITE_MODE_B.*' $O/${tag}_$m.err | head -1)); sdf $(cmp -s $O/py_$m.sdf $O/${tag}_$m.sdf 2>/dev/null && echo SAME || echo DIFFER), arcs $(cmp -s $O/py_$m.arcs.tsv $O/${tag}_$m.arcs.tsv 2>/dev/null && echo SAME || echo DIFFER); CLKBWRCLK SETUPHOLD lines python $(grep -c 'posedge CLKBWRCLK' $O/py_$m.sdf 2>/dev/null) C++ $(grep -c 'posedge CLKBWRCLK' $O/${tag}_$m.sdf 2>/dev/null); DIB lines (python) $(grep 'CLKBWRCLK' $O/py_$m.sdf 2>/dev/null | grep -m1 'DIBDI' | sed 's/^ *//')"
done
