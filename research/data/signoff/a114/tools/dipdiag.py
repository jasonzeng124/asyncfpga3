#!/usr/bin/env python3
"""dipdiag.py SO_DIR -- per A'j row: derivation nodes, joins, crossing joins, and the largest node dip (A114 recursion)"""
import json, os, sys
sys.path.insert(0, sys.argv[2] if len(sys.argv) > 2 else "/tmp/bot/tmp/wt_a114/research/tools")
import signoff_joindip as J
so = sys.argv[1]
jf, js = J.load(so, "fast"), J.load(so, "slow")
for par in sorted(set(jf) | set(js)):
    rF, rS = jf.get(par), js.get(par)
    if not rF or not rS:
        print(par, "missing at one corner"); continue
    nn = nj = nx = 0; maxD = 0.0; maxj = 0.0; nfl = 0
    for S in rF["S"]:
        for tag in ("own", "cred"):
            dF, dS = rF["S"][S].get(tag), rS["S"].get(S, {}).get(tag)
            if not dF or not dS:
                continue
            try:
                merged, tg = J.merge(dF, dS)
            except J.Bad as ex:
                print(par, S, tag, "BAD", ex); continue
            D = J.walk_dips(merged)
            nn += len(merged)
            for key, kind, aF, aS, ins in merged:
                if kind == "j":
                    nj += 1
                    cf = {i for i, x in enumerate(ins) if x[1] == aF}; cs = {i for i, x in enumerate(ins) if x[2] == aS}
                    if not (cf & cs):
                        nx += 1
                    maxj = max(maxj, D[key])
                maxD = max(maxD, D[key])
        nfl += bool(rF["S"][S].get("floor")) + bool(rS["S"].get(S, {}).get("floor"))
    print("%s: pairs %d, launches %d, nodes %d, joins %d, crossing %d, max join D %.1f, max node D %.1f, floors %d" % (
        par.replace("bridge_i.udut.", ""), len(rF["pairs"]), len(rF["S"]), nn, nj, nx, maxj, maxD, nfl))
