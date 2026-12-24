#!/usr/bin/env python3
"""divide_slack.py GLSDIR [RUN...] -- for each divide in a trace_gls.sh run of if_loop_3: the divider's join (udivsi0.joined
rise) -> z_req (n29_req rise) time (its delay line), how long the quotient's request waits for link n30 to be released
(n30_ack fall; "link-free by" > 0 = waits), whether the quotient (n30_req rise) or mux3's select (n38__0_req rise) reaches
mux3 last, and the time from mux3's previous output request (n34_req rise) to the divider's join."""
import sys, collections, bisect
d = sys.argv[1]
w2n = {}
for l in open(d + "/env/mon_gen.v.names"):
    if l.startswith("#"):
        continue
    w, b, pin, ns = l.rstrip("\n").split("\t")
    for n in ns.split():
        w2n.setdefault(n, w)
for run in sys.argv[2:] or ["alldiv", "altdiv", "onediv"]:
    ev = collections.defaultdict(list)
    for l in open("%s/run_%s/trace.txt" % (d, run)):
        t, w, v = l.split()
        ev[w].append((int(t), v))
    E = lambda n, v: [t for t, x in ev[w2n[n]] if x == v]
    z29, r30, a30f, dj = E("n29_req", "1"), E("n30_req", "1"), E("n30_ack", "0"), E("udivsi0.joined", "1")
    r34, c38 = E("n34_req", "1"), E("n38__0_req", "1")
    print("== %s (ps)" % run)
    for t in z29[:12]:
        j = dj[bisect.bisect_right(dj, t) - 1]
        r = r30[bisect.bisect_left(r30, t)]
        rel = a30f[bisect.bisect_right(a30f, r) - 1]
        c = c38[bisect.bisect_left(c38, r - 5000)]
        k = bisect.bisect_right(r34, j)
        p34 = r34[k - 1] if k else None
        print("  join %d  line %6d  link-free by %8d  n30_req+ %d select+ %d (%+d) last=%s  prev n34_req+ -> join %s" % (
            j, t - j, rel - t, r, c, c - r, "quotient" if r > c else "select",
            (j - p34) if p34 and j - p34 < 400000 else "-"))
