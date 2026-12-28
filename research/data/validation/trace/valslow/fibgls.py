#!/usr/bin/env python3
"""fibgls.py CALLTRACE_TXT -- fibcall's GLS kernel windows (calltrace.txt, NRUNS=2: calls 2i, 2i+1 are vector i) fitted
as const + loop-entered + main iterations (4 trips) + remainder trips; per call against Dynamatic's cycles (est.txt,
= the farm's) x its s1 edge 7.795 ns (research/data/validation/table/dyn_all.tsv, fibcall u4 s1)."""
import sys, re, numpy as np
lat = [int(m) for m in re.findall(r"latency (\d+) ps", open(sys.argv[1]).read())]
ns = [0x1e, 0x2e, 0, 0x2d, 3, 1, 0xa, 2, 0x18, 0x25, 5, 0x2c, 0x14]       # kernels/fibcall/vec.hex
dyn = [13, 17, 2, 16, 6, 2, 8, 5, 13, 14, 6, 18, 12]
L = [(lat[2 * i] + lat[2 * i + 1]) / 2000.0 for i in range(13)]
tr = [max(n - 1, 0) for n in ns]
X = np.array([[1, t // 4, t % 4, 1 if t > 0 else 0] for t in tr], float)
for cols, nm in (([0, 1, 2], "const+main+rem"), ([0, 1, 2, 3], "const+main+rem+loopentered")):
    c, *_ = np.linalg.lstsq(X[:, cols], L, rcond=None)
    print(nm, np.round(c, 2), "max resid %.2f" % max(abs(X[:, cols] @ c - L)))
per = 7.795
for i in range(13):
    print("n=%2d trips=%2d main=%2d rem=%d  ours %.1f ns  dyn %d cyc = %.1f ns  ratio %.2f"
          % (ns[i], tr[i], tr[i] // 4, tr[i] % 4, L[i], dyn[i], dyn[i] * per, L[i] / (dyn[i] * per)))
print("sum ours %.1f  dyn(s1 edge 7.795) %.1f  ratio %.3f" % (sum(L), sum(dyn) * per, sum(L) / (sum(dyn) * per)))
