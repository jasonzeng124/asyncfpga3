#!/usr/bin/env python3
"""T259: the audit's verdict: every RES / RB line the oracle (gen.py) expects, against the testbench's dump."""
import sys
exp = [l.split() for l in open(sys.argv[1]) if l.strip()]
got = {}
for l in open(sys.argv[2]):
    p = l.split()
    if p and p[0] in ("RES", "RB"):
        got.setdefault(tuple(p[:-1]), []).append(p[-1])
bad = miss = 0
first = ""
for e in exp:
    key, v = tuple(e[:-1]), e[-1]
    g = got.get(key)
    if not g:
        miss += 1
    elif g[0] != v:
        bad += 1
        first = first or f"{' '.join(key)} got {g[0]} want {v}"
print(("OWN-OK" if not bad and not miss else "OWN-BAD" if bad else "OWN-INCOMPLETE")
      + f" {len(exp)} checked, {bad} wrong, {miss} missing" + (f" ({first})" if first else ""))
