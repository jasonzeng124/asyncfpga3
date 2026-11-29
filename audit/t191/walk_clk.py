#!/usr/bin/env python3
"""T191: print formal's pinned-net structure behind one RAM pin (own walk, not ramsafe's): every LUT on the way back from
the pin, its non-constant inputs (source LUT / free node) with the pinned c=0 arc (lo) of the pin plus the routing sum
into it; follows the input named by FOLLOW substrings in order (else stops). usage: walk_clk.py NET SITE PIN DEPTH"""
import json, sys
P = json.load(open(sys.argv[1])); site, pin, depth = sys.argv[2], sys.argv[3], int(sys.argv[4])
names = P["nodes"]; drv = {g["out"]: g for g in P["gates"]}
rg = [g for g in P["gates"] if g["kind"] == "ram" and g["ram"]["site"] == site][0]
u = [x for x in rg["ins"] if names[x].endswith(pin)][0]
def back(v):
    s = 0
    while v in drv and drv[v]["kind"] in ("pip", "hop"):
        s += drv[v]["arcs"][0]["fmin"]; v = drv[v]["ins"][0]
    return v, s
def const(v):
    v, _ = back(v); return v in drv and drv[v]["kind"] == "const"
v, s = back(u); tot = s
print("%s %s <- routing %d ps <- %s" % (site, pin, s, names[v]))
for _ in range(depth):
    if v not in drv: print("  free node", names[v]); break
    g = drv[v]
    print("  gate %s kind %s init %s k %d" % (g["name"], g["kind"], hex(int(g["init"])) if "init" in g else "-", g["k"]))
    opts = []
    for q, w in enumerate(g["ins"]):
        if const(w): continue
        src, rs = back(w)
        sg = drv.get(src)
        print("    pin %d arc lo %d (c=1 %d) + routing %d from %s (%s)" % (q, g["arcs"][q]["fmin"], g["arcs"][q]["smin"], rs, names[src], sg["kind"] if sg else "free"))
        opts.append((q, src, rs))
    if len(opts) == 0: break
    # follow the input with the largest (arc + routing): the walk is for display only
    q, src, rs = max(opts, key=lambda o: g["arcs"][o[0]]["fmin"] + o[2])
    tot += g["arcs"][q]["fmin"] + rs
    print("    -> follow pin %d (running sum %d)" % (q, tot)); v = src
