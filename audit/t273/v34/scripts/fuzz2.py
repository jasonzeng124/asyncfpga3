#!/usr/bin/env python3
"""fuzz2.py TREE [N] (= fuzz.py with row edits pointing forward only, so no edit creates an improving cycle) -- own randomized differential of part 3's compiled / incremental paths against the code they replace,
in TREE (5b6a08845e): (1) _walkc.twalk vs tighten.walk's Python loop (T._WALKC = None), table AND insertion order, on
random graphs (cycles, 0 / negative weights, stops, confine None / str / tuple incl. non-ASCII prefixes, rows as list or
tuple, pins as equal-text distinct str objects, rows replaced / mutated in place between calls to stress the row cache,
fallback inputs: float / bool / huge weights, dict subclass with its own get); (2) _walkc.path_lv vs skew.path_to's loop on
random level lists (cycles, None, missing, negative / out-of-range levels); (3) ca_fast.median_hop_inc in a 'forked run'
(M.gen 1) vs tighten.median_hop. Prints counts; any mismatch is printed with its seed."""
import sys, random, glob, importlib.util, copy
T_ = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 3000
sys.argv = ["x"]; sys.path.insert(0, T_ + "/cells/verify"); sys.path.insert(0, T_ + "/research/tools")
import tighten as T
so = sorted(glob.glob(T_ + "/cells/verify/__pycache__/_walkc-*.so"))[-1]
spec = importlib.util.spec_from_file_location("_walkc", so); W = importlib.util.module_from_spec(spec); spec.loader.exec_module(W)
def pywalk(*a):
    T._WALKC = None
    try:
        return ("ok", list(T.walk(*a).items()))
    except Exception as e:
        return ("exc", type(e).__name__)
def cwalk(*a):
    T._WALKC = W
    try:
        r = W.twalk(*a)
        if r is None:
            return None
        return ("ok", list(r.items()))
    except Exception as e:
        return ("exc", type(e).__name__)
class D2(dict):
    def get(self, k, d=None):
        return dict.get(self, k, d)
class G(dict):
    pass
def fresh(s):
    return "".join(list(s))          # same text, distinct object
NAMES = ["u%d.c%d/O%d" % (i, i % 3, i % 6) for i in range(40)] + ["é%d.x/ü" % i for i in range(5)] + ["noslash%d" % i for i in range(3)] + ["a.b.c/Z", "a.b/Z", "a/Z", "/Z", "a.bc/Z"]
mism = []; stats = {"twalk_cmp": 0, "twalk_fallback": 0, "pathlv_cmp": 0, "pathlv_ni": 0, "mh_cmp": 0}
for it in range(N):
    rnd = random.Random(it)
    n = rnd.randint(1, len(NAMES)); pins = rnd.sample(NAMES, n)
    E = (G if rnd.random() < 0.3 else dict)()
    longest = rnd.random() < 0.5
    for i_, p in enumerate(pins):
        k = rnd.randint(0, 4)
        row = []
        for _ in range(k):
            j_ = rnd.randrange(n); d = pins[j_]
            w = rnd.choice([0, 1, 5, 37, 100, 250, -3, -40]) if rnd.random() < 0.95 else rnd.randint(-500, 3000)
            if j_ <= i_:          # a back arc, priced so that NO cycle improves (it would only test the 100000-pass guard)
                w = -100000 if longest else 100000
            row.append((fresh(d) if rnd.random() < 0.5 else d, w))
        E[p] = row if rnd.random() < 0.8 else tuple(row)
    if rnd.random() < 0.05: E = D2(E)
    if rnd.random() < 0.05 and pins:
        p = rnd.choice(pins); E[p] = list(E[p]) + [("sink/Z", rnd.choice([1.5, True, 2**63, -(2**62)]))]
    stops = set(rnd.sample(pins, rnd.randint(0, max(0, n // 3))))
    if rnd.random() < 0.2: stops = list(stops)
    cf = rnd.choice([None, None, "u1", "u2.c2", "a.b", "a", "", "é1", ("u1", "u3"), ("a.b", "noslash1"), (), ("u%d" % rnd.randint(0, 9),), ["u1"]])
    start = rnd.choice(pins + ["missing/Z"])
    if rnd.random() < 0.3: start = fresh(start)
    for rep in range(3):              # same call, then after row edits (row cache)
        c = cwalk(E, start, stops, longest, cf)
        p_ = pywalk(E, start, stops, longest, cf)
        if c is None:
            stats["twalk_fallback"] += 1
        else:
            stats["twalk_cmp"] += 1
            if c != p_:
                mism.append(("twalk", it, rep, c[:1], p_[:1])); break
        if pins and not isinstance(E, D2):
            qi = rnd.randrange(len(pins)); q = pins[qi]; row = E.get(q); fw = pins[qi + 1:] or ["sink/Z"]   # edits point FORWARD only:
            if isinstance(row, list) and row and rnd.random() < 0.5:                    # no new cycle, so no walk
                row[rnd.randrange(len(row))] = (rnd.choice(fw), rnd.choice([0, 7]))     # runs into the pass guard
            else:
                E[q] = [(rnd.choice(fw), rnd.choice([0, 3])) for _ in range(rnd.randint(0, 3))]
    # path_lv vs skew.path_to's loop
    L = []
    for k in range(rnd.randint(1, 5)):
        tab = {}
        for p in rnd.sample(pins, min(len(pins), rnd.randint(0, 8))):
            r = rnd.random()
            tab[p] = None if r < 0.15 else (rnd.choice([k, k - 1, 0, -1, k + 1, 7]), rnd.choice(pins)) if r < 0.97 else ("x", p)
        L.append(tab)
    lvl = rnd.choice([0, len(L) - 1, -1, len(L), rnd.randint(-len(L), len(L) - 1)]); node = rnd.choice(pins)
    def ref(levels, level, nd):
        chain = [(level, nd)]; seen = {(level, nd)}
        try:
            p = levels[level].get(nd)
            while p is not None:
                if p in seen: return ("ok", None)
                seen.add(p); chain.append(p); lv, x = p; p = levels[lv].get(x)
        except Exception as e:
            return ("exc", type(e).__name__)
        chain.reverse(); return ("ok", chain)
    top = lvl if lvl >= 0 else len(L) + lvl
    try:
        r = W.path_lv(L, lvl, node, top)
    except Exception as e:
        r = ("exc", type(e).__name__)
    if r is NotImplemented:
        stats["pathlv_ni"] += 1
    else:
        stats["pathlv_cmp"] += 1
        rr = r if isinstance(r, tuple) and r and r[0] == "exc" else ("ok", r)
        if rr != ref(L, lvl, node):
            mism.append(("path_lv", it, rr, ref(L, lvl, node)))
print("after (1)+(2): stats", stats, "mismatches", len(mism), flush=True)
# (3) median_hop_inc in a forked run
import ca_fast
mh = ca_fast.median_hop_inc(T.median_hop)
for it in range(N):
    rnd = random.Random(10**6 + it)
    pins = ["p%d/O" % i for i in range(rnd.randint(1, 30))]
    base = {p: [(rnd.choice(pins), rnd.choice([0, -5, 1, 2, 3, 50, 50, 99, 1000])) for _ in range(rnd.randint(0, 4))] for p in pins}
    ca_fast.M.gen = 0; ca_fast._MH.clear(); ca_fast._IDFP.clear()
    mh(base)
    ca_fast.M.gen = 1
    for rep in range(4):
        g = {p: list(v) for p, v in base.items()}
        for q in rnd.sample(pins, rnd.randint(0, len(pins))):
            g[q] = [(d, rnd.choice([0, -1, 1, 2, 50, 77, 1000, 3])) for d, _ in g[q]]      # same topology, new weights
        a, b = mh(g), T.median_hop(g); stats["mh_cmp"] += 1
        if a != b or type(a) is not type(b):
            mism.append(("median_hop", it, rep, a, b))
    ca_fast.M.gen = 0
print("stats", stats, flush=True)
print("MISMATCHES %d" % len(mism))
for m in mism[:20]: print("  ", m)
