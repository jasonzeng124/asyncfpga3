#!/usr/bin/env python3
"""calltrace.py WORK ROUTED_JSON [--calls a,b] [--hops] [--from NET] [--to NET] -- where one call's time goes, from a
full-stack GLS dump (keep/meas_dump.sh: netlist_baked.v, nets.map, names.map, dump.vcd).

Per call: the kernel's start (the rise of FROM, default bridge_i.i_req_pl's driver net: the bench's req_core) to its
done (the rise of TO, default bridge_i.o_req_pl: the wrapper's ucomplete join of the kernel's ends).  The done edge is
walked back cause by cause (research/tools/itercost/trace.py Trace.cause: the fid model makes every hop exact,
t_out = t_src + wire + arc + slack, slack 0) until the walk reaches FROM.  The hops tile the call's latency.  Each hop is
charged to the kernel instance of the cell it passes through (the first name under bridge_i.udut., from the routed
JSON's BEL names; 'wrapper' for bridge_i.* outside udut) and to the direction of its output edge (rise / fall: a fall
on the critical chain is a return-to-zero phase).  Delay-line elements (role 'delay') are reported apart.
Prints, per call: latency, the instance x direction table (ps), and with --hops the merged timeline.
The bench's own fixed cost (S_ISSUE's cycle, the 2-flop o_req synchronizer) is OUTSIDE this window.
"""
import sys, os, re, collections, argparse
R = os.environ.get("REPO", "/tmp/bot/tmp/firffm/wt_ffm")   # firffm: the arm worktree (flow v30 tools), was trace37's wt
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import Net, load_vcd, Trace          # noqa: E402
from categorize import bel_names, load_names, logical, role   # noqa: E402

ap = argparse.ArgumentParser()
ap.add_argument("work"); ap.add_argument("rj")
ap.add_argument("--calls", default="")
ap.add_argument("--hops", action="store_true")
ap.add_argument("--from", dest="frm", default="")
ap.add_argument("--to", default="")
ap.add_argument("--maxcalls", type=int, default=40)
a = ap.parse_args()
W = a.work
N = Net(W, os.path.join(R, "cells/gls/prims.v"))
ev = load_vcd(W + "/dump.vcd"); T = Trace(N, ev)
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
if to is None or frm is None:
    sys.exit("calltrace: no net for %s / %s (nets.map)" % (a.to, a.frm or "i_req_pl"))
print("# done net %s = %s; start net %s = %s" % (to, N.name.get(to), frm, N.name.get(frm)))
rises = lambda n: [t for t, v in ev.get(n, []) if v == "1"]
st_r, dn_r = rises(frm), rises(to)
pairs = []
for t1 in dn_r:
    t0 = max([t for t in st_r if t < t1], default=None)
    if t0 is not None and (not pairs or pairs[-1][0] != t0): pairs.append((t0, t1))
print("# %d calls (start rise -> done rise) in the dump" % len(pairs))
want = set(int(x) for x in a.calls.split(",") if x) if a.calls else None
tot_inst = collections.Counter(); ncalls = 0


def inst_of(cell, port):
    ln = logical(cell, port, cn, bels)
    if ln.startswith("bridge_i.udut."):
        return ln[len("bridge_i.udut."):].split(".")[0], ln
    if ln.startswith("bridge_i."):
        return "wrapper:" + ln[len("bridge_i."):].split(".")[0], ln
    return "harness", ln


for ci, (t0, t1) in enumerate(pairs[:a.maxcalls]):
    if want is not None and ci not in want: continue
    hops, end = T.chain(to, t1, lambda n, t: n == frm)
    if end[0] != "STOP":
        print("call %d: walk did not reach the start (%s %s @ %d)" % (ci, end[0], N.name.get(end[1], end[1]), end[2])); continue
    bad = [h for h in hops if h["slack"] != 0]
    by = collections.Counter(); byd = collections.Counter(); seq = []
    for h in reversed(hops):          # oldest first
        dt = h["tout"] - h["t"]
        inst, ln = inst_of(h["cell"], h["port"])
        d = "rise" if h["edge"] == "1" else "fall"
        rl = role(ln) if ln.startswith("bridge_i.udut.") else "wrapper"
        by[(inst, d)] += dt; byd[(rl, d)] += dt
        if seq and seq[-1][0] == inst and seq[-1][1] == d:
            seq[-1][2] += dt; seq[-1][3] += 1; seq[-1][5] = h["tout"]
        else:
            seq.append([inst, d, dt, 1, h["t"], h["tout"], N.name.get(h["out"], h["out"])])
    lat = t1 - t0; ncalls += 1
    print("\ncall %d: start %d ps, done %d ps, latency %d ps, %d hops (slack != 0: %d)" % (ci, t0, t1, lat, len(hops), len(bad)))
    for k, v in sorted(by.items(), key=lambda kv: -kv[1]):
        print("  %-48s %-4s %7d ps  %5.1f %%" % (k[0], k[1], v, 100.0 * v / lat))
        tot_inst[k] += v
    print("  by role: " + ", ".join("%s/%s %d" % (k[0], k[1], v) for k, v in sorted(byd.items(), key=lambda kv: -kv[1])))
    if a.hops:
        for s in seq:
            print("    %9d -> %9d  %-40s %-4s %6d ps (%d hops) %s" % (s[4] - t0, s[5] - t0, s[0], s[1], s[2], s[3], s[6]))
