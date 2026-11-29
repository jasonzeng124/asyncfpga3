#!/usr/bin/env python3
"""T191: sum formal's decoded routing arcs (pip / hop gates) from a RAM pin back to its driving cell output, in formal's
pinned net (c = 0 -> fmin, c = 1 -> smin), and in the unpinned net at band p (fmin + p (smax - fmin)).
usage: route_sum.py PINNED_NET UNPINNED_NET SITE PIN..."""
import json, sys
P = json.load(open(sys.argv[1])); N = json.load(open(sys.argv[2])); site = sys.argv[3]; pins = sys.argv[4:]
names = P["nodes"]; idx = {n: i for i, n in enumerate(names)}
drvP = {g["out"]: g for g in P["gates"]}; drvN = {g["out"]: g for g in N["gates"]}
rg = [g for g in P["gates"] if g["kind"] == "ram" and g["ram"]["site"] == site][0]
for pin in pins:
    u = [x for x in rg["ins"] if names[x].endswith("_" + pin) or names[x].endswith("/" + pin) or names[x].endswith(pin)]
    if not u: print(pin, "not found"); continue
    u = u[0]; s0 = s1 = sb = 0.0; hops = 0; v = u
    while v in drvP and drvP[v]["kind"] in ("pip", "hop"):
        gp, gn = drvP[v], drvN[v]; e, f = gp["arcs"][0], gn["arcs"][0]
        s0 += e["fmin"]; s1 += e["smin"]; sb += f["fmin"] + 0.222 * (f["smax"] - f["fmin"]); hops += 1
        v = gp["ins"][0]
    print("%s %s: %d routing gates from %s; pinned c=0 sum %.0f ps, c=1 sum %.0f ps; unpinned at band 0.222 %.1f ps; driver kind %s" % (
        site, pin, hops, names[v], s0, s1, sb, drvP[v]["kind"] if v in drvP else "free"))
