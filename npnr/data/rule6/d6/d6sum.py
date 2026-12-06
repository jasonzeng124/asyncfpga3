"""d6sum.py DIR: sum the D6 dumps (one per fork): redone walk levels' entries vs those that differ from the base run."""
import collections, glob, json, os, sys
tot = collections.Counter(); order_bad = levels = 0; per = collections.Counter(); perd = collections.Counter()
nforks = 0; walks = 0; full = 0
fork_frac = []
for p in glob.glob(os.path.join(sys.argv[1], "*.json")):
    nforks += 1
    fe = fd = 0
    for name, fs0, rows in json.load(open(p)):
        walks += 1
        full += fs0 == 0
        for row in rows:
            lv, na, nb, diff, osame = row[:5]; tot["flip"] += row[5] if len(row) > 5 else 0
            levels += 1
            order_bad += not osame
            tot["entries"] += na; tot["diff"] += diff
            per[name] += na; perd[name] += diff
            fe += na; fd += diff
    if fe:
        fork_frac.append(fd / fe)
print("forks %d, walk redos %d (full from level 0: %d), redone levels %d, levels whose key order differs from base: %d" % (
    nforks, walks, full, levels, order_bad))
print("entries in redone levels %d, differing %d (%.2f %%), of which predecessor only (same arrival): %d" % (tot["entries"], tot["diff"], 100.0 * tot["diff"] / max(1, tot["entries"]), tot["flip"]))
for n in per:
    print("  %-12s entries %9d differing %8d (%.2f %%)" % (n, per[n], perd[n], 100.0 * perd[n] / max(1, per[n])))
fork_frac.sort()
if fork_frac:
    print("per fork differing share: median %.2f %%, p90 %.2f %%, max %.2f %%" % (100 * fork_frac[len(fork_frac) // 2], 100 * fork_frac[9 * len(fork_frac) // 10], 100 * fork_frac[-1]))
