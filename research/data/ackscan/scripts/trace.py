#!/usr/bin/env python3
"""trace.py FLAT_JSON TOP FROM_PIN TO_PIN -- one storage-free path FROM -> TO (BFS), with each net's names."""
import sys, json, re
sys.path.insert(0, __import__("os").path.dirname(__file__))
from ackscan import build, inst
path, top, a, b = sys.argv[1:5]
edges, back, stops, types, drv = build(path, top)
m = json.load(open(path))["modules"][top]
bitnames = {}
for n, nn in m["netnames"].items():
    for bt in nn["bits"]:
        bitnames.setdefault(bt, []).append(n)
pinbit = {}
for cn, c in m["cells"].items():
    for port, bits in c["connections"].items():
        for i, bt in enumerate(bits):
            pinbit[f"{cn}/{port}" if len(bits) == 1 else f"{cn}/{port}[{i}]"] = bt
par, st = {a: None}, [a]
from collections import deque
q = deque([a])
while q:
    u = q.popleft()
    if u == b:
        break
    if u != a and u in stops:
        continue
    for d, _ in edges.get(u, ()):
        if d not in par:
            par[d] = u
            q.append(d)
if b not in par:
    print("no path"); sys.exit(1)
p, chain = b, []
while p is not None:
    chain.append(p); p = par[p]
for x in reversed(chain):
    nm = bitnames.get(pinbit.get(x), [])
    print("  %-70s %s%s" % (x, types.get(inst(x), ""), ("   net: " + ",".join(sorted(nm, key=len)[:3])) if nm else ""))
