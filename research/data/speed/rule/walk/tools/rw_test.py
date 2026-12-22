"""rw_test.py NEW OLD [N] [SEED] -- rule_walk's twalk (tree NEW: v3 + rulefast8_c + rule_walk) against rulefast8_c's twalk
(tree OLD's compiled _walkc) and against tighten.walk's Python loop, on N random graphs, 8 walks each.  The graphs are
made to hurt a longest walk: layered reconvergent logic with few distinct weights (many equal arrivals, many
re-expansions), nested instance names (confine None / a prefix / a tuple), stops (the start among them, sometimes),
duplicate arcs, tuple rows, rows edited in place between walks (the C row cache), and cyclic graphs: zero-weight and
negative cycles (a longest walk settles; the new code must hand them to the loop), arcs back into the start, and positive
rings (a longest walk never settles: None from C, RuntimeError from Python).  Compared: the table's items IN ORDER (keys,
values, value types).  Exits 1 on any mismatch."""
import collections, glob, importlib.util, random, sys
NEW, OLD = sys.argv[1], sys.argv[2]
N = int(sys.argv[3]) if len(sys.argv) > 3 else 1000
rng = random.Random(int(sys.argv[4]) if len(sys.argv) > 4 else 11)
sys.path[:0] = [NEW + "/cells/verify"]
import skew, tighten
C = skew._WALKC
assert C is not None and tighten._WALKC is C, "new twalk not loaded"
so = glob.glob(OLD + "/cells/verify/__pycache__/_walkc-*.so")
assert len(so) == 1, so
spec = importlib.util.spec_from_file_location("_walkc", so[0]); O = importlib.util.module_from_spec(spec); spec.loader.exec_module(O)
assert O is not C and hasattr(O, "twalk")

def pyw(*a):
    tighten._WALKC = None
    try:
        return tighten.walk(*a)
    except RuntimeError as e:
        return ("raise", str(e))
    finally:
        tighten._WALKC = C

class D(dict):                       # a dict subclass whose get() is dict.get: C reads it
    pass

def reached_acyclic(E, start, stops, confine):
    """the graph the new code walks: is it acyclic, arcs back into the start aside?"""
    pf = None if confine is None else ((confine,) if isinstance(confine, str) else confine)
    def ins(p):
        i = p.rpartition("/")[0]
        return pf is None or any(i == x or i.startswith(x + ".") for x in pf)
    seen, order = {start}, [start]
    for p in order:
        if p != start and p in stops:
            continue
        for d, _ in E.get(p, ()):
            if ins(d) and d not in seen:
                seen.add(d); order.append(d)
    # arcs back into the start are not edges of the order (the new code records the largest arrival back at a stop start)
    adj = {p: [d for d, _ in E.get(p, ()) if ins(d) and d != start] if (p == start or p not in stops) else [] for p in order}
    col = {}
    for r in order:
        if r in col:
            continue
        st = [(r, iter(adj[r]))]; col[r] = 1
        while st:
            p, it = st[-1]
            for d in it:
                if col.get(d) == 1:
                    return False
                if d not in col:
                    col[d] = 1; st.append((d, iter(adj[d]))); break
            else:
                col[p] = 2; st.pop()
    return True

insts = ["a", "a.b", "a.b.c", "a.bc", "ab", "x", "x.y", "", "a.b.c.d"]
cnt = collections.Counter()
for g in range(N):
    kind = "ring" if g % 64 == 63 else rng.choice(["layered", "layered", "layered", "random_dag", "cyclic", "zero_cycle", "neg_cycle"])
    nl = rng.randint(2, 9); width = rng.randint(1, 7)
    pins = []
    for l in range(nl):
        for j in range(width):
            pins.append(f"{rng.choice(insts)}/L{l}_{j}" if rng.random() < 0.93 else f"q{l}_{j}")
    W = rng.choice([[0, 1], [1, 2, 3], [5, 10], list(range(-3, 8)), [100, 101, 250]])
    if kind == "cyclic":
        W = [w for w in W if w >= 0] or [0, 1]              # a shortest walk over a cycle settles only if it is not negative
    E = D() if rng.random() < 0.2 else {}
    layer = {p: i // width for i, p in enumerate(pins)}
    for p in pins:
        later = [q for q in pins if layer[q] > layer[p]] if kind in ("layered", "zero_cycle", "neg_cycle", "ring") else \
                [q for q in pins if pins.index(q) > pins.index(p)] if kind == "random_dag" else pins
        if not later:
            continue
        row = [(rng.choice(later[:3 * width]), rng.choice(W)) for _ in range(rng.randint(0, 5))]
        if row and rng.random() < 0.1:
            row.append(row[0])                       # a duplicate arc
        E[p] = tuple(row) if rng.random() < 0.1 else row
    if kind in ("zero_cycle", "neg_cycle", "ring") and len(pins) > 2:
        a, b = sorted(rng.sample(range(len(pins)), 2))
        # a back arc b -> a closing a cycle a -> ... -> b if one exists; its weight makes the cycle zero / negative / positive
        w = {"zero_cycle": -10 ** 6, "neg_cycle": -10 ** 6, "ring": 10 ** 6}[kind]
        if kind == "zero_cycle":                   # a -> z1 <-> z2 -> b: the one cycle weighs 0
            z1, z2 = pins[a].rpartition("/")[0] + "/z1", pins[a].rpartition("/")[0] + "/z2"
            E[pins[a]] = list(E.get(pins[a], [])) + [(z1, 3)]
            E[z1] = [(z2, 0), (pins[b], 1)]; E[z2] = [(z1, 0)]
            pins += [z1, z2]
        else:
            E[pins[b]] = list(E.get(pins[b], [])) + [(pins[a], w)]
    if kind == "ring":
        # a 3-pin positive ring (a longest walk never settles: None from C, RuntimeError from Python).  A ring with
        # reconvergent arcs round it is not used: there the loop's frontier grows without bound before its 100000-pass
        # guard (rulefast8_c's twalk raised MemoryError on one, seed 12 graph 511, as the new code did)
        r3 = (pins + ["r/a", "r/b", "r/c"])[:3]
        E = {r3[0]: [(r3[1], 5)], r3[1]: [(r3[2], 5)], r3[2]: [(r3[0], 5)]}
        pins = r3
    for rep in range(8):
        if rep and rng.random() < 0.4:                 # edit a row in place / replace it, as forks and callers do
            p = rng.choice(list(E))
            r = E[p]
            if isinstance(r, list) and r:
                dw = rng.choice([-1, 1, 0]); r[0] = (r[0][0], max(0, r[0][1] + dw) if kind == "cyclic" else r[0][1] + dw)
            else:
                E[p] = [(rng.choice(pins), rng.choice(W))] if kind == "cyclic" else list(r)
        start = rng.choice(pins[:2 * width] if rng.random() < 0.7 else pins)
        stops = set(rng.sample(pins, rng.randint(0, len(pins) // 3)))
        if rng.random() < 0.1:
            stops.add(start)
        if rng.random() < 0.1:
            stops = frozenset(stops)
        # random cycles: shortest only (a longest walk would not settle); a negative cycle: longest only (a shortest walk
        # would not settle); the few non-settling walks come from the rings and from in-place edits of the zero cycle
        longest = kind == "neg_cycle" or (rng.random() < 0.75 and kind != "cyclic")
        confine = rng.choice([None, None, rng.choice(insts), tuple(rng.sample(insts, 2)), tuple(rng.sample(insts, 3))])
        a = C.twalk(E, start, stops, longest, confine)
        o = O.twalk(E, start, stops, longest, confine)
        if a is None and o is None:                    # both hand it to the Python loop (and tighten.walk runs it): the same
            cnt["walks"] += 1; cnt["none"] += 1; cnt["longest"] += longest
            continue
        p = pyw(E, start, stops, longest, confine)
        full = None
        try:
            full = tighten.walk(E, start, stops, longest, confine)
        except RuntimeError as e:
            full = ("raise", str(e))
        cnt["walks"] += 1; cnt["longest"] += longest; cnt["confined"] += confine is not None
        dag = longest and reached_acyclic(E, start, stops, confine)
        cnt["longest_acyclic_but_start(new path)"] += dag
        cnt["longest_cyclic(loop)"] += longest and not dag
        if a is None or o is None:
            cnt["none"] += 1
            if (a is None) != (o is None):
                cnt["bad"] += 1; print("NONE MISMATCH", g, rep, kind, start, longest, confine, a is None, o is None)
            continue
        ia, io = list(a.items()), list(o.items())
        if ia != io or isinstance(p, tuple) or ia != list(p.items()) or full != p or \
                any(type(v) is not int for v in a.values()):
            cnt["bad"] += 1
            if cnt["bad"] <= 5:
                print("MISMATCH", g, rep, kind, start, longest, confine, "\n new", ia[:12], "\n old", io[:12])
        cnt["pins"] += len(ia)
print(" ".join(f"{k}={v}" for k, v in sorted(cnt.items()) ))
sys.exit(1 if cnt["bad"] else 0)
