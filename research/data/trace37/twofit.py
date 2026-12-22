#!/usr/bin/env python3
"""twofit.py [GLS_CALLTRACE] -- twoloops x4: per call, the trip counts from the C (loop 1: n trips -> n//4 main + n%4
remainder; loop 2: m = x & 255 -> m//4 + m%4) and a least-squares fit of time per call = c0 + per main1 / rem1 / main2
/ rem2 execution, for ours (farm edge latmin x 12, mean of 4 seeds, less 36 ns; and the GLS kernel windows of s1 when a
calltrace.txt is given) and Dynamatic (dynamatic_est.py's cycles per call x the mean edge 10.076 ns)."""
import sys, re, os, numpy as np
WD = os.path.join(os.environ["SHARED"], "helpers/trace37")
vec = [tuple(int(w, 16) for w in l.split()) for l in open(WD + "/wt/kernels/twoloops/vec.hex") if l.strip() and not l.startswith("//")]
M = 0xffffffff; rows = []
for a, n in vec:
    n = n - (1 << 32) if n & 0x80000000 else n
    x = a & M; t1 = max(n, 0)
    for i in range(t1): x = ((x ^ (x << 7)) + i) & M
    m = x & 255
    rows.append((t1 // 4, t1 % 4, m // 4, m % 4, t1, m))
dyn = [int(c) for c in re.findall(r"^\s+call .*?cycles\s+(\d+)", open(WD + "/dyn/twoloops_u4.est.txt").read(), re.M)]
lat = {}
for s, t in ((1, 10), (2, 11), (3, 12), (4, 13)):
    r = open("%s/farm/results/tfedge_comp3/%d/result.txt" % (WD, t)).read(); e = re.search(r" edge=(\S+)", r).group(1)
    lat[s] = [12 * int(x) for x in re.findall(r"latmin=(\d+)", open("%s/farm/results/tfedge_comp3/%d/g/%s_m0/benchres.txt" % (WD, t, e)).read())]
ours = [np.mean([lat[s][i] for s in lat]) - 36 for i in range(len(vec))]
sides = [("ours farm mean less 36", ours), ("Dynamatic cyc x 10.076", [c * 10.076 for c in dyn])]
if len(sys.argv) > 1:
    w = [int(x) / 1000 for x in re.findall(r"^call \d+: start \d+ ps, done \d+ ps, latency (\d+) ps", open(sys.argv[1]).read(), re.M)][0::2]
    sides.insert(1, ("ours GLS s1 window", w))
print("call  n  m  main1 rem1 main2 rem2 | " + " | ".join(n for n, _ in sides))
for i, r in enumerate(rows):
    print("%2d %4d %3d %4d %3d %4d %3d | " % (i, r[4], r[5], r[0], r[1], r[2], r[3]) + " | ".join("%8.1f" % v[i] for _, v in sides))
X = np.array([[1, r[0], r[1], r[2], r[3]] for r in rows], float)
for nme, y in sides:
    c, res, *_ = np.linalg.lstsq(X, np.array(y), rcond=None)
    print("%-26s fit: %.1f ns/call + %.2f /main1 + %.2f /rem1 + %.2f /main2 + %.2f /rem2 (max residual %.1f ns)"
          % (nme, *c, max(abs(X @ c - np.array(y)))))
