#!/usr/bin/env python3
"""est.py PREV NEXT: cross-round reuse estimate.  Delta = the pins whose outgoing arcs (dst, delay) differ between the
two rounds' prjxray SDFs (or exist in one only).  From NEXT's dump (the base run's memo entries with read sets, and each
sensitivity fork's changed pins L): the share of base entries with rs & Delta empty, and of the (entry, fork) pairs a
fork must recompute (rs & L non-empty) those with rs & Delta empty -- what a fork could take from the previous round's
same fork, if it kept them."""
import sys, pickle, collections
S = "/".join(__file__.split("/")[:-1]) or "."
prev, nxt = sys.argv[1], sys.argv[2]
sys.argv = [sys.argv[0], "%s/in_%s/seed1/pnr/soak_xray.sdf" % (S, nxt)]
sys.path.insert(0, __import__("os").path.expanduser("~/dev2/proj/afpga-npnr/wt/xr7/cells/verify"))
import tighten as T
def graph(r):
    e = T.parse_sdf(__import__("pathlib").Path("%s/in_%s/seed1/pnr/soak_xray.sdf" % (S, r)))[0]
    return {k: tuple(v) for k, v in e.items()}
a, b = graph(prev), graph(nxt)
delta = {p for p in set(a) | set(b) if a.get(p) != b.get(p)}
print("pins with arcs: %d -> %d; Delta %d pins" % (len(a), len(b), len(delta)))
d = pickle.load(open("%s/%s.pkl" % (S, nxt), "rb"))
ents, forks = d["ents"], d["forks"]
by = collections.Counter(); byok = collections.Counter()
for name, rs in ents:
    by[name] += 1
    if rs.isdisjoint(delta): byok[name] += 1
print("base entries %d, reusable across rounds %d (%.1f%%)" % (len(ents), sum(byok.values()), 100 * sum(byok.values()) / len(ents)))
for n, c in by.most_common(12):
    print("   %-24s %6d  reusable %5.1f%%" % (n, c, 100 * byok[n] / c))
need = collections.Counter(); ok = collections.Counter()
forks_full = 0
for mac, L in forks.items():
    L = frozenset(L); allok = True
    for name, rs in ents:
        if not rs.isdisjoint(L):
            need[name] += 1
            if rs.isdisjoint(delta): ok[name] += 1
            else: allok = False
    forks_full += allok
tn, to = sum(need.values()), sum(ok.values())
print("forks %d; (entry, fork) pairs a fork recomputes %d, of them reusable from the previous round's fork %d (%.1f%%)" % (len(forks), tn, to, 100 * to / max(1, tn)))
print("forks whose every recomputed entry is reusable: %d" % forks_full)
for n, c in need.most_common(12):
    print("   %-24s %7d  reusable %5.1f%%" % (n, c, 100 * ok[n] / c))
