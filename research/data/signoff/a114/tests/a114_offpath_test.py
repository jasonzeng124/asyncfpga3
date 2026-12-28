#!/usr/bin/env python3
"""a114_offpath_test.py TREE OUT [--neg] [--case offpath|onpath] -- formal A114 F2 (Lean offpath_join_breaks /
offpath_bound_tight; onpath = A113's join_breaks_interior, the case a113's qs5 test checks).

A constructed request walk, run through TREE's own corner_audit.walk_floor (the A'j rows' walk) at the FAST and the SLOW
arcs. Launch S (storage). Case offpath: the capture event C/O is a first arrival over two in-edges at level 1: path A
through a storage node M (1690 -> 3590 ps, FAST -> SLOW, the earlier in-edge at BOTH corners, by 10 ps) and a join J (an
AND node in and_nodes) of two inputs 1500 -> 3600 and 1700 -> 3400 (they cross: J = 1700 at FAST, 3600 at SLOW).
Data leg 1680 -> 3580. Margin +10 at both corners; the true margin, walk_floor re-run at the arcs of every die t in
[0, 1] (step 1/1000), is -80 at t = 1/2. The capture path (C/O <- M <- S) has no join, so A113's capture-path dip is 0
and the row passes there; A114's recursion over the whole walk gives D = 100 - 10 = 90, the row -80: FAIL (tight).
Case onpath: no path A; C/O waits on J only, data 1690 -> 3590: +10 / +10, true -90; dip 100 (A113 and A114 agree).

PASS iff the tree's sign-off gates the row: its verdict is FAIL with a gate value <= the true minimum (the bound is
sound) and, for offpath, the dip is exactly A114's 90 (the bound is A114's). A tree without corner_audit.walk_derive
(the base, or a113) is judged by its own capture-path dip: a113's signoff_joindip.dip_of on the joins of the capture
path (corner_audit's a113 join_inputs rule: AND nodes on the predecessor path), or 0 if it has none (the base).
--neg: TREE's patched tool with, for offpath, the first-arrival rule cut to the in-edges that are the earliest at a
corner (the capture path's reading), for onpath, the join's crossing term u v / (u + v) dropped: the row then passes
and the test FAILS (each term has teeth)."""
import csv, json, os, pathlib, subprocess, sys
tree, out = sys.argv[1], pathlib.Path(sys.argv[2])
neg = "--neg" in sys.argv
case = sys.argv[sys.argv.index("--case") + 1] if "--case" in sys.argv else "offpath"
out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], str(out / "none.sdf")]
import skew                                   # noqa: E402
import corner_audit as CA                     # noqa: E402

ARCS = {("S/O", "J/I0"): (1500, 3600), ("S/O", "J/I1"): (1700, 3400), ("J/I0", "J/O"): (0, 0), ("J/I1", "J/O"): (0, 0),
        ("J/O", "C/I0"): (0, 0), ("C/I0", "C/O"): (0, 0)}
if case == "offpath":
    ARCS.update({("S/O", "M/I0"): (1690, 3590), ("M/I0", "M/O"): (0, 0), ("M/O", "C/I1"): (0, 0), ("C/I1", "C/O"): (0, 0)})
    DATA = (1680, 3580)
else:
    DATA = (1690, 3590)
STOPS = {"S/O", "J/O", "M/O"} if case == "offpath" else {"S/O", "J/O"}
AND = {"J/O"}
E = "C/O"


def graph(t):
    """the arcs at die point t (0 FAST, 1 SLOW), each affine in t"""
    e, binc = {}, {}
    for (a, b), (f, s) in ARCS.items():
        w = f + (s - f) * t
        w = int(w) if float(w).is_integer() else w
        e.setdefault(a, []).append((b, w))
        binc.setdefault(b, []).append((a, w))
    return e, binc


def walk(t):
    e, binc = graph(t)
    return e, binc, CA.walk_floor(skew, e, STOPS, binc, set(), "S/O", False, AND)


def cap(levels):
    for k, tab in enumerate(levels):
        if E in tab:
            return tab[E], k
    return None


true_min = min(cap(walk(i / 1000.0)[2][0])[0] - (DATA[0] + (DATA[1] - DATA[0]) * i / 1000.0) for i in range(1001))
corner = {}
for name, t in (("fast", 0), ("slow", 1)):
    e, binc, (lv, pr) = walk(t)
    corner[name] = (e, binc, lv, pr, cap(lv)[0] - DATA[t])
mF, mS = corner["fast"][4], corner["slow"][4]

if not hasattr(CA, "walk_derive"):            # the base / a113: the capture-path dip
    dip = 0.0
    try:
        import signoff_joindip as JD
        jo = {}
        for name in ("fast", "slow"):
            e, binc, lv, pr, _ = corner[name]
            k = cap(lv)[1]
            pe = [n for _, n in (skew.path_to(pr, k, E) or [])]
            res = []
            for n in pe:                      # a113's join_inputs: each AND node on the capture path, >= 2 inputs
                if n in AND:
                    ins = [(ip, r_[0] + arc) for ip, arc in binc.get(n, ()) for r_ in
                           [next(((tab[ip], kk) for kk, tab in enumerate(lv) if ip in tab), None)] if r_ is not None]
                    if len(ins) > 1:
                        res.append((n, ins))
            jo[name] = res
        dip = JD.dip_of(jo["slow"], jo["fast"])[0] if hasattr(JD, "dip_of") else 0.0
        how = "A113 capture-path dip %.0f (joins on the capture path: %d)" % (dip, len(jo["fast"]))
    except ImportError:
        how = "no join bound in this tree"
    g = min(mF, mS) - dip
    ok = g < 0 and g <= true_min
    print("%s A114 %s: corners %+d / %+d, true minimum over t %+.0f; %s -> %+.0f, %s" % (
        "PASS" if ok else "FAIL", case, mF, mS, true_min, how, g, "gated" if g < 0 else "PASSES the row"))
    sys.exit(0 if ok else 1)

# the patched tree: corner_audit's own derivation at each corner, as a twin run records it, then signoff_joindip.py
so = out / "so"
for name in ("fast", "slow"):
    e, binc, lv, pr, m = corner[name]
    d = CA.walk_derive(skew, e, STOPS, binc, set(), "S/O", AND, lv, pr, None, None, [E])
    t_e = cap(lv)[0]
    rec = {"P": {"pairs": [["S/O", "D/I", int(m), int(m), DATA[name == "slow"], t_e, t_e, [[E, 0]], [[E, 0]]]],
                 "S": {"S/O": {"floor": {}, "ips": [], "own": d, "cred": d}}, "fail": []}}
    (so / name / "twin").mkdir(parents=True, exist_ok=True)
    (so / name / "twin" / "result.json").write_text(json.dumps({"r": {"aj_dip": rec}}))
    with open(so / (name + ".tsv"), "w") as f:
        f.write("key\trule\tstatus\ta_nocrpr\tb_crpr\n")
        f.write("A'j P\tA\tgate\t%d\t%d\n" % (m, m))
tool = os.path.join(tree, "research", "tools", "signoff_joindip.py")
code = "import sys; sys.argv = [%r, %r]; sys.path.insert(0, %r); import signoff_joindip as J\n" % (
    tool, str(so), os.path.dirname(tool))
if neg and case == "offpath":                 # the capture path's reading: off-path in-edges dropped
    code += ("of = J.first_dip\n"
             "def fd(ins, aF, aS):\n"
             "    return of([x for x in ins if x[1] == aF or x[2] == aS], aF, aS)\n"
             "J.first_dip = fd\n")
elif neg:                                     # onpath: the join's crossing term dropped (leaders' D only)
    code += ("def jd(ins, aF, aS):\n"
             "    return max(x[0] for x in ins if x[1] == aF or x[2] == aS)\n"
             "J.join_dip = jd\n")
code += "J.main()\n"
r = subprocess.run([sys.executable, "-c", code], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
rows = list(csv.DictReader(open(so / "joindip.tsv"), delimiter="\t")) if (so / "joindip.tsv").exists() else []
row = rows[0] if rows else {}
want = 90 if case == "offpath" else 100
g = float(row["b_dip"]) if row.get("b_dip") not in (None, "") else None
ok = row.get("verdict_b") == "FAIL" and g is not None and g <= true_min and row.get("dip") == str(want)
print("%s A114 %s: corners %+d / %+d, true minimum over t %+.0f; recursion dip %s (A114: %d), gate %s, verdict %s%s" % (
    "PASS" if ok else "FAIL", case, mF, mS, true_min, row.get("dip"), want, row.get("b_dip"), row.get("verdict_b"),
    "" if r.returncode == 0 else "; tool exit %d: %s" % (r.returncode, r.stderr[-300:])))
sys.exit(0 if ok else 1)
