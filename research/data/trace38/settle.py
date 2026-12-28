#!/usr/bin/env python3
"""settle.py WORK REQNET DATAPREFIX T0 T1 [START_NET] -- the bundling slack of one channel in a GLS dump: for every rise
of REQNET (routed name, without bridge_i.udut.) in [T0, T1] ps, the last transition of any bit of the data bus
DATAPREFIX (nets named DATAPREFIX[k]) before that rise and after the previous rise of START_NET (default: REQNET's
previous fall), i.e. when the data the request bundles last moved; slack = request rise - last data move. Under the fid
model every arc is a transport delay, so the last move is the settle time of this token's data (glitches included)."""
import sys, os, re, bisect
R = os.path.join(os.environ.get("SHARED", ""), "helpers/trace38/wt")
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, rq, dp, t0, t1 = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), int(sys.argv[5])
st = sys.argv[6] if len(sys.argv) > 6 else None
names = {}
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) >= 2 and not l.startswith("#"):
        nm = p[1][len("bridge_i.udut."):] if p[1].startswith("bridge_i.udut.") else p[1]
        names.setdefault(nm, []).append(p[0])
rid = names.get(rq, []); sid = names.get(st, []) if st else []
dids = [i for nm, ids in names.items() if re.fullmatch(re.escape(dp) + r"\[\d+\]", nm) for i in ids]
want = set(rid + dids + sid)
ev = load_vcd(W + "/dump.vcd", keep=lambda n: n in want)
rr = sorted(t for i in rid for t, v in ev.get(i, []) if v == "1"); rf = sorted(t for i in rid for t, v in ev.get(i, []) if v == "0")
sr = sorted(t for i in sid for t, v in ev.get(i, []) if v == "1")
dt = sorted(t for i in dids for t, v in ev.get(i, []))
print("# %s rises vs last move of %s (%d bits)%s" % (rq, dp, len(dids), (", window from %s's rise" % st) if st else ""))
out = []
for t in rr:
    if not (t0 <= t <= t1): continue
    lo = (sr[bisect.bisect_left(sr, t) - 1] if sr and bisect.bisect_left(sr, t) else 0) if st else \
         (rf[bisect.bisect_left(rf, t) - 1] if bisect.bisect_left(rf, t) else 0)
    i = bisect.bisect_left(dt, t); last = dt[i - 1] if i and dt[i - 1] > lo else None
    out.append((t, lo, last))
    print("%12d  from %12d  last data move %s  slack %s ps" % (t, lo, last if last else "-", (t - last) if last else "-"))
s = [t - l for t, _, l in out if l]
if s: print("# %d rises; slack min %d / median %d / max %d ps" % (len(s), min(s), sorted(s)[len(s) // 2], max(s)))
