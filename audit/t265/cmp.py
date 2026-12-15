#!/usr/bin/env python3
"""T265: compare emit1.sh result lines.  For each fixture: every CFG with an old and a new side -> same|DIFF (status, fb,
dut, auto, log); singles: v28|old, stale_*|new, split*|new against the fixture's flow|new; spec_noknob|new and
spec_s3|old against spec|new.  usage: cmp.py RESULT_FILE...  -> summary + every DIFF line"""
import collections, sys
R = collections.defaultdict(dict)
for f in sys.argv[1:]:
    for line in open(f):
        if " | " not in line:
            continue
        parts = [p.strip() for p in line.rstrip("\n").split(" | ")]
        name, cfg, side = parts[0].split("|")
        R[name][(cfg, side)] = tuple(parts[1:])
cnt = collections.Counter(); diffs = []
def cmp(name, label, a, b):
    if a is None or b is None:
        cnt[(label, "missing")] += 1; return
    same = a == b
    # a refusal's log carries the Python traceback's file paths / line numbers (old and new trees differ): equal status,
    # dut, auto and fb on a REFUSED pair, differing in the log only, is counted "same-refusal"
    if not same and a[0].startswith("REFUSED") and a[:4] == b[:4]:
        cnt[(label, "same-refusal")] += 1; return
    cnt[(label, "same" if same else "DIFF")] += 1
    if not same:
        fields = [("status", 0), ("fb", 1), ("dut", 2), ("auto", 3), ("log", 4)]
        diffs.append(f"{label:16s} {name:40s} " + "; ".join(f"{k}: {a[i]} vs {b[i]}" for k, i in fields if a[i] != b[i]))
for name, d in sorted(R.items()):
    cfgs = {c for c, s in d}
    for c in sorted(cfgs):
        if (c, "old") in d and (c, "new") in d:
            cmp(name, f"pair:{c}", d[(c, "old")], d[(c, "new")])
    ref = d.get(("flow", "new"))
    for c in ("stale_on", "stale_off", "split1", "split2"):
        if (c, "new") in d:
            cmp(name, f"{c}=flow", d[(c, "new")], ref)
    if ("v28", "old") in d:
        cmp(name, "v28=flow(new)", d[("v28", "old")], ref)
    if ("spec_noknob", "new") in d:
        cmp(name, "noknob=spec", d[("spec_noknob", "new")], d.get(("spec", "new")))
    if ("spec_s3", "old") in d:
        cmp(name, "s3old=spec(new)", d[("spec_s3", "old")], d.get(("spec", "new")))
st = collections.Counter((c, s, v[0].split()[0], v[1]) for d in R.values() for (c, s), v in d.items())
print("fixtures:", len(R))
for (label, v), n in sorted(cnt.items()):
    print(f"  {label:22s} {v:8s} {n}")
print("status / fallback per cfg-side:")
for k, n in sorted(st.items()):
    print("  ", *k, n)
print("DIFF lines:")
for x in diffs:
    print(x)
