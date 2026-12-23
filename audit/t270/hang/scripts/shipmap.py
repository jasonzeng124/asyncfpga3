#!/usr/bin/env python3
"""shipmap.py RESEARCH RESULTS TALLY_ROWS -- each flow's shipped route list (v28: research/data/suite/board/v28/*.spec;
v29: board/v29 + tripfuse/board_cut, board_cutall, board_comp, board_comprest (229, v30_adopt/checks.txt); v30:
research/data/ackscan/routes_scan.tsv's spec column (212 'v30 shipped routes')), each spec's SDF matched to the farm
records' pc_slowmax.txt / pc_meas.txt rows (tally.py output, any flow). Prints per flow: specs, with a slowmax row,
right / void-ok / vec!=gate-ok / FLAGGED, and the specs with no row."""
import glob, os, re, sys, collections
R, RES, TR = sys.argv[1:4]
def specs(paths):
    out = []
    for p in paths:
        try: t = open(os.path.join(R, p)).read()
        except OSError: out.append((p, None)); continue
        m = re.search(r"^SDF=(\w+)", t, re.M); out.append((p, m.group(1) if m else None))
    return out
def g(pat): return sorted(os.path.relpath(p, R) for p in glob.glob(os.path.join(R, pat)))
fl = {}
fl["v28"] = specs(g("research/data/suite/board/v28/*.spec"))
fl["v29"] = specs(g("research/data/suite/board/v29/*.spec") + sum((g("research/data/tripfuse/%s/*.spec" % d) for d in
                  ("board_cut", "board_cutall", "board_comp", "board_comprest")), []))
v30 = [l.split("\t")[5] for l in open(os.path.join(R, "research/data/ackscan/routes_scan.tsv")).read().splitlines()[1:]]
fl["v30"] = specs(v30)
rows = collections.defaultdict(list)
for l in open(TR):
    f = l.rstrip("\n").split("\t")
    m = re.search(r"sdf=(\w+)", f[5])
    if m: rows[m.group(1)].append(f)
for k in ("v28", "v29", "v30"):
    S = fl[k]; c = collections.Counter(); miss = []; flag = []
    usdf = collections.OrderedDict()
    for p, s in S: usdf.setdefault(s, p)
    for s, p in usdf.items():
        for cor in ("slowmax", "meas"):
            rr = [f for f in rows.get(s, []) if f[4] == cor]
            if not rr: c[cor + " no-row"] += 1; miss.append((cor, p, s)) if cor == "slowmax" else None; continue
            bad = [f for f in rr if re.search(r"hang=[1-9]|mism=[1-9]|ill=[1-9]", f[6]) or "WRONG" in f[7] or "NO-BENCH" in f[7]]
            if bad: c[cor + " FLAG"] += 1; flag.append((cor, p, s, " | ".join("%s %s %s" % (b[1], b[6], b[7]) for b in bad)))
            else:
                a = rr[0][7].split("(")[0]; c[cor + " ok:" + a] += 1
    print("== %s: %d specs, %d distinct sdf" % (k, len(S), len(usdf)))
    for kk, v in sorted(c.items()): print("   %-28s %d" % (kk, v))
    for f in flag: print("   FLAG", *f)
    for m in miss: print("   MISSING", *m)
