"""rw_wtest.py NEW OLD [N] [SEED] -- skew.walk: rule_walk's C walk (tree NEW) against rulefast8_c's (tree OLD's compiled
_walkc) and against skew.walk's Python loop, on N random designs, 8 walks each.  A design is LUT-like instances (inputs
A1-A4, output O6) in layers with nested instance names; some hold (O6 -> own A4: tighten.storage_nodes finds them, and
their arcs back to earlier layers make laps, i.e. levels); weights are drawn from small sets (ties everywhere: the
predecessor tie-break) or from a wide range (few ties: rule_walk's acyclic path).  Some designs get a combinational
cycle with a negative weight (a longest walk settles; rule_walk must hand that level to the loop).  Walks: longest and
shortest, term None or an instance prefix, launches at inputs and storage outputs; arc lists replaced (never edited in
place) between walks.  Compared: every level's arrival table and predecessor table, items IN ORDER.  Exits 1 on any
mismatch.  Also counts the longest levels with one tight input per pin (what rule_walk makes without the loop)."""
import collections, glob, importlib.util, random, sys
NEW, OLD = sys.argv[1], sys.argv[2]
N = int(sys.argv[3]) if len(sys.argv) > 3 else 300
rng = random.Random(int(sys.argv[4]) if len(sys.argv) > 4 else 5)
sys.path[:0] = [NEW + "/cells/verify"]
_argv = sys.argv[:]; sys.argv = _argv[:1]
import tighten as T, skew
sys.argv = _argv
C = skew._WALKC
assert C is not None
so = glob.glob(OLD + "/cells/verify/__pycache__/_walkc-*.so")
assert len(so) == 1, so
spec = importlib.util.spec_from_file_location("_walkc", so[0]); O = importlib.util.module_from_spec(spec); spec.loader.exec_module(O)
assert O is not C

def pywalk(*a, **k):
    skew._WALKC = None
    try:
        return skew.walk(*a, **k)
    except Exception as e:                                       # CombinationalCycle
        return ("raise", type(e).__name__)
    finally:
        skew._WALKC = C

def graph(edges):
    stops = T.storage_nodes(edges)
    binc, srcs_of = collections.defaultdict(list), collections.defaultdict(set)
    for s, lst in edges.items():
        for d, w in lst:
            binc[d].append((s, w)); srcs_of[d].add(s)
    feed = {(o, ip) for o in stops for ip, _ in binc.get(o, ()) if o in srcs_of[ip]}
    return stops, dict(binc), feed

def tie_free(out, pred, edges, stops, feed, term):
    """levels of a longest walk where every non-seed pin has one input giving its arrival (counted, not asserted)"""
    n = 0
    for L, (tab, pr) in enumerate(zip(out, pred)):
        seeds = {p for p, x in pr.items() if x is None or x[0] != L}
        tight = collections.defaultdict(set)
        for u in tab:
            if u not in seeds and (u in stops or (term and u.startswith(term))):
                continue
            fb = any(s == u for s, _ in feed)
            for d, w in edges.get(u, ()):
                if (fb and (u, d) in feed) or d in seeds or d not in tab:
                    continue
                if tab[u] + w == tab[d]:
                    tight[d].add(u)
        n += all(len(v) == 1 for v in tight.values())
    return n

cnt = collections.Counter()
for g in range(N):
    wide = rng.random() < 0.4
    W = (lambda: rng.randint(1, 10 ** 6)) if wide else (lambda ws=rng.choice([[1, 2], [5, 10], [0, 1, 2, 3], [100, 150]]): rng.choice(ws))
    nl, width = rng.randint(2, 7), rng.randint(1, 6)
    names = ["a", "a.b", "a.b.c", "x", "x.y", "q"]
    inst = [[f"{rng.choice(names)}.u{l}_{j}" for j in range(width)] for l in range(nl)]
    edges = collections.defaultdict(list)
    hold = set()
    for l in range(nl):
        for X in inst[l]:
            for k in range(1, 5):
                edges[f"{X}/A{k}"].append((f"{X}/O6", W()))
            if rng.random() < 0.35:                               # it holds: O6 -> its own A4
                edges[f"{X}/O6"].append((f"{X}/A4", 1)); hold.add(X)
            for _ in range(rng.randint(1, 3)):                    # nets forward
                if l + 1 < nl:
                    Y = rng.choice(inst[min(nl - 1, l + rng.randint(1, 2))])
                    edges[f"{X}/O6"].append((f"{Y}/A{rng.randint(1, 3)}", W()))
            if X in hold and rng.random() < 0.5 and l:            # a lap: a holding cell's output back to an earlier layer
                Y = rng.choice(inst[rng.randint(0, l - 1)])
                edges[f"{X}/O6"].append((f"{Y}/A{rng.randint(1, 3)}", W()))
    negcyc = rng.random() < 0.15 and nl > 2
    if negcyc:                                                   # a combinational cycle that weighs < 0
        X = rng.choice([x for x in inst[-1] if x not in hold] or inst[-1]); Y = rng.choice(inst[0])
        edges[f"{X}/O6"].append((f"{Y}/A1", -10 ** 7))
    edges = dict(edges)
    stops, binc, feed = graph(edges)
    pins = sorted(set(edges) | {d for l in edges.values() for d, _ in l})
    for rep in range(8):
        if rep and rng.random() < 0.4:                            # replace a row (a new list), as forks do
            p = rng.choice(list(edges)); r = list(edges[p])
            if r:
                i = rng.randrange(len(r)); r[i] = (r[i][0], r[i][1] + rng.choice([-1, 1]))
            edges[p] = r
            stops, binc, feed = graph(edges)
        launch = rng.choice(pins)
        longest = negcyc or rng.random() < 0.6
        term = rng.choice([None, None, None, rng.choice(names) + "."])
        a = skew.walk(edges, stops, binc, feed, launch, longest, term=term)
        fs = skew._feed_srcs(feed)
        o = O.walk(edges, stops, binc, feed, fs, skew.AND_NODES, launch, longest, term, None, None, None, skew.K, len(edges) + 1)
        p = pywalk(edges, stops, binc, feed, launch, longest, term=term)
        cnt["walks"] += 1; cnt["longest"] += longest; cnt["term"] += term is not None
        if o is None:
            cnt["old_none"] += 1
        norm = lambda r: None if r is None or isinstance(r, tuple) and r and r[0] == "raise" else \
            ([list(t.items()) for t in r[0]], [list(t.items()) for t in r[1]])
        na, no, np_ = norm(a), norm(o) if o is not None else norm(p), norm(p)
        if na != np_ or na != no:
            cnt["bad"] += 1
            if cnt["bad"] <= 5:
                print("MISMATCH", g, rep, launch, longest, term, wide, negcyc)
            continue
        if na is None:
            cnt["raise"] += 1
            continue
        cnt["levels"] += len(a[0])
        if longest:
            cnt["longest_levels"] += len(a[0])
            cnt["longest_levels_tie_free"] += tie_free(a[0], a[1], edges, stops, feed, term)
            cnt["longest_levels_negcyc_graph"] += len(a[0]) * negcyc
        cnt["pins"] += sum(len(t) for t in a[0])
print(" ".join(f"{k}={v}" for k, v in sorted(cnt.items())))
sys.exit(1 if cnt["bad"] else 0)
