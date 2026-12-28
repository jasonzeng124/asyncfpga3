#!/usr/bin/env python3
"""walk.py WORK ROUTED_JSON NET T_ABS T_STOP [LOAD0] -- trace.py's critical walk (Trace.chain, fid model, slack 0) back
from the event of NET at T_ABS ps (absolute dump time) until the walk reaches a time before T_STOP; the dump is read only
from LOAD0 (default T_STOP - 300000) to T_ABS. Prints every hop (absolute time, hop ps, edge, kind, logical cell, out
net), newest last, and marks the rises of bridge_i.udut.n20_req (mux3 output, the inner trip's start). Read-only."""
import sys, os
R = os.environ.get("REPO", "/tmp/bot/tmp/firffm/wt_ffm")
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from trace import Net, Trace                 # noqa: E402
from categorize import bel_names, load_names, logical, role   # noqa: E402
import collections
W, RJ, NET, TA, TS = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), int(sys.argv[5])
L0 = int(sys.argv[6]) if len(sys.argv) > 6 else TS - 300000
N = Net(W, os.path.join(R, "cells/gls/prims.v"))
ev, t = collections.defaultdict(list), 0
with open(W + "/dump.vcd") as f:
    ids = {}
    for line in f:
        if line.startswith("$var"):
            p = line.split()
            if p[4].startswith("n"): ids.setdefault(p[3], []).append(p[4])
        elif line.startswith("$enddefinitions"): break
    for line in f:
        c = line[:1]
        if c == "#":
            t = int(line[1:])
            if t > TA: break
            continue
        if t < L0: continue
        if c and c in "01xz":
            for n in ids.get(line[1:].strip(), ()): ev[n].append((t, c))
T = Trace(N, ev)
bels = bel_names(RJ); cn = load_names(W)
n0 = N.inv[NET] if NET in N.inv else NET
hops, end = T.chain(n0, TA, lambda n, tt: tt < TS)
print("# walk back from %s @ %d to < %d: %d hops, end %s @ %d" % (NET, TA, TS, len(hops), end[0], end[2]))
for h in reversed(hops):
    ln = logical(h["cell"], h["port"], cn, bels)
    on = N.name.get(h["out"], h["out"])
    mark = "   <== n20 R" if on == "bridge_i.udut.n20_req" and h["edge"] == "1" else ""
    print("%9d %6d %s %-6s %-70s %s%s" % (h["tout"], h["tout"] - h["t"], "R" if h["edge"] == "1" else "F",
          role(ln) if ln.startswith("bridge_i.udut.") else "-", ln[:70], on[:60], mark))
