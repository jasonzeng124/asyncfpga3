#!/usr/bin/env python3
"""check.py REPO XRAY_SDF CASE_DIR MODE -- MODE o5 | x | unk.  PASS iff the walk of REPO's own rule graph
(cells/verify/tighten.py parse_sdf + walk) from the x5LUT's input pin reaches every connected CARRY4 CO<j> through DI0,
and every DI0 -> CO<j> arc carries prjxray-db's value at all four corners, read here straight from
$XRAY_DB/timings/<tile type>.sdf (independent of xray_delay.py): o5 = CARRY4_O5; x = the bound over CARRY4_AX,
CARRY4_AX_LFF, CARRY4_AX_LBOTH (smallest FAST_MIN / SLOW_MIN, largest FAST_MAX / SLOW_MAX); unk = the bound over all four.
In the case no net reaches S / CIN / CYINIT, so a walk that has no DI arc cannot reach CO<j> at all."""
import json, os, re, sys, pathlib
repo, sdf, cdir, mode = sys.argv[1:5]
sys.path.insert(0, os.path.join(repo, "cells", "verify"))
import tighten
case = dict(l.split(" ", 1) for l in open(os.path.join(cdir, "case.txt")).read().splitlines())
lut, c4, site = case["lut"], case["carry4"], case["site"]
db = os.environ["XRAY_DB"]
tt = st = None
for fab in os.listdir(db):
    tg = os.path.join(db, fab, "tilegrid.json")
    if os.path.isfile(tg):
        for t, v in json.load(open(tg)).items():
            if site in v.get("sites", {}):
                tt, st = v["type"], v["sites"][site]
                break
    if tt: break
assert tt, "site %s not in any tilegrid.json under %s" % (site, db)
# prjxray-db timings: (CELLTYPE "X") (INSTANCE SITE) ... (IOPATH A Z (fmin::fmax)(smin::smax))
txt = open(os.path.join(db, "timings", tt + ".sdf")).read()
tab = {}
for m in re.finditer(r'\(CELLTYPE "([^"]+)"\)\s*\(INSTANCE ([^)]*)\)(.*?)\n\s*\)\s*\n\s*\)', txt, re.S):
    if m.group(2).strip() != st: continue
    for io in re.finditer(r"\(IOPATH (\S+) (\S+) \(([\d.]*)::([\d.]*)\)\(([\d.]*)::([\d.]*)\)\)", m.group(3)):
        tab.setdefault(m.group(1), {})[(io.group(1), io.group(2))] = tuple(int(round(float(x) * 1000)) for x in io.group(3, 4, 5, 6))
var = {"o5": ["CARRY4_O5"], "x": ["CARRY4_AX", "CARRY4_AX_LFF", "CARRY4_AX_LBOTH"]}
var["unk"] = var["o5"] + var["x"]
def expect(z):
    vs = [tab[v][("DI0", z)] for v in var[mode] if ("DI0", z) in tab.get(v, {})]
    assert vs, "no DI0 -> %s in %s" % (z, var[mode])
    return (min(v[0] for v in vs), max(v[1] for v in vs), min(v[2] for v in vs), max(v[3] for v in vs))   # fmin fmax smin smax
cj = json.load(open(os.path.join(cdir, "case_%s_routed.json" % mode)))["modules"]["top"]["cells"][c4]["connections"]
outs = [z for z in ("CO0", "CO1", "CO2", "CO3") if cj.get(z)]
# the arc lines as written (FAST_MIN:SLOW_MIN:SLOW_MAX) /* FAST_MAX */
got = {}
cur = None
for l in open(sdf):
    m = re.search(r"\(INSTANCE\s+(\S*?)\)", l)
    if m: cur = tighten.unescape(m.group(1))
    m = re.search(r"\(IOPATH DI0 (\S+) \((\d+):(\d+):(\d+)\).*?FAST_MAX (\d+)", l)
    if m and cur == c4:
        got[m.group(1)] = (int(m.group(2)), int(m.group(5)), int(m.group(3)), int(m.group(4)))
ok = True
print("case: %s/%s  tile type %s site type %s  mode %s  outputs %s" % (site, "CARRY4", tt, st, mode, " ".join(outs)))
# 1. the walk, on the SDF's first column (what tighten reads) and on a SLOW_MAX copy (signoff's max side)
def walk_on(path):
    tighten.SDF_OUT_PINS.clear(); tighten.SDF_IN_PINS.clear()
    e, _, _, _ = tighten.parse_sdf(pathlib.Path(path))
    starts = [p for p in e if p.startswith(lut + "/A")]
    return e, starts
smax = sdf + ".smax"
with open(smax, "w") as f:
    for l in open(sdf):
        m = re.search(r"\((\d+):(\d+):(\d+)\)\s*\((\d+):(\d+):(\d+)\)", l)
        if m and ("IOPATH" in l or "INTERCONNECT" in l):
            c = m.group(3); l = l[:m.start()] + "(%s:%s:%s) (%s:%s:%s)" % ((c,) * 6) + l[m.end():]
        f.write(l)
for col, path, ci in (("FAST_MIN", sdf, 0), ("SLOW_MAX", smax, 3)):
    e, starts = walk_on(path)
    if not starts:
        print("FAIL [%s] no edge out of any input pin of %s" % (col, lut)); ok = False; continue
    for s in starts:
        b = tighten.walk(e, s, set(), True)
        di = b.get(c4 + "/DI0")
        for z in outs:
            a = b.get(c4 + "/" + z)
            if a is None:
                print("FAIL [%s] %s -> %s/%s: NOT REACHED (the walk enters DI0 at %s ps and has no edge out)" % (col, s.split("/")[-1], "CARRY4", z, di)); ok = False
            elif a != di + expect(z)[ci]:
                print("FAIL [%s] %s -> %s: %d ps, expected DI0 %d + prjxray %d" % (col, s.split("/")[-1], z, a, di, expect(z)[ci])); ok = False
            else:
                print("ok   [%s] %s -> %s: %d ps = DI0 arrival %d + prjxray DI0->%s %d" % (col, s.split("/")[-1], z, a, di, z, expect(z)[ci]))
# 2. every corner of every arc
for z in outs:
    x = expect(z)
    if got.get(z) != x:
        print("FAIL arc DI0->%s: written %s (fmin, fmax, smin, smax), prjxray %s" % (z, got.get(z), x)); ok = False
    else:
        print("ok   arc DI0->%s: %s (fmin, fmax, smin, smax) = prjxray" % (z, x))
print("RESULT %s mode=%s" % ("PASS" if ok else "FAIL", mode))
sys.exit(0 if ok else 1)
