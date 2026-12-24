#!/usr/bin/env python3
"""kwin.py WORK [MARKER] -- the owner's per-call measure (PROGRAM 22:34): the GLS kernel window, core request rise ->
done rise, per call, from a meas_dump.sh WORK dir (dump.vcd, nets.map, netlist_baked.v). start = the Q of the bench's
req_core flop, done = core_o_req (ctnets.py, trace38's). NRUNS=2: each vector runs twice; the first run of each is
the figure (run 2 printed as a check). MARKER (default n60__2_req): its rises inside each window give the
iterations per call and the mean rise-to-rise interval inside the windows (ns per iteration, all iterations incl.
the first, so it is the kernel's own average, not the steady mode). No cause walk (trace38's calltrace.py does that)."""
import sys, os, collections
sys.path.insert(0, os.path.join(os.environ["DCTL_R"], "research/tools/itercost"))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from trace import load_vcd   # noqa: E402
from ctnets import start_done   # noqa: E402


class _N:
    def __init__(self, W):
        self.inv = {}
        for l in open(W + "/nets.map"):
            p = l.split()
            if len(p) >= 2 and not l.startswith("#"): self.inv.setdefault(p[1], p[0])


W = sys.argv[1]; mk = sys.argv[2] if len(sys.argv) > 2 else "n60__2_req"
N = _N(W); q, d = start_done(W, N)
mids = [v for k, v in N.inv.items() if k == "bridge_i.udut." + mk or k == mk]
if q is None or d is None or not mids: sys.exit("kwin: start %s done %s marker %s" % (q, d, mids))
want = {q, d, *mids}
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in want)
rises = lambda n: sorted(t for t, v in ev.get(n, []) if v == "1")
st, dn, mr = rises(q), rises(d), sorted(t for m in mids for t in rises(m))
pairs = []
for t1 in dn:
    t0 = max([t for t in st if t < t1], default=None)
    if t0 is not None and (not pairs or pairs[-1][0] != t0): pairs.append((t0, t1))
r1, r2 = pairs[0::2], pairs[1::2]
print("# start %s done %s marker %s; %d windows (NRUNS=2: %d calls)" % (q, d, mk, len(pairs), len(r1)))
print("call  window_ps  run2_ps  iters  ps_per_iter(mean of marker intervals in the window)")
S = I = IT = 0
for i, (t0, t1) in enumerate(r1):
    m = [t for t in mr if t0 <= t <= t1]
    iv = [b - a for a, b in zip(m, m[1:])]
    pi = sum(iv) / len(iv) if iv else float("nan")
    w2 = (r2[i][1] - r2[i][0]) if i < len(r2) else -1
    print("%3d %10d %9d %6d %10.1f" % (i, t1 - t0, w2, len(m), pi))
    S += t1 - t0; I += sum(iv); IT += len(iv)
print("SUM window %d ps over %d calls; iterations-interval mean %.1f ps over %d intervals; run2==run1 %s" % (
    S, len(r1), I / IT if IT else float("nan"), IT, all(abs((b[1] - b[0]) - (a[1] - a[0])) < 2 for a, b in zip(r1, r2))))
