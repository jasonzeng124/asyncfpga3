#!/usr/bin/env python3
"""edge38_eqtest.py [N] -- does edge38.sh's search end at research/tools/dynsil/edge.sh's EDGE / FIRST_FAIL?

Both searches are replayed in Python on N random deterministic pass maps f(period, META_SEED): a threshold between
0.6 and 1.2 x STA, per-(period, seed) aperture noise up to +-400 ps, non-monotone passes below the threshold and
failures above it. A GLS run is deterministic in (period, META_SEED), so a map stands for one route.
  edge.sh:  the whole grid at META_SEED 0, then per iteration the window (25 ps steps strictly between FIRST_FAIL and
            EDGE, and EDGE), fixed at the iteration's start, run at META_SEED 0, 1, 2.
  edge38.sh: the grid top-down in batches of J (1, 2, 4), stopped after the first batch with a failure; the same
            loop, a step's later META_SEEDs skipped once it has failed.
Negative control: the earlier draft of edge38.sh (ladder from 1.0 x STA; the window recomputed between META_SEEDs)
must differ from edge.sh on some maps, else this test cannot see a difference. Exit 0 iff edge38 never differs and
the control does."""
import random, sys


def edge_of(res):
    ok = {}
    for (p, m), v in res.items():
        ok[p] = ok.get(p, True) and v
    E = FF = None
    for p in sorted(ok, reverse=True):
        if ok[p]:
            E = p
        else:
            FF = p
            break
    return E, FF


def window(res):
    E, FF = edge_of(res)
    return [E] if FF is None else list(range(FF + 25, E, 25)) + [E]


def grid(mb):
    xs = [1.5, 1.4, 1.3, 1.2, 1.1, 1.0] + [round(0.98 - 0.02 * i, 2) for i in range(20)] + [0.55, 0.5]
    return [int(round(mb * x / 10.0)) * 10 for x in xs]


def refine(f, res, skip_failed, cap=50):
    failed = lambda p: any(not v for (q, m), v in res.items() if q == p)
    for _ in range(cap):
        if edge_of(res)[0] is None:
            break
        Bp, todo = window(res), 0
        for ms in (0, 1, 2):
            for p in Bp:
                if skip_failed and failed(p):
                    continue
                if (p, ms) not in res:
                    res[(p, ms)], todo = f(p, ms), 1
        if not todo:
            break
    return edge_of(res), len(res)


def edgesh(f, mb):
    res = {(p, 0): f(p, 0) for p in grid(mb)}
    return None if edge_of(res)[0] is None else refine(f, res, False)


def edge38(f, mb, J):
    res, g = {}, grid(mb)
    while g:
        b, g = g[:J], g[J:]
        for p in b:
            res.setdefault((p, 0), f(p, 0))
        if any(not res[(p, 0)] for p in b):
            break
    return None if edge_of(res)[0] is None else refine(f, res, True)


def draft38(f, mb, J, cap=50):   # the earlier draft (negative control)
    g = grid(mb)[5:]
    res = {(g[0], 0): f(g[0], 0)}
    g = g[1:] if res[(g[0], 0)] else []
    while g:
        b, g = g[:J], g[J:]
        for p in b:
            res.setdefault((p, 0), f(p, 0))
        if any(not res[(p, 0)] for p in b):
            break
    if edge_of(res)[0] is None:
        return None
    for _ in range(cap):
        todo = 0
        for ms in (0, 1, 2):
            if edge_of(res)[0] is None:
                break
            for p in window(res):
                if (p, ms) not in res:
                    res[(p, ms)], todo = f(p, ms), 1
        if not todo:
            break
    return edge_of(res), len(res)


def passmap(seed):
    rnd = random.Random(seed)
    mb = rnd.randint(4000, 14000)
    thr, w, pn = mb * rnd.uniform(0.6, 1.2), rnd.uniform(0, 400), rnd.uniform(0, 0.4)
    cache = {}

    def f(p, m):
        if (p, m) not in cache:
            r = random.Random(seed * 1000003 + p * 7 + m)
            cache[(p, m)] = (p >= thr + r.uniform(-w, w) or (p < thr and r.random() < pn * 0.3)) \
                and not (p > thr - 2 * w and r.random() < pn)
        return cache[(p, m)]
    return f, mb


def same(a, b):   # None (no edge on the grid) and an edge of None (lost in the refinement) both mean "no edge"
    ea = None if a is None else a[0]; eb = None if b is None else b[0]
    return (ea is None or ea[0] is None) and (eb is None or eb[0] is None) or ea == eb


N = int(sys.argv[1]) if len(sys.argv) > 1 else 5000
cases = diff = ctl = runs_sh = runs_38 = 0
for seed in range(N):
    f, mb = passmap(seed)
    a = edgesh(f, mb)
    for J in (1, 2, 4):
        b = edge38(f, mb, J)
        cases += 1
        if not same(a, b):
            diff += 1
            if diff <= 5:
                print("DIFF seed %d J %d: edge.sh %s, edge38 %s" % (seed, J, a, b))
        elif a:
            runs_sh += a[1]; runs_38 += b[1]
    ctl += not same(a, draft38(f, mb, 2))
print("edge38 vs edge.sh: %d cases, %d differ; GLS runs %d vs %d (%.0f %%)" % (cases, diff, runs_38, runs_sh, 100.0 * runs_38 / max(runs_sh, 1)))
print("negative control (the earlier draft's loop): %d of %d maps differ" % (ctl, N))
sys.exit(0 if diff == 0 and ctl > 0 else 1)
