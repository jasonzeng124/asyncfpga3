#!/usr/bin/env python3
"""agg.py CENSUS_DIR ROUTES_HIT -- tally of the F-row census (fdiag.py outputs)."""
import sys, os, glob, statistics, collections
cd, rh = sys.argv[1], sys.argv[2]
form = {}
for ln in open(rh):
    f = ln.rstrip("\n").split("\t")
    if len(f) >= 7:
        form[f[6]] = f[4]
rows, skipped, errs = [], [], []
for d in sorted(glob.glob(os.path.join(cd, "*"))):
    key = os.path.basename(d)
    if os.path.exists(os.path.join(d, "skip")):
        skipped.append(key); continue
    for c in ("slow", "fast"):
        p = os.path.join(d, f"f_{c}.tsv")
        e = os.path.join(d, f"f_{c}.err")
        if not os.path.exists(p) or "rc=0" not in open(e).read():
            errs.append((key, c)); continue
        for ln in open(p):
            if ln.startswith("#"): continue
            f = ln.rstrip("\n").split("\t")
            rows.append((key, form.get(key, "?"), *f))
out = []
P = out.append
keys = sorted({r[0] for r in rows})
P(f"routes judged {len(keys)} (skipped {len(skipped)}: {skipped[:5]}; fdiag failures {len(errs)}: {errs[:5]})")
P("forms: " + ", ".join(f"{k} {v}" for k, v in sorted(collections.Counter(form.get(k, '?') for k in keys).items())))
for c in ("slow", "fast"):
    R = [r for r in rows if r[2] == c]
    meas = [r for r in R if r[8] != "NA" and r[9] != "NA"]
    na = [r for r in R if r[8] == "NA" or r[9] == "NA"]
    d = [(int(r[9]) - int(r[8]), r) for r in meas]
    ch = [x for x in d if x[0] > 1]
    dn = [x for x in d if x[0] < -1]
    P(f"\n== {c.upper()}: F rows {len(R)} (measured {len(meas)}, not audited {len(na)}) on {len({r[0] for r in R})} routes")
    P(f"  t_back up by > 1 ps: {len(ch)} rows ({100*len(ch)/max(1,len(meas)):.0f} %) on {len({x[1][0] for x in ch})} routes; down by > 1 ps: {len(dn)}")
    if ch:
        v = sorted(x[0] for x in ch)
        P(f"  increase (changed rows): min {v[0]} median {int(statistics.median(v))} p90 {v[int(0.9*(len(v)-1))]} max {v[-1]} ps")
    hf = [x for x in d if int(x[1][8]) < 0]
    P(f"  rows < 0 at HEAD: {len(hf)}; of them >= 0 patched: {sum(1 for x in hf if int(x[1][9]) >= 0)}; rows >= 0 at HEAD and < 0 patched: {sum(1 for x in d if int(x[1][8]) >= 0 and int(x[1][9]) < 0)}")
    for x in sorted(hf, key=lambda x: int(x[1][8])):
        r = x[1]; P(f"    {r[0][2:40]:<38} {r[1]:<3} {r[3].replace('bridge_i.udut.',''):<48} {r[4]:>5} links  head {r[8]:>7}  pol {r[9]:>7}  taps {r[10].replace('bridge_i.udut.','')[:80]}")
    cls = collections.Counter()
    for x in ch:
        t = x[1][10]
        cls["FR (ack line on its fall)" if "(FR)" in t else "FF (request line on its rise)" if "(FF)" in t else "other"] += 1
    P("  changed rows by the one-sided tap the HEAD walk crossed: " + ", ".join(f"{k} {v}" for k, v in cls.most_common()))
    unchanged_tap = [x for x in d if x[0] <= 1 and x[1][10] not in ("none", "-")]
    P(f"  rows whose HEAD path crossed a one-sided tap but did not change (the tap carried the transition, or another path is as short): {len(unchanged_tap)}")
    top = sorted(ch, key=lambda x: -x[0])[:12]
    P("  largest increases:")
    for dd, r in top:
        P(f"    +{dd:<6} {r[0][2:40]:<38} {r[1]:<3} {r[3].replace('bridge_i.udut.',''):<48} {r[4]:>5} links  head {r[8]:>7} pol {r[9]:>7}  taps {r[10].replace('bridge_i.udut.','')[:70]}")
print("\n".join(out))
