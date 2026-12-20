#!/usr/bin/env python3
"""T266: the fuzz fixtures' emission (emit1.sh lines, jobs.py fuzz): per fixture, v29 (flow|old) against v30 (flow|new),
classified by the fallback: fb 1 -> 0 (fell back at 64, trip-fuses at 128), 0 -> 0 (trip-fused both, regions differ),
0 -> 1 (trip-fused at 64, FALLS BACK at 128), 1 -> 1; and whether the A/B's way (caps 128 in ENV: e128|old, n128|new)
equals v30's default.  usage: fz_class.py RES  -> counts + the lists"""
import collections, sys
R = collections.defaultdict(dict)
for line in open(sys.argv[1]):
    p = [x.strip() for x in line.rstrip("\n").split(" | ")]
    if len(p) < 6: continue
    n, c, s = p[0].split("|"); R[n][f"{c}|{s}"] = p[1:]
cls = collections.defaultdict(list); envd = []; fb128 = []
for n, d in sorted(R.items()):
    o, w = d.get("flow|old"), d.get("flow|new")
    if not o or not w or not w[0].startswith("ok"): continue
    a, b = o[1].split()[1], w[1].split()[1]
    if b != "0": fb128.append(n)
    if o[:4] != w[:4]: cls[f"{a}->{b}"].append(n)
    else: cls[f"same (fb {b})"].append(n)
    e = d.get("e128|old")
    if e and e[:4] != w[:4]: envd.append(f"{n} (v30 fb {b})")
for k, v in sorted(cls.items()):
    print(f"{k:12s} {len(v):4d}  " + (" ".join(x[3:] for x in v) if not k.startswith("same") else ""))
print(f"fall back at 128 (v30 default): {len(fb128)}: " + " ".join(x[3:] for x in fb128))
print(f"caps 128 in ENV != v30 default: {len(envd)}: " + " ".join(x[3:] for x in envd))
