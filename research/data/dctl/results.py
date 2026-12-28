#!/usr/bin/env python3
"""results.py -- the dctl A/B table from $WD/routes/dc_<tag>_<arm>_s<seed>/route.log (route.sh's log lines): per route
the bit / sdf md5, the meas GLS (annotate, answers vs the C, bench latency sum, steady main iteration of n60__2_req),
the FAST_MIN / SLOW_MAX judges, corner_audit's short constraints; then per seed dctl - ctl and the mean / range."""
import os, re, glob, statistics as st
WD = os.path.join(os.environ["SHARED"], "helpers/dctl")
rows = {}
for d in sorted(glob.glob(WD + "/routes/dc_*")):
    m = re.match(r"dc_(\w+?)_(ctl|dctl)_s(\d+)$", os.path.basename(d))
    if not m or not os.path.exists(d + "/route.log"): continue
    tag, arm, seed = m.group(1), m.group(2), int(m.group(3))
    L = open(d + "/route.log").read()
    g = lambda rx: (re.search(rx, L, re.M).group(1) if re.search(rx, L, re.M) else "")
    r = dict(tag=tag, arm=arm, seed=seed, bit=g(r" bit (\w{8})"), sdf=g(r"built: .* sdf (\w{8})"),
             ann=g(r"meas: annotate (\w+ sdf-warn/err \d+)"), odata=g(r"meas: .*?(odata \w+ [\d/]+)"),
             lat=g(r"latsum (\d+) ns"), per=g(r"period: steady (\d+) ps"),
             gmin=g(r"gate min: (.*)$")[:90], gmax=g(r"gate max: (.*)$")[:90], done="done" in L)
    for c in ("0.20", "0.31"):
        f = d + "/ca_report_%s.txt" % c
        r["ca" + c] = ""
        if os.path.exists(f):
            txt = open(f).read()
            neg = [l for l in txt.splitlines() if re.search(r"\bVIOLATION\b|\bSHORT\b|margin\s+-\d", l)]
            r["ca" + c] = "%d short" % len(neg)
    rows[(tag, arm, seed)] = r
hdr = "tag arm seed bit sdf annotate meas-odata latsum_ns iter_ps gate_min gate_max ca0.20 ca0.31 done".split()
print("\t".join(hdr))
for k in sorted(rows):
    r = rows[k]
    print("\t".join(str(r[x]) for x in ("tag", "arm", "seed", "bit", "sdf", "ann", "odata", "lat", "per", "gmin", "gmax",
                                        "ca0.20", "ca0.31", "done")))
print()
for tag in sorted({k[0] for k in rows}):
    d_it, d_lat = [], []
    for s in sorted({k[2] for k in rows if k[0] == tag}):
        a, b = rows.get((tag, "ctl", s)), rows.get((tag, "dctl", s))
        if not (a and b and a["per"] and b["per"]): continue
        pa, pb = int(a["per"]), int(b["per"])
        la, lb = int(a["lat"] or 0), int(b["lat"] or 0)
        d_it.append((pb - pa) / pa * 100); d_lat.append(((lb - la) / la * 100) if la else float("nan"))
        print("%s s%d: iteration ctl %d dctl %d ps (%+d ps, %+.2f %%); bench sum ctl %d dctl %d ns (%+.2f %%)" %
              (tag, s, pa, pb, pb - pa, d_it[-1], la, lb, d_lat[-1]))
    if d_it:
        print("%s: %d seeds, iteration change mean %+.2f %% (range %+.2f .. %+.2f); bench sum mean %+.2f %%" %
              (tag, len(d_it), st.mean(d_it), min(d_it), max(d_it), st.mean(d_lat)))
