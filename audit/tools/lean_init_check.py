#!/usr/bin/env python3
"""lean_init_check.py (audit): transcription fidelity of formal's generated Formal/Band gate lists against the route's
own FASM. For every LUT gate `{ name := "SLICE_XxYy.<L>LUT.O6|O5", k := K, init := N, ... }` of the Lean files, the
FASM's `<TILE>.SLICE<L|M>_X<0|1>.<L>LUT.INIT[63:0]` of that site (site -> tile and X0 / X1 from prjxray's
tilegrid.json: within a CLB tile the site with the smaller X is X0). O6 gates: the whole 64-bit INIT; O5 gates: the
low 32 bits (k <= 5). A LUT absent from the FASM counts as INIT 0. Own code, nothing imported from the audited branches.
    python3 -I lean_init_check.py TILEGRID.json ROUTE.fasm LEAN_FILE...
"""
import json
import re
import sys

tg = json.load(open(sys.argv[1]))
site2 = {}
for tile, t in tg.items():
    sites = t.get("sites", {})
    sl = sorted([(s, ty) for s, ty in sites.items() if s.startswith("SLICE_X")],
                key=lambda st: int(re.match(r"SLICE_X(\d+)Y", st[0]).group(1)))
    for i, (s, ty) in enumerate(sl):
        site2[s] = (tile, "%s_X%d" % (ty, i))
init = {}
R = re.compile(r"^(\S+)\.(SLICE[LM]_X[01])\.([A-D])LUT\.INIT\[(\d+):(\d+)\]\s*=\s*(\d+)'([bh])([0-9a-fA-F_]+)")
for ln in open(sys.argv[2]):
    m = R.match(ln.strip())
    if m:
        tile, sl, l, hi, lo, w, base, v = m.groups()
        val = int(v.replace("_", ""), 2 if base == "b" else 16)
        init[(tile, sl, l)] = init.get((tile, sl, l), 0) | (val << int(lo))
G = re.compile(r'def (g\d+) : Gate := \{ name := "(SLICE_X\d+Y\d+)\.([A-D])LUT\.(O[56])", k := (\d+), init := (\d+),')
PIPG = re.compile(r'def (g\d+) : Gate := \{ name := "(INT_[LR]_X\d+Y\d+\.[A-Z0-9_]+\.[A-Z0-9_]+)"')
feats = set(l.split("#")[0].strip().split()[0] for l in open(sys.argv[2]) if l.split("#")[0].strip())
npip = pbad = ntie = 0
n = bad = miss = 0
for f in sys.argv[3:]:
    for ln in open(f):
        mp = PIPG.search(ln)
        if mp:
            npip += 1
            if mp.group(2).endswith((".VCC_WIRE", ".GND_WIRE")):
                ntie += 1
                continue
            if mp.group(2) not in feats:
                pbad += 1
                if pbad <= 10:
                    print("PIP NOT IN FASM %s %s %s" % (f.split("/")[-1], mp.group(1), mp.group(2)))
            continue
        m = G.search(ln)
        if not m:
            continue
        g, site, l, o, k, nv = m.groups()
        n += 1
        if site not in site2:
            miss += 1; print("NO SITE", f, g, site); continue
        tile, sl = site2[site]
        fv = init.get((tile, sl, l), 0)
        want = fv if o == "O6" else fv & 0xFFFFFFFF
        lean = int(nv)
        if o == "O5":
            lean &= 0xFFFFFFFF
        if lean != want:
            bad += 1
            if bad <= 10:
                print("DIFF %s %s %s.%sLUT.%s k=%s lean %016x fasm %016x (%s.%s)" % (f.split("/")[-1], g, site, l, o, k, int(nv), fv, tile, sl))
print("LUT gates %d, INIT differs %d, site not in tilegrid %d; INT-tile PIP gates %d (of them VCC / GND tie-offs, prjxray default-on, not checked: %d), not a FASM feature %d" % (n, bad, miss, npip, ntie, pbad))
