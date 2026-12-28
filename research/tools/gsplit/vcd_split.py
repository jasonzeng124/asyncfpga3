#!/usr/bin/env python3
"""vcd_split.py NETLIST CLASS_TSV WIN.vcd -- value changes per net over a VCD window, attributed to the class of the
cell that drives the net (through its ICBUFs: a routed wire's changes count for the cell at its source).  Prints, per
class, the changes on cell outputs (n nets) and on routed wires (ICBUF outputs, w nets).  This is the event split of
the simulation: each value change is one scheduled update plus the evaluation of every functor it fans out to."""
import sys, os, re, collections
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../cells/gls/ps"))
from gsplit_lib import parse_netlist
nl, ct, vcd = sys.argv[1:4]
_, _, insts, _ = parse_netlist(nl)
cls = {}
for ln in open(ct):
    a, b, _ = ln.rstrip("\n").split("\t")
    cls[a] = b
drv = {}
for i in insts:
    for p, n in i.outs().items():
        drv[n] = i
def src_cls(n):
    seen = 0
    while n in drv and drv[n].typ == "ICBUF":
        n = drv[n].ports["I"]; seen += 1
    return cls.get(drv[n].name, "undriven") if n in drv else "undriven"
code2net = {}
cnt = collections.Counter()
f = open(vcd)
for ln in f:
    if ln.startswith("$var"):
        t = ln.split()
        code2net.setdefault(t[3], []).append(t[4])
    elif ln.startswith("$enddefinitions"):
        break
byc = collections.Counter()
for ln in f:
    c = ln[0]
    if c in "01xzXZ":
        byc[ln[1:].strip()] += 1
    elif c in "bB":
        byc[ln.split()[1]] += 1
tot = collections.Counter()
for code, k in byc.items():
    for n in code2net.get(code, []):
        if re.fullmatch(r"[nw]\d+", n):
            tot[(src_cls(n), n[0])] += k
        else:
            tot[("model/other regs", "r")] += k
allc = sum(tot.values())
print("value changes in the window: %d" % allc)
for c in sorted({k for k, _ in tot}, key=lambda c: -sum(v for (k, _), v in tot.items() if k == c)):
    a, b, r = tot[(c, "n")], tot[(c, "w")], tot[(c, "r")]
    print("%-18s cell outputs %10d  routed wires %10d  regs %8d  total %10d  %5.1f %%" % (c, a, b, r, a + b + r, 100.0 * (a + b + r) / allc))
