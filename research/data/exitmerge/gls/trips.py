#!/usr/bin/env python3
"""trips.py WORK CALL NET -- the rises of NET (a routed name from nets.map, without bridge_i.udut.) inside call CALL's
window (calltrace.txt: start rise -> done rise), relative to the call's start, and the intervals between them (a loop's
trip time when NET is its index mux's output). Prints the intervals' median, the most common value and its count."""
import sys, os, re, collections, statistics
R = os.path.join(os.environ.get("SHARED", ""), "helpers/exitmerge/wt")
sys.path.insert(0, os.path.join(R, "research/tools/itercost"))
from trace import load_vcd   # noqa: E402
W, call, want = sys.argv[1], int(sys.argv[2]), sys.argv[3]
win = None
for l in open(W + "/calltrace.txt"):
    m = re.match(r"call (\d+): start (\d+) ps, done (\d+) ps", l)
    if m and int(m.group(1)) == call:
        win = (int(m.group(2)), int(m.group(3)))
nid = None
for l in open(W + "/nets.map"):
    p = l.split()
    if len(p) >= 2 and p[1] in (want, "bridge_i.udut." + want):
        nid = p[0]
if win is None or nid is None:
    sys.exit("no window for call %d or no net %s" % (call, want))
ev = load_vcd(W + "/dump.vcd")
ts = [t - win[0] for t, v in ev.get(nid, []) if v == "1" and win[0] <= t <= win[1]]
iv = [b - a for a, b in zip(ts, ts[1:])]
print("call %d window %d ps; %s: %d rises" % (call, win[1] - win[0], want, len(ts)))
print("rises (ps from start):", " ".join(str(t) for t in ts))
if iv:
    c = collections.Counter(iv).most_common(1)[0]
    print("intervals: median %d ps, most common %d ps (x%d of %d), min %d, max %d" % (statistics.median(iv), c[0], c[1], len(iv), min(iv), max(iv)))
