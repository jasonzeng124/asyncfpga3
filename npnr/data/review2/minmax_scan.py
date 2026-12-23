#!/usr/bin/env python3
"""minmax_scan.py XRAY.sdf -- arcs whose corner MIN exceeds its MAX (SLOW: SMIN > SMAX; FAST: FMIN > FAST_MAX), or
MAX == 0 with MIN > 0: where the sign-off's MIN twin (wmin = w * MIN / MAX) is not below the MAX weight."""
import re, sys
RE_ARC = re.compile(r"\((INTERCONNECT|IOPATH)\s")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FMAX = re.compile(r"/\* FAST_MAX (-?\d+) \*/")
n = 0
bad = {"slow_min>max": 0, "fast_min>max": 0, "slow_max0_min>0": 0, "fast_max0_min>0": 0, "neg": 0}
ex = {}
for ln in open(sys.argv[1]):
    m = RE_ARC.search(ln)
    if not m:
        continue
    t = RE_TRI.search(ln)
    if not t:
        continue
    fmin, smin, smax = map(int, t.groups())
    f = RE_FMAX.search(ln)
    fmax = int(f.group(1)) if f else None
    n += 1
    def hit(k):
        bad[k] += 1
        ex.setdefault(k, ln.strip()[:160])
    if smin > smax: hit("slow_min>max")
    if fmax is not None and fmin > fmax: hit("fast_min>max")
    if smax == 0 and smin > 0: hit("slow_max0_min>0")
    if fmax == 0 and fmin > 0: hit("fast_max0_min>0")
    if min(fmin, smin, smax) < 0 or (fmax is not None and fmax < 0): hit("neg")
print("arcs", n)
for k, v in bad.items():
    print(k, v, ex.get(k, ""))
