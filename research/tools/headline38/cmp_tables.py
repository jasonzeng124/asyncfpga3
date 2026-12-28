#!/usr/bin/env python3
"""cmp_tables.py OLD_TABLE NEW_TABLE [--exclude K,...] -- two table38.py outputs (research/data/headline38/table_*.txt)
side by side per kernel: ours at the edge, Dynamatic at the edge, ours / Dynamatic in each, and the change of our edge
(new / old ours; Dynamatic's column may differ between the tables, e.g. x4 forms). Then the geomeans over the kernels in
BOTH tables (and with --exclude, over those less the excluded ones), and the kernels above 1.5x in each.
Markdown on stdout."""
import argparse, math, re

ap = argparse.ArgumentParser()
ap.add_argument("old"); ap.add_argument("new")
ap.add_argument("--exclude", default="")
ap.add_argument("--target", type=float, default=1.5)
a = ap.parse_args()
ROW = re.compile(r"^\| (\w+) \| (\d+) / (\d+) \| ([0-9.]+)[^|]*\| ([0-9.]+) \| \*\*([0-9.]+)\*\*")


def load(p):
    d = {}
    for l in open(p):
        m = ROW.match(l)
        if m:
            d[m.group(1)] = (int(m.group(2)), int(m.group(3)), float(m.group(4)), float(m.group(5)), float(m.group(6)))
    return d


gm = lambda v: math.exp(sum(map(math.log, v)) / len(v)) if v else float("nan")
O, N = load(a.old), load(a.new)
both = sorted(set(O) & set(N))
print("| kernel | old: ours / Dyn (ns) | new: ours / Dyn (ns) | ours new / old | Dyn new / old | **ratio old -> new** |")
print("|---|---|---|---|---|---|")
for k in both:
    o, n = O[k], N[k]
    print("| %s | %.0f / %.0f | %.0f / %.0f | %.3f | %.3f | %.3f -> **%.3f** |" % (k, o[2], o[3], n[2], n[3], n[2] / o[2],
                                                                            n[3] / o[3], o[4], n[4]))
only = sorted(set(O) ^ set(N))
print()
print("kernels in both: %d; only in one: %s" % (len(both), ", ".join("%s (%s)" % (k, "old" if k in O else "new") for k in only) or "-"))
ex = {x for x in a.exclude.split(",") if x}
for name, ks in (("both", both), ("both less %s" % ",".join(sorted(ex)), [k for k in both if k not in ex])):
    if name.startswith("both less") and not ex:
        continue
    print("geomean over %d (%s): old %.3f, new %.3f, new / old %.3f; our edge new / old %.3f" % (
        len(ks), name, gm([O[k][4] for k in ks]), gm([N[k][4] for k in ks]), gm([N[k][4] / O[k][4] for k in ks]),
        gm([N[k][2] / O[k][2] for k in ks])))
for name, T in (("old", O), ("new", N)):
    hi = [k for k in sorted(T) if T[k][4] > a.target]
    print("above %.1fx in %s: %d (%s)" % (a.target, name, len(hi), ", ".join("%s %.3f" % (k, T[k][4]) for k in hi) or "-"))
