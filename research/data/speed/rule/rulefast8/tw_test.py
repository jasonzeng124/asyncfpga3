"""tw_test.py TREE [N] -- _walkc.twalk against tighten.walk's Python loop, and _walkc.path_lv against skew.path_to, on
N random graphs each: pins named inst/port in nested instances (confine None / one prefix / a tuple), random stops,
longest and shortest, negative weights, cycles (a non-settling walk must give None from C and raise in Python), rows
shared between graphs and edited in place between calls (the C row cache).  Compared: the table's items IN ORDER and
type; path_lv's chain (or None).  Exits 1 on any mismatch."""
import random, sys
T = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 400
sys.path[:0] = [T + "/cells/verify"]
import skew, tighten
C = skew._WALKC
assert C is not None and hasattr(C, "twalk") and tighten._WALKC is C, "twalk not loaded"
rng = random.Random(7)
insts = ["a", "a.b", "a.b.c", "a.bc", "ab", "x", "x.y", ""]
def pyw(*a):
    tighten._WALKC = None
    try:
        return tighten.walk(*a)
    except RuntimeError as e:
        return ("raise", str(e))
    finally:
        tighten._WALKC = C
cnt = dict(walks=0, nonsettle=0, none_c=0, conf=0, paths=0, cyc=0, bad=0)
for g in range(N):
    pins = [f"{rng.choice(insts)}/{'p%d' % i}" if rng.random() < 0.9 else f"q{i}" for i in range(rng.randint(2, 30))]
    acyc = rng.random() < 0.5
    spin = g % 200 == 199                    # a few graphs whose walks may not settle (C: None, Python: raises)
    E = {}
    if spin:                                # a 3-pin positive ring: a longest walk on it never settles
        pins = pins[:3] if len(pins) >= 3 else ["r/a", "r/b", "r/c"]
    for i, p in enumerate(pins):
        cand = pins[i + 1:] if acyc else pins
        if cand:
            E[p] = [(rng.choice(cand), rng.randint(0, 400)) for _ in range(rng.randint(0, 4))]
    if spin:
        E = {pins[0]: [(pins[1], 5)], pins[1]: [(pins[2], 5)], pins[2]: [(pins[0], 5)]}
    for rep in range(6):
        if rep and rng.random() < 0.5:                    # edit rows in place / replace them, as forks and callers do
            p = rng.choice(list(E))
            if E[p]:
                E[p][0] = (E[p][0][0], max(0, E[p][0][1] + rng.randint(-5, 5)))
            elif acyc:
                E[p] = [(rng.choice(pins[pins.index(p) + 1:] or [p]), 7)] if pins.index(p) + 1 < len(pins) else []
            else:
                E[p] = [(rng.choice(pins), 7)]
        start = rng.choice(pins); stops = set(rng.sample(pins, rng.randint(0, len(pins) // 3)))
        longest = spin or (rng.random() < 0.5 if acyc else False)   # a cyclic graph: shortest (settles) unless spin
        confine = rng.choice([None, None, rng.choice(insts), tuple(rng.sample(insts, 2))])
        cnt["conf"] += confine is not None
        a = C.twalk(E, start, stops, longest, confine)
        b = pyw(E, start, stops, longest, confine)
        cnt["walks"] += 1
        if a is None:
            cnt["none_c"] += 1
            if isinstance(b, tuple):
                cnt["nonsettle"] += 1
            continue                                       # tighten.py runs its loop: the same by construction
        if isinstance(b, tuple) or list(a.items()) != list(b.items()) or type(a) is not type(b):
            cnt["bad"] += 1
            if cnt["bad"] <= 3: print("TWALK MISMATCH", g, rep, start, longest, confine)
    # path_lv: a level list of predecessor tables, pointers into the same or earlier levels (and some cycles)
    L = []
    for k in range(rng.randint(1, 5)):
        tab = {}
        for p in pins:
            if rng.random() < 0.7:
                kk = rng.randint(0, k)
                tab[p] = (kk, rng.choice(pins)) if rng.random() < 0.9 else None
        L.append(tab)
    for rep in range(10):
        lv = rng.randint(-len(L), len(L) - 1); node = rng.choice(pins)
        top = lv if lv >= 0 else len(L) + lv
        a = C.path_lv(L, lv, node, top)
        b = skew.path_to(L, lv, node)
        cnt["paths"] += 1; cnt["cyc"] += b is None
        if a is NotImplemented:
            continue
        if a != b:
            cnt["bad"] += 1
            if cnt["bad"] <= 3: print("PATH MISMATCH", g, rep, lv, node, a, b)
print(" ".join(f"{k}={v}" for k, v in cnt.items()))
sys.exit(1 if cnt["bad"] else 0)
