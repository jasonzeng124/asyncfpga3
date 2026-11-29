#!/usr/bin/env python3
"""T200: research's corner restatement (research/data/corner, fc1d1f2321) against the audit's own numbers, and its
geomeans recomputed from its own per-route / per-seed files by the audit's own arithmetic.

  check_restatement.py CORNER_DATA_DIR T187_OUT HEADLINE_README

1. Dynamatic side: every row of data/dyn/K.tsv (K seed nextpnr sta_nextpnr slowmax meas worst fastmin unsorted) against
   the audit's own STA of its own rebuild of the same route (T187_OUT/K/summary.txt + route/meas_S.txt).
2. Our side: every route row (rows*.tsv: K seed recordedP worst= slowmax= meas=) -- duplicates across local / farm
   must agree; worst must equal the recorded P; a route judged twice is kept once.
3. Geomeans over the headline's 38 kernels (its table, --no-ratio isprime / stencil_2d): ours = median over the kernel's
   routes of P at a corner (fit kernels: as research flags them -- reported, not refitted here); Dynamatic = mean over
   its recorded seeds at the corner x the table's cycles per iteration (table figure / nextpnr mean).
"""
import glob, math, os, re, statistics as st, sys

D, T187, README = sys.argv[1:4]
# ---- 1. Dynamatic side
dyn = {}
for f in glob.glob(os.path.join(D, "dyn", "*.tsv")):
    for ln in open(f):
        p = ln.split()
        if len(p) >= 8:
            dyn.setdefault(p[0], {})[int(p[1])] = dict(npr=float(p[2]), sta=float(p[3]), slowmax=float(p[4]), meas=float(p[5]),
                                                     worst=float(p[6]), fastmin=float(p[7]))
own = {}
for f in glob.glob(os.path.join(T187, "*", "summary.txt")):
    k = os.path.basename(os.path.dirname(f))
    for m in re.finditer(r"^seed (\d+) Fmax [0-9.]+ \(research [0-9.]*\) nextpnr_period_ps \d+ own_sta_nextpnr ([0-9.]+) xray_max ([0-9.]+) "
                         r"band_P ([0-9.]+) uniform288 [0-9.]+ fastmin ([0-9.]+)", open(f).read(), re.M):
        s = int(m.group(1))
        mf = os.path.join(T187, k, "route", "meas_%d.txt" % s)
        meas = float(open(mf).read().split()[1]) if os.path.exists(mf) else None
        own.setdefault(k, {})[s] = dict(sta=float(m.group(2)), slowmax=float(m.group(3)), worst=float(m.group(4)), fastmin=float(m.group(5)), meas=meas)
worst_d = {c: 0.0 for c in ("sta", "slowmax", "meas", "worst", "fastmin")}
n = 0; missing = 0
for k, seeds in dyn.items():
    for s, r in seeds.items():
        o = own.get(k, {}).get(s)
        if o is None:
            missing += 1; continue
        n += 1
        for c in worst_d:
            if o.get(c) is not None:
                worst_d[c] = max(worst_d[c], abs(o[c] - r[c]))
print("1. Dynamatic: %d (kernel, seed) rows compared with the audit's own STA (%d not in the audit's set); worst |diff| ps: %s" % (
    n, missing, ", ".join("%s %.1f" % kv for kv in worst_d.items())))
# ---- 2. our side
rows = {}
dup_bad = []
for f in sorted(glob.glob(os.path.join(D, "**", "rows*.tsv"), recursive=True)):
    if f.endswith("rows_skip.tsv"):
        continue
    for ln in open(f):
        p = ln.rstrip("\n").split("\t")
        if len(p) < 6 or not p[1].isdigit():
            continue
        k, s, rec = p[0], int(p[1]), p[2]
        v = {}
        for q in p[3:]:
            if "=" in q:
                a, b = q.split("=", 1)
                try: v[a] = float(b)
                except ValueError: v[a] = None
        key = (k, s)
        if key in rows and rows[key][1] != v:
            dup_bad.append((key, rows[key][1], v, f))
        rows.setdefault(key, (rec, v, f))
eq = sum(1 for (rec, v, f) in rows.values() if v.get("worst") is not None and rec not in ("NA", "") and abs(float(rec) - v["worst"]) < 0.5)
print("2. our side: %d routes; worst == recorded P on %d; duplicate rows that disagree: %d" % (len(rows), eq, len(dup_bad)))
for b in dup_bad[:5]: print("   disagree", b)
# ---- 3. geomeans
lines = open(README).read().split("\n")
start = next(i for i, l in enumerate(lines) if l.startswith("| kernel | status |"))
tab = {}
for l in lines[start + 2:]:
    if not l.startswith("|"): break
    c = [x.strip() for x in l.strip("|").split("|")]
    k, status, pcol, dcol = c[0], c[1], c[4], c[7]
    mp = re.match(r"(fit )?([0-9.]+)", pcol); md = re.match(r"([0-9.]+) \(measured", dcol)
    if status.startswith("PASS") and mp and md and k not in ("isprime", "stencil_2d"):
        tab[k] = dict(P=float(mp.group(2)), fit=bool(mp.group(1)), dyn=float(md.group(1)))
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v))
res = {c: [] for c in ("worst", "slowmax", "meas")}
asp = []
skipped = []
for k, t in sorted(tab.items()):
    R = [v for (kk, s), (rec, v, f) in rows.items() if kk == k]
    ds = dyn.get(k)
    if not R or not ds:
        skipped.append(k); continue
    npr = st.mean(r["npr"] for r in ds.values()) / 1000.0; cyc = t["dyn"] / npr   # npr in ns
    asp.append(t["P"] / t["dyn"])
    for c in res:
        ours = [r[c] for r in R if r.get(c) is not None]
        if not ours: continue
        o = st.median(ours) / 1000.0
        dd = st.mean(r[c] for r in ds.values()) / 1000.0 * cyc
        res[c].append((k, o / dd, t["fit"]))
print("3. geomeans recomputed (kernels with routes and Dynamatic data: %d; skipped %s):" % (len(asp), skipped))
print("   as tabled %.3f" % gm(asp))
for c, v in res.items():
    print("   both at %-7s %.3f over %d kernels (fit kernels included as given: %s)" % (c, gm([x[1] for x in v]), len(v), [x[0] for x in v if x[2]]))
