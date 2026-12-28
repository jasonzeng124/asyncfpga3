#!/usr/bin/env python3
"""vcheck.py CORNER_SDF ANNOT_VERTEX ANNOT_CONTROL [REGEX] -- does the vertex run's annotated SDF hold exactly the arcs
meant? CORNER_SDF = corner_tri.py's (LO:LO:HI) SDF the two runs share; the control ran every arc at band 1 (HI), the vertex
the delay-chain cells (REGEX, default band_inst_list's '\\.chain\\.g\\[\\d+\\]\\.u$': their IOPATHs and every INTERCONNECT into
them) at band 0 (LO). Expected: the two annotated SDFs differ on exactly the chain arcs with LO != HI, the vertex holding
their LO sum and the control their HI sum (fr2.py's line-by-line diff of first values, same file order)."""
import re, sys
csdf, av, ac = sys.argv[1:4]
rx = re.compile(sys.argv[4] if len(sys.argv) > 4 else r'\.chain\.g\[\d+\]\.u$')
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
inst = None; n = lo = hi = 0; nall = 0
for ln in open(csdf):
    m = re.search(r"\(INSTANCE\s+([^)]*)\)", ln)
    if m: inst = m.group(1).strip().replace("\\", "")
    t = RE_TRI.search(ln)
    if not t: continue
    if "(IOPATH" in ln: hit = bool(inst and rx.search(inst))
    elif "(INTERCONNECT" in ln: hit = bool(rx.search(ln.split()[2].replace("\\", "").rsplit("/", 1)[0]))
    else: continue
    nall += 1
    if hit and t.group(1) != t.group(3):
        n += 1; lo += int(t.group(1)); hi += int(t.group(3))
a = open(av).read().split("\n"); b = open(ac).read().split("\n")
if len(a) != len(b): sys.exit("vcheck: annotated SDFs differ in length (%d vs %d lines)" % (len(a), len(b)))
d = sa = sb = 0
for x, y in zip(a, b):
    if x == y: continue
    va = re.findall(r"\((-?[\d.]+):", x); vb = re.findall(r"\((-?[\d.]+):", y)
    if not va: continue
    d += 1; sa += float(va[0]); sb += float(vb[0])
print("vcheck: corner SDF: %d arcs, %d chain arcs with LO != HI (LO sum %d, HI sum %d)" % (nall, n, lo, hi))
print("vcheck: annotated: %d differing delay lines, vertex sum %.0f, control sum %.0f" % (d, sa, sb))
ok = d == n and round(sa) == lo and round(sb) == hi
print("vcheck: %s" % ("EXACT (the vertex differs from the control on the chain arcs only, at their LO)" if ok else "MISMATCH"))
sys.exit(0 if ok else 1)
