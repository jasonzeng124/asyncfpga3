# fit.py ROOT... : per arm/seed, call latency (median over draws of latmin*12 ns) = a + b_odd*odd + b_even*even,
# step counts from collatz.c's semantics (int32; n>>1 on even, 3n+1 on odd, until n == 1)
import glob, re, statistics as st, sys
import numpy as np
def steps(n):
    o = e = 0
    while n != 1:
        if n & 1 == 0: n >>= 1; e += 1
        else: n = (3 * n + 1) & 0xffffffff; n = n - (1 << 32) if n >= 1 << 31 else n; o += 1
        assert o + e < 100000
    return o, e
for root in sys.argv[1:]:
    per = {}
    for f in glob.glob(root + "/out/benchres_*.txt"):
        for l in open(f):
            d = dict(re.findall(r"(\w+)=(\S+)", l))
            if "latmin" in d: per.setdefault(int(d["op0"], 16), []).append(int(d["latmin"]) * 12)
    X, y = [], []
    for n, v in sorted(per.items()):
        o, e = steps(n); X.append([1, o, e]); y.append(st.median(v))
    X, y = np.array(X, float), np.array(y, float)
    c, res, *_ = np.linalg.lstsq(X, y, rcond=None)
    r = y - X @ c
    print("%-28s a %7.1f  odd %6.2f  even %6.2f ns/step  (rms resid %.1f ns, n %d, steps %d odd / %d even)" % (
        root.split('/lp/')[1], c[0], c[1], c[2], np.sqrt(np.mean(r ** 2)), len(y), X[:, 1].sum(), X[:, 2].sum()))
