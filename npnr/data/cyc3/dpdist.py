#!/usr/bin/env python3
"""dpdist.py PAIRS_JSON REPORT ROUTED_JSON [MACRO]: each walked data path's wire hops (from dpnets.py's report) with the
slice distance nextpnr placed them at, summarised by distance class as hops.py does."""
import json, re, sys, collections
pairs, rep, rj = sys.argv[1:4]; only = sys.argv[4] if len(sys.argv) > 4 else None
m = json.load(open(rj))["modules"]; m = m[list(m)[0]]
SL = re.compile(r"SLICE_X(\d+)Y(\d+)")
def loc(inst):
    for n in (inst, re.sub(r"\$LUT[56]$", "", inst), re.sub(r"\$(LUT|CARRY)[^.]*$", "", inst)):
        c = m["cells"].get(n)
        if c:
            b = c.get("attributes", {}).get("NEXTPNR_BEL", "")
            s = SL.search(b)
            if s: return int(s.group(1)), int(s.group(2))
    return None
def cls(a, b):
    if a is None or b is None: return "?"
    dx, dy = abs(a[0] // 2 - b[0] // 2), abs(a[1] - b[1])
    if a == b: return "same slice"
    d = max(dx, dy)
    return "same CLB" if d == 0 else "1-2" if d <= 2 else "3-5" if d <= 5 else "6-10" if d <= 10 else ">10"
cur = None; tot = collections.defaultdict(lambda: [0, 0])
for ln in open(rep):
    h = re.match(r"^(BD_SZ_\S+) @(\S+):", ln)
    if h: cur = (h.group(1), h.group(2)); continue
    w = re.match(r"^\s+wire\s+(\d+)\s+(\S+) -> (\S+)", ln)
    if w and cur and (only is None or cur[0] == only):
        a, b = w.group(2).rpartition("/")[0], w.group(3).rpartition("/")[0]
        k = cls(loc(a), loc(b)); ps = int(w.group(1))
        tot[(cur, k)][0] += 1; tot[(cur, k)][1] += ps
for (c, k), (n, ps) in sorted(tot.items()):
    print("%-48s @%s  %-10s %3d hops %6d ps  mean %4d" % (c[0], c[1], k, n, ps, ps // max(n, 1)))
