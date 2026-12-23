#!/usr/bin/env python3
"""results2.py -- the dctl A/B table, both kinds: dc_<tag>_<arm>_s<seed> (route.sh: equal lines, sizes <tag>; the
MECHANISM check and the failing control u16) and ds_<arm>_s<seed> (route_ship.sh: AS SHIPPED, lines by the in-place
sizer = THE SPEED FIGURE). Per route, from route.log and kwin.txt: sdf, ship match, sizer's last round, UXORI15, annotate,
answers vs the C, the kernel-only window summed over the 10 calls (kwin.py: core request rise -> done rise, meas corner),
ns per iteration (n60__2_req inside the windows), the FAST_MIN / SLOW_MAX judges, rule rows. Then per seed dctl - ctl
(kernel-only sum and per iteration, % of ctl), mean and range over the seeds both arms have."""
import os, re, glob, statistics as st
WD = os.path.join(os.environ["SHARED"], "helpers/dctl")
rows = {}
for d in sorted(glob.glob(WD + "/routes/d[cs]_*")):
    b = os.path.basename(d)
    m = re.match(r"dc_(\w+?)_(ctl|dctl)_s(\d+)$", b) or re.match(r"ds_()(ctl|dctl1?)_s(\d+)$", b)
    if not m or not os.path.exists(d + "/route.log"): continue
    tag = {"ship": "eq-UX46", "u16": "eq-UX16", "": "AS-SHIPPED"}.get(m.group(1), "eq-" + m.group(1)); arm, seed = {"dctl1": "dctl"}.get(m.group(2), m.group(2)), int(m.group(3))   # the as-shipped dctl arm is dctl1 (LDN=1)
    L = open(d + "/route.log").read()
    g = lambda rx: (re.search(rx, L, re.M).group(1) if re.search(rx, L, re.M) else "")
    r = dict(tag=tag, arm=arm, seed=seed, sdf=g(r"built: .*?sdf (\w{8})"), match=g(r"spec \w{8} (MATCH|MISMATCH)"),
             sizer=g(r"sizer: (.*?); final"), ux=g(r"final UXORI15 (\d+)"),
             ann=g(r"meas: annotate (\w+ sdf-warn/err \d+)"), odata=g(r"meas: .*?(odata \w+ [\d/]+)"),
             gmin=g(r"gate min: (\w+ [\d/]+)"), gmax=g(r"gate max: (\w+ [\d/]+)"), done=("done " in L))
    kw = d + "/kwin.txt"; r["kw"] = r["it"] = None
    if os.path.exists(kw):
        mm = re.search(r"^SUM window (\d+) ps over (\d+) calls; iterations-interval mean ([\d.]+) ps", open(kw).read(), re.M)
        if mm: r["kw"], r["it"] = int(mm.group(1)), float(mm.group(3))
    for c in ("0.20", "0.31"):
        f = d + "/ca_report_%s.txt" % c; r["ca" + c] = "-"
        if os.path.exists(f):
            txt = open(f).read(); mm = re.search(r"^NEGATIVE at this corner \((\d+)", txt, re.M)
            if not mm:
                r["ca" + c] = "clean" if "every constraint" in txt else "?"
            else:
                sec = txt[mm.end():].split("\n\n")[0]
                rl = [l.split()[0] for l in sec.splitlines()[1:] if re.match(r"^  [A-Z]\s+-?\d", l)]
                gated = [x for x in rl if x != "D"]   # D: a screen; lowercase a / j (join-aware reports) are not gated
                r["ca" + c] = "%d neg (%s)" % (len(gated), ",".join("%s%d" % (x, rl.count(x)) for x in sorted(set(rl))))
    rows[(tag, arm, seed)] = r
H = "tag arm seed sdf ship sizer_last UXORI15 annotate odata kernel_sum_ns ns/iter gate_min gate_max ca0.20 ca0.31 done".split()
print("\t".join(H))
for k in sorted(rows):
    r = rows[k]
    print("\t".join(str(x) for x in (r["tag"], r["arm"], r["seed"], r["sdf"], r["match"] or "-", r["sizer"] or "-", r["ux"] or "-",
                                     r["ann"], r["odata"], "%.1f" % (r["kw"] / 1000) if r["kw"] else "-",
                                     "%.3f" % (r["it"] / 1000) if r["it"] else "-", r["gmin"], r["gmax"], r["ca0.20"], r["ca0.31"],
                                     "done" if r["done"] else "running")))
print()
for tag in sorted({k[0] for k in rows}):
    dk, di = [], []
    for s in sorted({k[2] for k in rows if k[0] == tag}):
        a, b = rows.get((tag, "ctl", s)), rows.get((tag, "dctl", s))
        if not (a and b and a["kw"] and b["kw"] and a["it"] and b["it"]): continue
        dk.append((b["kw"] - a["kw"]) / a["kw"] * 100); di.append((b["it"] - a["it"]) / a["it"] * 100)
        print("%s s%d: kernel-only sum ctl %.1f dctl %.1f ns (%+.2f %%); per iteration ctl %.3f dctl %.3f ns (%+.3f ns, %+.2f %%)" %
              (tag, s, a["kw"] / 1000, b["kw"] / 1000, dk[-1], a["it"] / 1000, b["it"] / 1000, (b["it"] - a["it"]) / 1000, di[-1]))
    if dk:
        print("%s: %d seed(s); kernel-only sum mean %+.2f %% (range %+.2f .. %+.2f); per iteration mean %+.2f %% (range %+.2f .. %+.2f)%s" %
              (tag, len(dk), st.mean(dk), min(dk), max(dk), st.mean(di), min(di), max(di),
               "" if len(dk) >= 4 else "  [FEWER THAN 4 SEEDS: not a result by the house rule]"))
