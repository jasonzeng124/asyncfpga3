#!/usr/bin/env python3
"""probe.py TREE ROUTE_HW_JSON XRAY_SDF CORNER OUTDIR [hrows=0] -- ack_cut decisions on one route at one sign-off corner
(twin: MIN for must-be-later, MAX for must-be-earlier), H / A rows given as a constant (debug of the J/X/R/A code only)."""
import sys, os, pathlib, json
tree, rj, xs, corner, od = sys.argv[1:6]
hval = int(sys.argv[6]) if len(sys.argv) > 6 else 0
sys.path.insert(0, tree + "/cells/verify"); sys.path.insert(0, tree + "/research/tools")
od = pathlib.Path(od); od.mkdir(parents=True, exist_ok=True)
import signoff_audit as SA
lo, hi = SA.CORNERS[corner]
mn, mx = od / ("%s_min.sdf" % corner), od / ("%s_max.sdf" % corner)
for col, f in ((lo, mn), (hi, mx)):
    if not f.exists():
        SA.write_corner(xs, f, col, col)
for f in (mn, mx):
    j = f.with_name(f.stem + "_routed.json")
    if not j.exists():
        os.symlink(rj, j)
sys.argv = [sys.argv[0], str(mx)]
import skew
import tighten as T
import corner_audit as CA
skew.GUARD_LO = skew.GUARD_HI = 1.0
SA.install_twin(T, skew, CA, str(mn), str(mx), False)
edges, back, stops = T.routed_graph(mx)
CA.set_celltypes(T, mx)
jcells = CA._routed_cells(mx.with_name(mx.stem + "_routed.json"))
units = sorted({T.pin_split(p)[0][:-len(".uhold$LUT5")] for p in back if CA.RE_UHOLD5.match(T.pin_split(p)[0])})
print("units", units)
H = {}
for o in stops:
    m = CA.RE_CNODE.match(o)
    if m: H[m.group("l")] = hval
A = {u: int(os.environ.get("PROBE_A", "0")) for u in units}
dec, key = CA.ackcut_decisions(T, edges, back, stops, H, jcells, A)
for o, (cut, why) in sorted(dec.items()):
    print("DECISION", corner, o, "CUT" if cut else "REFUSED", why)
