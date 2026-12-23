#!/usr/bin/env python3
"""aud_srsrc.py NETLIST_BAKED CLASS_TSV -- auditor: for every ASYNC flop, the clocked / PS7 sources of its SR cone
(through comb cells).  Prints a histogram of source sets: if every set is {the PS7 reset net}, async SR -> Q paths
move only at the start-up reset."""
import sys, collections
sys.path.insert(0, "/tmp/bot/t272/a1/scripts")
import aud_net
cells = aud_net.parse(sys.argv[1]); cls = {l.split("\t")[0]: l.split("\t")[1] for l in open(sys.argv[2])}
drv = {}
for c in cells:
    for p, n in aud_net.outs(c).items():
        drv[n] = (c, p)
def src(n):
    while n in drv and drv[n][0].typ == "ICBUF":
        n = drv[n][0].pins["I"]
    return n
memo = {}
def sources(n):
    s = src(n)
    if s in memo: return memo[s]
    memo[s] = frozenset()
    if s not in drv: r = frozenset()
    else:
        c, p = drv[s]
        if c.typ in ("PSEUDO_GND", "PSEUDO_VCC"): r = frozenset()
        elif c.typ in ("SLICE_LUTX", "SELMUX2_1", "CARRY4") and cls.get(c.name) not in ("kernel", "loop"):
            r = frozenset().union(*[sources(x) for x in aud_net.ins(c).values()])
        else: r = frozenset([(s, c.typ, cls.get(c.name))])
    memo[s] = r; return r
h = collections.Counter()
for c in cells:
    if c.typ == "SLICE_FFX" and c.par.get("ASYNC") == "1'b1":
        h[(cls.get(c.name), tuple(sorted(sources(c.pins["SR"]))))] += 1
for (k, s), v in sorted(h.items(), key=lambda x: -x[1]):
    print(v, k, s)
