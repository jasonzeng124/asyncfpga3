#!/usr/bin/env python3
"""probe_neg.py TREE ROUTED_JSON XRAY_SDF CORNER OUTDIR AROW -- real-route NEGs for ack_cut's J / X / R / A: the route's graph at
one sign-off corner (twin), every rule H row 0, the divider's rule A row = AROW (the rejudge's tighten value); then one
injection per case on a copy of the graph; each must be refused by the named check (and NONE must be cut)."""
import sys, os, pathlib, copy
tree, rj, xs, corner, od, arow = sys.argv[1:7]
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
E0, B0, S0 = T.routed_graph(mx)
CA.set_celltypes(T, mx)
jc = CA._routed_cells(mx.with_name(mx.stem + "_routed.json"))
unit = sorted({T.pin_split(p)[0][:-len(".uhold$LUT5")] for p in B0 if CA.RE_UHOLD5.match(T.pin_split(p)[0])})[0]
H = {}
for o in S0:
    m = CA.RE_CNODE.match(o)
    if m: H[m.group("l")] = 0
o5 = unit + ".uhold$LUT5/O5"
tap = sorted(d for d, _ in E0[o5])[0]                     # a pin of the tap chain (in L's D cone)
jsrc = sorted(x for x in B0[unit + ".uhold$LUT5/A2"] if not T.is_const(x))[0] if (unit + ".uhold$LUT5/A2") in B0 else None
dec0, _ = CA.ackcut_decisions(T, E0, B0, S0, H, jc, {unit: int(arow)})
(c, (cut0, why0)), = dec0.items()
L = CA.RE_CNODE.match(c).group("l")
lat_other = sorted(p for p in B0 if ".lat." in p and not p.startswith(L + ".") and not T.is_output(p)
                   and any(d in S0 for d, _ in E0.get(p, ())))[0]   # another link's latch input with an arc into storage
print("BASE", corner, unit, c, "CUT" if cut0 else "REFUSED", why0[:200])
def case(name, f, arows=None):
    E = {k: list(v) for k, v in E0.items()}
    f(E)
    B = {}
    for s_, lst in E.items():
        for d_, _ in lst:
            B.setdefault(d_, set()).add(s_)
    import collections
    B = collections.defaultdict(set, B)
    CA._SITES.clear()
    cut, why = CA.ack_cut(T, E, B, S0, L, c, H, jc, arows or {unit: int(arow)})
    print("%-6s %s %s %s" % (name, corner, "CUT" if cut else "REFUSED", why[:230]))
def inj_r(E):
    E[unit + ".uhold$LUT5/A5"] = [(d, 20000 if d == o5 else w) for d, w in E[unit + ".uhold$LUT5/A5"]]
def inj_j(E):
    E[jsrc] = E[jsrc] + [(tap, 300)]
def inj_x(E):
    E[o5] = E[o5] + [(lat_other, 300)]
case("NEG-R", inj_r)
case("NEG-J", inj_j)
case("NEG-X", inj_x)
case("NEG-A", lambda E: None, {unit: -1})
