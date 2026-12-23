#!/usr/bin/env python3
"""test_racemc_own.py TREE OUTDIR -- own test of racemc_sd0 (not research's construction): constructed arcs tsv + empty
routed json; each case goes through TREE's race_find.report (race_mc.run in-process, race_find's line) and then TREE's
race_pad.py (zmin 4.5); reports z text and race_pad's gating rows.
 case negarc : both sides' arcs have NEGATIVE delays (prjxray min can be < 0): max(0, d*f) = 0 at every point -> sd 0,
               mean 0 (a zero-margin race). Must NOT pass.
 case n1neg  : real delays, F (late side) faster than S, N = 1 model point -> pstdev 0, mean < 0. Must NOT pass.
 case n1pos  : real delays, F slower, N = 1 -> sd 0, mean > 0 (deterministic positive margin under N=1).
 case ctrl   : real delays, N = 2000 -> normal path; stdout compared across trees by the caller."""
import json, os, subprocess, sys, io, contextlib, importlib
T, O = sys.argv[1:3]; os.makedirs(O, exist_ok=True)
sys.path.insert(0, os.path.join(T, "research/tools"))
import race_find, race_mc
hdr = "kind\tsrc\tdst\tfast_min_ps\tfast_max_ps\tslow_min_ps\tslow_max_ps\n"
def arcs(rows):
    p = os.path.join(O, "arcs.tsv")
    open(p, "w").write(hdr + "".join("\t".join(map(str, r)) + "\n" for r in rows)); return p
rj = os.path.join(O, "routed.json"); json.dump({"modules": {"top": {"cells": {}, "netnames": {}}}}, open(rj, "w"))
def case(name, rows, n):
    tsv = arcs(rows)
    spec = ["S IO a/I0 a/O6\n", "F IO b/I0 b/O6\n"]
    todo = [(spec, n, ("bridge_i.udut.usteer0.ucond_t", "O6", "I1", "I2", "bridge_i.udut.ulink_n9"))]
    buf = io.StringIO(); err = io.StringIO()
    with contextlib.redirect_stdout(buf), contextlib.redirect_stderr(err):
        try:
            race_find.report(rj, tsv, todo)
        except Exception as e:
            print("REPORT RAISED %r" % e)
    line = buf.getvalue()
    rt = os.path.join(O, name + "_race.txt"); open(rt, "w").write(line)
    cur = os.path.join(O, "cur.vh"); open(cur, "w").write("`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9 4\n")
    prop = os.path.join(O, name + "_prop.vh"); open(prop, "w").write("`define BD_SZ_BRIDGE_I_UDUT_ULINK_N9 4\n")
    neg = os.path.join(O, name + "_neg.tsv"); open(neg, "w").write("rule\tmargin\tkey\tfix\n")
    r = subprocess.run([sys.executable, "-I", os.path.join(T, "research/tools/auto/race_pad.py"), rt, "4.5", cur, prop, neg],
                       capture_output=True, text=True)
    rows_ = open(neg).read().splitlines()[1:]
    z = line.split("(mean / sd ")[1].split(")")[0] if "(mean / sd " in line else "NONE"
    print("%-7s z=%-10s gating_rows=%d %s | race_pad: %s" % (name, z, len(rows_), "PASS(no row)" if not rows_ else "GATED",
          (r.stdout.strip() + r.stderr.strip()[-120:])[:160]))
    for x in rows_: print("    row: " + x[:200])
    return line
case("negarc", [("IO", "a/I0", "a/O6", -50, -40, -20, -10), ("IO", "b/I0", "b/O6", -40, -30, -10, -5)], 2000)
case("n1neg", [("IO", "a/I0", "a/O6", 1000, 1300, 1700, 2000), ("IO", "b/I0", "b/O6", 100, 130, 170, 200)], 1)
case("n1pos", [("IO", "a/I0", "a/O6", 100, 130, 170, 200), ("IO", "b/I0", "b/O6", 1000, 1300, 1700, 2000)], 1)
l = case("ctrl", [("IO", "a/I0", "a/O6", 100, 130, 170, 200), ("IO", "b/I0", "b/O6", 1000, 1300, 1700, 2000)], 2000)
import hashlib; print("ctrl line sha256[:16] %s" % hashlib.sha256(l.encode()).hexdigest()[:16])
