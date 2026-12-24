#!/usr/bin/env python3
"""a115_q3_delta_test.py TREE [--neg stops|clk] -- formal A115 Q3: rule C's hold bound is best + delta, delta = the
shortest path over EVERY arc (through storage: tighten.walk would stop at the station's udone) from the ack (the uco
line's last element) to any ADDRARDADDR / DIADI / WEA pin of the SAME RAM, a RAM clock pin not walked through.

A constructed graph, the shape formal found on gather_s4 (ack -> uackj -> udone O5 (storage) -> the port's mux LUT ->
a DIADI pin), plus three traps: a shorter path through the RAM's own CLKARDCLK (clock -> DO -> a payload pin: the next
access, not this one's payload; must not be taken), a shorter path to ANOTHER RAM's DIADI pin (not this RAM's), and a
longer path to this RAM's ADDRARDADDR that avoids udone. The expected delta is a brute force over every simple path
(computed here, not pasted). PASS iff TREE's tighten.hold_delta returns that delta and the DIADI pin. 0647ce6577 has
no hold_delta: FAIL. --neg stops: hold_delta made to stop at storage nodes (tighten.storage_nodes) -> it misses the
udone path; --neg clk: made to walk through CLKARDCLK -> it takes the clock path. Either NEG must FAIL."""
import os, sys
tree = sys.argv[1]
neg = sys.argv[sys.argv.index("--neg") + 1] if "--neg" in sys.argv else None
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], "/dev/null"]
import tighten as T                           # noqa: E402

P = "bridge_i.udut.uctl_uport."
ACK, RAM, RAM2 = P + "umem0.uco.chain.g[3].u/O6", P + "umem0.uram", P + "umem1.uram"
ARCS = [(ACK, P + "uackj.g2.u.u/I0", 120), (P + "uackj.g2.u.u/I0", P + "uackj.g2.u.u/O6", 124),
        (P + "uackj.g2.u.u/O6", "bridge_i.udut.uload0.udone$LUT5/I0", 260),
        ("bridge_i.udut.uload0.udone$LUT5/I0", "bridge_i.udut.uload0.udone$LUT5/O5", 150),
        ("bridge_i.udut.uload0.udone$LUT5/O5", P + "mux12/I3", 310), (P + "mux12/I3", P + "mux12/O6", 124),
        (P + "mux12/O6", RAM + "/DIADI12", 288),
        (ACK, RAM + "/CLKARDCLK", 40), (RAM + "/CLKARDCLK", RAM + "/DOADO3", 900), (RAM + "/DOADO3", RAM + "/WEA0", 30),
        (ACK, RAM2 + "/DIADI0", 15),
        (ACK, P + "slow/I0", 1500), (P + "slow/I0", P + "slow/O6", 124), (P + "slow/O6", RAM + "/ADDRARDADDR5", 700)]
edges = {}
for a, b, w in ARCS:
    edges.setdefault(a, []).append((b, w))
pay = lambda p: p.startswith(RAM + "/") and any(p[len(RAM) + 1:].startswith(x) for x in ("ADDRARDADDR", "DIADI", "WEA"))
best = [None]


def dfs(u, t, seen):                           # every simple path, not through a CLKARDCLK pin
    if pay(u):
        if best[0] is None or t < best[0][0]:
            best[0] = (t, u)
        return
    if u.endswith("/CLKARDCLK"):
        return
    for v, w in edges.get(u, ()):
        if v not in seen:
            dfs(v, t + w, seen | {v})


dfs(ACK, 0, {ACK})
want = best[0]
if not hasattr(T, "hold_delta"):
    print("FAIL A115 Q3 delta: no hold_delta in this tree (want %d ps to %s)" % (want[0], want[1].rsplit("/", 1)[1]))
    sys.exit(1)
hd = T.hold_delta
if neg == "stops":                            # a walk that stops at storage nodes (as tighten.walk does)
    st = set(T.storage_nodes(edges)) | {"bridge_i.udut.uload0.udone$LUT5/O5"}

    def hd(e, a, r, limit=200000):
        return T.hold_delta({u: (l if u not in st else []) for u, l in e.items()}, a, r, limit)
elif neg == "clk":                            # a walk through the RAM clock pin
    def hd(e, a, r, limit=200000):
        e2 = {u: l for u, l in e.items()}
        e2[a] = list(e2.get(a, ())) + [(d2, w0 + w1 + w2) for c, w0 in e.get(a, ()) if c.endswith("/CLKARDCLK")
                                       for d, w1 in e.get(c, ()) for d2, w2 in e.get(d, ())]
        return T.hold_delta(e2, a, r, limit)
got = hd(edges, ACK, RAM)
ok = got == want
print("%s A115 Q3 delta: hold_delta %s, want %d ps to %s (traps: the clock path %d ps, the other RAM %d ps, the "
      "udone-free ADDR path %d ps)" % (
          "PASS" if ok else "FAIL", "%s ps to %s" % (got[0], (got[1] or "-").rsplit("/", 1)[-1]) if got else got,
          want[0], want[1].rsplit("/", 1)[1], 40 + 900 + 30, 15, 1500 + 124 + 700))
sys.exit(0 if ok else 1)
