#!/usr/bin/env python3
"""cmp_cx.py OLD_DUMP NEW_DUMP [FAMS] -- m15b check b: two rulec_size --so-dump dirs (one TSV per audit run, "# scale" line;
columns key rule status a b credit how), runs matched by scale, per family in FAMS (default F,F'): rows compared,
(b) equal, rows that move (new - old: count, range, up / down, sign changes), rows in one run only; then every moved row
(up to 40): run, key, old b, new b.  Exit 0 if no row of FAMS moves and none is in one run only."""
import collections, glob, os, sys


def load(d):
    out = {}
    for p in glob.glob(os.path.join(d, "*.tsv")):
        rows, sc = {}, {}
        for ln in open(p):
            if ln.startswith("# scale"):
                for t in ln.split()[2:]:
                    b, f = t.rsplit("=", 1)
                    sc[b] = round(float(f), 9)
                continue
            if ln.startswith("key\t") or ln.startswith("#"):
                continue
            f = ln.rstrip("\n").split("\t")
            rows[f[0]] = float(f[4])
        out[("base",) if os.path.basename(p) == "base.tsv" else tuple(sorted(sc.items()))] = rows
    return out


def fam(k):
    return k.split(" ", 1)[0]


A, B = load(sys.argv[1]), load(sys.argv[2])
fams = (sys.argv[3] if len(sys.argv) > 3 else "F,F'").split(",")
t = {f: collections.Counter() for f in fams}
lo, hi, moved = {}, {}, []
for k in sorted(set(A) & set(B), key=str):
    for key in set(A[k]) | set(B[k]):
        f = fam(key)
        if f not in fams:
            continue
        if key not in A[k] or key not in B[k]:
            t[f]["one"] += 1
            moved.append((k, key, A[k].get(key), B[k].get(key)))
            continue
        a, b = A[k][key], B[k][key]
        t[f]["rows"] += 1
        if a == b:
            t[f]["eq"] += 1
            continue
        d = b - a
        t[f]["down" if d < 0 else "up"] += 1
        t[f]["sign"] += (a < 0) != (b < 0)
        lo[f], hi[f] = min(lo.get(f, d), d), max(hi.get(f, d), d)
        moved.append((k, key, a, b))
print("runs old %d new %d matched %d only-old %d only-new %d" % (len(A), len(B), len(set(A) & set(B)), len(set(A) - set(B)),
                                                                len(set(B) - set(A))))
bad = len(set(A) ^ set(B))
for f in fams:
    c = t[f]
    n = c["up"] + c["down"]
    bad += n + c["one"]
    print("%-3s rows %6d equal %6d moved %d (down %d, up %d, sign changes %d%s) one-run %d" % (
        f, c["rows"], c["eq"], n, c["down"], c["up"], c["sign"],
        ", range %g .. %g ps" % (lo[f], hi[f]) if n else "", c["one"]))
for k, key, a, b in moved[:40]:
    print("MOVED run %s | %s | old %s new %s" % ("base" if k == ("base",) else str(k)[:120], key, a, b))
print("RESULT", "SAME" if not bad else "MOVES")
sys.exit(1 if bad else 0)
