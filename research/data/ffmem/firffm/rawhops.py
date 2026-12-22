#!/usr/bin/env python3
"""rawhops.py WORK ROUTED_JSON CALL [--from NET] [--to NET] [--win T0,T1] -- calltrace.py's walk for one call, every hop
printed (time from the call's start, the hop's ps, rise/fall, the logical cell name, its role), optionally only the
hops ending in [T0, T1] ps after the start.  Same sources and same exactness as calltrace.py (fid model, slack 0)."""
import sys, os, argparse
R = os.environ.get("REPO", "/tmp/bot/tmp/firffm/wt_ffm")   # firffm: the arm worktree (flow v30 tools), was trace37's wt
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import Net, load_vcd, Trace          # noqa: E402
from categorize import bel_names, load_names, logical, role   # noqa: E402
ap = argparse.ArgumentParser()
ap.add_argument("work"); ap.add_argument("rj"); ap.add_argument("call", type=int)
ap.add_argument("--from", dest="frm", default=""); ap.add_argument("--to", default="")
ap.add_argument("--win", default="")
a = ap.parse_args(); W = a.work
N = Net(W, os.path.join(R, "cells/gls/prims.v")); ev = load_vcd(W + "/dump.vcd"); T = Trace(N, ev)
bels = bel_names(a.rj); cn = load_names(W)
def net_of(name):
    if name in N.inv: return N.inv[name]
    c = [k for k, v in N.name.items() if v == name or v.endswith("." + name)]
    return c[0] if c else None
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ctnets import start_done   # noqa: E402
_q, _d = start_done(W, N)
to = net_of(a.to) if a.to else _d
frm = net_of(a.frm) if a.frm else _q
rises = lambda n: [t for t, v in ev.get(n, []) if v == "1"]
pairs = []
for t1 in rises(to):
    t0 = max([t for t in rises(frm) if t < t1], default=None)
    if t0 is not None and (not pairs or pairs[-1][0] != t0): pairs.append((t0, t1))
t0, t1 = pairs[a.call]
hops, end = T.chain(to, t1, lambda n, t: n == frm)
w0, w1 = (int(x) for x in a.win.split(",")) if a.win else (0, 10**12)
print("# call %d: start %d, done %d, latency %d ps, walk end %s" % (a.call, t0, t1, t1 - t0, end[0]))
for h in reversed(hops):
    tt = h["tout"] - t0
    if not (w0 <= tt <= w1): continue
    ln = logical(h["cell"], h["port"], cn, bels)
    print("%8d %6d %s %-6s %-70s %s" % (tt, h["tout"] - h["t"], "R" if h["edge"] == "1" else "F",
          role(ln) if ln.startswith("bridge_i.udut.") else "-", ln[:70], N.name.get(h["out"], h["out"])[:60]))
