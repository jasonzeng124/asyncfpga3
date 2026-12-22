#!/usr/bin/env python3
# stub research/tools/suite/dyn_sta.py: the 4 STA strings from BUILD/sta.cfg ("sn sm ma mb"), chosen by the call's arguments
import json, os, sys
a = sys.argv[1:]
sdf = a[0]; B = os.path.dirname(os.path.dirname(os.path.abspath(sdf)))
sn, sm, ma, mb = open(os.path.join(B, "sta.cfg")).read().split()
band = a[a.index("--band") + 1]; cell = a[a.index("--cell") + 1] if "--cell" in a else ""
if sdf.endswith("dynsil_top.sdf"): v = sn
elif band == "1": v = sm
elif "SLICE_FFX" in cell: v = mb
else: v = ma
print("period_ps %s  (band %s, cells %s)  launch 1  capture analysed 1 of 1  unsorted pins 0" % (v, band, cell or "-"))
if "--json" in a:
    json.dump({"period_ps": float(v)}, open(a[a.index("--json") + 1], "w"))
