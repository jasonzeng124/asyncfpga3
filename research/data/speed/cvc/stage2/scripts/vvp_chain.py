#!/usr/bin/env python3
"""vvp_chain.py VVPTEXT LABEL [DEPTH] -- print the functor tree feeding LABEL in an iverilog .vvp file (type, args)."""
import re, sys
txt = open(sys.argv[1]).read().split("\n")
defs = {}
for l in txt:
    m = re.match(r"^(L_0x[0-9a-f]+|v0x[0-9a-f]+_0|V_0x\S+) (\.\S+)(.*)$", l)
    if m:
        defs[m.group(1)] = (m.group(2), m.group(3))
# .net "name", msb lsb, DRIVER;
seen = set()
def walk(lab, d, ind):
    if lab not in defs:
        print(ind + lab + " (?)"); return
    t, a = defs[lab]
    nm = re.search(r'"([^"]+)"', a)
    print(ind + "%s %s %s" % (lab[-6:], t, (nm.group(1) if nm else a.strip()[:60])))
    if d == 0 or lab in seen or t in (".modpath",):
        return
    seen.add(lab)
    for x in re.findall(r"(L_0x[0-9a-f]+|v0x[0-9a-f]+_0)", a):
        if t == ".net" and x == lab: continue
        walk(x, d - 1, ind + "  ")
walk(sys.argv[2], int(sys.argv[3]) if len(sys.argv) > 3 else 10, "")
