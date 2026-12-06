"""regrow.py SIZERDIR...: per growth (gain.py's), is the same line grown again the next round?  Split by gain ratio."""
import collections, glob, os, re, sys, importlib.util
spec = importlib.util.spec_from_file_location("g", os.path.join(os.path.dirname(os.path.abspath(__file__)), "gain_lib.py"))
g = importlib.util.module_from_spec(spec); spec.loader.exec_module(g)
rows = []
for sd in sys.argv[1:]:
    rs = sorted(int(os.path.basename(d)[1:]) for d in glob.glob(os.path.join(sd, "r[0-9]*")) if os.path.exists(os.path.join(d, "arcs.tsv")))
    L = {r: g.load(os.path.join(sd, "r%d/arcs.tsv" % r)) for r in rs}
    for r in rs:
        if r + 1 not in rs or r < 2: continue
        a, b = L[r], L[r + 1]
        for base in a:
            n0, d0, e0 = g.delay(a[base]); n1, d1, _ = g.delay(b.get(base, {"io": {}, "ic": {}, "exit": {}, "entry": None}))
            if not n0 or not n1 or n1 <= n0 or not e0: continue
            common = set(d0) & set(d1)
            if not common: continue
            gain = min(d1[s] - d0[s] for s in common); ratio = gain / (e0 * (n1 - n0))
            again = None
            if r + 2 in rs:
                n2 = g.delay(L[r + 2].get(base, {"io": {}, "ic": {}, "exit": {}, "entry": None}))[0]
                again = bool(n2 and n2 > n1)
            rows.append((ratio, again, n1 - n0))
for lo, hi in ((-9, 0.5), (0.5, 0.8), (0.8, 1.0), (1.0, 99)):
    s = [x for x in rows if lo <= x[0] < hi and x[1] is not None]
    print("ratio %4.1f..%4.1f: growths %3d, grown again next round %3d (%.0f %%)" % (max(lo, 0), min(hi, 9), len(s), sum(x[1] for x in s), 100.0 * sum(x[1] for x in s) / max(1, len(s))))
print("rounds >= 2 growths %d; ratio < 1: %d" % (len(rows), sum(x[0] < 1 for x in rows)))
