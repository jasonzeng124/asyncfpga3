"""cmp.py XA XB: XR dumps of two consecutive rounds (dirs of base.json / fork_*.json). For every composite
recomputed in round B (per fork, the base run included), is there a twin in round A (the same fork file, the same name
and normalized key) whose coarse read set misses the delta pins (as recorded in B) and whose per-pin walk reads hash
the same?  Such a twin's result could be reused across rounds; its result hash must then be the same."""
import collections, glob, json, os, sys
A, B = sys.argv[1], sys.argv[2]
def load(d):
    out = {}
    for p in glob.glob(os.path.join(d, "*.json")):
        recs = json.load(open(p))
        m = collections.defaultdict(list)
        for r in recs:
            m[(r[0], r[1])].append(r)
        out[os.path.basename(p)] = (m, recs)
    return out
a, b = load(A), load(B)
tot = collections.Counter(); ok = collections.Counter(); same_res = collections.Counter(); bad = collections.Counter()
twin = collections.Counter(); meet = collections.Counter(); finediff = collections.Counter()
forks_all = forks_nomatch = forks_full = 0
for fn, (mb, recs) in sorted(b.items()):
    forks_all += 1
    ma = a.get(fn, (None, None))[0]
    if ma is None:
        forks_nomatch += 1
    full = True
    for r in recs:
        name = r[0]; tot[name] += 1
        tw = ma.get((r[0], r[1])) if ma else None
        if not tw:
            full = False; continue
        t = tw[0]; twin[name] += 1
        if t[2] == r[2]:
            same_res[name] += 1
        if r[4]:
            meet[name] += 1; full = False; continue
        if t[5] != r[5]:
            finediff[name] += 1; full = False; continue
        ok[name] += 1
        if t[2] != r[2]:
            bad[name] += 1
    forks_full += full
print("forks in B %d (no twin fork in A: %d); forks whose every composite is reusable: %d" % (forks_all, forks_nomatch, forks_full))
print("%-22s %8s %8s %8s %8s %8s %8s %8s" % ("composite", "recomp", "twin", "sameres", "meetsD", "finediff", "REUSE", "BAD"))
for n in sorted(tot, key=lambda n: -tot[n]):
    print("%-22s %8d %8d %8d %8d %8d %8d %8d" % (n, tot[n], twin[n], same_res[n], meet[n], finediff[n], ok[n], bad[n]))
T = sum(tot.values())
print("all: %d recomputed, twin %.1f %%, same result %.1f %%, REUSABLE %.1f %%, BAD %d" % (
    T, 100.0 * sum(twin.values()) / T, 100.0 * sum(same_res.values()) / T, 100.0 * sum(ok.values()) / T, sum(bad.values())))
