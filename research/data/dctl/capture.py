#!/usr/bin/env python3
"""capture.py WORK CLOSE_NET QPREFIX DPREFIX [EDGE] -- the capture race of one latch bank in a GLS dump (fid: every arc a
transport delay, so a net's last move is its settle time). For every closing edge of CLOSE_NET (EDGE 0 = its fall,
the default: lt / a Muller C both close the latch on a fall; routed names without bridge_i.udut.), the last move of any
bit of the latch outputs QPREFIX[k] and of its inputs DPREFIX[k] before it (after the previous closing edge), and any
move of QPREFIX after it before the latch next opens. margin_q = close - last Q move (driver times: the enable's wire to
each LUT and the Q's feedback wire are not in it; the routed-SDF rule K is). Prints min / median over all closings."""
import sys, os, re, bisect, statistics as st
sys.path.insert(0, os.path.join(os.environ["SHARED"], "helpers/dctl/wt/research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, cn, qp, dp = sys.argv[1:5]; edge = sys.argv[5] if len(sys.argv) > 5 else "0"
names = {}
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) >= 2 and not l.startswith("#"):
        nm = p[1][len("bridge_i.udut."):] if p[1].startswith("bridge_i.udut.") else p[1]
        names.setdefault(nm, []).append(p[0])
cid = names.get(cn, [])
if not cid: sys.exit("capture: no net %s" % cn)
qids = [i for nm, ids in names.items() if re.fullmatch(re.escape(qp) + r"\[\d+\]", nm) for i in ids]
dids = [i for nm, ids in names.items() if re.fullmatch(re.escape(dp) + r"\[\d+\]", nm) for i in ids]
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in set(cid + qids + dids))
cl = sorted(t for i in cid for t, v in ev.get(i, []) if v == edge)
op = sorted(t for i in cid for t, v in ev.get(i, []) if v != edge)
qt = sorted(t for i in qids for t, v in ev.get(i, []))
dt = sorted(t for i in dids for t, v in ev.get(i, []))
mq, md, after = [], [], 0
for j, t in enumerate(cl):
    lo = cl[j - 1] if j else 0
    k = bisect.bisect_left(qt, t)
    if k and qt[k - 1] > lo: mq.append(t - qt[k - 1])
    k = bisect.bisect_left(dt, t)
    if k and dt[k - 1] > lo: md.append(t - dt[k - 1])
    nxt = op[bisect.bisect_right(op, t)] if bisect.bisect_right(op, t) < len(op) else 1 << 62
    a, b = bisect.bisect_right(qt, t), bisect.bisect_left(qt, nxt)
    if b > a: after += 1
print("# %s closings (edge %s): %d; Q bits %d, D bits %d" % (cn, edge, len(cl), len(qids), len(dids)))
f = lambda x: ("min %d med %d ps (n %d)" % (min(x), st.median(x), len(x))) if x else "none"
print("margin_q (close - last Q move): %s" % f(mq))
print("margin_d (close - last D move): %s" % f(md))
print("closings with a Q move after the close and before the next open: %d" % after)
