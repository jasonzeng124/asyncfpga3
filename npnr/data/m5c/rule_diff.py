#!/usr/bin/env python3
"""rule_diff.py PY_DUMP_DIR CPP_DUMP_DIR -- per rule (a row key's first word): rows compared over the runs matched by
scale, rows differing in (b), rows in one side only; the M5c helper's breakdown of cmp_runs.py's 'other' family."""
import collections, glob, json, os, sys
def skey(sc): return tuple(sorted((b, round(float(f), 9)) for b, f in sc.items()))
py, cp = {}, {}
for p in glob.glob(os.path.join(sys.argv[1], "*.json")):
    d = json.load(open(p)); py[("base",) if d["base"] else skey(d["scale"])] = {k: r[2] for k, r in d["rows"].items()}
for p in glob.glob(os.path.join(sys.argv[2], "*.tsv")):
    rows, sc = {}, {}
    for ln in open(p):
        if ln.startswith("# scale"):
            for t in ln.split()[2:]:
                b, f = t.rsplit("=", 1); sc[b] = f
            continue
        if ln.startswith("key\t"): continue
        f = ln.rstrip("\n").split("\t"); rows[f[0]] = float(f[4])
    cp[("base",) if p.endswith("/base.tsv") else skey(sc)] = rows
t = collections.defaultdict(collections.Counter)
for k in set(py) & set(cp):
    P, C = py[k], cp[k]
    for key in set(P) | set(C):
        r = key.split(" ", 1)[0]
        if key not in P: t[r]["cpp only"] += 1
        elif key not in C: t[r]["py only"] += 1
        else:
            t[r]["rows"] += 1
            if P[key] != C[key]: t[r]["differ"] += 1
for r in sorted(t):
    print("%-6s rows %5d differ %5d py only %4d cpp only %4d" % (r, t[r]["rows"], t[r]["differ"], t[r]["py only"], t[r]["cpp only"]))
