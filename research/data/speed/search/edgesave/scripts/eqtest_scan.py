#!/usr/bin/env python3
"""eqtest_scan.py EQTEST_PY [N] -- edge38_eqtest.py's random-pass-map test (8acc13adfc's research/tools/dyn38/
edge38_eqtest.py: its maps, grid, edge_of and edge38 model, loaded from EQTEST_PY up to its main) extended with
edge38_scan.patch's top-down walk: per batch the next J (period, META_SEED) pairs from the top -- EDGE's missing
META_SEEDs, then the window's steps highest first at 0, 1, 2 -- edge_of re-read after each batch. Compared with edge38's
loop (today's) on N maps x J in 1, 2, 3, 4, 8. Negative control: the walk stopping one row early (it ends when one pair
is left) must differ on some maps. Exit 0 iff the walk never differs and the control does."""
import sys
src = open(sys.argv[1]).read().split("\nN = int(")[0]
exec(compile(src, "edge38_eqtest", "exec"))


def scan38(f, mb, J, early=False, cap=5000):
    res, g = {}, grid(mb)
    while g:
        b, g = g[:J], g[J:]
        for p in b:
            res.setdefault((p, 0), f(p, 0))
        if any(not res[(p, 0)] for p in b):
            break
    if edge_of(res)[0] is None:
        return None
    for _ in range(cap):
        E, FF = edge_of(res)
        if E is None:
            break
        steps = [E] + (sorted(range(FF + 25, E, 25), reverse=True) if FF is not None else [])
        failed = lambda p: any(not v for (q, m), v in res.items() if q == p)
        pairs = [(p, m) for p in steps if not failed(p) for m in (0, 1, 2) if (p, m) not in res]
        if early and len(pairs) <= 1:
            pairs = []
        if not pairs:
            break
        for p, m in pairs[:J]:
            res[(p, m)] = f(p, m)
    return edge_of(res), len(res)


N = int(sys.argv[2]) if len(sys.argv) > 2 else 20000
cases = diff = ctl = r38 = rsc = 0
for seed in range(N):
    f, mb = passmap(seed)
    for J in (1, 2, 3, 4, 8):
        a = edge38(f, mb, J); b = scan38(f, mb, J)
        cases += 1
        if not same(a, b):
            diff += 1
            if diff <= 5:
                print("DIFF seed %d J %d: edge38 %s, walk %s" % (seed, J, a, b))
        elif a:
            r38 += a[1]; rsc += b[1]
    ctl += not same(edge38(f, mb, 4), scan38(f, mb, 4, early=True))
print("top-down walk vs edge38's loop: %d cases (%d maps x J 1/2/3/4/8), %d differ; runs %d vs %d (%.1f %%)" % (cases, N, diff, rsc, r38, 100.0 * rsc / max(r38, 1)))
print("negative control (the walk stopping one row early, J=4): %d of %d maps differ" % (ctl, N))
sys.exit(0 if diff == 0 and ctl > 0 else 1)
