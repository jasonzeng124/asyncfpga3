#!/usr/bin/env python3
"""a115_q1_test.py TREE OUT [--neg] [--case floorlow|floorleads] -- formal A115 Q1 (Lean credit_readings): the sibling
credit is a floor, one more input of J's join, and its own D rides on that leaf INSIDE the recursion (the tight
reading (i)); a114's reading (the leaf at D 0, the credit's D added at the row, (ii)) is valid but never tighter.
(a114_credit_test.py, extended: case floorleads is that test's walk.) No sample row takes the credit (A115), so the
credit term is exercised only here.

Case floorlow: J's own input from S (1300 -> 2700) is last at both corners and stays above the floor at every die, so
J follows it: the tight D is that input's 0, the true minimum is the corner margin +10, and reading (ii) still charges
the credit's 100 (-90, a false FAIL). Case floorleads: the floor leads J at both corners (S's input 1000 -> 2000), so
both readings give the credit's D 100 and the true minimum -90 (a114's walk).

A capture C/O waits on a join J (an AND node) of two inputs: J/I0 from the launch S (1000 -> 2000 ps, FAST -> SLOW) and
J/I1, which S does not reach: corner_audit's sibling credit puts a floor under J, floor = r_i - r_S + arc, with r_i
the shortest walk from the sibling's launch L0 to J/I1 and r_S the longest walk L0 -> S (500 -> 1000). r_i crosses a
second join K inside it: K's inputs 1500 -> 3600 and 1700 -> 3400 lead at opposite corners. The floor leads J at both
corners, so the capture IS the floor; the data leg is the floor's corner values - 10 ps: margin +10 / +10. Every arrival
is made by TREE's own corner_audit.walk_floor (the credit as rule_a_joined computes it) at the corner arcs; the true
minimum re-runs it at the arcs of every die t in [0, 1] (step 1/1000). Want: D = 0 at the capture (J follows the floor
at both corners) + the credit's own dip, K's crossing u v / (u + v), computed here from the arcs.

PASS iff TREE's signoff_joindip gives the tight reading: dip == the tight D (floorlow: 0, floorleads: the crossing
term u v / (u + v), computed here from the arcs), the gate is <= the true minimum (sound), and the verdict is the true
one (floorlow pass, floorleads FAIL). 0647ce6577 (reading (ii)) gives floorlow dip 100: FAIL. --neg: the patched tool
with reading (ii) put back (the credit's D added at the row, the leaf at 0): floorlow FAILS. A tree without
corner_audit.walk_derive is judged by its capture-path dip, as a114_credit_test did."""
import csv, json, os, pathlib, subprocess, sys
tree, out = sys.argv[1], pathlib.Path(sys.argv[2])
neg = "--neg" in sys.argv
case = sys.argv[sys.argv.index("--case") + 1] if "--case" in sys.argv else "floorlow"
out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], str(out / "none.sdf")]
import skew                                   # noqa: E402
import corner_audit as CA                     # noqa: E402

ARCS = {("L0/O", "K/I0"): (1500, 3600), ("L0/O", "K/I1"): (1700, 3400), ("K/I0", "K/O"): (0, 0), ("K/I1", "K/O"): (0, 0),
        ("K/O", "J/I1"): (0, 0), ("L0/O", "S/O"): (500, 1000),
        ("S/O", "J/I0"): (1300, 2700) if case == "floorlow" else (1000, 2000), ("J/I0", "J/O"): (0, 0),
        ("J/I1", "J/O"): (0, 0), ("J/O", "C/I0"): (0, 0), ("C/I0", "C/O"): (0, 0)}
STOPS = {"L0/O", "K/O", "S/O", "J/O"}
AND = {"K/O", "J/O"}
S, L0, IP, J, E = "S/O", "L0/O", "J/I1", "J/O", "C/O"


def graph(t):
    e, binc = {}, {}
    for (a, b), (f, s) in ARCS.items():
        w = f + (s - f) * t
        w = int(w) if float(w).is_integer() else w
        e.setdefault(a, []).append((b, w))
        binc.setdefault(b, []).append((a, w))
    return e, binc


def first(levels, pin):
    for k, tab in enumerate(levels):
        if pin in tab:
            return tab[pin], k
    return None


def credit(t):
    """the floor under J at die t, as rule_a_joined: r_i (shortest, L0 -> J/I1) - r_S (longest, L0 -> S, level 0) + arc"""
    e, binc = graph(t)
    lv_i, pr_i = CA.walk_floor(skew, e, STOPS, binc, set(), L0, False, AND)
    lv_s, _ = CA.walk_floor(skew, e, STOPS, binc, set(), L0, True, AND)
    ri, rS = first(lv_i, IP), first(lv_s, S)
    assert ri is not None and rS is not None and rS[1] == 0
    arc = dict(e[IP])[J]
    return ri[0] - rS[0], ri[0] - rS[0] + arc, arc, (e, binc, lv_i, pr_i)


def capture(t, with_floor=True):
    e, binc = graph(t)
    fl = {J: credit(t)[1]} if with_floor else None
    lv, pr = CA.walk_floor(skew, e, STOPS, binc, set(), S, False, AND, fl)
    return first(lv, E), (e, binc, lv, pr, fl)


flF, flS = credit(0)[1], credit(1)[1]
DATA = (capture(0)[0][0] - 10, capture(1)[0][0] - 10)     # the capture's own corner values - 10: margin +10 / +10
true_min = min(capture(i / 1000.0)[0][0] - (DATA[0] + (DATA[1] - DATA[0]) * i / 1000.0) for i in range(1001))
(kF0, kF1), (kS0, kS1) = (ARCS[(L0, "K/I0")][0], ARCS[(L0, "K/I1")][0]), (ARCS[(L0, "K/I0")][1], ARCS[(L0, "K/I1")][1])
u, v = kF1 - kF0, kS0 - kS1                   # K/I1 leads at FAST by u, K/I0 at SLOW by v
dcred = u * v / float(u + v)                  # the credit's own D (its walk's crossing join K)
sF0, sS0 = ARCS[(S, "J/I0")]
own_leads = sF0 >= flF and sS0 >= flS        # S's own input last at both corners: the tight D is its D, 0
want = 0.0 if own_leads else dcred
corner = {}
for name, t in (("fast", 0), ("slow", 1)):
    (te, _), g = capture(t)
    (to, _), g_own = capture(t, False)
    corner[name] = (te - DATA[t], to - DATA[t], te, to, g, g_own, credit(t))
mF, mS = corner["fast"][0], corner["slow"][0]

if not hasattr(CA, "walk_derive"):            # base / a113: the capture-path dip
    dip, how = 0.0, "no join bound in this tree"
    try:
        import signoff_joindip as JD
        jo = {}
        for name in ("fast", "slow"):
            e, binc, lv, pr, _ = corner[name][4]
            k = first(lv, E)[1]
            res = []
            for _, n in (skew.path_to(pr, k, E) or []):
                if n in AND:
                    ins = [(ip, r_[0] + arc) for ip, arc in binc.get(n, ()) for r_ in [first(lv, ip)] if r_ is not None]
                    if len(ins) > 1:
                        res.append((n, ins))
            jo[name] = res
        if hasattr(JD, "dip_of"):
            dip = JD.dip_of(jo["slow"], jo["fast"])[0]
            how = "A113 capture-path dip %.0f (joins with >= 2 inputs on the capture path: %d)" % (dip, len(jo["fast"]))
    except ImportError:
        pass
    g = min(mF, mS) - dip
    ok = g < 0 and g <= true_min
    print("%s A115 Q1 %s: corners %+d / %+d, true minimum over t %+.0f; %s -> %+.0f, %s" % (
        "PASS" if ok else "FAIL", case, mF, mS, true_min, how, g, "gated" if g < 0 else "PASSES the row"))
    sys.exit(0 if ok else 1)

so = out / "so"
for name in ("fast", "slow"):
    m, m_own, te, to, (e, binc, lv, pr, fl), (_, _, lvo, pro, _), (cand, _, arc, (ce, cb, lvi, pri)) = corner[name]
    dc = CA.walk_derive(skew, e, STOPS, binc, set(), S, AND, lv, pr, fl, None, [E])
    do = CA.walk_derive(skew, e, STOPS, binc, set(), S, AND, lvo, pro, None, None, [E])
    di = CA.walk_derive(skew, ce, STOPS, cb, set(), L0, AND, lvi, pri, None, None, [IP])
    t_d = DATA[name == "slow"]
    rec = {"P": {"pairs": [[S, "D/I", int(m), int(m_own), t_d, te, to, [[E, 0]], [[E, 0]]]],
                 "S": {S: {"floor": fl, "ips": [[IP, arc, [[L0, cand, di]], True]], "own": do, "cred": dc}},
                 "fail": []}}
    (so / name / "twin").mkdir(parents=True, exist_ok=True)
    (so / name / "twin" / "result.json").write_text(json.dumps({"r": {"aj_dip": rec}}))
    with open(so / (name + ".tsv"), "w") as f:
        f.write("key\trule\tstatus\ta_nocrpr\tb_crpr\n")
        f.write("A'j P\tA\tgate\t%d\t%d\n" % (m, m))
tool = os.path.join(tree, "research", "tools", "signoff_joindip.py")
code = "import sys; sys.argv = [%r, %r]; sys.path.insert(0, %r); import signoff_joindip as J\n" % (
    tool, str(so), os.path.dirname(tool))
if neg:                                       # reading (ii) put back: the leaf at D 0, the credit's D added at the row
    code += ("op = J.pair_gate\n"
             "def pg(pF, pS, sF, sS):\n"
             "    dc = J.credit_dip(sF, sS)\n"
             "    if dc is None:\n"
             "        return op(pF, pS, sF, sS)\n"
             "    D0 = J.capture_dip(sF['cred'], sS['cred'], pF[7], pS[7], pF[5], pS[5])\n"
             "    return min(pF[2], pS[2]) - (D0 + dc), D0 + dc, 'cred', D0, dc\n"
             "J.pair_gate = pg\n")
code += "J.main()\n"
r = subprocess.run([sys.executable, "-c", code], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
rows = list(csv.DictReader(open(so / "joindip.tsv"), delimiter="\t")) if (so / "joindip.tsv").exists() else []
row = rows[0] if rows else {}
g = float(row["b_dip"]) if row.get("b_dip") not in (None, "") else None
truth = "FAIL" if true_min < 0 else "pass"
ok = (row.get("verdict_b") == truth and g is not None and g <= true_min + 1e-6 and row.get("mode") == "cred"
      and row.get("dip") == "%d" % int(want))
print("%s A115 Q1 %s: corners %+d / %+d (floor %d / %d), true minimum over t %+.3f; mode %s, D capture %s, D credit "
      "%s, dip %s (tight: %.0f), gate %s, verdict %s%s" % (
          "PASS" if ok else "FAIL", case, mF, mS, flF, flS, true_min, row.get("mode"), row.get("d_capture"),
          row.get("d_credit"), row.get("dip"), want, row.get("b_dip"), row.get("verdict_b"),
          "" if r.returncode == 0 else "; tool exit %d: %s" % (r.returncode, r.stderr[-300:])))
sys.exit(0 if ok else 1)
