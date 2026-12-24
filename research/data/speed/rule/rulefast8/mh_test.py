"""mh_test.py TREE [N] -- ca_fast.median_hop_inc against tighten.median_hop on N random graphs and N random forked
edits each (weights changed in place, rows replaced, zero / negative weights, all rows changed, the median moved):
every forked call compared with the original's value and type.  Prints counts; exits 1 on any mismatch."""
import random, sys
T = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 300
sys.path[:0] = [T + "/research/tools", T + "/cells/verify"]
import ca_fast, tighten
rng = random.Random(12345)
mh = ca_fast.median_hop_inc(tighten.median_hop)
bad = moved = calls = 0
for g in range(N):
    ca_fast._MH.clear(); ca_fast._IDFP.clear() if hasattr(ca_fast, "_IDFP") else None
    npins = rng.randint(1, 40)
    pins = [f"p{i}" for i in range(npins)]
    lo, hi = rng.choice([(-50, 900), (0, 3), (1, 2000), (-5, 5)])
    base = {p: [(rng.choice(pins), rng.randint(lo, hi)) for _ in range(rng.randint(0, 5))] for p in pins}
    ca_fast.M.gen = 0
    v0 = mh(base); assert v0 == tighten.median_hop(base)
    for e in range(N // 10 + 5):
        ca_fast.M.gen = 1
        ed = {p: list(v) for p, v in base.items()}         # the same topology, a forked run's own lists
        k = rng.choice([0, 1, 2, npins])
        for p in rng.sample(pins, min(k, npins)):
            ed[p] = [(d, rng.randint(lo - 100, hi + 100)) for d, _ in ed[p]]
        a, b = mh(ed), tighten.median_hop(ed)
        calls += 1; moved += a != v0
        if a != b or type(a) is not type(b):
            bad += 1
            if bad <= 3: print("MISMATCH", g, e, a, b)
ca_fast.M.gen = 0
print(f"median_hop_inc: {calls} forked calls on {N} graphs, {moved} with the median moved from the base run's, {bad} mismatches")
sys.exit(1 if bad else 0)
